#!/bin/bash
# extract_keys.sh v3 — session-bound media-crypto capture + exact-span verifier
#                      for owned DJI devices.
#
# WHY v3 EXISTS
# v2 grabbed a bare 32-byte "session key" from Android logcat. That is the wrong
# layer, the wrong device, and the wrong artifact:
#   * The media/session crypto is a CP RTOS event (recv_session_key_ind /
#     dji_sdr_session_br_key_decrypt). On the G3 (e3t_zv902) the CP image lacks
#     those labels and "the session key is not handled by AP", so Android logcat
#     on the G3 cannot have it. DJI's CP diagnostic sink
#     (/blackbox .../dji_CPARM0_*.log, where br_key_dec already prints in plain)
#     is the readable channel, and it lives on the V1 (pigeon).
#   * AES-256-CTR needs the 16-byte INITIAL COUNTER BLOCK (IV base), not only the
#     32-byte key. Records vary only counter bytes 9..11 (24-bit record counter,
#     LSB first); the other 13 bytes are the session IV base. A key with no IV
#     base decrypts nothing. v2 never captured it.
#   * A 32-byte value's length+timing do NOT prove it is the media key, and
#     neither the frame byte-sum/length nor the Annex-B start code prove a
#     decryption (CTR preserves length; the sum is swap-invariant; the receiver
#     WRITES the start code). The ONLY decisive check is an exact digest match on
#     the transformed span (see --verify-span).
#
# WHAT A DECISIVE RESULT REQUIRES, all from ONE owned link session:
#   (S) a session tag  — the live V1 DUSS57 link identity + UTC, so the key/IV
#       pair with the IQ capture taken in the same link.
#   (K) the 32-byte AES-256 media key.
#   (V) the 16-byte IV base (initial counter block).
#   (R) an INDEPENDENT REFERENCE: a SHA-256 of the CLEAR transformed span for one
#       identified record, produced by a supported receiver/test interface on the
#       device. This is the gating artifact and the hardest to obtain; without it
#       nothing below is verifiable. A frame tail (e.g. record 44774) is fine.
#   (F) proof: an offline transform of that record's ciphertext span reproduces
#       (R) exactly  ->  --verify-span.
#
# SAFETY (unchanged from v2, and extended):
#   * Read-only on device: cat / grep / logcat / telemetry only. No writes, no
#     radio / tuning / TX / memory-write / pairing commands.
#   * No value printing: keys/IV land in $OUTDIR (gitignored) as fingerprint-named
#     files; stdout and the ledger show sha256-prefix + byte length only.
#   * Honest status: OBSERVED / BLOCKED / DEFERRED / CANDIDATE. Nothing is
#     CONFIRMED until --verify-span yields an exact digest match.
#   * --verify-span takes key/IV from FILES (never argv), so no material reaches
#     the shell history or the process table. The reference digest is a public
#     hash and is safe on argv.
#
# Usage:
#   ./extract_keys.sh [output-dir]                 # capture S/K/V/R-reachability
#   ./extract_keys.sh --verify-span KEYFILE IVFILE RECORD.bin SEQ REF_SHA256 \
#                     [SPAN_OFF SPAN_LEN]           # the decisive offline test
#
# Ledger: $OUTDIR/ledger.tsv (fingerprints only, safe to inspect)

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FW_RTOS="$REPO_ROOT/work/fw/cp_RTOS.bin"

# ===================================================================
# --verify-span : the only decisive test. Offline, no device.
# Reproduce the clear transformed span for ONE record from (key, IV, ciphertext)
# and compare its SHA-256 to a device-produced reference digest. Tries both
# plausible counter-advance conventions so the hardware engine's behaviour is
# decided EMPIRICALLY by the match, not assumed.
# ===================================================================
if [[ "${1:-}" == "--verify-span" ]]; then
    shift
    KEYFILE="${1:?need KEYFILE (hex, isolated)}"
    IVFILE="${2:?need IVFILE (16-byte IV base, hex)}"
    RECORD="${3:?need RECORD.bin (raw record bytes)}"
    SEQ="${4:?need SEQ (decimal 24-bit record counter)}"
    REF="${5:?need REF_SHA256 (device-produced clear-span digest)}"
    SPAN_OFF="${6:-4}"      # 44774: AES span starts at offset 4
    SPAN_LEN="${7:-0}"      # 0 => largest whole-16B span after SPAN_OFF
    python3 - "$KEYFILE" "$IVFILE" "$RECORD" "$SEQ" "$REF" "$SPAN_OFF" "$SPAN_LEN" <<'PYEOF'
import sys, hashlib
from pathlib import Path
try:
    from Crypto.Cipher import AES
    from Crypto.Util import Counter
except ImportError:
    sys.exit("pycryptodome required: pip install pycryptodome")

keyfile, ivfile, recfile, seq, ref, off, length = sys.argv[1:8]
key = bytes.fromhex(Path(keyfile).read_text().strip())
ivb = bytes.fromhex(Path(ivfile).read_text().strip())
rec = Path(recfile).read_bytes()
seq = int(seq); off = int(off); length = int(length)
if len(key) not in (16, 32): sys.exit(f"key is {len(key)}B, expected 16 or 32")
if len(ivb) != 16:           sys.exit(f"IV base is {len(ivb)}B, expected 16")

# Record counter -> initial counter block: overwrite bytes 9..11, LSB first
# (firmware-RE layout; confirmed/refuted BY the match below, not assumed).
iv = bytearray(ivb)
iv[9]  =  seq        & 0xff
iv[10] = (seq >> 8)  & 0xff
iv[11] = (seq >> 16) & 0xff
iv = bytes(iv)

if length <= 0:
    length = ((len(rec) - off) // 16) * 16     # 44774: (2530-4)//16*16 = 2512
span = rec[off:off+length]
if len(span) < 16 or len(span) % 16:
    sys.exit(f"span {len(span)}B at off {off} is not a positive multiple of 16")

def dec(mode):
    if mode == "full128":           # NIST: increment whole 128-bit block, big-endian
        ctr = Counter.new(128, initial_value=int.from_bytes(iv, "big"))
    elif mode == "first8":          # dji_aes.c: increment first 8 bytes big-endian, last 8 fixed
        ctr = Counter.new(64, prefix=b"", suffix=iv[8:16],
                          initial_value=int.from_bytes(iv[0:8], "big"))
    else:
        raise ValueError(mode)
    return AES.new(key, AES.MODE_CTR, counter=ctr).decrypt(span)

ref = ref.strip().lower()
matched = None
for mode in ("full128", "first8"):
    dg = hashlib.sha256(dec(mode)).hexdigest()
    ok = (dg == ref)
    # print only the computed digest + verdict, never plaintext or key/IV.
    print(f"  counter-advance={mode:8s} span={len(span)}B sha256={dg[:16]}…  match={'YES' if ok else 'no'}")
    if ok: matched = mode

if matched:
    print(f"\n  VERIFIED: offline transform reproduces the reference span "
          f"(counter-advance={matched}). Key, IV base, span boundaries, and "
          f"counter model are all correct for this record.")
    sys.exit(0)
else:
    print("\n  NO MATCH. One of {key, IV base, record-counter layout, span "
          "offset/length, counter advance} is wrong, OR the reference digest is "
          "not this record's clear transformed span. Not verified.")
    sys.exit(1)
PYEOF
    exit $?
fi

# ===================================================================
# Capture mode
# ===================================================================
OUTDIR="${1:-./keys-extracted}"
mkdir -p "$OUTDIR"
LEDGER="$OUTDIR/ledger.tsv"
printf 'artifact\tdevice\tfingerprint\tbytes\tstatus\tsource\n' > "$LEDGER"

echo "=== DJI media-crypto capture (session-bound, provenance-first) ==="
echo "Output: $OUTDIR   Ledger: $LEDGER"
echo ""

# --- firmware-attested NVRAM paths (before guessing on-device) ------
ATTESTED_PATHS=()
if [[ -f "$FW_RTOS" ]]; then
    echo "[0] Firmware-attested record paths from cp_RTOS.bin:"
    while IFS= read -r s; do
        [[ -n "$s" ]] && ATTESTED_PATHS+=("$s") && echo "      $s"
    done < <(strings "$FW_RTOS" 2>/dev/null | grep -E 'sdr_sec|sec_record' | sort -u)
else
    echo "[0] cp_RTOS.bin absent at work/fw/ — on-device find only."
fi
echo ""

# --- helpers --------------------------------------------------------
adb_t() { adb -t "$1" "${@:2}"; }

record_hex_value() {  # <artifact> <device> <value-hex> <source> [status]
    local a="$1" device="$2" value="$3" source="$4" status="${5:-OBSERVED}" fp bytes
    value="$(printf '%s' "$value" | tr -d ' \n\r')"
    fp=$(printf '%s' "$value" | shasum -a 256 | cut -c1-12)
    bytes=$(( ${#value} / 2 ))
    printf '%s' "$value" > "$OUTDIR/${device//\//_}_${a}_${fp}.val"
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$a" "$device" "$fp" "$bytes" "$status" "$source" >> "$LEDGER"
    echo "      $a: fp=$fp ${bytes}B [$status] <- $source"
}
record_raw_file() {   # <artifact> <device> <path> <source> [status]
    local a="$1" device="$2" path="$3" source="$4" status="${5:-OBSERVED}" fp bytes
    fp=$(shasum -a 256 < "$path" | cut -c1-12)
    bytes=$(wc -c < "$path" | tr -d ' ')
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$a" "$device" "$fp" "$bytes" "$status" "$source" >> "$LEDGER"
    echo "      $a: fp=$fp ${bytes}B [$status] <- $source"
}

# --- discover devices + roles ---------------------------------------
DEVICES=$(adb devices -l 2>/dev/null | grep -v "List of devices" | grep "device$" || true)
[[ -z "$DEVICES" ]] && { echo "ERROR: no ADB device. Connect the V1 (and/or G3) and retry."; exit 1; }

HAVE_KEY=0; HAVE_IV=0; HAVE_REF=0; HAVE_V1=0

# --- (S) session tag: bind everything to one live link --------------
# Proven read-only DUSS57 form from research/g3_iq_capture_runbook.md. Captured
# ONCE from a pigeon/V1 device so key/IV/reference all share this link identity,
# and so an IQ capture taken now can be tagged with the same bracket.
SESSION_JSON="$OUTDIR/session.json"
while IFS= read -r line; do
    T=$(echo "$line" | awk '{print $1}')
    P=$(echo "$line" | grep -o 'product:[^ ]*' | cut -d: -f2 || echo unknown)
    case "$P" in *pigeon*|*wm150*) HAVE_V1=1
        TAG=$(adb_t "$T" shell "logcat -d -v time -s DUSS57:I '*:S' 2>/dev/null | \
              grep -E 'DlFreq|DlBw|DlMCS|sync|ssfn|dschErr' | tail -n 20" || true)
        { printf '{\n  "utc":"%s",\n  "device":"%s",\n  "duss57_tail":[\n' \
            "$(date -u +%FT%TZ)" "$P"
          printf '%s\n' "$TAG" | sed 's/"/\\"/g;s/.*/    "&",/' ; printf '    ""\n  ]\n}\n'
        } > "$SESSION_JSON"
        echo "[S] session tag written from $P -> $SESSION_JSON"
        ;;
    esac
done <<< "$DEVICES"
[[ $HAVE_V1 -eq 0 ]] && echo "[S] WARNING: no V1 (pigeon) present. Session crypto is a V1/CP artifact; the G3 alone will not yield K/V/R."
echo ""

while IFS= read -r line; do
    TRANSPORT=$(echo "$line" | awk '{print $1}')
    PRODUCT=$(echo "$line" | grep -o 'product:[^ ]*' | cut -d: -f2 || echo "unknown")
    DEV="$TRANSPORT/$PRODUCT"; SAFE="${DEV//\//_}"
    ROLE=other; case "$PRODUCT" in *pigeon*|*wm150*) ROLE=v1;; *zv902*|*e3t*) ROLE=g3;; esac
    echo "=== Device $DEV  (role=$ROLE) ==="

    # --- (1) secret_code (CP NVRAM root) ----------------------------
    found=""
    for sp in "${ATTESTED_PATHS[@]:-/data/sdr_sec_record}"; do
        C=$(adb_t "$TRANSPORT" shell "cat '$sp' 2>/dev/null" || true)
        if [[ -n "$C" && "$C" != *"No such"* ]]; then
            adb_t "$TRANSPORT" shell "cat '$sp'" > "$OUTDIR/${SAFE}_secret_code.raw"
            record_raw_file secret_code "$DEV" "$OUTDIR/${SAFE}_secret_code.raw" "on-device:$sp (fw-attested)" OBSERVED
            found=1; break
        fi
    done
    if [[ -z "$found" ]]; then
        printf 'secret_code\t%s\t-\t-\tBLOCKED\tCP NVRAM not AP-visible; CP-side read (die_probe/LK) or DUSS query\n' "$DEV" >> "$LEDGER"
        echo "      secret_code: BLOCKED (CP NVRAM, not AP-visible)"
    fi

    # --- (2) br_key (CP diagnostic sink, proves the sink leaks plaintext) ---
    ELOG=0
    for ed in /blackbox/system/cp/sdrsdump /data/dji/cp_sdrsdump /blackbox/cp/sdrsdump; do
        LOGS=$(adb_t "$TRANSPORT" shell "ls '$ed'/dji_CPARM0_*.log 2>/dev/null" || true)
        [[ -z "$LOGS" || "$LOGS" == *"No such"* ]] && continue
        while IFS= read -r logfile; do
            [[ -z "$logfile" ]] && continue
            while IFS= read -r hit; do
                LN="${hit%%:*}"
                HV=$(printf '%s' "${hit#*:}" | sed 's/.*br_key_dec plain:[[:space:]]*//' | tr -d ' \r')
                [[ ${#HV} -ge 32 ]] || continue
                record_hex_value br_key "$DEV" "$HV" "elog:$logfile:$LN" OBSERVED
                ELOG=1
            done < <(adb_t "$TRANSPORT" shell "grep -n 'br_key_dec plain:' '$logfile' 2>/dev/null" || true)
        done <<< "$LOGS"
    done
    [[ $ELOG -eq 0 ]] && echo "      br_key: none in CP elog sink"

    # --- (3) media KEY + IV base, from the CP diagnostic sink -------
    # The session/media crypto is a CP event, so read the SAME sink that leaks
    # br_key (not Android logcat). Grep a broad token set for a KEY and a 16-byte
    # IV/counter base, each with file:line provenance. CANDIDATE until verified.
    KV_HIT=0; IV_HIT=0
    for ed in /blackbox/system/cp/sdrsdump /data/dji/cp_sdrsdump /blackbox/cp/sdrsdump; do
        LOGS=$(adb_t "$TRANSPORT" shell "ls '$ed'/dji_CPARM0_*.log 2>/dev/null" || true)
        [[ -z "$LOGS" || "$LOGS" == *"No such"* ]] && continue
        while IFS= read -r logfile; do
            [[ -z "$logfile" ]] && continue
            # key: 32- or 64-hex after a session/media/AES token
            while IFS= read -r hit; do
                LN="${hit%%:*}"
                HV=$(printf '%s' "${hit#*:}" | grep -oiE '[0-9a-f]{64}' | head -1 || true)
                [[ -n "$HV" ]] || continue
                record_hex_value media_key "$DEV" "$HV" "elog:$logfile:$LN" CANDIDATE
                KV_HIT=1; HAVE_KEY=1
            done < <(adb_t "$TRANSPORT" shell \
                "grep -niE 'session_br_key_decrypt|recv_session_key_ind|E_SECURE_AES_256|media.*key|sdr_sec.*key' '$logfile' 2>/dev/null" || true)
            # IV base / initial counter block: a 32-hex (16-byte) value near iv/nonce/counter tokens
            while IFS= read -r hit; do
                LN="${hit%%:*}"
                HV=$(printf '%s' "${hit#*:}" | grep -oiE '[0-9a-f]{32}' | head -1 || true)
                [[ -n "$HV" ]] || continue
                record_hex_value media_iv_base "$DEV" "$HV" "elog:$logfile:$LN" CANDIDATE
                IV_HIT=1; HAVE_IV=1
            done < <(adb_t "$TRANSPORT" shell \
                "grep -niE 'iv|nonce|counter|ctr.?block|initial.?value' '$logfile' 2>/dev/null" || true)
        done <<< "$LOGS"
    done
    [[ $KV_HIT -eq 0 ]] && { printf 'media_key\t%s\t-\t-\tDEFERRED\tnot in CP sink; capture on a fresh link-up with the V1 in-link\n' "$DEV" >> "$LEDGER"; echo "      media_key: DEFERRED (no handshake in sink; re-pair / power-cycle the link)"; }
    [[ $IV_HIT -eq 0 ]] && { printf 'media_iv_base\t%s\t-\t-\tDEFERRED\tIV/counter base not in CP sink; may be CP-internal (die_probe read of the media-session object)\n' "$DEV" >> "$LEDGER"; echo "      media_iv_base: DEFERRED (not logged; likely CP-internal)"; }

    # --- (4) module_key / derivation (CP-internal) ------------------
    printf 'module_key\t%s\t-\t-\tDEFERRED\tdji_sdr_module_key_create runs in CP; derive offline only if secret_code is obtained\n' "$DEV" >> "$LEDGER"
    echo "      module_key: DEFERRED (CP-internal)"

    # --- (R) reference: a clear transformed-span digest from a SUPPORTED iface ---
    # This is the gating artifact. Probe documented candidate interfaces that
    # could emit decrypted media (or a digest of it) for an identified record,
    # WITHOUT a full session/picture. Record reachability only; obtaining the
    # actual reference is a device/interface question this script cannot force.
    if [[ "$ROLE" == g3 ]]; then
        SDR=$(adb_t "$TRANSPORT" shell "for v in /dev/video*; do echo \$v; done 2>/dev/null" || true)
        echo "      reference-span: candidate sinks to investigate (see repo analysis):"
        echo "         - WLVDEC compressed input  (research/g3_wlvdec_input_contract.md: bulk IN 0x84, C5 iface 3)"
        echo "         - CP->AP queues 4/5 reader  (research/g3_c5_ap_service_map.md: AP consumer UNKNOWN)"
        echo "         - stock media test client   (dji_plus_media_player_test, decrypted buffer)"
        printf 'reference_span\t%s\t-\t-\tDEFERRED\tno supported iface yet emits a clear transformed-span digest for an identified record\n' "$DEV" >> "$LEDGER"
    fi
    echo ""
done <<< "$DEVICES"

# ===================================================================
# Reachability verdict — centred on what actually blocks verification
# ===================================================================
echo "=== Ledger ($LEDGER) ==="
column -t -s $'\t' "$LEDGER" 2>/dev/null || cat "$LEDGER"
echo ""
echo "=== Verification readiness ==="
printf '  (S) session tag ......... %s\n' "$([[ -f $SESSION_JSON ]] && echo "YES ($SESSION_JSON)" || echo "NO — need the V1 in-link")"
printf '  (K) media key ........... %s\n' "$([[ $HAVE_KEY -eq 1 ]] && echo "CANDIDATE captured" || echo "MISSING")"
printf '  (V) IV base (16B) ....... %s\n' "$([[ $HAVE_IV  -eq 1 ]] && echo "CANDIDATE captured" || echo "MISSING — the usual blocker")"
printf '  (R) reference span ...... %s\n' "$([[ $HAVE_REF -eq 1 ]] && echo "present" || echo "MISSING — the decisive blocker")"
echo ""
if [[ $HAVE_KEY -eq 1 && $HAVE_IV -eq 1 && $HAVE_REF -eq 1 ]]; then
    echo "  READY: run --verify-span KEYFILE IVFILE RECORD.bin SEQ REF_SHA256"
    echo "         A match CONFIRMS the transform for that record. Nothing else does."
elif [[ $HAVE_KEY -eq 1 && $HAVE_IV -eq 0 ]]; then
    echo "  BLOCKED on (V): you have a key candidate but no IV base. CTR cannot run."
    echo "         If the IV base never appears in the CP sink, it is CP-internal and"
    echo "         needs a CP-side read (die_probe/LK of the media-session object),"
    echo "         not this AP-side script."
else
    echo "  BLOCKED on (R)/(K): without a device-produced reference digest of a"
    echo "         record's clear transformed span, no captured key is verifiable."
    echo "         Prioritise finding a supported interface that emits that span"
    echo "         (candidates above) BEFORE automating any per-capture key grab."
fi
echo ""
echo "Reminder: repo policy (secrets/private-findings-context.md) — keep material"
echo "isolated, fingerprints only, and get explicit approval before decryption work."
