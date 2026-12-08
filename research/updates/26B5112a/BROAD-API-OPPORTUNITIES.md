# Broader new API opportunities for OmniWM

[Probe handoff for a new session](PROBE-HANDOFF.md) records the next tests and useful-result criteria for these candidates.

Scope: latest archived runtime comparison, macOS 27.2 **26B5101f → 26B5112a**, arm64e. Assessment dated 2026-10-14 against OmniWM `b9c8d150`. The earlier live investigation concentrated too heavily on resizing. This note evaluates the broader launcher, shell, gesture, overview, animation, display, media, clipboard, and notification opportunities.

These are ranked research candidates, not claims of completed integrations. Export/declaration presence establishes an observed change; permission, callable ABI, behavior, and a useful improvement are separate questions. Private API status is not itself a reason to reject a candidate.

| Priority | New addition | Concrete possible OmniWM use | Current coverage / evidence limit |
| --- | --- | --- | --- |
| 1 | `IntelligenceFlowShared.IconServicesAppIconResolver.darkAppIconPNGData(forBundleIdentifier:) async -> Data?` | Explicit dark app icons for launcher and shell appearance. | Record 8697; new export dump line 1809794. Existing icon cache uses ISIconFactory/NSWorkspace, with no explicit dark variant in the inspected path. Getter declaration is confirmed; correct binding, output, permissions, and comparison with existing icons remain untested. |
| 2 | `MenuBarClient.HostedObstruction.rect(for:in:)`; separate obstruction/inert-pill regions, springs, and optional presentation fence | Research native HUD/island coexistence and geometry synchronization for OmniShell. | Records 8773, 8774, 8779, 8790, 8815, 8818. Current island/notch layout covers own geometry; access to another client's/system HUD configuration is unestablished. Constructing metadata is not a subscription. |
| 3 | Gestures `ignoreFailedPoints`, `disableBackProjection`, `preferNonAcceleratedScrollingDelta`, `requiresCommonEvents` | Compare native handling of lost contacts and competing gestures with workspace/Overview swipes. | Records 2114, 2153, 2175, 2225. Getter constants traced in Ghidra; live recognition untested. OmniWM already derives raw centroid deltas and exposes sensitivity/finger-count settings. Raw scrolling alone adds no missing capability. |
| 4 | AnimationKit `didStartAdvancing(CAFrameRateRange)` / `didFinishAdvancing` callbacks | Research native animation lifecycle and frame-rate coordination for own panels/surfaces. | Records 486–493. Live symbol resolves. Existing per-screen CADisplayLink and CAAnimation completion already cover lifecycle. No smoother rendering, power, or scheduling advantage measured. |
| 5 | `OmniSearch.GlobalResponse.appIntentData` and `OmniSearchTypes.LLMSearchResultList.appIntentData` | Potential action metadata alongside future launcher search results. | Records 9178/9340. Metadata accessors neither execute an intent nor establish third-party search access. Current app/file opening remains supported. |
| 6 | New AppKit document-icon/window-move/split-divider recognizers and touch-drag declarations; drag-tracking-ended and async slide-back helpers | Potential own-view native touch/drag coordination for previews, tabs, and shell controls. | AppKit records 20244–20507; C drag exports 78/79. Three recognizers construct and attach to an own view. Actual input/drag behavior is untested; current Overview/shell already own drag lifecycles. |
| 7 | Several activation rectangles in Stage Manager/Campo/Notification Center gesture configurations | Research native gesture coexistence across separate edges/areas. | Old/new Ghidra proves array representation. OmniWM already selects monitor/workspace context and clips own shell hit paths. Native arbitration/access remains unresolved. |
| 8 | Exposé `dismiss` / `selection` exit reasons | Potential coexistence with native Mission Control/Exposé focus handoff. | Records 11521/11524. Current OverviewFocusSession already distinguishes cancellation/selection. No native notification subscription was established. |

Lower-priority additions include SwiftUI bridged/unbridged stepper modifiers (records 157/159), WidgetKit fullscreen/background/activity-scaling metadata (224/232/233), screenshot-model population, and remote-device corner radii. They do not establish a missing current settings interaction, improvements to Luau widget rendering, a new screenshot primitive, or application-window corner metadata. AppleSystemInfo 551/552 are config-code lookup names; the marketing-name argument/return direction is unknown.

## Current-source anchors

- [Launcher icon cache](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Launcher/LauncherIconStore.swift), line 51, and [icon SPI](../../../../OmniWM/OmniWM/Sources/OmniWMLauncherSPI/OmniWMLauncherSPI.m), line 434.
- [Island ownership](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Shell/ShellIsland.swift), line 11; [monitor/notch geometry](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Monitor/Monitor.swift), line 106.
- [Trackpad recognition](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/MouseEventHandler+TrackpadRecognition.swift), line 275; [display-link lifecycle](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutRefreshController+DisplayLink.swift), line 40.
- [Overview focus session](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Overview/OverviewFocusSession.swift), lines 33–76; [own shell gestures](../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Shell/ShellWidgetSurface+Gestures.swift), line 10.

The latest native export delta has no additions in CoreAudio, EventKit, WeatherKit, CoreDisplay, or IOKit, and no export-name delta in SearchFoundation, CoreSpotlight, Pasteboard, or UserNotifications. MediaRemote adds hardware model constants, not playback controls. Unchanged export names do not prove unchanged implementations. Most raw additions concern HomeKit/accessories; they have no established direct use in the current OmniWM subsystems inspected here.

## Evidence and next priority

[Complete demangled delta](omniwm-opportunities/triage/exports-demangled.tsv), [indexed export/evidence records](omniwm-opportunities/triage/exports-index.jsonl.gz), and [authoritative change records](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/changes.jsonl.gz) preserve exact identities and old/new evidence lines. The record numbers above refer to the authoritative comparison's 1-based records.

[Existing live own-object tests](live-investigation/other-candidates/README.md) and [Ghidra findings](live-investigation/ghidra/FINDINGS.md) establish the narrower runtime/static results. The broad scan did not start additional live probes, builds, or Ghidra sessions.

The most concrete new feature lead is **explicit dark app-icon retrieval**. Native HUD/island geometry is the strongest shell-integration lead. Gesture arbitration is the strongest input-research lead. None yet has a demonstrated benefit sufficient to justify replacing an existing working implementation; each has a bounded question that can be tested separately when requested.
