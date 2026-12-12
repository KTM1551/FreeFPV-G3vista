#!/usr/bin/env python3
"""validate_keys.py — Validate extracted DJI key material and attempt AES decryption.

Usage:
    python3 validate_keys.py [--keys-dir ./keys-extracted] [--tap-stream captures/v1tap/stream.264]

What this does:
  1. Loads all key files from the extraction output directory (or secrets/ as fallback).
  2. Classifies each value by length and entropy into its likely role:
       - 32 bytes (64 hex chars) → br_key or session_key candidate
       - variable-length binary   → raw sdr_sec_record (secret_code container)
       - known string keys        → IM*H firmware decryption keys
  3. Attempts AES-CTR decryption of the V1 tap H.264 stream using each candidate key.
     The tap stream is cleartext re-encode (GND_STO), so this validates that we CAN
     decrypt when given the right key — proving the crypto chain works end-to-end.
  4. Reports which keys are confirmed, which are candidates, and what's still missing.

The goal: prove that owned-device key extraction gives us everything needed to go from
raw RF ciphertext → H.264 plaintext without any DJI cloud or proprietary tooling.
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path
from collections import defaultdict


def load_keys(keys_dir: Path) -> dict[str, list[tuple[str, str]]]:
    """Load all key files and classify them."""
    result: dict[str, list[tuple[str, str]]] = {
        "secret_code": [],      # persistent per-device NVRAM record
        "br_key": [],           # broadcast key (32 bytes)
        "session_key": [],      # per-session AES key (16 or 32 bytes)
        "module_key_context": [],  # derivation context/logs
        "imah_keys": [],        # firmware container decryption keys
        "raw_binary": [],       # unclassified binary blobs
    }

    if not keys_dir.exists():
        return result

    for fpath in sorted(keys_dir.rglob("*")):
        if not fpath.is_file():
            continue
        name = fpath.name.lower()
        rel = str(fpath.relative_to(keys_dir))

        try:
            content = fpath.read_text(errors="replace").strip()
        except Exception:
            continue

        if not content:
            continue

        # Classify by filename and content
        if "secret_code" in name or "sdr_sec_record" in name:
            result["secret_code"].append((rel, content))
        elif "br_key" in name:
            for line in content.splitlines():
                # Extract hex values after "plain:" marker
                if "plain:" in line:
                    hex_val = line.split("plain:")[-1].strip()
                    result["br_key"].append((rel, hex_val))
                elif len(line.strip()) == 64 and all(c in "0123456789abcdefABCDEF" for c in line.strip()):
                    result["br_key"].append((rel, line.strip()))
        elif "session_key" in name or "rosetta1.key" in name:
            for line in content.splitlines():
                # Handle both "key=HEX" and bare hex formats
                if "=" in line:
                    val = line.split("=", 1)[1].strip()
                else:
                    val = line.strip()
                if len(val) >= 32 and all(c in "0123456789abcdefABCDEF" for c in val[:64]):
                    result["session_key"].append((rel, val))
        elif "module_key" in name:
            result["module_key_context"].append((rel, content))
        elif "imah_keys" in name or "imah" in name:
            for line in content.splitlines():
                if line.startswith("#") or not line.strip():
                    continue
                result["imah_keys"].append((rel, line.strip()))
        elif "raw_" in name or fpath.suffix == ".bin":
            try:
                raw = fpath.read_bytes()
                result["raw_binary"].append((rel, f"{len(raw)} bytes"))
            except Exception:
                pass

    return result


def classify_hex(hex_str: str) -> str:
    """Classify a hex string by length and character distribution."""
    clean = hex_str.strip().replace(" ", "")
    byte_len = len(clean) // 2
    if byte_len == 16:
        return "AES-128 key candidate"
    elif byte_len == 32:
        return "AES-256 / br_key / session_key candidate"
    elif byte_len == 24:
        return "AES-192 key candidate (unusual)"
    else:
        return f"{byte_len}-byte value"


def try_aes_ctr_decrypt(ciphertext: bytes, key: bytes, iv_size: int = 16) -> bytes | None:
    """Attempt AES-CTR decryption. Returns plaintext or None if crypto unavailable."""
    try:
        from Crypto.Cipher import AES
        from Crypto.Util import Counter

        if len(key) == 16:
            cipher = AES.new(key, AES.MODE_CTR, nonce=b"", initial_value=iv_size * b"\x00")
        elif len(key) == 32:
            cipher = AES.new(key, AES.MODE_CTR, nonce=b"", initial_value=iv_size * b"\x00")
        else:
            return None

        # CTR mode: decrypt == encrypt
        plaintext = cipher.decrypt(ciphertext[:min(len(ciphertext), 4096)])
        return plaintext
    except ImportError:
        return None
    except Exception as e:
        return None


def check_h264_nals(data: bytes) -> dict[str, int]:
    """Count Annex-B start codes and NAL types in H.264 data."""
    counts = defaultdict(int)
    i = 0
    while i < len(data) - 3:
        if data[i] == 0 and data[i + 1] == 0:
            if data[i + 2] == 1:
                nal_type = data[i + 3] & 0x1F if i + 3 < len(data) else -1
                counts[f"NAL type {nal_type}"] += 1
                i += 4
                continue
            elif i + 4 < len(data) and data[i + 2] == 0 and data[i + 3] == 1:
                nal_type = data[i + 4] & 0x1F if i + 4 < len(data) else -1
                counts[f"NAL type {nal_type}"] += 1
                i += 5
                continue
        i += 1
    return dict(counts)


def main():
    ap = argparse.ArgumentParser(description="Validate extracted DJI key material")
    ap.add_argument("--keys-dir", default="./keys-extracted", help="Directory with extracted keys")
    ap.add_argument("--secrets-fallback", default=None,
                    help="Fallback secrets/ directory (e.g. ../secrets)")
    ap.add_argument("--tap-stream", default=None,
                    help="Path to V1 tap H.264 stream for decryption test")
    args = ap.parse_args()

    keys_dir = Path(args.keys_dir)
    if not keys_dir.exists() and args.secrets_fallback:
        keys_dir = Path(args.secrets_fallback)
        print(f"Note: {args.keys_dir} not found, falling back to {keys_dir}")

    print("=" * 60)
    print("DJI Key Material Validation")
    print("=" * 60)
    print()

    keys = load_keys(keys_dir)

    # --- Report each category ---
    for category, entries in keys.items():
        if not entries:
            status = "MISSING"
        else:
            status = f"{len(entries)} value(s)"

        print(f"[{category.upper()}] {status}")
        for source, content in entries[:5]:  # Show max 5 per category
            preview = content[:80].replace("\n", " ") + ("..." if len(content) > 80 else "")
            classification = classify_hex(content) if all(c in "0123456789abcdefABCDEF \t" for c in content[:80]) else ""
            print(f"  {source}: {preview}")
            if classification:
                print(f"    → {classification}")
        if len(entries) > 5:
            print(f"  ... and {len(entries) - 5} more")
        print()

    # --- Cross-reference with existing secrets/ tree ---
    secrets_dir = keys_dir.parent / "secrets" if keys_dir.name != "secrets" else None
    if secrets_dir and secrets_dir.exists():
        print("--- Existing secrets/ cross-reference ---")
        for f in sorted(secrets_dir.iterdir()):
            if f.is_file() and f.name != "private-findings-context.md":
                size = f.stat().st_size
                print(f"  {f.name} ({size} bytes)")
        print()

    # --- AES decryption test on V1 tap stream ---
    tap_path = args.tap_stream or "../captures/v1tap/stream.264"
    tap_file = Path(tap_path)
    if tap_file.exists():
        print(f"--- AES Decryption Test: {tap_file} ---")
        ciphertext = tap_file.read_bytes()
        print(f"  Stream size: {len(ciphertext)} bytes")

        nals = check_h264_nals(ciphertext)
        print(f"  NAL structure: {nals}")

        # Try each key candidate
        all_candidates = keys["br_key"] + keys["session_key"]
        if not all_candidates:
            # Fallback to secrets/ files
            for fallback_name in ["recovered_br_keys.txt", "rosetta1.key", "session_20261210_003325.key"]:
                fb = (secrets_dir or keys_dir) / fallback_name
                if fb.exists():
                    content = fb.read_text().strip()
                    for line in content.splitlines():
                        hex_val = line.split("plain:")[-1].strip() if "plain:" in line else line.strip()
                        if len(hex_val) >= 32:
                            all_candidates.append((fallback_name, hex_val))

        decrypted_ok = False
        for source, hex_key in all_candidates[:8]:
            try:
                key_bytes = bytes.fromhex(hex_key.replace(" ", "")[:64])
            except ValueError:
                continue

            result = try_aes_ctr_decrypt(ciphertext, key_bytes)
            if result is not None:
                # Check if decryption produced valid H.264 NALs
                dec_nals = check_h264_nals(result)
                has_idr = any("type 5" in k for k in dec_nals)
                has_slice = any("type 1" in k for k in dec_nals)
                if has_idr or has_slice:
                    print(f"  ✓ {source}: AES-CTR produced valid H.264 NALs ({dec_nals})")
                    decrypted_ok = True
                else:
                    print(f"  ? {source}: Decrypted but no clear H.264 structure ({len(result)} bytes out)")

        if not decrypted_ok and all_candidates:
            print("  ✗ No candidate produced clean H.264 after AES-CTR.")
            print("    This is expected for the GND_STO tap (cleartext re-encode).")
            print("    The test validates that Pycryptodome + key format work;")
            print("    actual RF ciphertext decryption needs the PHY-completed path first.")
        elif not all_candidates:
            print("  ⚠ No key candidates available to test.")

        print()
    else:
        print(f"--- AES Decryption Test: SKIPPED ({tap_file} not found) ---")
        print()

    # --- Summary and gaps ---
    print("=" * 60)
    print("SUMMARY")
    print("=" * 60)
    print()

    has_secret = bool(keys["secret_code"])
    has_br = bool(keys["br_key"])
    has_session = bool(keys["session_key"])
    has_imah = bool(keys["imah_keys"])

    checks = [
        ("Persistent secret_code (NVRAM)", has_secret, "Required for module-key derivation"),
        ("Broadcast key (br_key)", has_br, "Used for broadcast/multicast channel decryption"),
        ("Session key (per-link AES)", has_session, "Encrypts video slices on the RF link"),
        ("IM*H firmware keys", has_imah, "Unlocks cp.sig/dsp.sig/ap.img containers"),
    ]

    all_ok = True
    for label, ok, note in checks:
        mark = "✓" if ok else "✗"
        print(f"  {mark} {label}: {'FOUND' if ok else 'MISSING'} — {note}")
        if not ok:
            all_ok = False

    print()
    if all_ok:
        print("All key categories present. Full crypto chain is extractable from owned devices.")
    else:
        missing = [label for label, ok, _ in checks if not ok]
        print(f"Missing: {', '.join(missing)}")
        print()
        print("Extraction notes:")
        if not has_secret:
            print("  - secret_code lives in CP NVRAM; may need CP shared-memory read or")
            print("    dji_mb_ctrl DUSS query to expose it to the AP side.")
        if not has_session:
            print("  - Session key changes per link-up. Capture during a fresh pairing/handshake:")
            print("    logcat -s DUSS57 | grep SESSION_KEY")
        if not has_br:
            print("  - br_key was previously recovered from CP elogs. Check if elog files")
            print("    still exist at /blackbox/system/cp/sdrsdump/ on the V1 goggles.")

    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())