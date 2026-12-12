# Vista → Goggles 3: direct-RF receiver handoff

**12 December 2026 · G3 `e3t_zv902` · firmware `01.00.1600` · Android build `38460`**

**The G3's internal Sparrow2 radio captured genuine Vista camera-record bytes. No complete clear Vista camera picture reached the eyepiece through that path.** The closest result is protected channel-1 record **44774**. All 2,530 bytes agree across replays. They account for only 2,522 bytes of a 29,477-byte frame.

Two results are still necessary for a first picture:

- **All records of one frame from one continuous acquisition.** A valid session cannot replace missing samples.
- **An authorized media service that processes those records in their link session.** Faster RF decode cannot supply the session.

## What counts as direct RF

```text
Vista camera → 5.8 GHz RF → G3 internal Sparrow2/C5 → VistaRX or stock receive service
             → complete protected records → same-session media processing
             → complete Annex-B access unit → local G3 decoder → eyepiece
```

For the first picture, a bound Goggles V1 can maintain the link and provide telemetry or a visual comparison. Every picture byte must originate in the G3's own RF acquisition. ADB is for development and diagnostics. Neither ADB, a Mac, a V1 video feed, nor an external radio supplies the G3 decoder. The final cold-start test uses only Vista and G3. Analog reception and front-camera passthrough demonstrate other uses of the hardware.

## What we actually recovered

The receiver synchronizes to Vista OFDM, reads a fixed 111-bit control map, demaps data tones, and performs error correction. A **grant** describes a scheduled RF allocation. Its modulation and coding scheme (MCS) determines how to interpret the data. For segmented transports the receiver requires **every CRC24B** and then **CRC24A over the complete transport**. A pilot peak, a control word, or a single valid block does not count as a recovered transport.

The Vista channel center was 5770.5 MHz. The G3 received at 5778.5 MHz to cover all 1,200 tones of the upper allocation. The measurements below use two **separate** 5 ms captures. Sample indices are relative to their own file.

| Capture | Verified transmissions | What they establish |
|---|---|---|
| `01.iq` | Two distinct MCS-22 transports, 4,347 bytes each. Both passed 6/6 block CRCs and the transport CRC. | Each payload also survived an exact 30,720-sample replay on the physical G3. The channel-1 records in this file are incomplete. |
| `02.iq` | MCS-20, 16, 17, and 20 at samples 12,121, 42,842, 73,562, and 104,281. | Four transmissions, three distinct payloads. The last repeats the first byte for byte. The second-slot pilot recovered the previously missed 3,142-byte MCS-17 transport. |

The first MCS-20 transport contains record 44774 at byte offset 111. Its eight-byte trailer declares a frame byte sum of 3,765,609. That is a field value, **not a verified sum**. Even with both earlier partial records, at least **24,318 frame bytes** remain outside the verified fragments.

The MCS-17 transport supplies fragment 1 of record 44775. Its final flag ends that record, but fragment 0 is missing. Neither it nor the MCS-20 repeat completes the earlier frame.

Evidence: [RF analysis and frame lengths](research/vista_control_transport_result.md), [physical second-pilot replay](work/g3-second-pilot-dbdluzal/result.json), [per-file VistaRX results](work/vistarx-standalone-3tzk71_1/final-archive.json).

## VistaRX and the live acquisition limit

[VistaRX](lab/README.md#standalone-vistarx-application) is a separate ARM64 application. Raw and compact file replay use the same transport decoder as the [in-process receive API](lab/native/vista_rx_decoder.h). It preserves source order, compares repeated payloads byte for byte, and rejects incomplete records or copies that disagree. A known-clear regression exported an Annex-B access unit that decoded to the original synthetic pixels. The normal RF path does not treat opaque bytes as clear video.

`vistarx live` currently exits with `no_internal_source` (code 3). The executable ran on the physical G3 with a non-video calibration. There is no live Vista entry in the stock aircraft menu.

| Resource | Measurement on the G3 | Consequence |
|---|---|---|
| Tested radio capture | 1,310,720 bytes of paired I/Q at 30.72 MS/s: about 5.33 ms, at most five complete 1 ms grants. Capture stops before transfer. | The observed 29,477-byte frame needs at least seven distinct MCS-22 grants on one allocation, before overhead. Independent freezes cannot supply one continuous timeline. |
| Application queue | 7.5 MiB holds up to 32 ms. Three one-second runs copied generated input at 245.76 MB/s without a queue drop. | This proves RAM throughput. It does not enlarge the radio buffer or establish a physical sample clock. |
| Grant search | The median time for **5 ms** of generated input fell from **90.2 to 65.9 ms**. For 32 ms it fell from 674.6 to 492.5 ms. | Even with zero grants, the 5 ms search took about **13×** its time budget, before error correction or video decode. |
| Compact grants | The verified MCS-22 format uses 18,000 bytes per grant. At one grant per millisecond that is 18 MB/s for one allocation or 36 MB/s for two, before headers. | These are transfer budgets. No verified continuous Sparrow2 producer supplies those grants to VistaRX. |

Evidence: [capture limits and source survey](research/acquisition_limit.md), [device benchmark](work/vistarx-standalone-3tzk71_1/device-check.json), [final G3 executable check](work/vistarx-standalone-3tzk71_1/final-g3.json).

The Linux inventory exposed no IIO sample device. All 20 V4L2 video nodes belonged to the E3T camera subsystem. An Android video device name alone is not evidence of a Sparrow2 sample source.

## What the stock receiver tells us

Keep three processors distinct: the radio control processor (CP), the application processor **inside C5** (radio AP), and the Android application processor in the goggles.

- **Radio side, O4 Pro:** the CP takes a loan descriptor from queue 0. Two services publish descriptors on queues 4 and 5. Each identifies a buffer base, offset, and valid length. A software control copied fragments in order. The hardware job output remains unverified.
- **Android side:** the primary liveview graph reads internal C5 interface 3, bulk IN `0x84`, into a host buffer. `WLVDEC` expects framed Annex-B AVC or HEVC before the decoder call. A USB completion gives a byte count, not a Vista record identity.
- **Missing link:** no build-matched evidence connects a radio-AP queue reader, its media service, and the device-side writer for `0x84`. Three stock packet readers found **zero correct Vista media ranges in five distinct verified payloads**. One apparent success selected unrelated ranges from the whole transport.
- **O3 comparison:** a physical menu change switched `za530_pro` to `wm1695` and restarted the modem. All six active firmware and IPC files matched the O3 folder. Interface 3 and the Android graph stayed the same. Queue 4 kept 128 descriptors of 32 bytes. The O3 queue-5 row has kind 4 with zero count and size. The Pro queue map cannot simply be applied to O3.

These findings establish neither stock Vista support nor hardware incapability. The analyzed Pro CP images have repeatable hashes, but their additive checksum differs from the signed header. See the [C5 service map](research/g3_c5_ap_service_map.md), [stock packet-reader controls](research/g3_cp_loaded_trace.md#can-the-stock-packet-readers-route-the-actual-vista-fragments-to-queues-4-and-5), and [Android decoder contract](research/g3_wlvdec_input_contract.md).

## Security: what still needs to be understood

The unresolved function is **protected Vista record plus its active session → the correct clear media bytes**. G3 must also establish or join the session, handle reconnects, and release it at shutdown. The presence of an AES routine proves none of those steps.

The conditional V1 media path requests AES-256-CTR with a 16-byte initial counter block. A 24-bit record counter does not specify the entire initial state. Offline replay verified the hardware request on test inputs. The physical engine's output and counter advance remain unverified.

Transport CRCs establish integrity of the received protected bytes. They do not authenticate a peer or authorize a media session. The required service contract is simple: accept a record and a session handle, then return the clear bytes. The service does not need to disclose a key. Keep test receipts to non-secret session identifiers, source positions, lengths, and hashes.

V1 and Goggles 2 route a session indication from MAC to HLC. G3 also routes a completed radio **control** record to HLC. The G3 policy flags we traced act on a whole transport before media reassembly. No trace binds a G3 Vista session to record 44774. [Control and session comparison](research/goggles2_pigeon_za530_reference.md#hlc-session-configuration-on-v1-and-goggles-2).

**One record can validate the media step without a whole frame.** The test needs an independently identified byte range from the same session. A supported service with an opaque session handle is one candidate. Compare its output with independent clear bytes, or with their full SHA-256 digest. Keep the record identity, bounds, and session provenance with the result.

No such comparison passed on genuine RF. The [archived scan](work/center-second-slot-pilot/scan.jsonl) of all ten `rosetta1` snapshots yielded no CRC-valid transport in its tested modes. Record 44774 belongs to another acquisition. A timestamp or a diagnostic value alone does not bind either capture to a usable media context.

`kp_match.py` compares candidate bytes with a reference supplied by its caller. Its synthetic self-test and its partial-span `VERIFIED` label do not establish a hardware result. A start code that the receiver restores is not independent evidence. CTR preserves length, and different byte sequences can have the same sum. The project needs an authorized session on G3. Even a successful V1-assisted comparison leaves the G3 cold-start problem open.

### Can the Vista or V1 supply an independent reference?

**Vista transmitter:** the firmware contains a branch for already encoded video. In the [packetizer control](work/pigeon-liveview-metadata-zkvkz953/startup-control.json), an IDR and PPS produced nothing in the initial state. An SPS produced a start packet, then the same IDR produced a frame packet.

The [boot experiment](dumps/vista-lv-boot/vista-lv-boot-20261211T055911Z/run.txt#L9-L11) ended with an empty file and stable video marked `unobserved`. An open file does not prove the radio side attached to the encoder. Vista also [produced encoder updates with V1 off](research/pilot_transport_result.md#december-11-encoder-observations-link-loss-reconnection-and-cold-start). Whether a later receiver join delivers a fresh SPS to that branch remains unknown.

**V1 goggles:** DVR video is a local re-encode. It can confirm the scene, but cannot establish the original compressed bytes. A separate ground-side packetizer preserved clear test content but discarded the original input boundaries. Inputs split `18+30` or `28+20` produced the same 48 output bytes. A different MAC record number also gave identical output.

The tested USB sender came from the **Vista** archive. We did not identify it as the retail V1 USB writer. [Eight offline controls and provenance limits](research/dji_shuttle_rndis_liveview_static.md#does-the-output-identify-an-original-radio-record).

## Paths forward, in priority order

| Path | Next piece of evidence | Decision |
|---|---|---|
| **1. Standalone VistaRX: acquisition** | Identify a continuous on-goggle producer. Prefer verified transports with integrity results and source positions, then compact grants, then raw I/Q. Require source sequence, clock, timestamps, and separate hardware and application loss counts. | Accept one uninterrupted interval across every allocation that carries a new frame. A longer file alone is insufficient. Raw I/Q also requires faster grant search. |
| **2. Same-session media: independent of path 1** | Identify a supported session owner and an independent clear reference. Compare one complete record at known bounds. | Exact agreement establishes the media step for that record. A transmitter-only experiment can establish reference availability. It cannot establish G3 session ownership. |
| **3. Stock service reuse: alternative to software demodulation** | Identify a build-matched radio-AP registration or callback from the queue reader to the `0x84` writer. Account for the buffer range, each copy or reassembly, the session owner, and release. | Use the stock path if the same Vista record and session reach it and it emits the expected clear stream. This avoids raw I/Q transfer to Android. Keep O3 and O4 Pro results separate. |

**Next bench decision:** Wait for a source that can cover a new frame, or a reference that can settle the one-record question. Another five-grant freeze alone cannot do either.

### Acceptance milestones

1. **First picture.** Assemble consecutive complete records from one acquisition. Check all applicable CRCs and the declared clear frame length and sum. Supply the access unit and its codec configuration to the local G3 decoder. Confirm a deliberate camera scene change through the eyepiece.
2. **Sustained direct video.** Measure delivered frames, latency, backlog, and loss over time. Keep all video on the Vista RF → G3 radio → local decoder path.
3. **Standalone cold start.** Repeat from power-off with only Vista and G3. Require a fresh authorized link and visible camera video without the V1, host, or ADB. A native Vista menu entry is useful at this stage. It cannot supply any of the earlier capabilities.

The display already has a useful positive control. A **synthetic** 60-frame AVC clip reached G3 controller 0, plane 4, and completed playback. The full-screen request failed. No optical observation established visibility in either eye. [Display receipt](work/g3-stock-media-elf-zcmywomx/physical-lcd-control.json). A V1-to-G3 relay can display a scene but cannot close either direct-RF blocker.

**Offline reproduction:** replay the accepted `02.iq` capture from the repository root. No device is necessary.

```sh
make -C lab/native vistarx-host
work/native-vista/vistarx_host replay work/g3-upper8-k5565lmp/02.iq
```

Expected summary: **4 verified transports, 3 distinct payloads, 1 complete record, 0 clear frames.** The [VistaRX guide](lab/README.md#install-and-run-the-command-on-goggles-3) covers the G3 executable and the non-video calibration.
