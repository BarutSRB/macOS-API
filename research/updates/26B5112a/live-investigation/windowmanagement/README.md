# Live WindowManagement access investigation

Tested 2026-10-14 on macOS 27.2 build 26B5112a, arm64e. Disposable locally compiled Objective-C helpers ran as ordinary executables. This investigation changed no OmniWM source, system protections, settings, native tiling state, or user application windows.

**Result:** the new constraint value works locally, but the tested client/model/snapshot paths did not obtain another application's constraints. An ordinary client can read existing stage metadata. On this host that metadata contained zero rectangles and style 0, so it was not a usable replacement for current display work-area geometry. This is bounded evidence about the inspected paths, not proof that all possible foreign-window reads are unavailable.

## Confirmed observations

| Probe | Observation | Meaning and limit |
| --- | --- | --- |
| Runtime declarations | `_WMWindowConstraints`, `_WMWindow`, `WMWindowPropertySnapshot`, `WMClientWindowManager` exist; live type encodings match the captured constructor/getter contracts. | Establishes the exact local ABI. Does not establish foreign access. |
| Local constraint copy/archive | Minimum 600×400, maximum 1600×1000, preferred 900×650 survived a distinct copy and 314-byte secure archive/decode with equality preserved. | The metadata value and serialization work. These are synthetic values, not measurements of another app. |
| Ordinary client stage read | `WMClientWindowManager.stages` lazily established a `BSServiceInitiatingConnection` with a `BSXPCServiceConnectionProxy<WMXPCServerInterface>` and returned two `WMStage` values. `stageFrames` returned two rectangle values. | Confirms this read-only service path works for the probe on this host. Does not establish a foreign window-property subscription. |
| Client-owned caches | `_activeWindows` and `_cachedWindowIdentifierToWindowSnapshot` were nil, read on the client's serial queue. | No foreign-window constraint snapshot was present in the tested client. |
| Identifier-only objects | A real disposable target's PID/window ID were verified through Core Graphics. Local `_WMWindow` and `WMWindowPropertySnapshot` objects initialized with its persistent identifier retained that string but returned nil `windowConstraints`. | Matching an identifier does not make these constructors perform a foreign lookup. Persistent identifier and server `windowIdentifier` equivalence is not assumed. |

The target identity for the successful identifier probe was PID **15119**, window **314**, persistent identifier `E11B98C1-7735-40EC-AE70-42A66150E89D`. Root-owned target changes and native/AX resize experiments are documented separately under [resize](../resize/). No target setters were invoked by these helpers.

## Stage geometry and existing API status

The successful geometry read returned the following raw values; no coordinate conversion or semantic meaning for style 0 is assumed:

| Value | Frame `(x,y,width,height)` | Safe/visible frame | Style/scale |
| --- | --- | --- | --- |
| `WMStage`, numeric key 1 | `(0,0,0,0)` | safe area `(0,0,0,0)` | style 0 |
| `WMStage`, numeric key 4 | `(0,0,0,0)` | safe area `(0,0,0,0)` | style 0 |
| `NSScreen`, display 2 | `(0,0,2560,1440)` | visible frame `(0,0,2560,1440)` | scale 2 |
| `NSScreen`, display 3 | `(2560,1440,1920,1080)` | visible frame `(2560,1440,1920,1080)` | scale 1 |

`WMClientWindowManager.stages`, `stageFrames` and `WMStage.frame`, `safeArea`, `style` already exist in [26B5101f declarations](../../../../../snapshots/27.2-26B5101f-arm64e/ObjC/WindowManagement.txt), lines 35–36 and 54–70. This is **existing supporting access**, not an API added by 26B5112a. It may help investigate native-stage coexistence if its producers/consumers and active-state values are established. No Stage Manager setting or native tiling state was toggled in this test, and the zero values do not establish behavior in other states.

In the final helper run, its first stage read took 35.143 ms and a subsequent `stageFrames` read took 0.296 ms. Those are two observed metadata-query durations in one process, including connection setup for the first call; they are not resize latency, presentation latency, or a general benchmark.

## Constraint metadata scope

The deeper current-build AppKit trace identifies the producer as `NSWindow(NSFullScreen)._setTileMinSize:tileMaxSize:tilePreferredSize:`. Its caller uses `_actualMinFullScreenContentSize`, `maxFullScreenContentSize`, and `_tilePreferredSize`. Consequently the new object carries **native full-screen tiling constraints** on that observed producer path. It has not been established as an ordinary-window `contentMinSize` or missing AX-minimum replacement. Even successful foreign snapshot access would require checking that relevance. See the [AppKit producer callsite scan](../ghidra/AppKit-constraints-callsite-scan.json).

The current static/runtime ownership trace shows `_WMWindow` construction registering a process-local strong-to-weak model map; it does not retrieve a foreign model. Client stage reads use the traced `retrieveStagesWithReply:` operation. No established read-only foreign-constraint RPC appeared in the inspected server protocol; the other inspected operations concern transactions, key/main proposals, or bridged management operations. Those were not invoked. See [resolved WindowManagement call edges](../ghidra/windowmanagement-resolved-calls.json).

## Reproducible artifacts and corrected probe failures

- [Runtime helper](runtime_introspection.m), [live declarations/IMP mappings](runtime-introspection.stdout.json), and [invocations/status](runtime-introspection-invocations.json).
- [Local metadata helper](local_constraints.m), [copy/archive observations](local-constraints.stdout.json), and [invocations/status](local-constraints-invocations.json).
- [Latest client helper](client_read.m), [stage/screen/cache observations](client-read-geometry.stdout.txt), and [latest client/identifier invocations](geometry-and-identifier-invocations.json).
- [Target identifier helper](identifier_read.m) and [successful target-specific observation](identifier-read-cg.stdout.txt).

An initial helper successfully read stages but then trapped with SIGTRAP when it called the private connection getter on the main thread. The getter belongs to the client's serial queue. The corrected helper moved only its own connection/cache inspection onto that queue and completed with exit 0; no sleep or retry interval was added. The [initial source](client_read-main-thread-connection.m), [initial events](client-read.stdout.jsonl), and [exit status -5](client-read-invocations.json) are retained. The [queue-corrected cache-only source](client_read-cache-only.m), [events](client-read-queue-owned.stdout.jsonl), and [exit status 0](client-read-queue-owned-invocations.json) are also retained. This helper error was not an access-denial result.

The first identifier-verification helper passed an Objective-C number array to the low-level Core Graphics window-ID-array API and obtained no matching target. The corrected helper used `CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow, targetID)` and verified the existing target immediately. [Initial source](identifier_read-description-array.m), [failure status](identifier-read-invocations.json), and successful logs remain separate; the initial mismatch was not evidence that the target or framework was inaccessible.

Every execution was supervised by a 20- or 30-second external-operation deadline. None exhausted its deadline. A deadline would terminate only the disposable helper and be recorded as failure; elapsed time was never treated as successful readiness.

Stop boundary: live ABI checked; local value/copy/archive confirmed; traced ordinary stage access exercised; stage geometry compared with public display geometry; target-identifier local reads exercised; actual client cache state inspected; foreign constraints remain unestablished. No speculative transaction or global mutation was attempted.
