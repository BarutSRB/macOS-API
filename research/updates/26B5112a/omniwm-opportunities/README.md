# What the window-management changes mean for OmniWM

Research date: 2026-10-14. Runtime comparison: **macOS 27.2, 26B5101f → 26B5112a, arm64e**. Current OmniWM source inspected at `b9c8d15053bc3785a4f7bb760e6e1c717aac7e0d` on `main`. This is an API usefulness assessment, not an implementation or latency benchmark.

The strongest new lead is better information about window size constraints. **No inspected addition establishes a way to force another app's native content below its accepted minimum, or a faster general foreign-window resize operation.** Private API status is not a reason to reject a candidate; the deciding questions are what it controls, whether OmniWM can obtain that control, and its measured behavior.

## Minimum, maximum, and preferred sizes

Think of a window reporting three pairs of numbers:

| Pair | Plain meaning | Example |
| --- | --- | --- |
| Minimum | The smallest dimensions it reports as acceptable. | 600 × 400 |
| Maximum | The largest dimensions it reports as acceptable. | 1600 × 1000 |
| Preferred | A size the producer describes as preferred. Its exact use by this framework's consumers is unresolved. | 900 × 650 |

The new `_WMWindowConstraints` packages these six numbers into one copyable, serializable object. `_WMWindow` and `WMWindowPropertySnapshot` gain a `windowConstraints` field. Minimum-size concepts already existed; this update exposes another representation and publication path, rather than inventing minimum sizes.

Ghidra confirms the constructor stores six doubles and the getters read those fields. The setter updates local model state and sends a flag consistent with dirty-property publication; the exact external dispatch target remains unresolved. Snapshots conditionally serialize the field. This supports a **constraint-reporting pipeline**. It is not a demonstrated instruction to make a foreign application ignore its limits. The client admission, permissions, and consumer of the values remain unresolved. Sources: [new declarations](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), lines 1020–1037; [Ghidra ownership trace](ghidra/FINDINGS.md#windowmanagement-ownership-and-transport), with canonical evidence IDs and raw dossiers.

If OmniWM can obtain accurate values for other apps, this might improve initial tiling decisions and avoid resize requests an app will reject. Preferred size might inform an initial layout choice, but no traced consumer proves it is a mandatory limit or a reliable default. OmniWM already caches constraints and learns accepted sizes; this is not automatically a per-frame speed gain.

## Resizing below an app's minimum

A true native resize means the app draws and lays out its content in a smaller rectangle at normal scale. A visual transform instead makes an existing surface look smaller. For example, displaying a 600 × 400 surface at 400 × 267 shrinks text and controls to roughly two-thirds size without making its native layout 400 × 267. Interaction, clipping, and fresh rendering need their own verification.

There is an important AppKit qualification: an app's declared minimum is not an immutable system-wide prohibition. Apple documents that ordinary minimum enforcement excludes the app's own `setFrame(_:display:)` and `setFrame(_:display:animate:)` calls. That does not give OmniWM another process's `NSWindow` object, and an app's own layout or toolkit may impose further constraints. App cooperation could therefore be a route worth investigating for a specific app; it is not a demonstrated universal override. [Apple: minSize](https://developer.apple.com/documentation/appkit/nswindow/minsize), [Apple: contentMinSize](https://developer.apple.com/documentation/appkit/nswindow/contentminsize).

Also distinguish the outer frame from its content: `minSize` includes the title bar; `contentMinSize` covers the content view and takes precedence. Comparing the two numbers without accounting for decoration can produce a mistaken constraint diagnosis. These are existing AppKit contracts, not newly added APIs in this capture.

The new build's inspected AppKit helper combines bounds by taking the larger minimum and smaller maximum. That intersects allowed sizes. Its new resize-anchor and animation setters do not remove this constraint processing. The focused accessibility size setter still enters AppKit's internal frame/resize helpers; unresolved dispatch stubs prevent claiming the entire enforcement path from that method alone. [Ghidra AppKit evidence](ghidra/FINDINGS.md#appkit-local-rendering-state-and-existing-constraint-intersection).

Historical [transform probes](../../../private-apis/workingapi.md), especially line 164 onward, and the separately retained [compositor investigation](../../../../../Desktop/OmniBlack-external-compositor-research-2026-09-22/FINDINGS.md) distinguish successful WindowServer presentation/bounds operations from proof that an app redraws below its native minimum. They are earlier evidence and have not been revalidated on 26B5112a. Current OmniWM has no foreign-window scaling feature.

## AppKit resize anchors and animation

The new anchor declarations refer to an `NSView` and layer context/render identifiers belonging to an `NSWindow`. In plain language, they describe rendering state used while that application's window is resized. The intended visual anchor behavior is suggested by the names and SwiftUI contract; it has not been observed in a live animation here.

Ghidra confirms the setters compare and update receiver-local state and issue an update notification. `windowManagerResizeAnimationIsSizeOnly` is a one-byte flag setter. Its body does not itself submit a frame, bypass a minimum, or make a resize faster. These contracts may be useful for OmniWM-owned panels or understanding native SwiftUI resizing; they are not demonstrated handles for changing an unrelated application's window. [Declarations](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), lines 79070–79072 and 79266–79267; [focused instructions and limitations](ghidra/FINDINGS.md).

AppKit also gains touch-dragging declarations and separates document-icon dragging from moving a window. Window-control validation gains a `sender:` argument. These are changes to an app's interaction machinery. The capture does not establish a new global input hook, a removal of document-icon dragging, or an external window resize accelerator. See [the complete AppKit declaration diff](../../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/objc-AppKit.diff).

## Exposé, Stage Manager, and gestures

| Observed change | Plain-language interpretation | Evidence limit / OmniWM relevance |
| --- | --- | --- |
| Exposé exit reasons: `selection` and `dismiss`, plus a reason-bearing exit method and XPC wrapper | The system can distinguish choosing a window from simply closing the overview. | Declarations establish the cases; exact focus effects and live XPC contract are unverified. Useful context for native overview integration, not a faster resize operation. |
| Stage Manager strip/desktop “shown by” hotkey cases | State can record that a keyboard shortcut caused the UI to appear. | Does not prove a new shortcut or globally callable control. |
| Stage Manager strip gesture region changes from one rectangle to an array; Campo/Notification Center also gain plural-region declarations | One gesture configuration can describe several separate activation areas. | Old/new Ghidra constructors and equality code prove storage and iteration over rectangles. They do not establish when multiple areas are used or a new multi-monitor feature. |
| `horizontalEdgeShow` gesture trait and Exposé direction/tag declarations | More explicit labels for gesture direction and edge activation. | Names alone do not prove a changed user-visible gesture. |
| New Gestures options such as `ignoreFailedPoints`, `failOnExceedingMaximumPointCount`, `disableBackProjection`, `preferNonAcceleratedScrollingDelta`, and `requiresCommonEvents` | Names suggest finer decisions about touch contacts, prediction, scroll acceleration, and relationships between recognizers. | These meanings are hypotheses from naming. No live recognizer test or performance claim. They do not resize app content. |

Sources: [initial update explanation](../README.md#window-management-changes), [old/new WindowManager Ghidra evidence](../ghidra/FINDINGS.md), and [ranked gesture candidates with exact export lines](triage/candidates.json). The original report supplies the old/new initializer addresses and binary identities.

New hold/release methods for a tear-off tab drag appear to let an app-client pause and resume tab-detachment handling. Ghidra shows queued handlers invoking an optional weak delegate. A generic WindowServer drag command or third-party authorization is not established. This is a potential future native-tab integration topic, rather than a native resizing solution. [Trace](ghidra/FINDINGS.md#tear-off-tab-drag-client-callbacks).

## How OmniWM currently resizes

OmniWM reads `AXMinSize` and `AXMaxSize`, caches constraints, and learns dimensions apps actually accept. For Niri, ordinary animation work reuses cached constraints; it does not enumerate these limits every frame. Declared, learned, and user-rule minima are combined. Lowering a user rule cannot lower an app's enforced minimum. Sources: [AX constraints](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXWindowService+Constraints.swift), lines 40/64; [observed sizing](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/WMController+ObservedSizing.swift), lines 9/65/134; [layout snapshots](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutRefreshController+Snapshots.swift), lines 24/158.

Existing controls already support ordinary sizing: Niri Resize Increment, Single Window → Custom (W:H), Option+Minus/Equals for container primary span, Option+Shift+Minus/Equals for window secondary span, and IPC `set-container-primary-span`, `set-window-primary-span`, and `set-window-secondary-span`. Window primary-span shortcuts are unassigned by default. Dwindle has horizontal/vertical shrink commands. These request native dimensions; none is a scaling or minimum-override setting. Sources: [sizing actions](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Input/ActionCatalog+Sizing.swift), line 85; [Niri settings](../../../../../OmniWM/OmniWM/Sources/OmniWM/UI/NiriSettingsTab.swift), line 137.

The reachable resize path is `LayoutDiffExecutor` → `AXManager.applyFramesParallel` → the frame-application ledger → each app's AX worker → `AXWindowService.setFrame`, which writes AX size/position. Ordinary animation requests no readback verification; pending verified writes retain their verification requirement, and settled writes request verification. Known unchanged sizes avoid redundant size writes, and remembered clamps avoid repeatedly requesting impossible sizes. [Frame writes](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXWindowService+FrameWrites.swift), lines 21/57/155/165; [executor](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutDiffExecutor.swift), lines 108/120; [frame preparation](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXFramePreparation.swift), lines 43–46; [geometry planning](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXManager+FrameGeometry.swift), line 23.

The older [26B5091g AX Ghidra analysis](../../../../../../OmniWM/Analysis/ax-api-re-2026-09-27/findings.md) found that dropping below the public setter still left a synchronous request waiting for the target app's callback. It is historical build-specific evidence, not a new-build benchmark. Its claim that ordinary OmniWM animation uses direct SkyLight positions is superseded by the current source: ordinary animation now uses AX position writes; direct SkyLight movement remains in other paths. No new async/batch foreign-window frame writer was identified in this update's export additions. Unchanged exports do not establish unchanged implementations or timing.

For faster resizing, the unresolved cost that matters is the complete app/AX/WindowServer path. A metadata object or one-byte animation flag does not establish that this wait disappears. This research provides no measured reason to replace the current resize path or weaken accepted-size learning.

## Everything else screened for usefulness

The triage covers **all 16,122 unique changed export identities across 251 libraries** and **all 366 declaration differences in the selected Objective-C capture scope**. It groups symbols by owner/name and prioritizes relevant leads; it is not a decompilation of every changed binary. Swift metadata, witnesses, accessors, and thunks are included in the counts. [Full triage summary](triage/triage-summary.txt), [taxonomy](triage/taxonomy.json), [ranked candidates](triage/candidates.json), [export index](triage/exports-index.jsonl.gz).

| Other lead | Potential use | Present conclusion |
| --- | --- | --- |
| Animation-manager advancing callbacks and frame-rate-range changes | Own animation/display-link lifecycle | No demonstrated foreign-window submission advantage. |
| Menu bar / center-HUD obstruction geometry, fences, springs, fitted/flexible widths | Own shell or system-hosted UI coordination | Removing a hosted-view minimum parameter does not remove application-window minima. |
| Drag tracking-ended and asynchronous slide-back helpers | Native drag lifecycle | Drag-specific names; no proven general resize role. |
| Assistant window screenshot-population helper | Understanding an assistant's window model | Does not establish a new capture primitive or faster capture. |
| Remote-device per-corner screen metadata | Remote-screen clipping | Screen/device corners are not application-window border radii. |
| Accessibility display-identity cache helpers | HID/display identity lifecycle | No observed new AX frame setter or focus primitive. |
| SkyLight embedded connection type-encoding changes | Internal ABI research | 21 declaration differences, not 21 new commands. No new/removed SkyLight exports. |
| Home/accessory, Siri/search, accounts/policy, communications, camera/media and app-content changes | Primarily their respective features | No observed direct external-window mutation role in this bounded scan. |

There are no new/removed export identities in SkyLight, CoreDisplay, or QuartzCore. CoreGraphics's five new exports concern PDF/ICC helpers. Most additions belong to home/accessory automation: 9,697 added symbol identities in the lexical taxonomy. This is why the raw addition count greatly exceeds the window-management shortlist.

The priority for a next investigation is **whether native constraint values can be read for other apps**, followed by a **specific app's cooperative native below-minimum behavior** if true smaller content is required. A separate **visual scaling experiment** would answer a different presentation goal. None of those runtime experiments was performed here. Raw evidence, unresolved calls, identities, and reusable Ghidra artifacts are retained in [the static findings](ghidra/FINDINGS.md); all analysis sessions are closed. OmniWM source and live app windows were unchanged.
