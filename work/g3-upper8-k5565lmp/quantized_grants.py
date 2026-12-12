"""Fit a two-bit likelihood quantizer on one re-encoded grant, before testing any CRC."""
import argparse
import ctypes as ct
import hashlib
import json
from pathlib import Path

import numpy as np

from decode_upper import channel, metrics, spectrum
from lab.scripts.verify_transport_video import encode
from v1lab import iq, lte
from v1lab.codeword_map import LATE
from v1lab.grant_transport import gold_signs
from v1lab.pilot_transport import DATA_SYMBOLS


def fit_quantizer(soft, bits):
    """Minimize binary cross-entropy for two reliability classes. Signs stay fixed."""
    errors = ((soft < 0) != bits).astype(int)
    order = np.argsort(abs(soft))
    magnitudes = abs(soft[order]); mistakes = np.cumsum(errors[order]); n = len(soft)
    # Both classes must have support; identical input magnitudes cannot be split.
    k = np.arange(32, n-32)
    k = k[magnitudes[k-1] < magnitudes[k]]
    weak = mistakes[k-1]; strong = mistakes[-1]-weak
    def loss(wrong, count):
        p = (wrong+.5)/(count+1.)
        return -wrong*np.log(p)-(count-wrong)*np.log1p(-p)
    best = int(np.argmin(loss(weak,k)+loss(strong,n-k)))
    at = k[best]
    threshold = (float(magnitudes[at-1])+float(magnitudes[at]))/2
    error_rate = (np.array([weak[best],strong[best]])+.5)/(np.array([at,n-at])+1.)
    return threshold, np.log((1.-error_rate)/error_rate)


def pack(soft, threshold):
    symbols = ((soft < 0).astype(np.uint8) << 1) | (abs(soft) >= threshold)
    return np.bitwise_or.reduce(symbols.reshape(-1,4) << np.array([0,2,4,6], dtype='u1'), axis=1).tobytes()


def unpack(data, levels):
    packed = np.frombuffer(data, dtype='u1')
    labels = (packed[:, None] >> np.array([0,2,4,6],dtype='u1')).ravel() & 3
    return np.ascontiguousarray(np.where(labels&2, -1, 1)*levels[labels&1], dtype=np.float32)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--oracle', type=Path, required=True)
    args=p.parse_args()
    root=Path(__file__).resolve().parent
    lib=ct.CDLL(str(root/'media-transport-rv.dylib'))
    oracle=ct.CDLL(str(args.oracle.resolve()))
    reports=list(map(json.loads,(root/'full-band.jsonl').read_text().splitlines()))[:2]
    expected=json.loads((root/'rv-transport-check.json').read_text())
    results=[]
    for r in reports:
        x=iq.load(r['path'],'s2'); x-=x.mean()
        for grant in r['grants']:
            ref=next(g for g in expected if g['path']==r['path'] and g['slot']==grant['slot'])
            mcs=grant['mcs']; qm=lib.vista_qm(mcs); st=grant['slot']; anchor=st+6736
            carrier=next(v['carrier'] for v in r['candidates'] if v['slot']==st)
            h=channel(spectrum(x,anchor,anchor,carrier)); inv=h.conj()/(abs(h)**2+1e-5*np.mean(abs(h)**2))
            starts=st+lte.SYM_START+lte.CP
            times=np.r_[starts[list(LATE)], (starts+lte.SLOT)[list(DATA_SYMBOLS)]]
            soft=np.array([metrics(spectrum(x,t,anchor,carrier)*inv,qm)[0] for t in times]).ravel()
            soft*=gold_signs(0x30000a18,len(soft))
            if not results:
                truth=encode(oracle, bytes.fromhex(ref['payload_hex']),5824,6,0,coded_symbols=12000,qm=6)
                threshold, levels=fit_quantizer(soft,truth)
            packed=pack(soft,threshold); restored=unpack(packed,levels)
            out=(ct.c_ubyte*8236)(); mask=ct.c_uint()
            size=lib.vista_decode_observed_rv(restored.ctypes.data_as(ct.POINTER(ct.c_float)),len(restored),mcs,
                                              ref['rv'],out,ct.byref(mask),None,None)
            if size<0:raise ValueError('transport decoder failed')
            digest=hashlib.sha256(bytes(out[:size])).hexdigest() if size else None
            results.append(dict(path=r['path'],slot=st,mcs=mcs,rv=ref['rv'],packed_bytes=len(packed),
                                block_mask=mask.value,transport_bytes=size,sha256=digest,
                                matches_float=bool(size) and digest==ref['sha256']))
    print(json.dumps(dict(calibration='first grant only, minimize cross-entropy on coded bits',
                          magnitude_threshold=threshold,positive_levels=levels.tolist(),results=results),indent=2))


if __name__=='__main__':main()
