"""Withhold negative-side data tones before decoding. Predict the withheld RF signs."""
import hashlib
import json
import sys
from pathlib import Path

import numpy as np

from control import SEED, WIDE_BINS, ctrl, iq, lte, slots
from data import DATA_SYMBOLS, LATE, calibrated_bands, physical_llrs, test_map
from lab.scripts.verify_transport_video import attach
from v1lab.grant_transport import gold_signs
from v1lab.lte_fec import qpp_indices
from v1lab.lte_transport import decode_transport, rate_match_cycle, segmentation
from v1lab.turbo_erasure import parity_equations


def coded_rows(payload):
    tb=attach(payload,0x1864cfb)
    ks,filler=segmentation(len(payload)*8)
    assert ks==[3200,3200] and filler==0
    rows=[]
    for cb,k in enumerate(ks):
        width=k//8-3
        data=attach(tb[cb*width:(cb+1)*width],0x1800063)
        systematic=np.unpackbits(np.frombuffer(data,dtype='u1'))
        # Scalar forward encoder; shared rate match and QPP layout with the decoder.
        # Leave all tail positions unknown instead of treating them as zeros.
        st=np.full((3,k+4),-1,np.int8)
        st[:,:k]=[systematic,parity_equations(systematic),parity_equations(systematic[qpp_indices(k)])]
        cycle=rate_match_cycle(k,0,0,96*((k+35)//32))
        rows.append(st.ravel()[np.resize(cycle,12000)])
    coded=np.concatenate(rows)
    mask=gold_signs(SEED,len(coded))<0
    return np.where(coded<0,-1,coded^mask).reshape(10,1200,2)


def analyze(path):
    rng=np.random.default_rng(111)
    held=np.sort(np.concatenate([rng.choice(100,10,replace=False)+b for b in range(-700,0,100)]))
    x=iq.load(path,'s2').astype(complex)
    found={s[0]:s[2] for s in slots(x-x.mean())}
    result=[]
    for start,rows in found.items():
        if not {0,1}<=rows.keys():
            continue
        a,b=[ctrl(rows[i],i,'existing') for i in (0,1)]
        if a['branch_errors'] or b['branch_errors'] or a['word']!=b['word'] or int(a['info'][:5][::-1],2)!=6:
            continue
        record=dict(path=str(path),start=start,decoded=False)
        result.append(record)
        second=min(found,key=lambda t:abs(t-(start+lte.SLOT)))
        if abs(second-start-lte.SLOT)>1 or not set(DATA_SYMBOLS)<=found[second].keys():
            continue
        word=np.array(list(a['word']),np.uint8)
        bands=calibrated_bands(rows,word)
        data=[rows[i] for i in LATE]+[found[second][i] for i in DATA_SYMBOLS]
        physical=physical_llrs(data,bands,2)
        metrics,_=test_map(physical,'negative',2,6328)
        metrics.reshape(10,1200,2)[:,1200+held,:]=0
        decoded=decode_transport(metrics,6328,2,0,n_ir=None,iterations=8)
        record.update(cb_crc=decoded.block_crc,tb_crc=decoded.transport_crc,cb_ones=decoded.block_ones)
        if not decoded.payload or not any(decoded.payload) or not all(decoded.block_crc):
            continue
        record.update(decoded=True,sha256=hashlib.sha256(decoded.payload).hexdigest(),payload_hex=decoded.payload.hex())
        tx=coded_rows(decoded.payload)
        maps={'negative':(np.arange(-760,0),1200+np.arange(-760,0)),
              'natural':(np.r_[np.arange(-600,0),np.arange(1,601)],np.arange(1200)),
              'positive':(np.arange(1,761),np.arange(760))}
        scores={}
        for name,(bins,logical) in maps.items():
            expected=tx[:,logical,:]
            measured=physical[:,np.searchsorted(WIDE_BINS,bins)]<0
            actual=expected==measured
            known=expected>=0
            def score(mask):
                n=known[:,mask].sum(axis=(1,2))
                k=(actual[:,mask]&known[:,mask]).sum(axis=(1,2))
                return dict(correct=k.tolist(),total=n.tolist())
            scores[name]={}
            if name!='positive':
                scores[name]['held_negative']=score(np.isin(bins,held))
            for band in np.unique(bins//100):
                selected=bins//100==band
                # All positive tones and tones below -700 were withheld entirely.
                selected&=(np.isin(bins,held)|(bins<-700)|(bins>0))
                if selected.any():
                    scores[name][int(band)]=score(selected)
        record['forecast']=scores
    return dict(path=str(path),held_tones=held.tolist(),records=result)


if __name__=='__main__':
    for p in sys.argv[1:]:
        print(json.dumps(analyze(Path(p))),flush=True)
