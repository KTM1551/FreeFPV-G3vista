"""Offline, file-local control and frequency diagnostics. Run from repo root."""
import hashlib
import json
import sys
from pathlib import Path

import numpy as np
from scipy.signal import correlate, find_peaks

from v1lab import iq, lte
from v1lab.capture_quality import assess_s2_lane
from v1lab.codeword_map import WIDE_BINS, inverse_wide_channel
from v1lab.comb_reference import reference
from v1lab.control_allocation import PRIMARY, decode_word
from v1lab.pilot_transport import BINS, COMB, DATA_SYMBOLS, _pilot_channel, _slot_cfo, _classify
from v1lab.vista_gold import gold_bits

N = lte.N
TICKS = np.arange(N)
PILOT = reference(np.arange(600) + .5)
SEED = int(json.loads(Path('research/vista_control_v1.json').read_text())['gold_seed'], 16)
GOLD = np.array(gold_bits(SEED, 4800), np.uint8)
PILOT_LAG = int(lte.SYM_START[3] + lte.CP[3])
NAMES = ('existing', 'natural-primary', 'natural-all')


def slots(x):
    g = np.zeros(N, complex)
    g[COMB] = PILOT
    template = np.fft.ifft(g)
    power = np.r_[0., np.cumsum(abs(x)**2)]
    norm = np.linalg.norm(template) * np.sqrt(np.maximum(0., power[N:]-power[:-N]))
    scores = [abs(correlate(x, template * np.exp(2j*np.pi*k*TICKS/N), 'valid', method='fft'))
              / np.maximum(norm, 1e-30) for k in (-1, 0, 1)]
    score = np.max(scores, axis=0)
    peaks = find_peaks(score, height=.35, distance=N)[0]
    for anchor in peaks:
        start = int(anchor - PILOT_LAG)
        starts = start + lte.SYM_START + lte.CP
        omega = _slot_cfo(x, starts)
        if omega is None:
            continue

        def fft(t, offset):
            rotation = np.exp(-1j * (omega + 2*np.pi*offset/N) * (TICKS + t-anchor))
            return np.fft.fftshift(np.fft.fft(x[t:t+N]*rotation))

        spec = fft(anchor, 0)
        fit = _pilot_channel(spec, PILOT)
        if fit is None:
            continue
        offset = fit[0]
        spec = np.roll(spec, -offset)
        inv = inverse_wide_channel(spec)
        points = {i: fft(t, offset)[N//2+WIDE_BINS]*inv for i,t in enumerate(starts)
                  if i != 3 and t >= 0 and t+N <= len(x)}
        yield start, float(score[anchor]), points, spec, float(omega*N/(2*np.pi)+offset)


def ctrl(z, sym, name):
    bins = np.r_[BINS[600:], BINS[:600]] if name=='existing' else BINS
    if name != 'natural-all':
        bins = bins[np.isin(np.arange(1200)%10, PRIMARY)]
    z = z[np.searchsorted(WIDE_BINS, bins)]
    bits = np.column_stack((z.real < 0, z.imag < 0)).ravel().astype(np.uint8)
    length = bits.size
    bins = np.repeat(bins,2)
    clear = bits ^ GOLD[length*sym:length*(sym+1)]
    position = (np.arange(length) + sym*length) % 111
    neg = bins < 0
    ones = np.bincount(position[neg], weights=clear[neg], minlength=111)
    count = np.bincount(position[neg], minlength=111)
    word = (2*ones > count).astype(np.uint8)
    agreement = (word[position] == clear)
    info, errors, remainder = decode_word(word)
    return dict(positive=float(agreement[~neg].mean()), branch_errors=errors, crc=remainder,
                info=''.join(map(str,info)), word=''.join(map(str,word)),
                positive_100_bin_correct=[int(agreement[(bins>k)&(bins<=k+100)].sum())
                                          for k in range(0,600,100)],
                positive_100_bin_total=int((bins>500).sum()))


def summarize(path):
    x = iq.load(path, 's2').astype(complex)
    raw = x.copy()
    x -= x.mean()
    f = dict(path=str(path),sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
             rail=assess_s2_lane(path).as_dict(), slots=[])
    for start, peak, rows, spec, cfo in slots(x):
        slot = dict(start=start,peak=peak,cfo_bins=cfo,control={},order={},pilot_bands=[],rail_components={})
        # Predict alternate dechirped pilot tones in 100-bin windows.
        c = WIDE_BINS[::2]
        h = spec[N//2+c]*reference(np.arange(-80,680)%600+.5).conj()
        unit = h/np.maximum(abs(h),1e-30)
        slope = np.angle(np.mean((unit[1:]*unit[:-1].conj())[108:235]))
        h *= np.exp(-.5j*slope*c)
        for lo in range(-700,700,100):
            sel = np.flatnonzero((c>=lo)&(c<lo+100))
            est = np.interp(c[sel[1::2]],c[sel[::2]],h[sel[::2]])
            target = h[sel[1::2]]
            prediction = abs(np.vdot(est,target))/(np.linalg.norm(est)*np.linalg.norm(target)+1e-30)
            slot['pilot_bands'].append([lo,float(prediction),float(np.mean(abs(h[sel])**2))])
        for i, points in rows.items():
            t=start+lte.SYM_START[i]+lte.CP[i]
            v=raw[t:t+N]*32768
            slot['rail_components'][i] = int(np.sum(abs(v.real)==2047)+np.sum(abs(v.imag)==2047))
            slot['control'][i] = {name:ctrl(points, min(i,1) if i<2 else 0, name) for name in NAMES}
            band_results=[]
            for lo in range(-600,600,100):
                b = BINS[lo+600:lo+700]
                block=points[np.searchsorted(WIDE_BINS,b)]
                train=np.arange(len(b))%2==0
                scale=np.sqrt(np.mean(abs(block[train])**2))
                fit, order, held, gain=_classify(block/scale,train,True)
                band_results.append([int(order),round(float(np.sqrt(held)),4),round(float(scale*gain),4)])
            slot['order'][i]=band_results
        if 0 in rows and 1 in rows:
            first=slot['control'][0]['existing']
            if first['branch_errors']==0 and '1' in first['info'][:29]:
                word=np.array(list(first['word']),dtype=np.uint8)
                bins=np.r_[BINS[600:], BINS[:600]]
                bins=bins[np.isin(np.arange(1200)%10, PRIMARY)]
                predicted=word[(np.arange(1920)+1920)%111]^GOLD[1920:3840]
                pred=predicted.reshape(-1,2)
                slot['independent_symbol1']={}
                for i in (1,2):
                    if i not in rows:
                        continue
                    values=rows[i][np.searchsorted(WIDE_BINS,bins)]
                    hard=np.column_stack((values.real<0, values.imag<0))
                    slot['independent_symbol1'][i]=[int(np.sum(hard[band]==pred[band])) for band in
                        np.array_split(np.argsort(bins),12)]
        f['slots'].append(slot)
    return f


if __name__=='__main__':
    for path in sys.argv[1:]:
        print(json.dumps(summarize(Path(path)), allow_nan=False),flush=True)
