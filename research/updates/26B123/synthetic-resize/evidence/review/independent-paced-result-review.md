# Independent review of external synthetic resize measurements

Verdict: accepted as a valid, bounded external resize comparison on macOS 27.2 build 26B123 with SIP enabled. Synthetic mouse input can cause an ordinary AppKit window in another process to resize. Neither tested transport is faster than the paired AX baseline. No OmniWM product change is justified by these measurements.

| Transport / operation | Timed samples | Median ms | p95 ms | Median / paired AX |
| --- | ---: | ---: | ---: | ---: |
| Public PID: AX size setter | 120 | 0.55329 | 0.64846 | 1.00x |
| Public PID: complete paced gesture | 120 | 18.49575 | 24.87296 | 33.43x |
| Public PID: held gesture update | 120 | 3.44458 | 3.86912 | 6.23x |
| Private SLEvent PSN: AX size setter | 120 | 0.48450 | 0.59171 | 1.00x |
| Private SLEvent PSN: complete paced gesture | 120 | 18.73483 | 22.27100 | 38.67x |
| Private SLEvent PSN: held gesture update | 120 | 3.35021 | 3.74837 | 6.91x |

Each run uses three cyclic route orders with 40 timed samples per route per round, plus four warmups per block. Both directions, 620→720 and 720→620, contribute 60 timed samples per route. Together the runs contain 720 timed operations and 72 warmups. All 792 sample operations and both runs’ preflight/session states passed independent validation.

The primary clock begins in the external sender and ends at the target’s actual native setter completion. Complete gestures also include the later actual live-resize end notification. Their start is captured before display-link creation/scheduling, so both display waits are charged. Held updates occur only after verified gesture startup and exclude startup/end; they are a distinct operation. Posting duration alone is not completion. Forced drawing and independent CG bounds verify acceptance; this is not a display presentation or perceived smoothness measurement.

Independent checks covered:

- Every accepted sample has the exact target frame `[180,240,width,450]`, frame-view bounds, content/frame/drawn dimensions, independent CG bounds and target PID/window identity. Sentinel native/content/draw/CG state stays unchanged.
- All sample setter deltas are exactly one. Fresh native start/end ticks follow sender start. Complete gestures have a fresh actual begin and end; held steps remain in the previously started gesture and held-session ends leave live resize.
- Each paced request contains exactly two ordered callbacks, begin/update posts, and mouse-up for full mode. Callback and subrequest timestamps preserve the expected causal order. The measured full request includes initial scheduling and frame cadence.
- Every stored ACK, native observation and CG observation exists unchanged in the corresponding raw JSONL. Metrics and nearest-rank p95 were recomputed directly from raw samples. Both current summaries match the independent recomputation.
- All 18 frozen source files match build and run context hashes; both actual binaries match build and run hashes. The 12 files in the prior independent source review match the frozen versions. Both standalone arm64 Objective-C builds exit zero; Swift was not invoked.
- Across the preflight, inactive attempt and two timed runs, all eight owned helper processes received quit and exited zero. Cursor position and final foreground PID equal their prelaunch values. The fixture is active during the timed samples; unchanged foreground throughout launch/run is not claimed.

The inactive-window trial is inconclusive: its deactivation prerequisite failed before synthetic input was submitted, and it stopped without retry. It supplies no result for resizing an inactive/background app.

Earlier fast-batch failures remain invalid for speed comparison: adjacent drag events coalesced and required Changed delivery did not reliably occur. The valid paced result does not establish direct touch delivery, universal toolkit compatibility, arbitrary window geometry, batch/group resizing, or faster pixels on screen. Private posting acceptance and SIP enabled execution do not establish a SIP bypass or a claim that every private resize API is available.

This review ran no helper build, event injection, user-app mutation or product modification. It read retained source and raw evidence and wrote only temporary review artifacts.

Reproduction artifacts:

- `verify-paced-results.py`: independent assertion and recomputation script.
- `independent-paced-results.json`: complete recomputed statistics, run checks and source/binary/raw-result hashes.
- `review-paced-source.md`: prior callback/lifecycle/permission-cache source review.
