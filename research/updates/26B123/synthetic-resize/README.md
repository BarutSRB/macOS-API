# External synthetic resize on macOS 27.2 build 26B123

External synthetic input can invoke AppKit's native resizing path with SIP enabled. It did not beat external AXSize in this controlled test. This corrects the overly broad inference that an absent foreign NSWindow receiver makes external native resizing impossible. Owner lookup and event delivery are different boundaries.

## Completed external measurements

All durations below are milliseconds, median / nearest-rank p95, 120 timed samples per route per transport. Each run used three cyclic route orders with40 timed and4 warmup samples per block:360 timed +36 warmup;720 timed +72 warmup across both transports. No samples were silently discarded.

| Route | Public CGEventPostToPid transport | Private SLEventPostEventToPSN transport |
|---|---:|---:|
| External AXSize baseline | 0.553 / 0.648 | 0.485 / 0.592 |
| One changed event within an already-held synthetic mouse resize | 3.445 / 3.869 | 3.350 / 3.748 |
| Complete display-paced down/activate/change/up gesture | 18.496 / 24.873 | 18.735 / 22.271 |

The primary clock starts in the separate controller before event preparation or AXValue construction and ends at the owning target's actual native setFrame completion. Full gestures additionally include observed native gesture end and all initial display scheduling/waits. Held updates exclude startup/end and are reported separately: the four held startups per run took18.49–21.48ms for PID and are retained individually for both transports. Submission-only duration was much shorter: PID held-event posting median0.113ms, while actual native completion was3.445ms. Enqueue time alone would give a misleading speed claim.

All396 samples per run, including warmups, and six preflight operations passed exact native frame, content frame/bounds, drawn bounds, independent CGWindow bounds/origin, actual inLiveResize state and sentinel invariance checks. Every measured change invoked the target native setter exactly once. Session startup/end states were also checked. These are lightweight owned AppKit-window measurements; forced drawing and CG publication do not measure scanout/presentation or establish performance in Electron, browsers or heavy apps. Harness verification includes process communication, forced draw and polling and is separate from the primary native-completion metric.

## The working external route

A disposable normal NSWindow receives ordinary process-targeted left mouse down/drag/up events through NSApplication and NSWindow's normal superclass dispatch. Its input instrumentation records facts and forwards to super; it has no custom event-to-resize handler. No target-side private resize command is used by the external benchmark. The target's normal resize code executes the public owner-side setFrame:display: setter.

Correct target association required CG event window field51 and the private CGEventSetWindowLocation(CGEventRef, CGPoint). Global CGEventSetLocation must precede that setter because it resets the window-local point. The right edge uses down at oldWidth+1, an activation movement to oldWidth+13, then changed at requestedWidth+13; the initial12-point movement is consumed as the drag anchor. Width620/720 and height450 are fixture-specific, not a universal resize recipe. Event number stays stable while a gesture is held. Event timestamps are nanoseconds, not raw mach ticks.

Posting all drag events together was unreliable: native dispatch sometimes merged activation and changed movements, producing Begin/End without the requested resize. An ApplicationDefined separator sometimes preserved both, but failed strict repeatable preflight. NonCoalesced flag/subtype variants did not establish a reliable fast sequence. Final tests use exactly two NSScreen CADisplayLink callbacks: down+activation, then changed+optional up. Display ticks only provide input cadence; actual receiver geometry and lifecycle determine success. No sleep, timeout increase or retry turns failure into success. Cancellation invalidates the link and attempts one owned-target mouse-up if needed and the fixture is alive.

Transport permission preflights and dynamic lookup are outside timed posting, as are equivalent AX/window caching. Each post still checks the bound target, event type/PID, retained NSRunningApplication liveness and selected PSN/function; OS permission enforcement remains in effect. The private PSN ABI is int32_t(CGEventRef, ProcessSerialNumber), passing the8-byte struct by value, not a pointer. Private return0 is not a native resize acknowledgment.

The input route changed the target fixture into the key window from the sentinel. The fixture was already active. An inactive-target trial stopped before input because deactivate did not establish the required inactive/frontmost state; that case is unmeasured. The fixture's launch temporarily activates it. Cursor coordinates remained unchanged and the original frontmost PID returned after own-fixture cleanup in both measured runs. This does not establish invisible background or concurrent multiwindow/batch resizing.

## Direct-touch delivery and other candidates

Current NSTouch private construction, NSDirectTouch37 decoding, exact Began/Moved/Ended phases and inspected IOHID serialization passed using an existing registered device without modifying it. The private touch-properties ABI is a96-byte by-value struct; the full Objective-C method encoding, device type, pixel-coordinate conversion and source hashes are preserved. Controller-local coordinate projection is explicitly distinct from unverified receiver coordinates.

The factory produced CG29 with its field110 subtype initially0; explicit110=59 yielded NSDirectTouch37 and retained its HID payload through public data serialization. CG18 also constructs a touch event, but current posting serialization has a separate WindowServer/DirectTouchEventType feature gate for its HID payload; CG29 serializes HID unconditionally in the inspected branch. No feature override was made. Public data serialization and private post encoding use different flags/versions, so the construction check does not prove transport equivalence.

Public PID and both private PSN wrappers posted the constructed touch sequence but the ordinary fixture received only the ApplicationDefined marker, no touch event, and no native resize. Private calls returned0. The exact later filter/admission reason remains unknown. This is not evidence that SIP must be disabled, nor proof that all possible direct-touch delivery is impossible. No touch latency comparison is valid for an undelivered event.

AXFrame was readable but its settable query returned kAXErrorAttributeUnsupported(-25205), false on this fixture; no write was attempted. AppleEvents can be a real owner-executed bounds route in scriptable apps: current AppKit setBoundsAsQDRect: reaches setFrame:display:. The no-prompt disposable-fixture permission preflight returned-1744; no AppleEvent read/write or prompt followed, and no speed was measured. Generic app support and script IDs cannot be assumed. Current SLSSetWindowResizeState/SLSGetWindowResizeState are8-byte unconditional1006-return stubs; no live probe or guessed ABI was used. The bounded HIServices symbol scan did not identify a proven async/batch setter; this is not a claim that no undiscovered API exists.

## Scope, evidence and reproduction

Tested host: Mac16,9, macOS27.2 build26B123, SIP enabled; current captured framework analysis is arm64e. Helpers are separate arm64 Objective-C executables built with clang -O2 -g -fobjc-arc -fblocks -Wall -Wextra -Werror; Swift was not invoked. No physical touchscreen was tested. Ordinary existing AX/input permission was used without prompts, settings/SIP edits, global input posting, cursor warps, target injection, third-party-window writes or OmniWM source/build/installation changes. The running OmniWM process gate had to be absent so it would not manage the fixtures.

Final source and build recipe: evidence/frozen-paced-13 and evidence/build-paced-13/build.json. Completed raw results/context and reproducible statistics: evidence/paced-run-01, evidence/paced-private-run-01, evidence/summary-both.json, evidence/summarize.py. The summarizer runs from evidence/ and asserts every measured geometry/lifecycle/clock value. Earlier source snapshots and selected failed calibration records are retained separately; they are not timed successes. Static identities and exact assembly are under touch-static, mouse-static, coalescing-static and alternatives. Rebuild with build.py --output NEW_SCRATCH_DIR; run benchmark.py --paced --rounds 3 --count 40 --binaries NEW_SCRATCH_DIR --output NEW_RESULT_DIR, adding --transport slevent for the private route. The driver refuses a running OmniWM or a different OS/SIP context and stops on any failed completion gate.

Independent Codex review covers final source, exact hashes, raw sample arithmetic and geometry/lifecycle evidence, then this report and the curated database addition. It does not review unrelated concurrent checkout edits or claim physical-touch performance. Claude was not retried after the earlier provider error, per the user's requested independent review path.

The bounded result is a useful external native-input capability, with no measured speed win for OmniWM. Faster behavior through app cooperation or another undiscovered transport remains possible but unmeasured. No product integration is justified by these numbers.
