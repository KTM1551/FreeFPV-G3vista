# qwen — Key Extraction & Relay Work

This folder contains tooling for the **key-material extraction** goal and the relay-first video proof of concept.

## Files

| File | Purpose |
|---|---|
| `extract_keys.sh` | Shell script that pulls all protected key material from connected DJI devices via ADB. Extracts secret_code, br_key, session keys, module-key context, and IM*H firmware keys into a structured output directory. |
| `validate_keys.py` | Python validator that loads extracted keys, classifies them by role/length, cross-references against the existing `secrets/` tree, and attempts AES-CTR decryption of V1 tap H.264 streams to prove the crypto chain works end-to-end. |

## Quick Start

```sh
# 1. Connect a device (V1 goggles, Vista, or G3) via ADB
# 2. Run extraction:
./extract_keys.sh ./keys-extracted

# 3. Validate results:
python3 validate_keys.py --keys-dir ./keys-extracted \
    --tap-stream /path/to/vista-g3/captures/v1tap/stream.264
```

## The Crypto Chain (what we're extracting)

```
Pairing/Binding
  └─▶ secret_code (persistent, NVRAM: data/sdr_sec_record)
        └─▶ module_key = dji_sdr_module_key_create(secret_code)
              └─▶ session_key (per-link AES-128/256, encrypted with module_key on wire)
                    ├─▶ GND_SESSION_KEY_REQ / UAV_SESSION_KEY_REQ → UAV_SESSION_KEY_IND handshake
                    └─▶ Video slices AES-encrypted before PHY transmission

Broadcast:
  └─▶ br_key (32 bytes, recoverable from CP elog ASCII records)

Firmware containers:
  └─▶ IM*H keys (TBIE-*, PRAK-*, UFIE-*) unlock cp.sig/dsp.sig/ap.img
```

## Current Status (from existing secrets/ tree)

| Key Type | Status | Source |
|---|---|---|
| br_key | ✓ 3 values recovered | CP elog `FMWK=>sdr_sec, br_key_dec plain:` |
| session_key | ✓ 1 value (rosetta1) | Live capture during owned-device session |
| secret_code | ✗ Missing | Needs CP NVRAM read or DUSS query |
| module_key context | ✗ Missing | May be computed entirely in CP, never AP-visible |
| IM*H keys | ✗ Not listed | Known community keys exist; need verification per device |

## Key Gaps & How to Fill Them

### secret_code (biggest gap)
The persistent `secret_code` lives in NVRAM record `data/sdr_sec_record`. On pigeon/V1 devices this may be:
- Directly readable via `cat /data/sdr_sec_record` (if AP-visible)
- In CP shared memory at a known address (readable via `/dev/mem` or topinfo SHM)
- Exposed only through DUSS commands (`dji_mb_ctrl`)

If none of these work, the secret_code may be generated and consumed entirely within the CP RTOS without ever reaching Linux. In that case, extract it indirectly by capturing the module-key derivation output from logcat during a fresh pairing handshake.

### IM*H firmware keys
These are well-known in the community (dji-firmware-tools repo). The script writes them to `imah_keys.txt`. Verify which ones produce valid decrypted-chunk checksums on each specific device using:
```sh
python3 tools/verify_imah_keys.py --device <transport>
```

### Session key freshness
Session keys change per link-up. To capture a fresh one:
1. Power-cycle the Vista or unpair/re-pair
2. Watch logcat: `adb shell logcat -s DUSS57 | grep SESSION_KEY`
3. The hex value appearing after `E_SECURE_AES_256` or similar is the session key

## Relationship to Relay Path

The relay-first video PoC (Step 5 from the next-steps plan) uses these keys directly:
- V1 dvtap produces cleartext H.264 (GND_STO re-encode, no decryption needed)
- Future direct-RF path will produce AES ciphertext → needs session_key to decrypt
- br_key validates broadcast/multicast channel handling
- secret_code + module_key prove the full derivation chain works offline

## Branch

All work in this folder is on branch `bionic/relay-first-video`.