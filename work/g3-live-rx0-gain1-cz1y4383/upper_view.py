"""Check the physical extent of one assignment, then restore the G3 center and gain."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import tempfile

from tools.capture_g3_rx0_grant import capture, live_mcs22
from tools.run_g3_iq_matrix import ALLOWED_NF, CTL, adb, require_identity, telemetry, tune_succeeded


def run(g3, v1, antenna):
    require_identity(g3, v1)
    a, _ = telemetry(v1)
    for _ in range(5):
        b, line = telemetry(v1, after_ssfn=a['ssfn'])
        if not live_mcs22(a) or not live_mcs22(b):
            print('No capture: downlink not live:', line)
            return
        if b['dschErr'] <= a['dschErr']:
            break
        a = b
    else:
        print('No capture: errors still rising:', line)
        return
    root = Path(tempfile.mkdtemp(prefix='g3-upper8-', dir='work'))
    print(root, flush=True)
    seen = {hashlib.sha256(p.read_bytes()).hexdigest() for top in ('work','captures')
            for p in Path(top).rglob('*.iq') if p.stat().st_size == 1228800}
    record = dict(transmitter_nf=2584, receiver_nf=2592, antenna=antenna, bw=5, preset=1, distance='Vista to V1 <1m per operator')
    log = root/'settings.json'

    def save(name, out):
        record[name] = out
        log.write_text(json.dumps(record, indent=2)+'\n')
        print(name, out, flush=True)

    def tune(nf, name):
        if nf not in ALLOWED_NF:
            raise ValueError('unreviewed receive frequency')
        response = adb(g3, f'{CTL} tune 0x{nf:04x}')
        save(name, response)
        if not tune_succeeded(response, nf):
            raise RuntimeError('receiver frequency readback mismatch')

    def gain(op, expected):
        out = adb(g3, f'{CTL} gain {op}')
        save(op, out)
        m = re.fullmatch(r'SET_RX_GAIN status=0x00000000 r21=0x0000007c r25=0x([0-9a-f]+) tpls=\d+ rb21=0x([0-9a-f]+)', out)
        if not m or int(m[1],16) != expected or int(m[2],16) != 257*expected:
            raise RuntimeError('gain readback mismatch')

    try:
        tune(2592, 'upper_tune')
        try:
            gain('1', 2)
            for i in range(1,5):
                r = capture(g3, v1, root, i, seen, b['ssfn'], antenna, 5, receiver_nf=2592)
                b = r['post']
                print(i, r['host_bytes'], r.get('rail_components'), r['rejection_reasons'], flush=True)
                if r['rejection_reasons']:
                    break
        finally:
            gain('restore', 0x16)
    finally:
        tune(2584, 'restored_center')


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--g3',required=True,type=int);p.add_argument('--v1',required=True,type=int)
    p.add_argument('--antenna',choices=('rx0','rx1','ant2'),default='rx0')
    args=p.parse_args();run(args.g3,args.v1,args.antenna)
