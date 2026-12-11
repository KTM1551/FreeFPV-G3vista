#!/bin/bash
# extract_keys.sh — Pull all protected key material from owned DJI devices.
#
# Usage:  ./extract_keys.sh [output-dir]
#         Default output-dir = ./keys-extracted
#
# Prerequisites:
#   - ADB connected to at least one device (V1 goggles, Vista, or G3)
#   - Root shell available on V1/Vista (wtfos/pigeon devices)
#   - For G3: temporary root via tinkerglass DUML command 0x64
#
# What this extracts:
#   1. secret_code        — persistent per-device NVRAM record (data/sdr_sec_record)
#   2. br_key             — broadcast key from CP elog ASCII records
#   3. session_key        — live per-session AES key from logcat during link-up
#   4. module_key         — derived from secret_code (if derivable offline)
#   5. IM*H firmware keys — TBIE/PRAK decryption keys for cp.sig/dsp.sig/ap.img
#
# All output goes to a single directory with one file per key type per device.
# Nothing is committed to git; this dir should be added to .gitignore or kept outside the repo.

set -euo pipefail

OUTDIR="${1:-./keys-extracted}"
mkdir -p "$OUTDIR"

echo "=== DJI Key Extraction ==="
echo "Output: $OUTDIR"
echo ""

# --- Helper: run adb command on a specific transport ---
adb_t() {
    local transport="$1"; shift
    adb -t "$transport" "$@"
}

# --- Discover connected devices ---
echo "--- Connected ADB transports ---"
DEVICES=$(adb devices -l 2>/dev/null | grep -v "List of devices" | grep "device$" || true)
if [ -z "$DEVICES" ]; then
    echo "ERROR: No ADB devices found. Connect a device and retry."
    exit 1
fi

echo "$DEVICES"
echo ""

# Parse transport IDs and product names
while IFS= read -r line; do
    TRANSPORT=$(echo "$line" | awk '{print $1}')
    PRODUCT=$(echo "$line" | grep -o 'product:[^ ]*' | cut -d: -f2 || echo "unknown")

    echo "========================================="
    echo "Device transport=$TRANSPORT product=$PRODUCT"
    echo "========================================="

    DEVOUT="$OUTDIR/${TRANSPORT}_${PRODUCT}"
    mkdir -p "$DEVOUT"

    # -------------------------------------------------------
    # 1. NVRAM secret_code (sdr_sec_record)
    # -------------------------------------------------------
    echo "[1/5] Looking for sdr_sec_record (secret_code)..."

    # Try common paths on pigeon/V1 devices
    SECRET_PATHS=(
        "/data/sdr_sec_record"
        "/data/dji/sdr_sec_record"
        "/data/local/sdr_sec_record"
        "/blackbox/sdr_sec_record"
    )

    FOUND_SECRET=""
    for sp in "${SECRET_PATHS[@]}"; do
        CONTENT=$(adb_t "$TRANSPORT" shell "cat '$sp' 2>/dev/null" || true)
        if [ -n "$CONTENT" ] && [ "$CONTENT" != *"No such file"* ]; then
            echo "  Found at: $sp"
            echo "$CONTENT" > "$DEVOUT/secret_code.txt"
            FOUND_SECRET="$sp"
            break
        fi
    done

    if [ -z "$FOUND_SECRET" ]; then
        # Try find as fallback
        FOUND=$(adb_t "$TRANSPORT" shell "find /data /blackbox -name 'sdr_sec_record' -type f 2>/dev/null | head -1" || true)
        if [ -n "$FOUND" ] && [ "$FOUND" != *"No such"* ]; then
            echo "  Found via find at: $FOUND"
            adb_t "$TRANSPORT" shell "cat '$FOUND'" > "$DEVOUT/secret_code.txt"
            FOUND_SECRET="$FOUND"
        else
            echo "  NOT FOUND on this device (may be CP-only, not AP-visible)"
            # Try reading from CP shared memory / topinfo
            TOPINFO=$(adb_t "$TRANSPORT" shell "cat /proc/iomem 2>/dev/null | grep -i 'system ram\|carveout'" || true)
            echo "  Memory map hint: $TOPINFO" > "$DEVOUT/secret_code_note.txt"
        fi
    else
        SIZE=$(wc -c < "$DEVOUT/secret_code.txt" | tr -d ' ')
        echo "  Extracted ${SIZE} bytes → $DEVOUT/secret_code.txt"
    fi

    # -------------------------------------------------------
    # 2. br_key from CP elog ASCII records
    # -------------------------------------------------------
    echo "[2/5] Looking for br_key in CP elogs..."

    ELOG_DIRS=(
        "/blackbox/system/cp/sdrsdump"
        "/data/dji/cp_sdrsdump"
        "/blackbox/cp/sdrsdump"
    )

    BR_KEYS=""
    for ed in "${ELOG_DIRS[@]}"; do
        LOGS=$(adb_t "$TRANSPORT" shell "ls '$ed'/dji_CPARM0_*.log 2>/dev/null" || true)
        if [ -n "$LOGS" ] && [ "$LOGS" != *"No such"* ]; then
            echo "  Found elogs in: $ed"
            for logfile in $LOGS; do
                KEYS=$(adb_t "$TRANSPORT" shell "cat '$logfile' 2>/dev/null | strings | grep 'br_key_dec plain:'" || true)
                if [ -n "$KEYS" ]; then
                    BR_KEYS="$BR_KEYS$KEYS"$'\n'
                fi
            done
        fi
    done

    if [ -n "$BR_KEYS" ]; then
        echo "$BR_KEYS" > "$DEVOUT/br_keys.txt"
        COUNT=$(echo "$BR_KEYS" | grep -c "br_key_dec plain:" || true)
        echo "  Extracted $COUNT br_key value(s) → $DEVOUT/br_keys.txt"
    else
        # Also try logcat for recent br_key emissions
        LOGCAT_BR=$(adb_t "$TRANSPORT" shell "logcat -d -s DUSS57 2>/dev/null | grep 'br_key' | tail -5" || true)
        if [ -n "$LOGCAT_BR" ]; then
            echo "$LOGCAT_BR" > "$DEVOUT/br_keys_logcat.txt"
            echo "  Found br_key in logcat → $DEVOUT/br_keys_logcat.txt"
        else
            echo "  NOT FOUND (elogs may have rotated or device has no CP elog path)"
        fi
    fi

    # -------------------------------------------------------
    # 3. Session key from live handshake (logcat)
    # -------------------------------------------------------
    echo "[3/5] Looking for session key in logcat..."

    SESSION_KEYS=$(adb_t "$TRANSPORT" shell "logcat -d 2>/dev/null | grep -i 'session.*key\|SESSION_KEY\|cipher.*aes\|E_SECURE_AES' | tail -10" || true)
    if [ -n "$SESSION_KEYS" ]; then
        echo "$SESSION_KEYS" > "$DEVOUT/session_key_logcat.txt"
        echo "  Found session-key references → $DEVOUT/session_key_logcat.txt"
    else
        # Try broader search for hex values near sdr_sec context
        HEX_KEYS=$(adb_t "$TRANSPORT" shell "logcat -d 2>/dev/null | grep -E '[0-9a-f]{64}' | tail -5" || true)
        if [ -n "$HEX_KEYS" ]; then
            echo "$HEX_KEYS" > "$DEVOUT/session_key_candidates.txt"
            echo "  Found 64-char hex candidates → $DEVOUT/session_key_candidates.txt"
        else
            echo "  NOT FOUND in current logcat buffer (may need fresh link-up)"
        fi
    fi

    # -------------------------------------------------------
    # 4. Module key derivation inputs
    # -------------------------------------------------------
    echo "[4/5] Looking for module-key derivation context..."

    MOD_CTX=$(adb_t "$TRANSPORT" shell "logcat -d 2>/dev/null | grep -i 'module_key\|derive.*secret\|secret_code_gen\|secret_code_save' | tail -10" || true)
    if [ -n "$MOD_CTX" ]; then
        echo "$MOD_CTX" > "$DEVOUT/module_key_context.txt"
        echo "  Found module-key context → $DEVOUT/module_key_context.txt"
    else
        # Check for sdr_sec binary record directly
        SDR_BIN=$(adb_t "$TRANSPORT" shell "ls -la /data/sdr_sec* 2>/dev/null || ls -la /blackbox/sdr_sec* 2>/dev/null" || true)
        if [ -n "$SDR_BIN" ]; then
            echo "$SDR_BIN" > "$DEVOUT/module_key_files.txt"
            # Pull the raw binary record too
            for f in $(echo "$SDR_BIN" | awk '{print $NF}'); do
                BASENAME=$(basename "$f")
                adb_t "$TRANSPORT" shell "cat '$f'" > "$DEVOUT/raw_${BASENAME}" 2>/dev/null || true
            done
            echo "  Pulled raw sdr_sec files → $DEVOUT/"
        else
            echo "  NOT FOUND (module key may be computed entirely in CP, never exposed to AP)"
        fi
    fi

    # -------------------------------------------------------
    # 5. IM*H firmware decryption keys
    # -------------------------------------------------------
    echo "[5/5] Checking for IM*H container keys..."

    # These are typically hardcoded in dji-firmware-tools or community extractors
    KNOWN_KEYS=(
        "TBIE-2018-07"
        "TBIE-2019-11"
        "TBIE-2020-02"
        "TBIE-2020-04"
        "TBIE-2018-01"
        "PRAK-2020-01"
        "UFIE-2018-07"
    )

    {
        echo "# Known IM*H decryption keys (from community tools + firmware RE)"
        echo "# These unlock cp.sig, dsp.sig, ap.img containers."
        echo ""
        for k in "${KNOWN_KEYS[@]}"; do
            echo "$k"
        done
        echo ""
        echo "# Verify which work on this device by checking decrypted-chunk checksums:"
        echo "#   python3 tools/verify_imah_keys.py --device $TRANSPORT"
    } > "$DEVOUT/imah_keys.txt"

    echo "  Wrote known key list → $DEVOUT/imah_keys.txt"
    echo ""

done <<< "$DEVICES"

# -------------------------------------------------------
# Summary
# -------------------------------------------------------
echo "========================================="
echo "Extraction complete. Contents of $OUTDIR:"
echo "========================================="
find "$OUTDIR" -type f | sort | while read f; do
    SIZE=$(wc -c < "$f" | tr -d ' ')
    echo "  $f ($SIZE bytes)"
done

echo ""
echo "Next steps:"
echo "  1. Review extracted keys against secrets/ tree for duplicates"
echo "  2. Use session key to decrypt V1 tap H.264 ciphertext offline"
echo "  3. Feed br_key + ssfn counter into AES-CTR validation test"
echo "  4. Add this directory to .gitignore if inside the repo"