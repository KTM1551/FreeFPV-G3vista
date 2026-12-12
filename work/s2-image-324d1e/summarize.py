"""Reduce the saved runs without combining files' receiver measurements."""
import hashlib
import json
from pathlib import Path
import sys

import numpy as np

from experiment import OLD,ORACLES,SEED
from forward import encode
from forecast import coded_rows

out=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent


def read(name):
    return [json.loads(line) for line in (out/name).read_text().splitlines()]


def fraction(correct,total):
    return dict(correct=int(correct),total=int(total),agreement=float(correct/total))


def summarize_oracle(file):
    trial,=file['trials']
    path=Path(file['file']);start=trial['start'];sha=ORACLES[path.name,start]
    payload=(OLD/(sha+'.bin')).read_bytes()
    ref=coded_rows(payload);bits=encode(payload,SEED,2);ok=ref>=0
    assert hashlib.sha256(payload).hexdigest()==sha and np.array_equal(ref[ok],bits[ok])
    result=dict(path=str(path),start=start,sha256=file['sha256'],oracle_payload_sha256=sha,
                independent_encoder_bits_crosschecked=int(ok.sum()),models={})
    for model,test in trial['models'].items():
        d=test['data']['zones']['known_held_70']
        result['models'][model]=dict(held_bits=2*d['n'],errors=d['bit_errors'],evm=d['evm'],
            held_control_negative_evm=test['negative700']['evm'],held_control_positive_evm=test['positive700']['evm'])
    test=trial['models']['rx_mirror'];z=test['data']['zones'];result['rx_edge']={}
    for lo,hi in [(701,720),(721,730),(731,740),(741,1020)]:
        g=[z[f'{a}-{a+9}'] for a in range(lo,hi+1,10)]
        n=2*sum(a['n'] for a in g);errors=sum(a['bit_errors'] for a in g)
        result['rx_edge'][f'-{hi}..-{lo}']=fraction(n-errors,n)
    result['noise_replay']=test['residual_check']
    result['rx_all_inner_evm']=z['inner']['evm']
    return result


def summarize_high(files):
    result={}
    for side in ('negative','positive'):
        tests=[r['models']['rx_mirror'] for f in files for r in f['trials'] if side in r['models']['rx_mirror']['mcs22']]
        n=np.sum([t['mcs22'][side] for t in tests],axis=0)
        q=[t['held_control_proxy'][side]['projected_bits'] for t in tests]
        result[side]=dict(grants=len(tests),all_branch_counts=n[:,0].tolist(),strong_quartile_counts=n[:,1].tolist(),
                          held_control_projected_bits_min_median_max=np.quantile(q,[0,.5,1]).tolist())
    return result


lo,hi=read('parity700.jsonl'),read('parity730.jsonl')
assert len(lo)==len(hi)==12 and [f['sha256'] for f in lo]==[f['sha256'] for f in hi]
oracles=[summarize_oracle(read(name)[0]) for name in ('discovery.jsonl','validation.jsonl')]
print(json.dumps(dict(
    reproduce='sh work/s2-image-324d1e/reproduce.sh',
    training='Per grant, the mask and 74 branch checks independently recover each copy from training negative tones; '
             'both words must match and have a nonzero message. No CRC filtering. Mirrored frequency pairs share one '
             'holdout assignment: 8 per 40 absolute bins (seed 220610). Fit complex ridge regressions in separate '
             '40-tone bands. Control cross-validation: train symbol 0 only, test held bins of symbol 1. Data prediction: '
             'train both control copies on the nonheld bins, calibrate each slot with its own pilot; no data-directed taps.',
    image='rx_mirror = FFT(raw * LO) + weighted FFT(conj(raw) * LO), with complex coefficients and pilot normalization. '
          'tx_mirror uses the conjugate at -k after CFO correction and pilot normalization. pilot_null_rx fits leak '
          'on complementary pilot bins and tests alternate held bins; no assumption of a physically silent second stream.',
    split='s_01 discovery, s_06 fixed transfer. All ten data symbols withheld from receiver fitting. Previously withheld '
          '70 negative tones are identical to the earlier MCS6 decoder holdout. The bracket 701..730 is an extension selected '
          'on discovery. The adjacent-pair model was a secondary negative control, not the selected receiver.',
    labels='Independent forward CRC attachment, recursive encoding with termination, QPP, rate-matcher and Gold generator. '
           'Per payload, all 23,970 nontail air bits agree with the previous separately implemented re-encoder.',
    proxy='The 64-QAM fixture adds each measured MCS6 complex residual to a known 34,776-bit TB encoding through the '
          'same ten rows and negative 730 bins. bit_gmi is the empirical mean of 1-log2(1+exp(-signed_LLR)); the sum over '
          'received bits estimates information with this demapper. Not a capacity upper bound; assumes additive residuals '
          'transfer between modulations. Per-grant control proxies use whole-symbol holdout residuals and uniform labels.',
    equations='Per branch counts: [tested, satisfied, satisfied after one-chip Gold shift]. Equations share bits. '
              'Top quartile uses the smallest absolute LLR in each check within code block, branch and tap set.',
    inputs={f['file']:f['sha256'] for f in hi},oracles=oracles,rf_700=summarize_high(lo),rf_730=summarize_high(hi),
    rf_mcs22_transport_crc_trials=0,conclusion='RX image correction and ~30 extra negative QPSK tones transfer. '
        'High-order magnitude information is weak; neither side shows aggregate MCS22 constituent parity above its controls. '
        'No supported MCS22 payload candidate.'),indent=2,allow_nan=False))
