"""Per-grant experiment; receiver fitting uses only control signs and pilot RF."""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np

from control import (GOLD, N, PILOT_LAG, PRIMARY, SEED, TICKS, WIDE_BINS,
                     iq, lte, slots, reference)
from data import checks
from forward import encode,oracle
from v1lab.control_allocation import decode_word
from v1lab.grant_transport import gold_signs
from v1lab.lte_transport import qam_llrs
from v1lab.vista_rx import qam_symbol

K=np.r_[np.arange(-1023,0),np.arange(1,1024)]
COMB=((K<0)&(K%2==0))|((K>0)&(K%2==1))
REF=reference(((K[COMB]+600)//2)%600+.5)
LOGICAL=np.where(K<0,K+1200,K-1)
ACTIVE=np.isin(LOGICAL%10,PRIMARY)
CHIP=2*(8*(LOGICAL//10)+np.searchsorted(PRIMARY,LOGICAL%10))
FIT_BAND=(np.sign(K)*((abs(K)-1)//40+1)).astype(int)
RNG=np.random.default_rng(220610)
HELD_ABS=np.concatenate([RNG.choice(np.arange(a,min(a+40,1024)),min(8,1024-a),replace=False)
                         for a in range(1,1024,40)])
HELD=np.isin(abs(K),HELD_ABS)
OLD=Path('work/s2-map-6fd8b4')
ORACLES={('s_01.iq',100928):'212df720e8f75e9b23bdbd306571a4bad726be8c71b497a2eacab5196bc1ee51',
         ('s_06.iq',70181):'fab0fd6e3bafba845ad5ff29c7ea7698ddeddedb333d01d3f5e4a625f10034de'}
MODELS={'scalar':[0], 'tx_mirror':[0,1], 'rx_mirror':[0,2], 'both':[0,1,2],
        'both_ici':[0,1,2,3,4], 'wrong_mirror':[0,5], 'pilot_null_rx':[6],
        'rx_neighbor_pair':[0,2,7,8]}


def grant(rows):
    # Decode branch 0 independently on each copy using only the fit-frequency
    # cohort (and only negative bins). Held control signs never vote on labels.
    use=(K<0)&(K>=-600)&ACTIVE&~HELD
    if 0 not in rows or 1 not in rows:return None
    words=[]
    for i in (0,1):
        points=rows[i][np.searchsorted(WIDE_BINS,K[use])]
        hard=np.column_stack((points.real<0,points.imag<0)).ravel()
        n=(CHIP[use,None]+np.arange(2)+1920*i).ravel()
        pos=n%111
        ones=np.bincount(pos,weights=hard^GOLD[n],minlength=111)
        count=np.bincount(pos,minlength=111)
        word=(2*ones>count).astype(np.uint8)
        info,errors,_=decode_word(word)
        if errors or not count.all() or not info[:29].any():return None
        words.append(word)
    if not np.array_equal(*words):return None
    return words[0], [int(info[j:j+5]@[1,2,4,8,16]) for j in (0,5)]


def targets(word):
    ref=np.zeros((2,len(K)),complex)
    for i in (0,1):
        n=(CHIP[ACTIVE,None]+np.arange(2)+1920*i).ravel()
        ref[i,ACTIVE]=qam_symbol(word[n%111]^GOLD[n],2)
    return ref


def inv_channel(p):
    ch=p[COMB]*REF.conj();k=K[COMB]
    unit=ch/np.maximum(1e-20,abs(ch))
    fit=(k[:-1]>=-544)&(k[:-1]<-290)
    slope=np.angle(np.mean((unit[1:]*unit[:-1].conj())[fit]))/2
    base=ch*np.exp(-1j*slope*k)
    smooth=np.convolve(np.pad(base,4,mode='edge'),np.ones(9)/9,'valid')
    h=np.interp(K,k,smooth)*np.exp(1j*slope*K)
    return h.conj()/(abs(h)**2+.002*np.mean(abs(h[abs(K)<600])**2))


def features(x,start,cfo):
    t=start+lte.SYM_START+lte.CP
    raw=x[t[:,None]+TICKS]
    lo=np.exp(-2j*np.pi*cfo/N*(t[:,None]+TICKS-t[3]))
    grid=np.fft.fft(raw*lo,axis=1)
    d=grid[:,K]
    r=np.fft.fft(raw.conj()*lo,axis=1)[:,K]
    inv=inv_channel(d[3])
    z=d*inv
    # Receiver-side IQ inversion precedes the carrier rotation. This differs
    # from conjugating a mirrored bin in a CFO-corrected grid.
    pilot_coeff=np.zeros(len(K),complex)
    pilot_stats=[]
    for band in np.unique(FIT_BAND):
        b=FIT_BAND==band
        train=b&~COMB&~HELD
        a=np.vdot(r[3,train],d[3,train])/(np.vdot(r[3,train],r[3,train]).real+1e-25)
        pilot_coeff[b]=a
        test=b&~COMB&HELD
        if test.any():
            pilot_stats.append([int(band),float(abs(a)),float(np.sum(abs(d[3,test])**2)),
                                float(np.sum(abs(d[3,test]-a*r[3,test])**2))])
    corrected=d-pilot_coeff*r
    # Adjacent conjugate pair test, without assuming that every off-comb pilot
    # tone is silent. The two parity directions can have different weights.
    direction=1-2*(LOGICAL%2)
    mate=np.searchsorted(K,K+direction).clip(0,len(K)-1)
    neighbor=z[:,mate].conj()
    zs=np.stack([z,z[:,::-1].conj(),r*inv,grid[:,K-1]*inv,grid[:,K+1]*inv,
                 np.roll(r,43,axis=1)*inv,corrected*inv_channel(corrected[3]),
                 neighbor*(direction==1),neighbor*(direction==-1)],axis=2)
    return zs,pilot_stats


def estimate(feat,ref,indices,rows):
    pred=np.zeros(feat.shape[:2],complex)
    noise=np.zeros(len(K))
    for band in np.unique(FIT_BAND):
        b=FIT_BAND==band
        use=b&~HELD&ACTIVE
        a=feat[:rows,use][:,:,indices].reshape(-1,len(indices));y=ref[:rows,use].ravel()
        scale=np.sqrt(np.mean(abs(a)**2,axis=0)).clip(1e-15)
        a=a/scale
        # Scale features before the fixed ridge; do not set a filter tap using data rows.
        beta=np.linalg.solve(a.conj().T@a + .015*len(a)*np.eye(len(indices)),a.conj().T@y)
        fitted=a@beta
        gain=np.vdot(y,fitted)/len(y)
        beta/=gain if abs(gain)>.005 else .005
        noise[b]=max(.002,float(np.mean(abs(a@beta-y)**2)))
        pred[:,b]=feat[:,b][:,:,indices]@(beta/scale)
    return pred,noise


def score(pred,target,sel):
    y=pred[:,sel];t=target[:,sel];e=y-t
    count=y.size
    errors=(np.sum((y.real<0)!=(t.real<0),axis=1)+np.sum((y.imag<0)!=(t.imag<0),axis=1))
    return dict(n=count,bit_errors=int(errors.sum()),evm=float(np.sqrt(np.mean(abs(e)**2))),
                row_errors=errors.tolist(),row_evm=np.sqrt(np.mean(abs(e)**2,axis=1)).tolist())


def channel_proxy(pred,target,noise,select,seed):
    # Diagnostic, not a channel capacity bound: replay measured QPSK residuals
    # on independent uniform 64-QAM targets under an additive-disturbance model.
    rng=np.random.default_rng(seed)
    e=(pred-target)[:,select]
    bits=rng.integers(0,2,(*e.shape,6),dtype=np.int8)
    sym=qam_symbol(bits,6).reshape(e.shape)
    soft=qam_llrs((sym+e).ravel(),6,1.).reshape(bits.shape)/noise[select,None]
    info=1-np.logaddexp(0,-(1-2*bits)*soft)/np.log(2)
    return [round(float(x),4) for x in info.mean(axis=(0,1))]


def oracle_scores(pred,noise,expected,held_tones):
    target=expected[:,LOGICAL]
    zones={'known_held_70':np.isin(K,held_tones),'inner':(K>=-700)&(K<0)}
    for a in range(700,1020,10):zones[str(a+1)+'-'+str(a+10)]=(K < -a)&(K>=-a-10)
    scores={name:score(pred,target,b) for name,b in zones.items()}
    proxy={}
    for a in range(0,1000,20):
        b=(K < -a)&(K>=-a-20)
        proxy[str(a+1)]=channel_proxy(pred,target,noise,b,22+a)
    return dict(zones=scores,synthetic_64qam_gmi_by_20=proxy)


def residual_check(pred,noise,target):
    # A known right-layout control: pass identical RF residuals through one
    # independently encoded random MCS-22 test word. Never decode the fixture.
    b=(K<0)&(K>=-730)
    fixture=encode(np.random.default_rng(22111).bytes(4347),SEED,6)
    ideal=qam_symbol(fixture,6).reshape(10,1200)[:,LOGICAL]
    e=pred-target[:,LOGICAL]
    simulated=ideal+e
    llr=qam_llrs(simulated[:,b].ravel(),6,1.).reshape(10,-1,6)/noise[b,None]
    truth=fixture[:,LOGICAL[b]]
    information=1-np.logaddexp(0,-(1-2*truth)*llr)/np.log(2)
    clean=parity(ideal,noise,'negative',730)
    assert all(row[0]==row[1] for branch in clean for row in branch)
    # Oracle-only variance accounting: what would *perfect* per-row/band
    # complex gain tracking remove? These target-derived fits never demap RF.
    sse=0.; n=0
    for band in np.unique(FIT_BAND[(K<0)&(K>=-700)]):
        sel=(K<0)&(K>=-700)&(FIT_BAND==band)
        t=target[:,LOGICAL[sel]];y=pred[:,sel]
        gain=np.mean(y*t.conj(),axis=1,keepdims=True)
        sse+=float(np.sum(abs(y-gain*t)**2));n+=t.size
    return dict(width=730,clean=clean,with_measured_residual=parity(simulated,noise,'negative',730),
                bit_ber=((llr<0)!=truth).mean(axis=(0,1)).tolist(),
                bit_gmi=information.mean(axis=(0,1)).tolist(),projected_bits=float(information.sum()),
                optimistic_evm_inner_per_band_and_row=float(np.sqrt(sse/n)))


def held_control_budget(cv,ref,noise,side,width):
    # Whole-symbol holdout: no coefficient/noise fit on symbol 1. Estimate
    # the ten-row 64-QAM bit budget per band under the additive residual proxy.
    # Primary signs only; the known word is decoded without held frequencies.
    sign=-1 if side=='negative' else 1
    magnitude=sign*K
    bands=[]
    for lo in range(0,width,40):
        hi=min(lo+40,width)
        b=HELD&ACTIVE&(magnitude>lo)&(magnitude<=hi)
        if not b.any():continue
        # Repeat held disturbances with independent 64-QAM labels to average
        # modulation Monte Carlo noise, not to count extra RF observations.
        info=channel_proxy(np.tile(cv[1:2],(64,1)),np.tile(ref[1:2],(64,1)),noise,b,1822+lo)
        bands.append(dict(lo=lo+1,hi=hi,held_complex=int(b.sum()),gmi=info))
    return dict(bands=bands,projected_bits=sum((b['hi']-b['lo']+1)*10*sum(b['gmi']) for b in bands))


def analyze(path,models,mode,width):
    x=iq.load(path,'s2').astype(complex);x-=x.mean()
    found={s[0]:s for s in slots(x)}
    output=[]
    for start,s in found.items():
        if start<0 or start+2*lte.SLOT>len(x):continue
        fit=grant(s[2]);key=(path.name,start)
        if not fit:continue
        word,mcs=fit
        if mode=='oracle' and key not in ORACLES:continue
        if mode=='high' and 22 not in mcs:continue
        next_start=min(found,key=lambda t:abs(t-start-lte.SLOT))
        if abs(next_start-start-lte.SLOT)>1 or next_start+lte.SLOT>len(x):continue
        f0,ps0=features(x,start,s[-1]);f1,ps1=features(x,next_start,found[next_start][-1])
        # Two control, ten chronological data rows; every row's pilot comes from its own slot.
        feat=np.concatenate([f0[[0,1,2,4,5,6]],f1[[0,1,2,4,5,6]]])
        ref=targets(word)
        trial=dict(start=start,next_start=next_start,mcs=mcs,peak=s[1],cfo=[s[-1],found[next_start][-1]],
                   pilot_nulls=[ps0,ps1],models={})
        output.append(trial)
        if mode=='oracle':
            sha=ORACLES[key];payload=(OLD/(sha+'.bin')).read_bytes()
            assert hashlib.sha256(payload).hexdigest()==sha
            expected=oracle(payload,SEED)
            held_tones=np.array(next(f['held_tones'] for f in map(json.loads,(OLD/'forecast.jsonl').read_text().splitlines())
                                     if Path(f['path']).name==path.name))
        for model in models:
            indices=MODELS[model]
            cv,cvnoise=estimate(feat,ref,indices,1)
            pred,noise=estimate(feat,ref,indices,2)
            result={}
            for label,sel in [('negative700',(K>=-700)&(K<0)),('positive700',(K>0)&(K<=700)),
                              ('negative_edge',(K>=-750)&(K<-700))]:
                result[label]=score(cv[1:2],ref[1:2],sel&HELD&ACTIVE)
            if mode=='oracle':
                result['data']=oracle_scores(pred[2:],noise,expected,held_tones)
                if model=='rx_mirror':result['residual_check']=residual_check(pred[2:],noise,expected)
            else:
                result['mcs22']={}
                for side,order in zip(('negative','positive'),mcs):
                    if order==22:
                        result['mcs22'][side]=parity(pred[2:],noise,side,width)
                        result.setdefault('held_control_proxy',{})[side]=held_control_budget(cv,ref,cvnoise,side,
                                                                    width if side=='negative' else 700)
            trial['models'][model]=result
    return dict(file=str(path),sha256=hashlib.sha256(path.read_bytes()).hexdigest(),trials=output)


def parity(pred,noise,side,width):
    sel=(K>=-width)&(K<0) if side=='negative' else (K>0)&(K<=700)
    obs=np.zeros((10,1200,6))
    obs[:,LOGICAL[sel]]=qam_llrs(pred[:,sel].ravel(),6,1.).reshape(10,-1,6)/noise[sel,None]
    mask=gold_signs(SEED,obs.size);met=obs.ravel()*mask
    ctrl=obs.ravel()*np.roll(mask,1)
    # Use all eligible constituent relationships, including the new extension.
    # The natural layout enumerates positions before applying our own erasure mask.
    counts=np.zeros((2,2,3),int)
    for _,branch,ix in checks(34776,6,10,'natural',True):
        val=met[ix]; strength=abs(val).min(axis=1);keep=strength>0
        if not keep.any():continue
        hit=np.sum(val<0,axis=1)%2==0;null=np.sum(ctrl[ix]<0,axis=1)%2==0
        for j,selq in enumerate([keep,keep&(strength>=np.quantile(strength[keep],.75))]):
            counts[branch,j]+=[selq.sum(),hit[selq].sum(),null[selq].sum()]
    return counts.tolist()


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('oracle','high'));p.add_argument('files',nargs='+',type=Path)
    p.add_argument('--models',default=','.join(MODELS));p.add_argument('--width',type=int,default=700)
    args=p.parse_args()
    for path in args.files:
        print(json.dumps(analyze(path,args.models.split(','),args.mode,args.width),allow_nan=False),flush=True)
