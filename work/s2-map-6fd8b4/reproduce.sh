#!/bin/sh
# Run from the repository root. Each invocation uses new output paths.
set -eu
export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=.:lab
scripts=work/s2-map-6fd8b4
out=$(mktemp -d work/s2-map-replay.XXXXXX)
py=.venv/bin/python
"$py" "$scripts/control.py" captures/vista_mcs22/s_*.iq > "$out/control.jsonl"
"$py" "$scripts/control.py" captures/rosetta1/s_*.iq > "$out/control-rosetta.jsonl"
"$py" "$scripts/data.py" --extended --decode-side --iterative-large captures/vista_mcs22/s_*.iq > "$out/transport.jsonl"
"$py" "$scripts/forecast.py" captures/vista_mcs22/s_*.iq > "$out/forecast.jsonl"
"$py" "$scripts/summary.py" "$out" > "$out/result.json"
echo "$out/result.json"
