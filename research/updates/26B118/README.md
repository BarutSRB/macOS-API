# 26B5112a → 26B118: API and implementation changes, and what they mean for OmniWM

Question: what did the macOS 27.2 update from build 26B5112a to build 26B118 add or change in public and private APIs, and does anything new or changed benefit OmniWM, especially borders, rims and resizing?

Platform: macOS 27.2, build 26B118, arm64e, Mac16,9, SIP enabled; previous capture 27.2 26B5112a. Xcode 27.0 (27A5209h), SDK 27.0, unchanged between the two captures, so public SDK headers did not change. Investigated 2026-10-19 by Claude (lead) and SOL (partner); task record: [20261019-macos-26b118-api-scan](../../../../SharedMemory/tasks/20261019-macos-26b118-api-scan/README.md). OmniWM source inspected at `00ef6a69`.

## Answer

No new or changed API or implementation established in this update gives OmniWM a usable improvement for borders, rims or resizing, and no missing OmniWM dependency was found among the checks that could be run. The update is small: outside the Home and speaker-setup frameworks there are about 120 export changes (mostly media, AirPlay and web frameworks), and the window-server (SkyLight) and Core Animation (QuartzCore) code has five confirmed substantive changes, none of them about window shape, corners, shadows, borders, frames or resizing. No additional related change was detected within the analyzed coverage (see Limits).

## What was captured and compared

- Snapshot [27.2-26B118-arm64e](../../../snapshots/27.2-26B118-arm64e/manifest.json) (42 datasets, 664 files) and comparison [27.2-26B5112a-arm64e → 27.2-26B118-arm64e](../../../changes/27.2-26B5112a-arm64e--27.2-26B118-arm64e/README.md).
- Exports: +5,639 / −49 records; 5,569 of the 5,688 differences are in Home and SpeakerGroupSetupKit frameworks. Library UUIDs changed for 1,191 images (binary rebuilds, not behavior). SOL's independent re-derivation of all 7,392 change records: [broad-surface report](evidence/sol/broad-surface/REPORT.md).

## Observed API surface changes relevant to a window manager

All from the comparison's `cache_exports.diff`, `objc-AppKit.diff` and `objc-WindowManager.diff`; behavior established by SOL's static reading ([AppKit report](evidence/sol/appkit/REPORT.md), [broad-surface report](evidence/sol/broad-surface/REPORT.md)).

- AppKit: `NSCoreViewResponder.platformGlobalWindowDragPreventionPath(underTitlebar:)` replaces the no-argument form; `NSGlassEffectView` adopts `NSGestureRecognizerDelegate`; `NSDraggingSession` gains `resumeLocation` and `startAtSignificantMovement`; `NSCoreDragManager` begin-drag gains `isResume:resumeLocation:`; popover dismissal recognizers reworked; `NSToolbarFullScreenContentView` gains a touch-only tile-drag recognizer; menu tracking can yield to a drag. These affect a process's own views and drags (mostly direct-touch input); none controls another app's window geometry or borders.
- SwiftUICore: `ContentShapeKinds.windowDragPreventionUnderTitlebar` (bit 0x100) and `Gesture.requiresScrollToFail`; absent from the installed public SDK interfaces.
- WindowManager: `SystemGesturePreferencesController.campoShowStartTimeout` / `campoShowRegionEdgePadding` and matching user-defaults accessors; internal-build gated, fallback 250 ms and 50 pt.
- CoreComposite: `CCXRTargetGet/SetProjectionRotationAngle` (an XR target field).
- IntelligenceFlowShared/PlannerSupport: two on-screen-context String helpers removed. All 21 additions shortlisted on 26B5112a ([probe handoff](../26B5112a/PROBE-HANDOFF.md)) remain, including the dark-app-icon resolver ([continuity check](evidence/sol/prior-drift/REPORT.md)).
- SkyLight, WindowManagement, QuartzCore, CoreGraphics, CoreDisplay, HIServices, MultitouchSupport: no export or Objective-C declaration changes.

## Implementation changes (function level)

Method: the comparison tool paired every function of the ten captured images across builds and compared them with each PC-relative operand replaced by the identity of its target ([method v2](evidence/fndiff-v2/METHOD.md), [tool](evidence/fndiff-v2/fndiff.py), [totals](evidence/fndiff-v2/summary.json); [v1](evidence/fndiff/METHOD.md) and its [old/new excerpts](evidence/excerpts/index.json) of every changed function). SOL independently re-derived SkyLight and QuartzCore with separately written parsers and pairing ([round 2](evidence/sol/round2/ROUND-2.md)). Ghidra 12.1.4 headless analysis of SkyLight, QuartzCore, CoreGraphics, HIServices and HIToolbox in both builds gave an independent function inventory ([comparison](evidence/ghidra/compare.json), [extras classified](evidence/ghidra/extras-classified.json), [coverage of the tool's findings](evidence/ghidra/fndiff-positive-coverage.json)): of the tool's 34 code or constant changes in those five images, Ghidra shows 33 as changed; the 34th, CoreGraphics `_colorspace_from_ICC_data_data_value_release` (4 → 28 bytes), is not a function in Ghidra's new-build inventory. The five substantive SkyLight/QuartzCore changes are corroborated by all three methods. Other candidates are resolved relocation or reference-annotation differences, plus unresolved references whose old targets cannot be recovered (e.g. SkyLight `-[CPXEventDeferringManager updatePolicy:reason:]`, shared import-slot reloads); none established a border, rim or resize effect.

- WindowManagement, CoreDisplay, MultitouchSupport: no changed function.
- SkyLight (also WindowServer's server code), 20,591 functions, 3 changed:
  - `should_emit_tailspins`: with `SLTailspinEnable` unset, hitch tailspins now default to the internal-build state instead of always on (diagnostics). [Pseudo-C diff](evidence/ghidra/SkyLight.pseudo-c.diff).
  - Two unexported `PKGGestureCoordinator` functions behind `-[PKGSession ingestEvent:psn:filterOnly:]` (new addresses 0x182b83934, 0x182b83cc0): the early return after a failed `CGXWindowByID` lookup of the event's window ID moved inward, so native drag/gesture events whose window ID does not resolve still reach the existing delivery and cleanup path, while per-window gesture admission stays guarded. This does not establish a new way to start gestures. [SOL identification](evidence/sol/round2/anonymous/REPORT.md), [pseudo-C diff](evidence/ghidra/SkyLight.pseudo-c.diff).
  - Five more functions differ only in relocated data references with identical loaded bytes.
- QuartzCore, 14,202 functions, 2 changed: `_XContextRecorderAddContext` / `_XContextRecorderRemoveContext` now require the `com.apple.QuartzCore.debug` entitlement and return 0xfb294001 otherwise (debug context recorder hardening). `__TEXT,__const` is byte-identical between builds. [SOL QuartzCore report](evidence/sol/round2/quartz/REPORT.md), [pseudo-C diff](evidence/ghidra/QuartzCore.pseudo-c.diff).
- CoreGraphics: `CGColorSpaceCreateWithICCData` cache gets a lock-protected weak box (thread-safety fix); `img_data_lock` / `img_data_lock_depth` record per-plane buffer sizes; PDF page-layout and table code changed.
- HIServices: CoreDrag accepts a new start option (0x40, `kDragStartedAtSignificantMovement`) so a drag can start from a supplied location; the AX client and server functions (`AXUIElement*`, `AXObserver*`, MIG handlers) are unchanged apart from relocation.
- HIToolbox: drag-image animation for drags started that way (fade-in, initial formation, offset shift without animation); input-source migration and menu tracking constants.
- AppKit (named functions only): direct-touch support in the full-screen toolbar, popovers, drag resume and context-menu dismissal; a CGRegion leak fixed in `-[NSClipView _regionForOpaqueDescendants:forMove:forUnderTitlebar:]`; `-[NSCGSWindow(NSCGSSpace) unmanagedSpaceContainingWindow]` (popup-menu ordering) prefers space mask 0x9 before 0xB; document-title window drags gain movable/sheet/Control-key checks.
- WindowManager: the Campo system edge gesture now uses the top-strip rule Control Center and Menu Bar use, plus a downward-pan path with the new 250 ms timeout. The 21 native tiling positions, Space-change records, desktop peek and Stage Manager settings are unchanged; the other 149 flagged functions are compiler-outlining artifacts.

Per-item interpretation with OmniWM source references, each checked by an adversarial verifier: [interpretation results](evidence/interpret/journal-results.json).

## OmniWM compatibility

The source inventory at `00ef6a69` lists 182 private dependencies. No missing dependency was found among the 165 live-checkable entries (C functions, constants, dlopen'd frameworks, Objective-C classes, selectors and properties) or the 5,540 imported-symbol pairs of eight OmniWM binaries. Covered export records and archived Objective-C encodings (QuartzCore, AppKit) are unchanged, all 50 SkyLight functions OmniWM calls differ only in relocated operands, and OmniWM's CALayer rim and corner gate evaluates to YES ([breakage result](evidence/breakage/RESULT.md), [SkyLight bytes](evidence/breakage/skylight-function-bytes.tsv)). Not verified: two string keys found nowhere (`IgnoreForScreencaptureWindowSelection`, `AXFullScreenWindow`; not evidence of removal), C argument and return types, byte-layout and numeric contracts, and the earlier shape of 30 selectors and one class in frameworks without an archived Objective-C dump.

## Relevance to OmniWM

- Borders, rims, corners, shadows, window frames and resizing: no new API, no related implementation change detected within the analyzed coverage, and no benefit or regression established.
- Watch only (no OmniWM dependency or visible effect shown): the WindowServer gesture-intake change (OmniWM uses no gesture SPI; its own swipes read raw multitouch frames), and the Core Graphics image-lock bookkeeping change, which is an implementation change on OmniWM's fallback corner-sampling path with no demonstrated pixel or geometry effect.
- Not relevant: the debug recorder entitlement, ICC color-space caching (OmniWM borders use device RGB), CoreDrag/drag-image changes (OmniWM's window, overview and bar drags are its own mouse tracking; only Shell drag-out uses an AppKit drag session, without the new option), the Campo gesture (single-pointer edge gesture; OmniWM's swipes use two or more fingers on a separate raw-multitouch path).

## Limits and unresolved claims

- Unresolved external references (branch islands, cache-uniqued selectors and class references) compare equal only by position: the precise negative is "no additional code change detected within the analyzed coverage", not proven semantic identity of every function.
- AppKit and WindowManager contain many unexported Swift functions that could not be paired reliably; only individually reviewed named items are claims.
- Only ten images have code, strings and Objective-C captured. Exports are recorded for all 4,119 cache images; Objective-C methods, code and strings of other frameworks and the ~3,700 programs outside the shared cache are not captured, so changes there are unknown.
- No live window-operation or behavior probes, timings or visual checks were run (the compatibility check used a no-window runtime-introspection helper only); behavioral consequences beyond the static code are hypotheses.

## Archive note

On 2026-10-19 the archive moved from the iCloud-synced Desktop to `/Users/barut/macOS-API-Research` at the user's request; see `archive_relocations` in [migration.json](../../../migration.json). Every content hash verified after the move; timestamp and permission drift on older snapshots, caused earlier by iCloud offload and re-download, is recorded there.
