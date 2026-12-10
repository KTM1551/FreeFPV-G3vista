# Tinkerglass integration snapshot

This directory preserves the project-owned `vista_v1_rx` module without
vendoring the full upstream Tinkerglass checkout.

Upstream used during development:

```text
repository: https://github.com/tinkerglass-org/tinkerglass
commit:     c34912d383b710ae0134c284d64f77148b5412d7
license:    AGPL-3.0
```

To build it, copy `vista_v1_rx/` into `mods/` in a compatible Tinkerglass
checkout, then use Tinkerglass's documented experimental build command. The
module is intentionally status-only and fail-closed. It has no live radio,
DUSS, tune, pairing, memory-write, or transmit backend.

Do not interpret an installable bundle as direct Vista compatibility. Live RF
remains blocked on PHY/reference/FEC completion and a reviewed receive-only
Sparrow2 data path.
