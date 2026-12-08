# Claude cross-check: 27.2 26B123 → 27.3 26C5035r, arm64e

Host and capture context: Mac16,9, SIP enabled, recorded in `snapshots/27.3-26C5035r-arm64e/system-info.txt`. Both manifests show `status: complete` and 42/42 datasets `captured`. The new manifest records `capture.previous_id = 27.2-26B123-arm64e`. The SDK identity is 27.0 in both, and no SDK dataset was captured.

"#n" below is the 1-based record number in `changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e/changes.jsonl.gz`. Raw results: [crosscheck_api_delta.json](crosscheck_api_delta.json), [crosscheck_wm_keys.json](crosscheck_wm_keys.json). Script: [crosscheck_api_delta.py](crosscheck_api_delta.py).

## What checked out

- **Records:** all 221,558 records match every `summary.json` section count, with no mismatches.
- **Lead's ledger:** all 1,931 rows of `focused-change-ledger.jsonl` equal the record at their cited number, and re-applying the `triage.py` filter gives the same membership.
- **Evidence lines:** all 1,931 rows have an evidence line containing the item's name tokens. The check ignores the keywords class/method/ivar/property, because raw ObjC lines write `Class -sel`, and the class record writes `Class : Super`.
- **Screening arithmetic:** in `function-screen-summary.json`, paired + unpaired equals the function count, and unchanged + candidates equals paired, for the images I summed (all ten).
- **Whole-cache presence:** all named SkyLight and QuartzCore symbols match the claims when looked up by exact name in both `Cache/exports.tsv.gz` files.

## Corrections

### 1. `SystemGesturePreferencesController`: a substring search gives false hits

`WindowManager.ExposeSystemGesturePreferencesController` is a different class and survives in both builds (`ObjC/WindowManager.txt` old lines 537-543, new lines 437-443). All 7 new ObjC hits and the 1 new string hit (`Strings/WindowManager.txt:72`) are this class. So match the mangled `34SystemGesturePreferencesController` or the exact class name.

- **Exact class in the retained WindowManager binary:** the mangled name occurs 4 times in the old build and 0 times in the new. The Expose class occurs 11 times in both.
- **ObjC:** #220835-#220837 (class, `_$observationRegistrar`, `defaults`).
- **Exports:** 211 removed.
- **Whole-cache exports in the new build:** no substring hit anywhere, so there is no sign it moved to another exported image. Unexported relocation elsewhere in the cache is unknown.

### 2. The WindowManager removal is wider than that one class

Removed exports total 252, of which 211 are the class above. The other 41 are:

| Removed exports | Count |
|---|---:|
| `WindowManagerPreferences.enableAppExpose`, `enableShowDesktop`, `enableMissionControl` | 12 |
| The same three properties on `WindowManagerPreferencesController` | 12 |
| `WindowManagerFeatureEnabled(_:)` | 1 |
| The `WindowManagerFeature` type, including cases `SidecarQFA` and `TrackpadSystemGestures` | 16 |

Also removed from ObjC: `WindowManagerPreferencesController` ivar `enableShowDesktopForTesting` (#220838).

Added exports total 8:

- `touchGesture` cases on `WindowManagerDesktopShownBy`, `WindowManagerAppExposeShownBy`, `WindowManagerMissionControlShownBy`, `WindowManagerStageManagerStripShownBy` and `WindowManagerStageManagerDesktopShownBy`;
- `SystemGestureEventSource.touch` and `.trackpadAndTouch`;
- `WindowManagerDisplayMetrics.radialPointsPerInch(for:)`.

None of the removed or added WindowManager exports appears on the opposite side under another image.

The `objc/WindowManager` count of 104 is 100 + 3 + 1. The 100 are `NSUserDefaults` category methods: 50 keys, each with getter and setter (for example #220736, #220786).

- **Byte scan:** all 50 key names are in the old `Binaries/WindowManager` and in none of the 124 retained files scanned in the new snapshot (`Binaries/`, plus `System/` files over 4 KB).
- **Limit:** the rest of the cache isn't retained, so other images are unknown.

**Wording:** "no longer observed in this capture". Do not say the gestures or preferences were removed:

- 6 `WindowManager/*SystemGesture.swift` path strings were added, in `changes/.../strings-WindowManager.diff`.
- `TrackpadSystemGestures` strings remain in `Strings/SkyLight.txt`.
- The Expose controller survives.

**Hypothesis only:** these tunables and the feature gate were compiled out or made internal.

### 3. CAContentIntersector: "existed by symbol" is true but understates the change

All nine C functions exist by symbol in both builds, so they are not new. But the old bodies are trivial:

| Symbol | Old → new bytes | Evidence |
|---|---:|---|
| `_CAContentIntersectorCreate` | 8 → 52 | Ghidra + screen |
| `_CAContentIntersectorDestroy` | 4 → 92 | screen only |
| `_CAContentIntersectorBuildAccelerationStructure` | 8 → 1716 | screen only |
| `_CAContentIntersectorIntersectsLayer` | 8 → 548 | screen only |
| `_CAContentIntersectorRectCountForLevel` | 8 → 116 | screen only |
| `_CAContentIntersectorCopyRectsForLevel` | 8 → 188 | screen only |
| `_CAContentIntersectorGetTopLevelRect` | 20 → 72 | Ghidra + screen |
| `_CAContentIntersectorCopySerializedData` | 8 → 224 | screen only |
| `_CAContentIntersectorCreateWithSerializedData` | 8 → 288 | screen only |

Ghidra exports for the two selected functions (`sol/ghidra/out/`):

- **`Create`, old:** `mov x0,#0x0; ret`, returning 0 (`26B123-QuartzCore/intersector-create.asm`).
- **`Create`, new:** allocates 0x18 bytes through an unresolved external, then zeroes them (`26C5035r-QuartzCore/intersector-create.c`).
- **`GetTopLevelRect`, old:** loads a constant rect through a slot (`26B123-QuartzCore/intersector-rect.asm`).
- **`GetTopLevelRect`, new:** falls back on null or empty input, otherwise converts four `ushort` values (`26C5035r-QuartzCore/intersector-rect.c`).

SkyLight also newly references these names: `getCAContentIntersector*SymbolLoc` internal functions and `CAContentIntersector*` strings in `strings-SkyLight.diff`.

Suggested wording: "present by symbol in both builds; trivial bodies in the 26B123 image and larger bodies in 26C5035r (static only; two pairs decompiled, seven from screening)". Don't name the allocator or call the old symbol unusable at runtime.

### 4. Touch and window-button declarations: confirmed, with these precision points

All added unless noted.

| Item | Record |
|---|---|
| `NSStoplightZoomInteraction` class | #220565 |
| `NSStoplightZoomUIController` class | #220595 |
| `NSDirectTouchSystemGestureMenuItem` class | #220511 |
| `NSWindow -disablesDirectTouchSystemGestures` / setter | #220648, #220650 |
| `NSWindow +_windowsSupportSystemMultiTouchGestureExclusion` | #220644 |
| `NSWindow -hasCustomStandardWindowButtonTouchRegions` | #220649 |
| `NSThemeFrame` / `NSNextStepFrame` property of the same name | #220633, #220532 |
| `_NSThemeZoomWidgetCell -performHandoff:withCallout:` removed, `...touchIdentifier:targetWindow:` added | #220664, #220665 |
| `_NSThemeZoomWidgetCell -showMenu:withCallout:` removed, `...touchIdentifier:targetWindow:` added | #220666, #220667 |
| `NSThemeWidgetZoomMenuRemoteView -preloadTouchIdentifier:targetWindow:` | #220634 |
| `_NSThemeWidget -_controlGestureRecognizer:shouldReceiveTouch:` | #220663 |
| `NSMenu +_preferredItemHeightForDirectTouch:` | #220521 |

- **Property vs method:** `hasCustomStandardWindowButtonTouchRegions` is a *property* record only on the two frame classes. On `NSWindow` it's only a method pair. `disablesDirectTouchSystemGestures` does have an `NSWindow` property record.
- **Case-sensitive naming:** `AppKit.NSStopLightControlWindow`, `AppKit.NSStopLightControlFrame` and `AppKit.ControlsContainerView` use different spelling from `NSStoplight*`, and a "Stoplight" search misses them.
- **Exports:** AppKit has +44 and −0: 40 for the two `NSStoplightZoom*` classes, plus `NSAnchoredChildWindow` (2) and `Set`/`ResetNSTableViewRequiresMouseEventDispatch` (2). `NSDirectTouchSystemGestureMenuItem` has no exported class symbol.
- **Classification:** the installed SDK 27.0 AppKit and QuartzCore headers contain none of `disablesDirectTouchSystemGestures`, `hasCustomStandardWindowButtonTouchRegions`, `NSStoplightZoom` or `CAGainMap`. That SDK predates the capture, so it can't classify them. Keep categories unknown, and don't call the unprefixed names public.
- **Selector pairs:** report them as one selector removed and one added, not as a rename.
- **Interpretation:** these are declarations only. They don't establish hardware support or behaviour, and no AppKit code was analysed.

### 5. Gain-map controls: confirmed

- **QuartzCore exports, +20:** 9 `CARenderUpdate*GainMap*` functions, 4 class/metaclass symbols, 7 `kCAGainMap*` constants.
- **`objc/QuartzCore`, +49:** `CAGainMapExclusionLayer` 16 (class #220686, `-setExclusionMode:` #220698), `CAGainMapLayer` 25 (class #220702, `-setMaskableByExclusionLayers:` #220717), `CALayer` 3, `CAWindowServerDisplay` 5 (`-gainMapOutsetThicknessNativeDisplaySpace` #220730).
- **Byte check:** `CAGainMapLayer` and `CAGainMapExclusionLayer` occur 0 times in the old QuartzCore binary and 34 and 21 times in the new.
- **SkyLight exports:** `_SLSDisplaySupportsNonCompositingGainMapMode`, `_SLSTransactionSetWindowGainMapFullyOccludesContent`, `_SLSTransactionSetWindowSupportsNonCompositingGainMapMode`.
- **AppKit:** `NSCGSDisplay -supportsNonCompositingGainMapMode` #220470, `NSScreen -_supportsNonCompositingGainMapMode` #220555.
- **Screening only:** QuartzCore imports gain `_IOMFBGainEncoder*`, `_IOMFBGainMapRelease` and `_IOMobileFramebufferSwapSetGainMap`.
- **Interpretation:** the names don't establish HDR behaviour, device support or a working pipeline.

### 6. Selected static scope

- **Only 3 of 10 identities are paired comparisons:** `alpha-control`, `intersector-create`, `intersector-rect`. The other seven have no old symbol (`selection-ledger.json`), so they are descriptions of code first observed in this archive, not diffs.
- **Control:** `alpha-control` is 180 bytes and 45 instructions in both builds, its `.c` is identical after address normalisation, and it isn't in SkyLight's fndiff `changed` list. That validates the pipeline on this image pair and nothing more.
- **Missing deferred ledger:** PLAN.md:16 requires analysed *and deferred* items, and PLAN.md:18 requires durable evidence. `selection-ledger.json` lists selected items only and is in scratch, and there is no deferred list in `evidence/sol/`. Copy it and `input-identities.json` into evidence, and add these deferred items:
  - AppKit stoplight and touch declarations;
  - the WindowManager removal;
  - the seven other intersector functions;
  - `CARenderUpdate*GainMap*`;
  - SkyLight `PKGTransaction*GainMap*` and centerHUD.
- **Plan's preferred images:** WindowManagement and HIServices weren't chosen. That's justified, and the report should say why: neither has export or ObjC changes, WindowManagement has no string changes, and the only HIServices string change is one BuildRoots path line removed and one added.

Per-function cautions for what is decompiled:

- **`window-gainmap-mode`:** the assembly tests `w0` directly (`tbz w0,#0x3`, `cbz w1`), with no load from `this` (`.asm` lines 11-12). So don't say it reads a window flag. The display virtual calls at `+0x150` and `+0x648` are unresolved, so don't name them.
- **`edge-swipe-suppression`:** the 36-byte getter only calls a lazy initialiser, `FUN_182bfa6ac`, which isn't selected. It says nothing about what the trait does. The identifying string `com.apple.SkyLight.edgeSwipeSuppression` is separate string evidence, with no reference tying it to the initialiser yet.
- **`accessibility-touch`:** the body builds a message with id `0x77b8` and `_CGSGetMainConnectionMachPort`, then calls `func_0x000188076b70(&msg,1,0x24,0,0,0,0)`. That is the shape of a one-way Mach send. This is a hypothesis, because the target is unresolved, and the receiver isn't examined.

### 7. fndiff is candidate screening only

- `external_refs_resolved_*` is 0 of 5,757/5,857 for SkyLight and 0-1 of about 5,300 for QuartzCore. The retained 26B118 run was also 0, so this is a method limit and not a regression.
- "Unchanged" includes many functions with unresolved references: SkyLight 11,246 of 17,289, WindowManagement 572 of 889, MultitouchSupport 273 of 639. Use the wording at `research/updates/26B118/evidence/fndiff-v2/METHOD.md:34`.
- For WindowManagement and MultitouchSupport, say "zero candidates with UUID changed", not "unchanged".
- Don't count `data-layout` or `constant` kinds as implementation changes.
- `unpaired` is not the same measure as `skylight_functions` +292/−165. Don't merge those numbers.

### 8. Whole-cache counts need framing

- Added exports in added libraries: 35,364. Removed exports in removed libraries: 27,686.
- Only 2 symbols appear on both sides under different images (SafariSharedUI → SafariShared).
- `cache_images` shows 4,107 changed UUIDs against 4,109 images common to both builds (baseline 4,115 − 6 removed). Since almost every image changed, a UUID change says little about any one image.

### 9. Notable items the prompt doesn't list

Names only, no interpretation:

- **centerHUD family:**
  - 3 of the 8 SkyLight exports (`PKGPrivacyIndicatorLocation.centerHUD` and the `SLSMenuBarAgentManager` metric case);
  - `NSScreen -_centerHUD*Frame` and `NSCGSDisplay -centerHUD*Frame` in AppKit;
  - `_WSCACursorTestCenterHUDIntersection` and `PKGDisplayGetCenterHUDDefaultRect` in SkyLight.
- **Added libraries:** `AccessibilityPhysicalInteraction`, `AssistiveTouchUI`, `TouchAccommodations`.
- **Dock strings:** `dockTemporarilyRevealed`, `touch drag started`, `reveal gesture`.
- **SkyLight:** focused exports are +8 and −0, so no SkyLight export was removed. That is a useful line for the report.
- **No export changes at all:** CoreGraphics, CoreDisplay, HIServices, HIToolbox, MultitouchSupport, WindowManagement.

### 10. Small REA point

`evidence/sol/rea-open.json` reports `architecture: arm64`. `file` and the manifest say arm64e, so cite the manifest. The `__objc_stubs` failure in `rea-macho-attempt.json` is real (`0x182D1AC28` isn't 32-byte aligned). Your reading stands: it doesn't show corrupt evidence or an API change. The old build's image wasn't tried, so don't describe it as new.

## Remaining limits

- I did not re-hash the binaries, recompute the 664-file count, or check the 4,939,379-record database total. `status` and `verify` are yours to report.
- I read only some Ghidra exports: the `intersector-*` pair, `exclusion-mode`, `window-gainmap-mode`, `edge-swipe-suppression`, `accessibility-touch` and `display-gainmap-support` (headers), and diffed `alpha-control`. `gainmap-occludes` and `gainmap-noncompositing` weren't read.
- ApplyNamesFast's `Could not convert` errors also appear in the retained `research/updates/26B123/evidence/sol/ghidra/logs/26B123.stdout`, so they aren't new. All four new logs report `Analysis succeeded`, and their only "timeout" hit is the `Demangler GNU.Timeout` option line, so no analysis timed out.
- Byte scans cover retained files only. Anything elsewhere in the cache is unknown. Everything here is static; nothing was tested live.
