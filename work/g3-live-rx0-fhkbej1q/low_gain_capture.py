"""Finite RX0 experiment: verified preset 1, verify stock gain on exit."""
import hashlib
import json
from pathlib import Path
import re
import tempfile

from tools.capture_g3_rx0_grant import capture, live_mcs22
from tools.run_g3_iq_matrix import adb, CTL, require_identity, telemetry


def run(g3, v1, count):
    require_identity(g3, v1)
    a, _ = telemetry(v1)
    b, line = telemetry(v1, after_ssfn=a['ssfn'])
    if not all(live_mcs22(s) for s in (a, b)) or b['dschErr'] > a['dschErr']:
        print('No capture: link not stable:', line)
        return
    root = Path(tempfile.mkdtemp(prefix='g3-live-rx0-gain1-', dir='work'))
    print(root, flush=True)
    seen = {hashlib.sha256(p.read_bytes()).hexdigest() for top in ('work', 'captures')
            for p in Path(top).rglob('*.iq') if p.stat().st_size == 5*30720*8}
    receipt = dict(pre=b)

    def gain(preset, expected):
        out = adb(g3, f'{CTL} gain {preset}')
        receipt[preset] = out
        (root/'gain.json').write_text(json.dumps(receipt, indent=2)+'\n')
        print(out, flush=True)
        match = re.fullmatch(r'SET_RX_GAIN status=0x00000000 r21=0x0000007c r25=0x([0-9a-f]+) tpls=(\d+) rb21=0x([0-9a-f]+)', out)
        if not match or int(match[1], 16) != expected or int(match[3], 16) != 257*expected:
            raise RuntimeError(f'{preset} gain readback mismatch')

    gain('stock', 0x16)
    try:
        gain('1', 0x02)
        for i in range(1, count+1):
            r = capture(g3, v1, root, i, seen, b['ssfn'], 'rx0', 5)
            b = r['post']
            grants = r.get('check', {}).get('grants', [])
            print(i, 'rails', r.get('rail_components'), 'errors', r['pre']['dschErr'], b['dschErr'],
                  'rejected', r['rejection_reasons'], 'masks', [g['crc24b_mask'] for g in grants], flush=True)
            if r['rejection_reasons'] or any(g['accepted'] for g in grants):
                break
    finally:
        gain('restore', 0x16)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--g3', type=int, required=True)
    parser.add_argument('--v1', type=int, required=True)
    parser.add_argument('--count', type=int, choices=range(1, 9), default=4)
    args = parser.parse_args()
    run(args.g3, args.v1, args.count)
