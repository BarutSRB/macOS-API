# Temporary touch resize versus external AX benchmark, 26B123

**The actual direct-touch resize handler works inside its owning app with SIP enabled. Its steady update call returned sooner than external AX in this lightweight fixture; a full begin/update/end cycle took longer. This does not establish a touch-based foreign-window shortcut for OmniWM.** The successful touch calls were executed by the disposable target app itself. Benchmark files and executables stayed outside the OmniWM checkout.

## Measured results

macOS **27.2 build26B123**, SIP enabled, AX-trusted ordinary controller; optimized **arm64 Objective-C** helpers using current arm64e system frameworks. No Swift compiler was used. The target was a genuine titled/resizable NSWindow subclass with a lightweight drawing view. Each route had **160 timed samples**, split into four counterbalanced blocks of40, with four warmups per block: **640 timed +64 warmup writes**, plus eight preflight writes. Width alternated **620↔720**, frame height450, content height418; position remained fixed. [Context](evidence/run-01/context.json), [full retained observations](evidence/run-01/results.json), [statistics](evidence/summary.json).

| Route / timed boundary | Median | p95 |
| --- | ---: | ---: |
| External public AXSize setter, including its external request | **0.446 ms** | **0.603 ms** |
| Public native setFrame:display:, inside owner | **0.328 ms** | **0.412 ms** |
| Private touch changed handler, inside owner after begin | **0.296 ms** | **0.386 ms** |
| Private touch begin + changed handler + end, inside owner | **0.513 ms** | **0.654 ms** |

These are call durations with different ownership boundaries, not interchangeable external APIs. The steady touch handler returned about **0.150 ms sooner than external AX** in this fixture. That difference is not isolated AX transport cost: instrumented native setter-body medians also differed (AX0.321ms, native0.327ms, touch-step0.283ms, full-touch0.266ms), and touch establishes a resize lifecycle. There is no basis for claiming a corresponding OmniWM speedup.

All methods reached the harness's verified native/content/draw/CG geometry at median **about6.86–6.87ms** from request start. That measurement includes Python pipe communication, forced drawing/state requests and repeated WindowServer publication queries. It is neither physical touch latency nor input-to-pixel presentation, and must not be advertised as display performance. Round medians, tails, query counts and exact statistic definitions are in the JSON. No browser, heavy content or multi-app batching performance was measured.

## What actually ran

The owner-local native route calls public `NSWindow.setFrame:display:`. The touch route calls exactly runtime-encoding-checked methods:

- `_beginResizeWithDirection:locationInWindow:forDirectTouch:` with direction0 (right edge), local point `(oldWidth,height/2)`, directTouchYES.
- `_resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:` with directTouchYES, point `(newWidth,height/2)`, delta `(newWidth-oldWidth,0)`, modifiers0.
- `_endResizeForDirectTouch:YES`.

The full-cycle mode invokes all three per write. The steady-step mode begins once before a block, performs warmup and timed changed calls, and ends after the block. No recognizer, hardware touchscreen or system input event was exercised. [Fixture source](evidence/source/BenchFixture.m), [shared clocks/protocol](evidence/source/BenchCommon.h).

A distinct controller process caches the genuine target AX element by its window ID, prepares each AXValue outside the timer, and times only `AXUIElementSetAttributeValue(AXSize)`. It reports independent `CGWindowListCopyWindowInfo` geometry and validates target/sentinel ownership. The controller's own `NSApp.windowWithWindowNumber:` returned nil for both foreign windows and its local window count was0. That is an ownership observation, not a SIP denial or an attempted foreign touch resize. No nil or wrong-object selector dispatch was counted as success. [Controller source](evidence/source/BenchController.m).

For every timed and warmup write, the driver required the requested native frame, content frame/bounds, actual drawn bounds and independent WindowServer size/origin to agree; one instrumented native setter call occurred and drawing advanced. The second fixture window's geometry stayed unchanged. No failure or clamped operation entered the timing statistics. [Driver](evidence/source/run.py), [analysis recipe](evidence/analyze.py).

## Calibration, controls and interpretation

The first calibration passed AX and native grow/shrink, then touch growth to720 produced649. Native/content/draw/CG all agreed on649. The target's right edge stopped at829, one point before the adjacent sentinel at830. Timed sampling was stopped. [Failed result and diagnostic](evidence/calibration-01/results.json), [selected exact fixture actions](evidence/calibration-01/fixture-actions.jsonl), [original source](evidence/failed-calibration-source/BenchFixture.m).

Moving **only the disposable sentinel** from `(830,240)` to `(180,800)` removed that spatial interaction. The target remained `(180,240)`. All eight strict grow/shrink preflight cases then passed, followed by the separate final run's eight preflight checks and all704 sampled writes. Touch method arguments, requested sizes and acceptance checks were unchanged. [Successful calibration](evidence/calibration-02/results.json). This is consistent with the native interactive snapping path; direct-touch resizing has gesture policy beyond a bare geometry setter. It is not a transparent arbitrary-frame replacement.

Two standalone clang builds used `-arch arm64 -O2 -g -fobjc-arc -fblocks -Wall -Wextra -Werror`, without warnings or failures. Both builds' commands, source/binary hashes and compiler identity are retained. [Final build](evidence/build-02/build.json), [first build](evidence/build-01/build.json), [rebuild recipe](evidence/source/build.py). Original binaries and full logs remain temporary task scratch, not installed apps. Calibration and benchmark fixture/controller processes all acknowledged quit and exited0. No user windows, settings, SIP state or OmniWM source/build were changed.

## What this means for OmniWM

Touch resizing is real and its owner-local changed-handler invocation is cheaper than the external AX call in this measurement. **The target app must execute it on its own NSWindow.** A foreign window ID or AX element is not that receiver, and this test found no new outbound foreign-window or batch-size contract. Calling these methods in a helper does not make them execute inside an unrelated application.

Keep the existing external AX route unless a permitted, successful external transport or app-cooperation mechanism is separately demonstrated. This benchmark supplies no product patch, arrival-date claim or SIP-disable requirement. Private touch handlers worked in their owner with SIP on; that result must not be relabelled as foreign-window authority. The current database retains this tested build/caller context and the preceding static trace separately.

## Independent review and retained evidence

The independent reviewer checked the final source, exact ABI, clocks and call boundaries before execution, identified timer-conversion overhead and counterbalancing details (corrected before build), and checked calibration/geometry equality. It then independently reproduced every summary statistic and verified source/binary hashes, all704 sampled geometry observations and normal cleanup. It also corrected interpretation of the0.150ms difference: native work differs too, so that number is not isolated AX transport overhead. The final review record is retained with this evidence.

Reproduction creates a new temporary build directory with `python3 -B evidence/source/build.py --output /absolute/new/build`, then runs `python3 -B evidence/source/run.py --binaries /absolute/new/build --output /absolute/new/run --rounds 4 --count 40`. The script refuses an unexpected build/SIP context, missing AX trust, a running OmniWM or geometry mismatch. Read the source and then-current method encodings before intentionally replaying private handlers. No automatic rerun or watcher is installed.
