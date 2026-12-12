"""Summarize the saved per-file measurements; never join transport observations."""
import hashlib
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

import numpy as np

from control import PILOT_LAG, N, NAMES, iq


HERE=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else Path(__file__).resolve().parent


def records(name):
    return list(map(json.loads,(HERE/name).read_text().splitlines()))


def frac(correct,total):
    return {'correct':int(correct),'total':int(total),'fraction':float(correct/total) if total else None}


def control_summary(files):
    early=[g for f in files for s in f['slots'] for i,g in s['control'].items() if i in ('0','1')]
    valid=[g for g in early if g['existing']['branch_errors']==0]
    selected=[s for f in files for s in f['slots'] if 'independent_symbol1' in s]
    by_model={}
    for name in NAMES:
        by_model[name]=dict(zero_branch_errors=sum(g[name]['branch_errors']==0 for g in early),
            mean_held_positive_on_existing_zero_branch_rows=(float(np.mean([g[name]['positive'] for g in valid]))
                                                           if valid else None))
    out=dict(files=len(files),pilot_slots=sum(len(f['slots']) for f in files),early_rows=len(early),models=by_model,
             existing_frozen_positive_gate_and_conv=sum(g['existing']['positive']>=.94 for g in valid),
             existing_crc_zero_among_zero_branch=sum(g['existing']['crc']==0 for g in valid),
             distinct_files_with_zero_branch=sum(any(g['existing']['branch_errors']==0 for s in f['slots']
                for i,g in s['control'].items() if i in ('0','1')) for f in files),
             held_symbol1_slots=len(selected),rails_fraction_range=[min(f['rail']['rail_component_fraction'] for f in files),
                                                                    max(f['rail']['rail_component_fraction'] for f in files)])
    if selected:
        for i in ('1','2'):
            scores=[s['independent_symbol1'][i] for s in selected if i in s['independent_symbol1']]
            out['symbol1_prediction_on_'+i]=[frac(n,len(scores)*160) for n in np.sum(scores,axis=0)]
        out['pilot_held_comb_median_by_100_bin']=np.median([np.array(s['pilot_bands'])[:,1] for s in selected],axis=0).tolist()
        orders=[a for s in selected for i in ('0','1') for a in s['order'][i]]
        out['early_local_order_count']=dict(Counter(a[0] for a in orders))
        out['early_local_held_evm_le_point1']=sum(a[1]<=.1 for a in orders)
    no_rails=[]
    for f in files:
        x=iq.load(f['path'],'s2')*32768
        for s in f['slots']:
            if 'independent_symbol1' not in s or s['rail_components']['1']:
                continue
            start=s['start']+PILOT_LAG
            pilot=x[start:start+N]
            if (abs(pilot.real)==2047).any() or (abs(pilot.imag)==2047).any():
                continue
            bands=s['independent_symbol1']['1']
            no_rails.append(dict(path=f['path'],start=s['start'],negative=frac(sum(bands[:6]),960),
                                 positive=frac(sum(bands[6:]),960),positive_501_to_600=frac(bands[-1],160)))
    out['no_rail_pilot_and_target']=no_rails
    return out


def data_summary(files):
    trials=defaultdict(list)
    complete=[]
    large=[]
    for f in files:
        for r in f['records']:
            for t in r['trials']:
                trials[t['map'],t['selector'],t['mcs']].append(t)
                if t['map']!='natural' and t['tbs']>=24000:
                    large.append(t)
                dec=t.get('iterative',{})
                for passing,src in [(dec.get('nonzero_complete'),dec),(t.get('nonzero_complete'),t)]:
                    if not passing:
                        continue
                    p=bytes.fromhex(src['payload_hex']);sha=hashlib.sha256(p).hexdigest()
                    assert any(p) and sha==src['payload_sha256'] and len(p)*8==t['tbs']
                    if 'cb_crc' in src:
                        assert all(src['cb_crc']) and src['tb_crc'] and src['supported']
                    filename=sha+'.bin'
                    target=HERE/filename
                    if not target.exists():
                        with target.open('xb') as out:out.write(p)
                    assert target.read_bytes()==p
                    complete.append(dict(path=f['path'],start=r['start'],side=t['map'],mcs=t['mcs'],tbs_bits=t['tbs'],
                        payload_bytes=len(p),payload_file=filename,sha256=sha,cb_passes=src.get('cb_crc'),tb_crc=True))
    tables=[]
    for (name,sel,m),group in sorted(trials.items()):
        table=dict(map=name,selector=sel,mcs=m,n=len(group))
        for key in ('counts','short_checks'):
            if key not in group[0]:continue
            arr=np.sum([t[key] for t in group],axis=0)
            table[key]=arr.tolist()
        tables.append(table)
    return dict(files=len(files),pairs=sum(len(f['records']) for f in files),equations=tables,complete=complete,
                large_trials=len(large),large_mcs=dict(Counter(t['mcs'] for t in large)),
                large_iterative_cb_pass=sum(sum(t['iterative']['cb_crc']) for t in large),
                large_erasure_cb_pass=sum(len(t['cb_pass_indexes']) for t in large),
                large_cb_total=sum(t['cb_count'] for t in large),
                large_complete=sum(t['iterative']['nonzero_complete'] or t['nonzero_complete'] for t in large))


def forecast_summary(files):
    out=[]
    for f in files:
        for r in f['records']:
            record={k:v for k,v in r.items() if k not in ('forecast','payload_hex')}
            if r['decoded']:
                for m,v in r['forecast'].items():
                    if m=='positive':continue
                    # Compare common physical range. Exclude encoder tail visits.
                    use=[v[str(i)] for i in range(-6,0)]
                    record[m+'_minus600_to_minus1']=frac(sum(sum(a['correct']) for a in use),sum(sum(a['total']) for a in use))
                s=r['forecast']['negative']['held_negative']
                record['negative_all_held']=frac(sum(s['correct']),sum(s['total']))
            out.append(record)
    return out


if __name__=='__main__':
    ctrl=records('control.jsonl');data=records('transport.jsonl');other=records('control-rosetta.jsonl')
    assert len(ctrl)==len(data)==12 and len(other)==10
    assert [f['sha256'] for f in ctrl]==[f['sha256'] for f in data]
    assert len(set(f['sha256'] for f in ctrl+other))==22
    meta=dict(reproduce='sh work/s2-map-6fd8b4/reproduce.sh (from repository root; writes a new work directory)',
        layout='s2 lane 0; no IQ concatenation; sample numbers relative to original file',
        discovery='captures/vista_mcs22/s_01.iq',validation='captures/vista_mcs22/s_02.iq through s_12.iq',
        transfer='captures/rosetta1; same documented layout; control/timing only',
        control='Matched pilot height .35, three integer offsets; slot CFO, pilot-qualified inverse_wide_channel; '
                'negative primary signs vote, branch 0 predicts 74 other branch bits; symbol 1 rolled by chips-per-row mod 111. '
                'Natural-primary keeps 8 of 10 tones; natural-all keeps every tone. All comparisons keep I,Q and original Gold seed.',
        passband='sym1 signs predicted from sym0 alone, conditioned on sym0 nonzero message and zero branch errors; '
                 '12 consecutive 100-tone bands -600..-1, +1..600. Pilot correlations: 14 windows [-700,-600) through [600,700); '
                 'odd comb sites predicted by interpolating even sites. Flat-rail test uses exact raw lane codes.',
        data='Both early words identical, nonzero message, zero branch errors, no CRC or positive sign threshold used for map tests. '
             '4 grant-slot late rows then 6 adjacent-slot nonpilot rows on same file. Small unsegmented packets use 4. '
             'Per-slot pilot and per-100-bin gain/noise from known control. Full-buffer RV0. '
             'Natural maps use each in-table grant MCS and both TBS selectors; side maps use their own MCS and selector 2.',
        equations='counts[branch][all or strongest quartile][total, correct, reversed time order correct, shifted Gold correct]; '
                  '3 stride checks or extended short_checks (all constant-one GF(2) multipliers through degree 8, total weight <=10); '
                  'checks share bits. No iid significance claims. Quartiles stratified by block, branch and tap set.',
        forecast='Remove 10 of each 100 negative-side data tones (-700..-1) across all ten rows before decode. '
                 'Require original full integrity checks, forward-encode payload excluding tails, and predict the withheld RF signs.',
        field_limits='Offline archive transfer; historical files previously studied. No media inference solely from length. '
                     'No phase/polarity/CRC parameter search. Receivable frequency extent is channel- and capture-dependent.')
    result=dict(method=meta,control={k:control_summary(v) for k,v in [('discovery',ctrl[:1]),('validation',ctrl[1:]),('rosetta',other)]},
        data={k:data_summary(v) for k,v in [('discovery',data[:1]),('validation',data[1:])]},forecast=forecast_summary(records('forecast.jsonl')))
    print(json.dumps(result,indent=2,allow_nan=False))
