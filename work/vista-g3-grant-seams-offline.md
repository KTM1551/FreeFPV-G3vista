# Vista G3: a broken cyclic prefix inside an actual MCS-22 grant

The break at sample 202,752 cuts one OFDM symbol in `g3-vista-live16-accepted-20261211T000132Z/ant2.iq`. Its prefix and tail each fit inside a single 512-sample page. A search at every sample offset found no intact counterpart elsewhere in the file. The results do not support repair by a page permutation or one fixed ring length.

## Direct test at the grant

The archived grant starts at sample 181,535. The negative side passed three of six block CRCs with the grant-slot pilot. Neither side passed the transport CRC. This test needs no payload prediction. An OFDM symbol repeats its cyclic prefix 2,048 samples later.

The table uses 112 samples, at offsets 24 through 135 from each prefix start. The score is the magnitude of normalized complex correlation after removal of each window mean. It permits an arbitrary constant gain and phase. Coordinates count `ci16` words from file offset zero.

| Second-slot symbol | Prefix window start | Expected tail window start | Score at expected lag | Best other location in the serial view |
|---|---:|---:|---:|---|
| 1, before break | 199,127 | 201,175 | 0.99866 | Expected tail |
| 2, across break | 201,319 | 203,367 | 0.09356 | 165,706, score 0.44512 |
| 3, after break | 203,511 | 205,559 | 0.99846 | Expected tail |

For each query the search excluded its own location and 112 samples on either side. It also tested two possible lanes, the even and odd `ci16` words. Their highest scores for the broken prefix were 0.45643 and 0.33976.

The reverse search used the observed tail to find its prefix. The highest score across all three views was 0.45841. Both adjacent pairs selected their exact partners in both directions in the serial view.

The symbol clock still fits after the cut. Pilot lock or a good adjacent prefix cannot establish continuity through it. The grant has no measured gap duration or verified replacement bytes.

## Exact repeats and displaced codewords

All 23 accepted inputs matched their local `SHA256SUMS` and `iq-baseline-sha256.txt`. Exact comparison found **zero repeated 1,024-byte windows within any file**, across 30,123,031 byte starts. The comparison included overlaps and byte offsets between samples. It assigned IDs to individual byte values, then to each distinct ordered pair of adjacent half-window IDs. Each iteration doubled the window length.

All 14,720 aligned 2,048-byte pages were also distinct across the cohort. This excludes an exact copied page at a second location. Uniqueness alone cannot detect a permutation of unique pages.

A separate test used the four accepted CRC24A payloads in `grant-tb-v1-accepted.jsonl`. Each payload supplied only its own reference. The independent encoder and grant-slot channel estimate followed `lab/scripts/verify_iq_page_continuity.py`. The reference window was the central **256 samples** of each full predicted page. The search tested **every sample start** in the same raw file, in serial, even-word and odd-word views. Each reference fit in one page, regardless of its neighbors.

| Capture | Correct location before cut / tested | Later windows above 0.7 in any view / tested | Highest later score in any view |
|---|---:|---:|---:|
| `final01/rx0` | 7/7 | 0/23 | 0.4995 |
| `heldbatch01/01_pair05` | 15/15 | 0/15 | 0.4415 |
| `heldbatch01/06_pair05` | 20/20 | 0/10 | 0.4555 |
| `live16/rx1` | 9/9 | 0/21 | 0.4576 |

The weakest correct match was 0.9597. A separate check used the first qualified pilot after each cut in these four grants. At the nominal row positions, all 14 complete pre-cut rows scored above 0.990 with that pilot. None of the 22 complete post-cut rows exceeded 0.082. This check used the same 549 interior tones and allowed one complex scalar per row.

A local pilot change alone does not recover these continuations. Neither test excludes smaller pieces, other sample transforms, or samples absent from the snapshot.

## Periodicity in the saved files

A page contains 512 `ci16` words, or 2,048 bytes. Pages 80 through 559 form four regions of 120 pages each. All 23 files had high-pass peaks at the three internal boundaries, samples **102,400, 163,840, and 225,280**. The smallest peak-to-floor ratio at these 69 boundaries was 11.98 (rounded).

In all ten single-mask files, every odd word outside those four regions was zero. Inside, 1,228,232 of 1,228,800 odd words were nonzero. A permutation of intact pages from a uniformly zero-second-lane input cannot produce this layout.

The peak detector from `lab/scripts/check_mcs22_snapshot.py` used its original threshold of 8. The two grids started inside the central region, with 220 samples for the filter controls at both ends. There were 383 peaks at 11,017 page boundaries and 33 at 11,040 half-page controls. After removal of the 69 common peaks, 314 peaks remained.

For each lag of 1 through 240 pages, the test counted later peaks in the same file. It excluded targets outside pages 81–559 or on a common boundary. The best exact lag, 32 pages, predicted only 23/288 eligible peaks. The 120-page lag predicted 7/234. The MCS-22 break on page 396 had no peak at either ±32 or ±120 pages within the central region.

The four-region structure is repeatable. It does not give a ring period for the grant breaks. The test cannot exclude an intermittent wrap or an undetected transition.

For a control across the cohort, `balanced_origin` estimated the slot phase from the first central region of each file. This step uses no payload bits. The comparison required prefix correlation above 0.8 in both adjacent symbols. It used the 20 kHz DC notch and prefix offsets 24–135.

The median prefix correlation was **0.126** for 137 symbols across one noncommon peak. It was **0.995** for 1,114 symbols with no peak between prefix and tail. The counts above 0.8 were 19/137 and 1,093/1,114. At the three common boundaries, the median was 0.787 for 26 symbols. These are descriptive counts. Adjacent symbols are not independent trials.

## What the archive can locate

The local hashes establish the identity of the saved bytes. The [acquisition notes](../research/acquisition_limit.md) describe a bounded capture that stops before the USB copy. The capture reply reports one start tick and a length. The archived grant files do not supply an independent page digest from frozen memory or a producer sample index per page. Thus the evidence identifies a file-layout effect and a broken RF symbol. It does not locate the first bad page at the producer, the frozen buffer, or the transfer.

Of 87 archived grants in `burst-first-pilot-grants-v1.jsonl`, 84 had the entire 30,720-sample interval inside the four central regions. Of these, 79 had a page peak in that interval. Each of the five without a peak had at least one prefix correlation below 0.6 among its 14 nominal symbols. A weak prefix alone can also indicate an inactive interval or poor signal.

For the next acquisition, keep one grant at the established center. Preserve at least 30,720 consecutive single-channel samples from its start, plus separate samples for slot synchronization. Record the producer sample index and lane format before the snapshot stage. Use blocks no larger than 512 complex samples. Compare an indexed digest of each frozen source block with the same saved block after transfer.

A digest mismatch locates a difference after the source digest. Equal digests and a jump in producer indices locate a gap before the copy. Equal digests without producer indices still leave the origin of a break unresolved.

On an independent recorder, use hardware timestamps on every block and require zero overflows. Check the prefix across suspect boundaries. For transport acceptance, require all six block CRCs and CRC24A on one side of the same MCS-22 grant.

All measurements above used archived G3 files. No source or capture file changed.
