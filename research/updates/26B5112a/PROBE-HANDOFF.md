# Resume broader OmniWM API probes

Saved 2026-10-14. **The user's objective is to find anything useful from newly observed macOS APIs across OmniWM: launcher, shell, gestures, overview, focus, animation, displays, capture, and other existing features. Resizing is only one candidate area. Do not make it the main investigation again.**

This is a handoff for a future explicitly requested probe session. Saving this file did not start more probes or authorize product changes.

## Context and evidence to reuse

- Runtime comparison: **macOS 27.2, 26B5101f → 26B5112a, arm64e shared cache**. Disposable compiled probes were arm64. The last live check found **SIP enabled** and AX trust available; recheck rather than assuming this in another session.
- Developer environment recorded in the capture: Xcode 27.0 build 27A5209h, SDK 27.0. A runtime export does not guarantee a normal SDK declaration or importable Swift module.
- OmniWM source inspected at `b9c8d150` on `main`. Re-read current source before proposing integration; existing behavior may have changed.
- Read the root [AGENTS.md](../../../AGENTS.md), then the [ranked broader assessment](BROAD-API-OPPORTUNITIES.md). It contains current-source links and existing alternatives for each candidate.
- [Complete demangled export delta](omniwm-opportunities/triage/exports-demangled.tsv), [indexed export evidence](omniwm-opportunities/triage/exports-index.jsonl.gz), and [authoritative change records](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/changes.jsonl.gz). Record numbers below are 1-based records in that comparison.
- [Own-object live results](live-investigation/other-candidates/README.md), [deep Ghidra findings](live-investigation/ghidra/FINDINGS.md), [WindowManagement client access](live-investigation/windowmanagement/README.md), and [controlled resize results](live-investigation/resize/README.md). Reuse saved identities, dossiers, sources, and projects before repeating analysis.

## Probe queue

All rows remain **unproven for useful OmniWM integration**. The priority ranks promising research, not known working features.

| Priority / candidate | Already established | Next bounded probe | Evidence needed to call it useful |
| --- | --- | --- | --- |
| **1. Dark app icons** — `IntelligenceFlowShared.IconServicesAppIconResolver.darkAppIconPNGData(forBundleIdentifier:) async -> Data?`; record 8697 | New declaration explicitly returns optional dark-icon PNG data. Current launcher uses ISIconFactory/NSWorkspace without an explicit dark variant in the inspected path. No invocation tested. | Establish a correct typed/private binding and async ownership contract. Request icons for a few known installed bundle IDs; decode returned PNGs and compare with existing icon output at matched size/appearance. | Ordinary-client access works; usable images arrive; they provide a distinct dark variant or other concrete improvement over current output. Record nil/error cases and required permissions. |
| **2. Native HUD / island geometry** — `MenuBarClient.HostedObstruction.rect(for:in:)`, takeover obstruction/inert-pill regions, springs, optional fence; records 8773/8774/8779/8790/8815/8818 | Declarations confirmed; representative symbols resolve. No system HUD state subscription or external read established. | Trace the actual client admission/subscription and producers. Try a read-only ordinary-client query where the contract is established; compare genuine returned geometry with own shell/notch layout. | Real system state is available and solves a specific coexistence/placement problem. Local synthetic objects or zero rectangles alone do not satisfy this. |
| **3. Gesture arbitration/contact dropout** — four Gestures options; records 2114/2153/2175/2225 | Ghidra establishes option getter constants, not live recognition behavior. OmniWM already derives raw centroid movement and exposes gesture settings. | Establish the recognizer configuration/ownership contract, then compare owned-input sequences for lost contacts or competing recognizers against current handling. Keep global native gesture interference out of the first probe. | A reproducible useful behavior beyond current recognition, with correct begin/update/end/cancel handling. Raw movement availability alone is already covered. |
| **4. Animation lifecycle** — `AnimationKit.InProcessAnimationManager` callbacks `didStartAdvancing(CAFrameRateRange)` / `didFinishAdvancing`; records 486–493 | New initializer symbols resolve. Current per-screen CADisplayLink and CAAnimation completions already cover scheduling/lifecycle. No callbacks or performance tested. | Establish the typed initializer and closure lifetime/executor contract. Animate an owned surface and record callback order, frame-rate requests, idle behavior, and cancellation. | Demonstrated coordination or a measured scheduling/power benefit over the existing path. Symbol availability or a callback firing alone is not an improvement. |
| **5. Launcher search-action metadata** — `OmniSearch.GlobalResponse.appIntentData`, `OmniSearchTypes.LLMSearchResultList.appIntentData`; records 9178/9340 | New properties return optional `PegasusAPI.Apple_Parsec_Siri_V2alpha_PegasusAppIntentData`. Third-party search access and action execution are untested. | First establish access to genuine search responses; inspect returned metadata safely. Trace how an action is identified and executed before attempting any action. Start with a harmless owned action if execution is separately requested. | Useful action metadata for actual launcher results, plus a correct permitted execution route if action launching is the goal. A metadata getter is not an execution API. |
| **6. Native own-view touch/drag** — new document-icon/window-move/split-divider recognizers and touch-drag declarations; AppKit records 20244–20507, C drag exports 78/79 | Three recognizers construct, attach to an owned NSView, and detach. Actual events, drag sessions, and lifecycle semantics were not tested. | Pick one concrete missing Overview/tab/shell interaction. Use an owned visible test view to check relevant input, cancellation, drag completion, and cleanup against existing public/current handlers. | A distinct interaction or lifecycle improvement, with actual events and no stale gesture/window state. Construction alone is insufficient. |
| **7. Several native gesture activation regions** — Stage Manager/Campo/Notification Center configuration changes | Old/new Ghidra proves array storage/equality. Native recognizer access and system arbitration remain unresolved. | Verify whether ordinary code can participate in native recognition and whether multiple regions add a coexistence capability beyond current monitor selection/clipped hit paths. | A real native arbitration/integration benefit, not merely an array of rectangles OmniWM can already represent. |
| **8. Exposé selection/dismiss reasons** — records 11521/11524 | Cases and XPC wrapper observed. Current Overview already separates selection/cancellation; no native event subscription established. | Look for an actual accessible notification/subscription and trace focus handoff. Begin with read-only observation; do not infer a subscription from the value wrapper. | Useful native overview state/focus coordination that current observation lacks. |

## Important interpretation limits

The four gesture options belong to **different types**:

- `PanComponentV2.Options.ignoreFailedPoints` — raw value 2.
- `EdgePanComponent.Options.disableBackProjection` — raw value 2.
- `ScrollPanComponent.Options.preferNonAcceleratedScrollingDelta` — raw value 4.
- `GestureRelationOptions.requiresCommonEvents` — raw value 1.

Do not combine these as one option set. The inspected getters store results through Swift's **indirect result pointer in x8**; they are not plain C integer-return functions. Do not call mangled Swift symbols using guessed C function pointers. Getter constants do not prove gesture semantics.

Use the [newer getter instruction evidence](live-investigation/ghidra/gestures-option-evidence.json) and the deep Ghidra findings for these constants; the earlier own-object candidate matrix predates that trace. Complete type layout/initializer contracts remain unresolved. The exact tested recognizer classes were `NSDocumentDragButtonIconDragGestureRecognizer`, `NSDocumentDragButtonWindowMoveGestureRecognizer`, and `_NSSplitViewDividerPanGestureRecognizer`.

Own AppKit anchor/animation-flag roundtrips prove receiver-local state only. The private SwiftUI `windowResizeAnchorContent()` symbol resolves, but normal SDK typechecking reported “no member.” Three recognizer objects were tested without input. Native stage access works, but this host returned zero geometry; the stage API existed in the older build.

The resize work is retained as supporting evidence, not the main queue: normal foreign AX clamped to 600×432, local NSWindow methods accepted smaller native content, and changing the new tiling metadata did not change ordinary AX enforcement. Fixture setter timings are not browser timings or screen-presentation measurements. Visual scaling was stopped before a live transform probe; only ABI disassembly was saved under [visual-scaling](live-investigation/visual-scaling/).

## How to work through the queue

1. Confirm the installed build, framework identity, current OmniWM owner, and existing supported solution. If the build differs, scope conclusions to the tested build; capture only when requested.
2. Select one candidate and define its useful result before building a probe. Resolve only the relevant missing ABI/access/ownership facts. Reuse existing Ghidra evidence and export results before closing a session.
3. Prefer disposable owned helpers/windows. Preserve raw snapshots and original notes. Do not alter OmniWM, the running WM, other user apps, protections, or settings as archive maintenance. A research result does not authorize integration.
4. Save each attempt under `research/updates/<tested-build>/probes/<candidate>/`: source, exact commands, stdout/stderr, exit status, macOS/build/architecture, framework UUID/hash, any required permissions, actual observations, and cleanup/restoration status. Failed or unavailable probes remain useful evidence.
5. Record a concise verdict: **usable with demonstrated benefit**, **callable but no added benefit**, **access/binding blocked**, or **unresolved**. Separate API return, observed state, rendering/input behavior, and measured benefit.
6. Stop that candidate when its bounded question is answered or a specific unresolved dependency is identified. Register new notes in `research/metadata.json` and run `./tools/api-history index`; preserve negative results so another session does not repeat them blindly.

Suggested results table for each probe: candidate; build/framework identity; binding/access; actual behavior; comparison with current OmniWM; verdict; evidence path; cleanup.

## Prompt to resume in a new session

> Read `AGENTS.md` and `research/updates/26B5112a/PROBE-HANDOFF.md` in my Desktop `macOS-API-Research` folder. Probe the broader new API candidates for concrete OmniWM usefulness, starting with dark app icons. Reuse the saved evidence and test one candidate at a time. Keep the scope across launcher, shell, gestures, overview, animation, and other features; don't focus mainly on resizing. Save results and distinguish availability from demonstrated benefit. Do not change OmniWM source or the running window manager as part of this research.
