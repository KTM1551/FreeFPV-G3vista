"""Upper-offset file-only receiver. Set timing with the overlap; predict the outer control tones."""
import argparse
import ctypes
import json
from pathlib import Path

import numpy as np
from scipy.signal import correlate, find_peaks

import check_copies as cc
from v1lab import iq, lte
from v1lab.codeword_map import LATE
from v1lab.control_allocation import PRIMARY, polynomial_remainder
from v1lab.comb_reference import reference
from v1lab.pilot_transport import DATA_SYMBOLS
from v1lab.grant_transport import gold_signs
from v1lab.lte_transport import qam_llrs
from v1lab.vista_rx import qam_demap, qam_symbol


OFFSET = 8e6 / (lte.FS/lte.N)
K = np.arange(1,1201)
TRAIN = (K[::2] >= 50) & (K[::2] < 550)
PILOT = reference((np.arange(600)+300)%600+.5)
ACTIVE = np.isin(np.arange(1200)%10, PRIMARY)
TICKS = np.arange(lte.N)


def template(mask):
    s = np.zeros(lte.N,complex)
    s[K[::2][mask]] = PILOT[mask]
    w = np.fft.ifft(s)*np.exp(2j*np.pi*(.35-OFFSET)*TICKS/lte.N)
    return w/np.linalg.norm(w)


def spectrum(x, at, anchor, carrier):
    phase = np.exp(-2j*np.pi*(carrier-OFFSET)*(TICKS+at-anchor)/lte.N)
    return np.fft.fft(x[at:at+lte.N]*phase)[K]


def channel(grid):
    h = grid[::2]*PILOT.conj()
    d = h[1:]*h[:-1].conj()
    phase = np.angle(np.sum(d[30:220]/np.maximum(1e-15,abs(d[30:220]))))/2
    h *= np.exp(-1j*phase*K[::2])
    h = np.convolve(np.pad(h,4,mode='edge'),np.ones(9)/9,'valid')
    return np.interp(K,K[::2],h)*np.exp(1j*phase*K)


def metrics(points, qm, *, exclude=None):
    # Estimate absolute scale on alternating tones; check residuals separately on other tones.
    z = points.copy()
    train = (K > 60) & (K < 1110) & (K%2 == 0)
    held = (K > 60) & (K < 1110) & (K%2 == 1)
    if exclude is not None:
        train &= ~exclude
    scale = np.sqrt(np.mean(abs(z[train])**2))
    for _ in range(5):
        ref = qam_symbol(qam_demap(z[train]/scale,qm),qm)
        scale = np.vdot(ref,z[train]).real/np.vdot(ref,ref).real
    z /= scale
    residual = abs(z-qam_symbol(qam_demap(z,qm),qm))**2
    used = np.ones(len(residual),bool) if exclude is None else ~exclude
    kernel = np.ones(25)
    total = np.convolve(np.pad(residual*used,12,mode='edge'),kernel,'valid')
    count = np.convolve(np.pad(used,12,mode='edge'),kernel,'valid')
    floor = total/np.maximum(count,1)+.0005
    soft = (qam_llrs(z,qm,1.).reshape(-1,qm)/floor[:,None]).clip(-2500,2500)
    soft[~used] = 0
    return soft, float(np.mean(residual[held]))


def analyze(path, decoder, seed=0x30000a18):
    x = iq.load(path,'s2'); x -= x.mean()
    norm = np.r_[0.,np.cumsum(abs(x).astype(float)**2)]
    norm = np.sqrt(np.maximum(1e-20,norm[lte.N:]-norm[:-lte.N]))
    corr = abs(correlate(x,template(TRAIN),'valid',method='fft'))/norm
    peaks = find_peaks(corr, distance=lte.SLOT//2, height=.4)[0]
    outer_corr = abs(correlate(x,template((K[::2]>750)&(K[::2]<1150)),'valid',method='fft'))/norm
    result=dict(path=str(path), nominal_rf_center_mhz=5778.5, pilots=peaks.tolist(), candidates=[], grants=[])
    for anchor in peaks:
        slot = anchor-cc.PILOT_OFFSET
        if slot < 0 or slot+2*lte.SLOT>len(x):
            continue
        starts = slot+lte.SYM_START+lte.CP
        cp = []
        for at in np.r_[starts,starts+lte.SLOT]:
            pre=x[at-128:at];tail=x[at+lte.N-128:at+lte.N]
            cp.append(np.vdot(pre,tail)/max(1e-20,np.linalg.norm(pre)*np.linalg.norm(tail)))
        cp=np.asarray(cp)
        if not np.any(abs(cp[:7])>.6):
            continue
        raw = np.angle(cp[:7][abs(cp[:7])>.6].sum())/(2*np.pi)
        carrier = raw+OFFSET+round(.35-(raw+OFFSET))
        h=channel(spectrum(x,anchor,anchor,carrier))
        inv=h.conj()/(abs(h)**2+1e-5*np.mean(abs(h)**2))
        def row(at):
            return spectrum(x,at,anchor,carrier)*inv
        infos=[]; errors=[]; crcs=[]
        sign=gold_signs(seed,3840).reshape(2,1920)
        for j in range(2):
            z=row(starts[j])[ACTIVE]
            hard=(1-2*np.stack((z.real<0,z.imag<0),axis=1).astype(int).ravel())*sign[j]
            positions=(np.arange(1920)+33*j)%111
            votes=np.bincount(positions[:960],weights=hard[:960],minlength=111)
            info=cc.decode_copy(votes)
            bits=(1-2*((info@cc.CODE)%2).astype(int))[positions]
            errors.append([int(np.sum(bits[u]!=hard[u])) for u in (slice(960),slice(960,None))]);infos.append(info)
            crcs.append(polynomial_remainder(info,0x19b))
        report=dict(slot=int(slot),carrier=float(carrier),cp_abs=np.round(abs(cp),3).tolist(),
                    pilot_scores=[float(corr[anchor]),float(outer_corr[anchor])],errors=errors, crc8=crcs,
                    same=bool(np.array_equal(*infos)),mcs=[int(infos[0][k:k+5]@[1,2,4,8,16]) for k in (0,5)])
        result['candidates'].append(report)
        if crcs!=[0,0] or not report['same'] or max(e[1] for e in errors)>320 or not infos[0][:29].any():
            continue
        m=report['mcs'][1]; qm=decoder.vista_qm(m)
        if not qm: continue
        times=np.r_[starts[list(LATE)], (starts+lte.SLOT)[list(DATA_SYMBOLS)]]
        if decoder.vista_block_count(m)==1: times=times[:4]
        values,evms=zip(*(metrics(row(at),qm) for at in times))
        llr=np.ascontiguousarray(np.ravel(values)*gold_signs(seed,np.size(values)),dtype=np.float32)
        out=(ctypes.c_ubyte*8236)();mask=ctypes.c_uint(0)
        size=decoder.vista_decode_transport(llr.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),len(llr),m,out,ctypes.byref(mask))
        if size<0:raise RuntimeError('decoder failed')
        g=dict(slot=int(slot),mcs=m,evm2=list(evms),crc24b_mask=mask.value,bytes=size)
        if size:g['payload_hex']=bytes(out[:size]).hex()
        result['grants'].append(g)
    return result


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('files',type=Path,nargs='+');p.add_argument('--seed',type=lambda s:int(s,0),default=0x30000a18);a=p.parse_args()
    lib=ctypes.CDLL(str(Path(cc.__file__).with_name('transport.dylib').resolve()))
    for f in a.files:print(json.dumps(analyze(f,lib,a.seed)),flush=True)
