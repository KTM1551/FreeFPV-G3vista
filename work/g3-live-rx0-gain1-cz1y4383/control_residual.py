"""Check the residual of the known early QPSK rows for a second copy, independently of payload CRCs."""
from pathlib import Path
import json

import numpy as np
from scipy.signal import correlate

import check_copies as cc
from v1lab import iq, lte
from v1lab.codeword_map import inverse_wide_channel, WIDE_BINS
from v1lab.control_allocation import PRIMARY


BINS = np.r_[np.arange(1, 601), np.arange(-600, 0)]
ACTIVE = np.isin(np.arange(1200) % 10, PRIMARY)
SIGN = cc.gold_signs(0x30000a18, 3840).reshape(2, 1920)
TICKS = np.arange(2048)


def controls(path):
    for line in Path(path).read_text().splitlines():
        r = json.loads(line)
        x = iq.load(r['path'], 's2'); x -= x.mean()
        for grant in r['grants']:
            if max(grant['heldout_errors_of_960']) > 10:
                continue
            start = grant['slot']
            anchor = start + cc.PILOT_OFFSET
            def grid(t):
                phi = -2j*np.pi*grant['carrier_bins']*(TICKS+t-anchor)/2048
                return np.fft.fftshift(np.fft.fft(x[t:t+2048]*np.exp(phi)))
            inverse = inverse_wide_channel(grid(anchor))
            clear = np.array(list(map(int, grant['info']))) @ cc.CODE % 2
            for j in range(2):
                symbols = (1 - 2*clear[(np.arange(1920)+33*j) % 111])*SIGN[j]
                ref = np.zeros(1200, complex)
                ref[ACTIVE] = (symbols[::2] + 1j*symbols[1::2])/np.sqrt(2)
                actual = grid(start + int(lte.SYM_START[j]+lte.CP[j]))[1024+BINS]*inverse[np.searchsorted(WIDE_BINS,BINS)]
                yield ref, actual


def correlation_scan(rows):
    # Subtract a local scalar within each parity; score offsets without correcting any payload.
    scans = np.zeros((2,2,2,1200),complex)
    for ref, actual in rows:
        resid = actual.copy()
        for first in range(0,1200,100):
            for parity in range(2):
                inds=np.arange(first+parity, first+100, 2); inds=inds[ACTIVE[inds]]
                resid[inds] -= ref[inds]*np.mean(actual[inds]*ref[inds].conj())
        resid[~ACTIVE]=0
        for parity in range(2):
            rr = resid.copy();rr[1-parity::2]=0
            for flip,src in enumerate((ref,ref[::-1])):
                for conj,v in enumerate((src,src.conj())):
                    scans[parity,flip,conj]+=np.fft.ifft(np.fft.fft(rr)*np.fft.fft(v).conj())/np.sum(ACTIVE[parity::2])
    scans /= len(rows)
    for parity,scan in enumerate(scans):
        ii=np.dstack(np.unravel_index(np.argsort(abs(scan).ravel())[-6:][::-1],scan.shape))[0]
        print('parity',parity,[(int(f),int(c),int((l+600)%1200-600),round(abs(scan[f,c,l]),3),round(np.angle(scan[f,c,l]),2)) for f,c,l in ii])


if __name__=='__main__':
    import sys
    for path in sys.argv[1:]:
        rows=list(controls(path));print(path,len(rows));correlation_scan(rows)
