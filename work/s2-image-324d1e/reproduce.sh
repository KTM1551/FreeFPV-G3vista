#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=.:lab:work/s2-map-6fd8b4
d=work/s2-image-324d1e
out=$(mktemp -d work/s2-image-replay.XXXXXX)
py=.venv/bin/python
"$py" "$d/experiment.py" oracle captures/vista_mcs22/s_01.iq > "$out/discovery.jsonl"
"$py" "$d/experiment.py" oracle captures/vista_mcs22/s_06.iq > "$out/validation.jsonl"
"$py" "$d/experiment.py" high captures/vista_mcs22/s_*.iq --models rx_mirror --width 700 > "$out/parity700.jsonl"
"$py" "$d/experiment.py" high captures/vista_mcs22/s_*.iq --models scalar,rx_mirror --width 730 > "$out/parity730.jsonl"
"$py" "$d/summarize.py" "$out" > "$out/result.json"
echo "$out/result.json"
