"""File-only pilot-timed diagnostic. Train each control copy on negative tones only."""
import argparse
import ctypes
import json
from pathlib import Path

import numpy as np
from scipy.signal import correlate, find_peaks

from v1lab import iq, lte
from v1lab.codeword_map import WIDE_BINS, inverse_wide_channel, DataRow, LATE
from v1lab.comb_reference import reference
from v1lab.control_allocation import convolutional_matrices, primary_bits, polynomial_remainder, GENERATORS
from v1lab.grant_transport import gold_signs, side_observations, block_coverage
from v1lab.pilot_transport import COMB, DATA_SYMBOLS


N = lte.N
TICKS = np.arange(N)
PILOT_OFFSET = int(lte.SYM_START[3] + lte.CP[3])
SPEC = np.zeros(N, complex)
SPEC[COMB % N] = reference(np.arange(600) + .5)
PILOT = np.fft.ifft(SPEC)
PILOT /= np.linalg.norm(PILOT)
FREQUENCIES = np.arange(-96, 97) / 64
CARRIER_BANK = np.exp(-2j * np.pi / N * TICKS[:, None] * FREQUENCIES)
CODE, _ = convolutional_matrices()
INTERLEAVE = np.array([int(f'{i:05b}'[::-1], 2) ^ 1 for i in range(32)])
ORDER = np.arange(64).reshape(2, 32)[:, INTERLEAVE].T.ravel() - 27
ORDER = ORDER[ORDER >= 0]
STATES = np.arange(64)
PARENTS = np.column_stack(((STATES & 31)*2, (STATES & 31)*2+1))
SIGNS = np.array([[[1-2*((int(p | ((s >> 5) << 6)) & g).bit_count() % 2)
                    for g in GENERATORS] for p in parents] for s, parents in enumerate(PARENTS)])


def decode_copy(values):
    """Exact tail-biting path using all 64 initial states. No CRC in the metric."""
    streams = np.empty((37, 3))
    streams[ORDER] = values.reshape(3, 37).T
    scores = np.full((64, 64), -np.inf)
    np.fill_diagonal(scores, 0.)
    history = []
    for row in streams:
        options = scores[:, PARENTS] + (SIGNS @ row)
        history.append(options[:, :, 1] > options[:, :, 0])
        scores = options.max(axis=2)
    start = scores.diagonal().argmax()
    state = start
    bits = np.zeros(37, np.uint8)
    for k in reversed(range(37)):
        bits[k] = state >> 5
        state = PARENTS[state, int(history[k][start, state])]
    assert state == start
    return bits


def pilot_peaks(x):
    energy = np.r_[0., np.cumsum(abs(x).astype(float)**2)]
    norm = np.sqrt(np.maximum(energy[N:]-energy[:-N], 1e-20))
    scores = np.max([abs(correlate(x, PILOT*np.exp(2j*np.pi*df*TICKS/N), 'valid', method='fft'))
                     for df in (-1, 0, 1)], axis=0) / norm
    return find_peaks(scores, distance=lte.SLOT//2, height=.28)[0]


def pilot_carrier(x, anchor, neighbor):
    product = x[anchor:anchor+N]*PILOT.conj()
    coarse = FREQUENCIES[abs(product @ CARRIER_BANK).argmax()]
    correction = PILOT.conj()*np.exp(-2j*np.pi*coarse*TICKS/N)
    first = x[anchor:anchor+N] @ correction
    second = x[neighbor:neighbor+N] @ correction
    gap = neighbor-anchor
    residual = second*first.conj()*np.exp(-2j*np.pi*coarse*gap/N)
    return coarse + np.angle(residual)*N/(2*np.pi*gap)


def transport(lib, llrs):
    metrics = np.ascontiguousarray(llrs, dtype=np.float32)
    payload = (ctypes.c_ubyte*8236)()
    block_mask = ctypes.c_uint(0)
    size = lib.vista_decode_transport(metrics.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), len(metrics),
                                      22, payload, ctypes.byref(block_mask))
    if size < 0:
        raise RuntimeError('native transport decode failed')
    result = dict(crc24b_mask=block_mask.value, payload_bytes=size, accepted=size == 4347 and block_mask.value == 63)
    if result['accepted']:
        result['payload_hex'] = bytes(payload[:size]).hex()
    return result


def measure(path, seed, decoder):
    x = iq.load(path, 's2')
    x -= x.mean()
    peaks = pilot_peaks(x)
    sign = gold_signs(seed, 3840).reshape(2, 1920)
    result = dict(path=str(path), seed=hex(seed), pilot_samples=peaks.tolist(), grants=[])
    for anchor in peaks:
        slot = anchor-PILOT_OFFSET
        if slot < 0 or slot+2*lte.SLOT > len(x):
            continue
        adjacent = peaks[np.abs(np.abs(peaks-anchor)-lte.SLOT) <= 1]
        if not len(adjacent):
            continue
        carrier = pilot_carrier(x, anchor, adjacent[-1])

        def grid(at):
            return np.fft.fftshift(np.fft.fft(x[at:at+N]*np.exp(-2j*np.pi*carrier*(TICKS+at-anchor)/N)))

        inverse = inverse_wide_channel(grid(anchor))
        def points(at):
            return grid(at)[N//2 + WIDE_BINS]*inverse

        infos, errors, crcs = [], [], []
        starts = slot+lte.SYM_START+lte.CP
        for j in (0, 1):
            hard = (1-2*primary_bits(points(starts[j])).astype(int))*sign[j]
            positions = (np.arange(1920) + 33*j) % 111
            votes = np.bincount(positions[960:], weights=hard[960:], minlength=111)
            info = decode_copy(votes)
            predicted = 1-2*((info @ CODE) % 2).astype(int)
            errors.append(int(np.count_nonzero(predicted[positions[:960]] != hard[:960])))
            crcs.append(polynomial_remainder(info, 0x19b))
            infos.append(info)
        if crcs != [0, 0] or not np.array_equal(*infos) or max(errors) > 320 or not infos[0][:29].any():
            continue
        mcs = [int(infos[0][k:k+5] @ [1, 2, 4, 8, 16]) for k in (0, 5)]
        rec = dict(slot=int(slot), carrier_bins=float(carrier), mcs=mcs, heldout_errors_of_960=errors,
                   info=''.join(map(str, infos[0])), data=[])
        for side, m in zip((-1, 1), mcs):
            if m != 22:
                continue
            times = np.r_[starts[list(LATE)], starts[list(DATA_SYMBOLS)]+lte.SLOT]
            rows = [DataRow(points(t), 0, False, 0.) for t in times]
            llrs, observed = side_observations(rows, side, 6, seed, local_noise=True)
            data = dict(side=side, accepted_rows=int(observed), coverage_margin=block_coverage(llrs, 34776, 6))
            if decoder:
                data.update(transport(decoder, llrs))
            rec['data'].append(data)
        result['grants'].append(rec)
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('files', type=Path, nargs='+')
    parser.add_argument('--seed', type=lambda s: int(s, 0), default=0x30000a18)
    parser.add_argument('--decoder', type=Path)
    args = parser.parse_args()
    rng = np.random.default_rng(42)
    for _ in range(16):
        message = rng.integers(0, 2, 37, dtype=np.uint8)
        signs = 1-2*((message @ CODE) % 2).astype(int)
        assert np.array_equal(message, decode_copy(signs))
    decoder = ctypes.CDLL(str(args.decoder.resolve())) if args.decoder else None
    for path in args.files:
        print(json.dumps(measure(path, args.seed, decoder)), flush=True)
