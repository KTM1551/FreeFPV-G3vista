# Private findings context

This file is local-only and ignored by Git. It intentionally contains no key
values, partial values, hashes, extraction commands, or copied raw logs.

The existing key-bearing files in this directory predate the publishable Git
history and must remain untouched. Do not read, print, hash, upload, or commit
them during ordinary RF/PHY work.

The sanitized public findings retain these conclusions without material:

- Owned-device CP diagnostics historically exposed a 32-byte value that varied
  by link session.
- The Rosetta IQ capture had corresponding local session material isolated in
  this directory.
- A later owned-device session produced fresh local material, also isolated
  here.
- No current reference, allocation, FEC, replay, or capture-validator test uses
  any session material.
- Content-decryption validation remains deferred until PHY, soft-bit recovery,
  rate matching, and framing are independently established.

If a future task explicitly requires controlled decryption validation, obtain
separate user approval and operate on a private copy without placing material
in command output, logs, reports, test fixtures, or Git.
