# Secondary candidate live tests

Host: macOS 27.2, build **26B5112a**, Apple Silicon. Probe executables are arm64; the retained system-cache comparison is arm64e. Xcode 27.0, SDK 27.0, and compiler identity are recorded in [probe-manifest.json](probe-manifest.json).

Several new AppKit entry points are usable on an application's own objects. The tests establish receiver-local state and object accessibility. They establish no new foreign-window control, animation quality, gesture behavior, capture benefit, or lower latency.

| Candidate | Tested result | Still untested |
| --- | --- | --- |
| NSWindow resize-anchor content view | Checked getter/setter ABI; supplied child NSView round-tripped by identity and original restored. Own window remained invisible with window number −1. | Visible anchor rendering, layout benefit and timing. |
| Own-window size-only animation flag | Checked BOOL ABI; toggled, read back and restored on the NSWindow's actual auxiliary object. | Its effect on an animation or resize path. |
| New AppKit touch-drag declarations and recognizers | Touch-drag selectors match captured ABI. Three new recognizer subclasses construct through the public initializer, attach to an own unwindowed NSView, and detach. | Input recognition, drag sessions, global hooks and advantages over public recognizers. |
| SwiftUI `windowResizeAnchorContent()` | Live symbol resolves; normal `import SwiftUI` typecheck fails with “no member” in installed SDK. | Correct private binding/opaque modifier ABI and actual rendering. |
| Gestures options and plural-region contracts | Four representative option getters resolve. Earlier static evidence proves Stage Manager strip array storage/equality. | Getter invocation, value layout, option semantics and live recognition. |
| Animation advancing callbacks | New initializer symbol resolves. | Constructor/closure ABI, ownership, callbacks and scheduling benefit. |
| Hosted obstruction/fence/spring/sizing metadata | Three representative initializer/modifier/update symbols resolve. | Client admission, Swift calls, fences, shell behavior and timing. |
| Screenshot-population helper | Symbol resolves. | Instance construction, input screenshot, capture access and helper behavior. |
| Remote-device corner radii | Two representative initializers resolve. | Descriptor acquisition and rendering; these do not establish application-window border geometry. |

[candidate-matrix.json](candidate-matrix.json) contains exact status and limitations for each row. All twelve selected private Swift symbols resolved through `dlopen`/`dlsym`; none was invoked with an invented ABI. Missing normal SDK declarations do not prove that a correctly established private binding is impossible.

The AppKit helper calls only ABI-checked Objective-C methods on an own hidden NSWindow/NSView. The recognizer helper uses a separate own unwindowed NSView. No window was ordered, input event generated, drag session started, global gesture enabled, setting changed, or foreign app window used. A 30-second subprocess deadline bounded each disposable helper; successful completion and returned state established the results, not elapsed time. Both helpers exited normally and emitted no stderr. The Objective-C builds passed `-Wall -Wextra -Werror`.

## Retained evidence

- [OwnAppKitProbe.m](OwnAppKitProbe.m), [runtime-results.json](runtime-results.json), [run-result.json](run-result.json): anchor and flag calls, selector checks and twelve symbol lookups.
- [OwnRecognizerProbe.m](OwnRecognizerProbe.m), [recognizer-results.json](recognizer-results.json), [recognizer-run.json](recognizer-run.json): class, initializer, own-view attachment and detachment tests.
- [SwiftUIAvailabilityProbe.swift](SwiftUIAvailabilityProbe.swift), [swiftui-typecheck.stderr.txt](swiftui-typecheck.stderr.txt), [compile-results.json](compile-results.json): exact normal SDK typecheck failure.
- [probe-identities.json](probe-identities.json): source and executable SHA-256 identities. Compile/run stdout and stderr files retain complete output.
- [Prior candidate triage](../../omniwm-opportunities/triage/candidates.json) and [static Ghidra findings](../../omniwm-opportunities/ghidra/FINDINGS.md): declaration evidence and independently traced receiver ownership.

The strongest established capability here is access to the new own-window anchor state. A visual own-window test would be needed to establish a rendering benefit. The new recognizers are constructible, but public recognizers remain a supported alternative until a distinct useful private behavior is demonstrated. The remaining candidates are runtime-available research leads, not evidence-backed changes to OmniWM's current implementation. No OmniWM or snapshot files were changed.
