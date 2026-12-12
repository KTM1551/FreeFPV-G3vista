"""Single-capture data-map comparison. Grant selection and map scores ignore CRC."""
import argparse
import hashlib
import json
from functools import lru_cache
from pathlib import Path

import numpy as np

from control import BINS, GOLD, PRIMARY, SEED, WIDE_BINS, ctrl, iq, lte, slots
from v1lab.codeword_checks import _taps, profile_sizes
from v1lab.codeword_map import LATE
from v1lab.grant_transport import erasure_fragments, gold_signs
from v1lab.lte_fec import qpp_indices
from v1lab.lte_transport import decode_transport, qam_llrs, rate_match_cycle, segmentation
from v1lab.pilot_transport import DATA_SYMBOLS
from v1lab.vista_rx import qam_symbol


def calibrated_bands(rows, word):
    # Physical coordinates of the two side hypotheses coincide with the frozen
    # control ordering centrally, and extrapolate the same logical sequence.
    logical=np.where(WIDE_BINS>0,WIDE_BINS-1,WIDE_BINS+1200)
    residue=logical%10
    active=np.isin(residue,PRIMARY)
    chips=2*(8*(logical[active]//10)+np.searchsorted(PRIMARY,residue[active]))
    n=(chips[:,None]+np.arange(2)).ravel()
    bands=np.where(WIDE_BINS<0,WIDE_BINS//100,(WIDE_BINS-1)//100)
    ref=[qam_symbol(word[(n+1920*i)%111]^GOLD[n+1920*i],2) for i in (0,1)]
    # Fit a scalar from early known symbols in each 100-tone band. Also predict
    # symbol 1 (including physically extended bins) solely from symbol 0's word.
    result={}
    for band in np.unique(bands):
        ix=bands==band
        known=ix[active]
        z=np.r_[rows[0][active][known], rows[1][active][known]]
        target=np.r_[ref[0][known],ref[1][known]]
        h=np.vdot(target,z)/len(z)
        noise=float(np.mean(abs(z-h*target)**2))
        hc=np.column_stack((rows[1][active][known].real<0,rows[1][active][known].imag<0))
        pred=np.column_stack((ref[1][known].real<0,ref[1][known].imag<0))
        result[int(band)]=(ix,h,noise,int((hc==pred).sum()),int(pred.size))
    return result


def physical_llrs(data, calibration, qm):
    metrics=np.zeros((10,len(WIDE_BINS),qm))
    for i,z in enumerate(data):
        for ix,h,var,_,_ in calibration.values():
            if abs(h)>1e-8:
                metrics[i,ix]=qam_llrs(z[ix]/h,qm,max(.002,var/abs(h)**2)).reshape(-1,qm).clip(-20,20)
    return metrics


@lru_cache(maxsize=64)
def checks(tbs,qm,length,mapping,extended):
    # All observed non-tail, non-filler constituent equations, including
    # parity checks on decimated parity coordinates for punctured streams.
    blocks,filler=segmentation(tbs)
    base,rem=divmod(length*1200,len(blocks))
    tones=np.arange(length*1200*qm)//qm%1200
    present={'natural':np.ones(len(tones),bool),'positive':tones<700,'negative':tones>=500}[mapping]
    off=0
    out=[]
    for cb,k in enumerate(blocks):
        nulls=filler if cb==0 else 0
        d=k+4
        e=qm*(base+int(cb>=len(blocks)-rem))
        cycle=np.resize(rate_match_cycle(k,0,nulls,96*((d+31)//32)),e)
        loc=np.full(3*d,-1,np.int32)
        # First *observed* visit can differ from first visit on short blocks.
        pos=off+np.flatnonzero(present[off:off+e])
        loc[cycle[pos[::-1]-off]]=pos[::-1]
        taps=[_taps(stride) for stride in (1,2,4)]
        if extended:
            taps=[]
            for m in range(1,2**9,2):
                xp=m^(m<<1)^(m<<3)
                pp=m^(m<<2)^(m<<3)
                if xp.bit_count()+pp.bit_count()<=10:
                    taps.append(([i for i in range(xp.bit_length()) if xp>>i&1],
                                 [i for i in range(pp.bit_length()) if pp>>i&1]))
        for branch,x in enumerate((loc[:k],loc[qpp_indices(k)])):
            p=loc[(branch+1)*d:(branch+1)*d+k]
            for xt,pt in taps:
                t=np.arange(max(xt+pt),k)
                idx=np.stack([x[t-v] for v in xt]+[p[t-v] for v in pt],axis=1)
                idx=idx[(idx>=0).all(axis=1)]
                if len(idx):
                    out.append((cb,branch,idx))
        off+=e
    return out


def test_map(physical, mapping, qm,tbs, *, extended=False):
    layouts={'natural':(BINS,0),'positive':(np.arange(1,701),0),'negative':(np.arange(-700,0),500)}
    bins,offset=layouts[mapping]
    length=len(physical)
    obs=np.zeros((length,1200,qm))
    obs[:,offset:offset+len(bins),:]=physical[:,np.searchsorted(WIDE_BINS,bins)]
    mask=gold_signs(SEED,obs.size)
    metrics=obs.ravel()*mask
    null=obs[::-1].ravel()*mask  # same RF data, wrong symbol order
    wrong=obs.ravel()*np.roll(mask,1)
    count=np.zeros((2,2,4),int)  # branch, all or strong, [n, real, wrong row order, wrong mask]
    for _,branch,ix in checks(tbs,qm,length,mapping,extended):
        orig=metrics[ix]
        strength=abs(orig).min(axis=1)
        # Exclude erased positions. Keep top quartile by weakest LLR per
        # block/branch/stride for a second, entirely CRC-blind comparison.
        keep=strength>0
        if not keep.any():
            continue
        strong=keep & (strength>=np.quantile(strength[keep],.75))
        passed=[np.sum(v[ix]<0,axis=1)%2==0 for v in (metrics,null,wrong)]
        for j,use in enumerate([keep,strong]):
            count[branch,j] += [use.sum(),*(p[use].sum() for p in passed)]
    return metrics,count.tolist()


def analyze(path,sizes,attempt,extended,iterative_large):
    x=iq.load(path,'s2').astype(complex)
    x-=x.mean()
    found={s[0]:s[2] for s in slots(x)}
    records=[]
    for start,rows in found.items():
        if 0 not in rows or 1 not in rows:
            continue
        copies=[ctrl(rows[i],i,'existing') for i in (0,1)]
        if any(c['branch_errors'] for c in copies) or copies[0]['word']!=copies[1]['word']:
            continue
        info=copies[0]['info']
        if '1' not in info[:29]:
            continue
        word=np.array(list(copies[0]['word']),np.uint8)
        bands=calibrated_bands(rows,word)
        record=dict(start=start,info=info,peer_bands={k:[n,total] for k,(_,_,_,n,total) in bands.items()},trials=[])
        records.append(record)
        # Require both pilot-qualified slots at the measured spacing and every data row.
        second=min(found,key=lambda t:abs(t-(start+lte.SLOT)))
        if abs(second-(start+lte.SLOT))>1 or not all(i in found[second] for i in DATA_SYMBOLS):
            continue
        data=[rows[i] for i in LATE]+[found[second][i] for i in DATA_SYMBOLS]
        mcs=[int(info[j:j+5][::-1],2) for j in (0,5)]
        maps=[(mcs[0],'negative',2),(mcs[1],'positive',2)]
        maps += [(m,'natural',sel) for m in set(mcs) for sel in (1,2)]
        obs={}
        for m,mapping,sel in maps:
            if (sel,m) not in sizes:
                continue
            qm,tbs=sizes[sel,m]
            if qm not in obs:
                obs[qm]=physical_llrs(data,bands,qm)
            length=4 if len(segmentation(tbs)[0])==1 and tbs<4*700*qm else 10
            physical=obs[qm][:length]
            metrics,counts=test_map(physical,mapping,qm,tbs)
            trial=dict(map=mapping,selector=sel,mcs=m,qm=qm,tbs=tbs,length=length,counts=counts)
            if extended and mapping!='natural':
                _,trial['short_checks']=test_map(physical,mapping,qm,tbs,extended=True)
            record['trials'].append(trial)
            if attempt and sel==2 and mapping in ('positive','negative') and tbs>=24000:
                parts,payload=erasure_fragments(metrics,tbs,qm)
                trial['cb_pass_indexes']=[p['index'] for p in parts]
                trial['cb_count']=len(segmentation(tbs)[0])
                trial['nonzero_complete']=bool(payload and any(payload) and len(parts)==trial['cb_count'])
                if trial['nonzero_complete']:
                    trial['payload_hex']=payload.hex()
                    trial['payload_sha256']=hashlib.sha256(payload).hexdigest()
            if attempt and mapping!='natural' and (m in (2,6) or (iterative_large and tbs>=24000)):
                decoded=decode_transport(metrics,tbs,qm,0,n_ir=None,iterations=8)
                trial['iterative']=dict(cb_crc=decoded.block_crc,tb_crc=decoded.transport_crc,
                    cb_ones=decoded.block_ones,supported=decoded.sufficient_evidence,
                    nonzero_complete=bool(decoded.payload and any(decoded.payload)))
                if decoded.payload and any(decoded.payload):
                    trial['iterative']['payload_sha256']=hashlib.sha256(decoded.payload).hexdigest()
                    trial['iterative']['payload_hex']=decoded.payload.hex()
    return dict(path=str(path),sha256=hashlib.sha256(path.read_bytes()).hexdigest(),records=records)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('files',type=Path,nargs='+')
    parser.add_argument('--decode-side',action='store_true')
    parser.add_argument('--extended',action='store_true')
    parser.add_argument('--iterative-large',action='store_true')
    args=parser.parse_args()
    sizes={(sel,m):(qm,t) for (sel,qm),r in profile_sizes(Path('work/fw/cp_RTOS.bin'),max_mcs=30).items() for m,t in r}
    for p in args.files:
        print(json.dumps(analyze(p,sizes,args.decode_side,args.extended,args.iterative_large)),flush=True)
