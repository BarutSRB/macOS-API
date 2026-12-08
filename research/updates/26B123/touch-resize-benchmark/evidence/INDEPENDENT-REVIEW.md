# Independent Codex review: temporary touch-resize benchmark

Verdict: accepted for the bounded fixture comparison. No confirmed correctness or statistics blocker remains. This review covers the retained source, successful capability calibration and timed run, not a physical touchscreen, arbitrary foreign touch transport, heavy apps or display presentation.

## Inputs independently checked

- Current `source/BenchCommon.h`, `BenchFixture.m`, `BenchController.m`, `run.py`, and `build.py`.
- `build-02/build.json` and both actual executable SHA-256 values.
- `calibration-01/results.json`, the failed equivalent-geometry check, and its frozen sources.
- `calibration-02/results.json` and context: eight exact grow/shrink controls after relocating only the fixture's sentinel.
- `run-01/results.json`, `run-01/context.json`, `analyze.py`, and `summary.json`.

Timed-run results SHA-256: `b2413449f141f5aa8800144ace352fdd2f70b6e1bf83fb40bf908f6254fb30ae`.

Summary SHA-256: `5fc237a15682f01cb89b9e01f275fb2c8fb188d442baa6c22099d0cbe8c2a3a2`.

The run context's five source hashes match the retained source files. Both recorded binary hashes match the actual `build-02` executables. The fixture source SHA-256 is `b3d5f02f4afa35cb1ba79b91eeb5dd73424cf23ae9cbb0081bc701a2e25525ad`.

## Capability and methodology checks

The private Objective-C method declarations match the current runtime encodings. Work is dispatched to each helper's main thread. Right-edge width-only changes use direction 0 and correct native window-coordinate points. Full gesture sessions invoke begin/change/end; the active-step route begins once per block and ends before other routes. Native setter timing sums actual intercepted calls; exactly one was recorded for every timed operation. Outer invocation timing now captures ticks before conversion, avoiding an extra conversion inside the full-session interval.

The first capability calibration requested width720 but observed649. Target right edge829 lay one point before the adjacent sentinel's left edge830. Current static code contains `_resizingShouldSnapToWindows`, `snappingInfoWithWindowNumber:`, `snapFrame:forResizingWithNewFramePointer:rectEdge:` and `snappedEdges` on the frame-computation path. Moving only the new fixture's sentinel vertically removed the interference; no size tolerance, API parameters or permission state was relaxed. That focused control is consistent with interactive snapping, not a SIP-denial result.

The successful calibration verified all eight AX/native/full-touch/active-touch grow and shrink operations with strict native frame, content, draw and independent WindowServer bounds. The timed run also passed its own eight-operation capability gate.

I independently checked all **704 recorded samples**: **640 timed and 64 warmups**, with 160 timed samples per route. Every sample has exact expected frame620/720×450 at180,240; content and forced draw620/720×418; matching WindowServer sizes and origin; unchanged sentinel geometry; a positive native setter duration; one native setter call; and the expected live-resize lifecycle flag. All AX errors are zero. The four cyclic route orders place each route in every block position once; each block contains four warmups and40 timed operations.

## Independently reproduced statistics

I recomputed every stored invocation, instrumented target-setter, command-roundtrip and harness-verification summary from the raw samples, including median, nearest-rank p95/p99, minimum and maximum. They match `summary.json` exactly.

| Route and measured boundary | Median invocation, ms | p95, ms |
| --- | ---: | ---: |
| External AX size setter, including its external request | 0.446313 | 0.602792 |
| Owner-local public native frame setter | 0.327667 | 0.412208 |
| Owner-local active direct-touch update | 0.296333 | 0.385542 |
| Owner-local full direct-touch begin/change/end | 0.512750 | 0.653625 |

The active touch invocation returned about0.150ms sooner than the external AX invocation in this fixture. This **does not isolate0.150ms of AX transport cost**: target native-body medians also differ between the routes, and live-resize state changes the surrounding application path. Per-sample invocation-minus-instrumented-native-body median is0.127271ms for AX and0.013083ms for active touch. These are instrumented residuals, not an isolated Mach transport benchmark.

Full gesture setup/change/teardown took more invocation time than the external AX setter. The owner-local public setter was already available, and also returned sooner than external AX here. No ratio establishes a new universally faster resize engine or a substitution OmniWM can make against arbitrary apps.

The approximately6.86ms harness-verified medians include Python pipe transport, forced app redraw/state queries and WindowServer publication polling. They are not input-to-pixel or display presentation latency, and do not demonstrate a visible smoothness improvement.

## Ownership, cleanup and limits

The controller and fixture are distinct processes (43314 and43313), with genuine windows341 and342. The controller had AX trust; the recorded host was macOS27.2 build26B123 with SIP enabled. Both helpers acknowledged quit and exited0. The source uses only newly created fixture windows and no synthetic system input, injection, global permission changes or user-window mutation. No Swift compiler or OmniWM build is involved.

The controller's own NSApplication did not contain the fixture's NSWindow. That is an ownership observation, not a universal API-access test or proof of SIP denial. Touch calls succeeded because the fixture cooperated by invoking methods on its own window. No outbound arbitrary foreign-window touch transport or batch-resize API was demonstrated.

I did not run helpers, builds, timings or further live probes. All review work was read-only apart from this record. The earlier source review corrected counterbalancing and nested timing-conversion issues before the timed run; both corrections are present in the measured source.

## Final durable candidate acceptance

Final report: `/Users/barut/macOS-API-Research/research/updates/26B123/touch-resize-benchmark/README.md`.

Accepted report SHA-256: `7552486622f5a8ac9c94c6050a8c61b9af21362f3624ea6e3934e514a46ed611`.

Final curated finding: `/Users/barut/macOS-API-Research/knowledge/curated/touch-resize-benchmark-26B123.json`.

Accepted curated SHA-256: `7b9af746da6cfc47399258aa9fc36cc62ae581a2e479e8a215f266eb5abbddb5`.

Verdict: accepted. The final report and curated record preserve the measured invocation boundaries, owner-local touch execution, absence of demonstrated arbitrary foreign-window or batch authority, and lack of a display-latency result. The0.150ms difference is explicitly not treated as isolated AX transport cost or an OmniWM speedup. The private methods' SIP-not-required finding is explicitly scoped to successful owner-local calls in the tested context; it is not represented as foreign-window authority.

All eight curated evidence references have valid LF line ranges. Thirteen decisive durable evidence files (raw results/context, summary, analysis/source recipes, both build records and both calibrations) match their reviewed scratch inputs byte-for-byte. Both standalone build records contain successful compiler exits and empty stderr. No final report or source correction is required by this review, and no benchmark was rerun.
