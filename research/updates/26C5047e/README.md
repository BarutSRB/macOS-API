# macOS 27.3: 26C5035r → 26C5047e

The [practical OmniWM continuation](OMNIWM-ASSESSMENT.md) resolves the initial enablement, permission-contract, desktop receiver/entitlement, and AppKit construction/behavior questions through further Ghidra tracing and isolated SIP-on probes. Read it for the current usability assessment; the initial static observations and limits below are retained.

Question: what changed after the installed macOS update, using Ghidra to check selected implementation changes?

Both sides are **macOS 27.3, arm64e shared-cache captures**, builds **26C5035r → 26C5047e**. The new capture was requested and collected on 2026-11-17, Mac16,9, SIP enabled. Host kernel architecture is arm64; captured cache architecture is arm64e. See [old identity](../../../snapshots/27.3-26C5035r-arm64e/system-info.txt), lines 1–10, and [new identity](../../../snapshots/27.3-26C5047e-arm64e/system-info.txt), lines 1–10. Both [old](../../../snapshots/27.3-26C5035r-arm64e/manifest.json) and [new manifests](../../../snapshots/27.3-26C5047e-arm64e/manifest.json) report all 42 datasets captured and the same collector digest, Xcode 27.0 (27A5209h), SDK 27.0. No SDK datasets were collected.

The most useful selected implementation finding is **new per-target Accessibility permission handling**. Window-management changes also carry desktop-click position and touch provenance. AppKit has additional touch, idle-detection, menu, date-picker and document-alert declarations. These observations establish shipped code and metadata changes; they do not establish enabled features, new hardware, public API status, performance gains, or current-build runtime compatibility.

## Captured differences

The [generated comparison](../../../changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/README.md), lines 5–31, and [machine summary](../../../changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/summary.json) cover the whole cache's exports plus selected deeper datasets:

| Evidence | Added | No longer observed | Changed metadata |
|---|---:|---:|---:|
| Whole-cache exported-symbol records | 25,348 | 24,029 | 0 |
| Library paths / UUID sets | 2 | 3 | 3,958 |
| Selected Objective-C records | 369 | 41 | 57 |
| SkyLight internal function names | 343 | 231 | 0 |

Counts are records, not features or public callable APIs. UUID changes identify different binaries, not behavior. Added names are first observed in this archive comparison; absent names are no longer observed in this capture. Intermediate builds and exact introduction/removal dates are unknown.

The [complete framework table](../../../changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/FRAMEWORKS.md), lines 5 onward, shows substantial symbol churn in PhotosEditing/PhotosRendering, IntelligenceFlowPlannerSupport, ModelCatalog, IntelligencePlatformLibrary, OmniSearch, ToolKit and other intelligence/search frameworks. These images were not decompiled in this investigation; their symbol counts alone do not establish user-facing features.

Two library paths are first observed: RegionalSafetyAnalysis and the iOSSupport NeutrinoKit. Three are no longer observed in this cache capture: CorePersonalization, CorePersonalizationRuntime and LighthouseBitacoraFramework. This is not proof that their capabilities disappeared from macOS or were moved elsewhere. [Library-path ledger](evidence/library-path-deltas.json) retains exact paths, original lines, UUIDs and change-record ordinals: 50472, 50473, 51138, 51641, 52872.

Here and below, **record** means the 1-based decompressed ordinal in [changes.jsonl.gz](../../../changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/changes.jsonl.gz). The [focused ledger](evidence/focused-change-ledger.jsonl) retains matching records with original evidence paths and line ranges.

## Accessibility permissions: confirmed static implementation changes

HIServices has six added exported names: `CoreDragGetUnfrozenMouseLocation`, `_AXAccessDecisionForRequester`, `_AXRegisterControlComputerAccessForDestination`, `_AXSetAuditTokenAccessDecisionCallback`, `kAXTrustedCheckOptionTargetBundleIdentifier`, and `kAXTrustedCheckTargetAllApplications` (records 141–146; new exports lines 54559, 54823, 54873–54874, 54996–54997). Leading C-name underscores here omit the additional Mach-O prefix. Public-framework membership does not establish public API status for these additions; classification remains unassessed.

Paired Ghidra assembly shows `AXIsProcessTrustedWithOptions` grow from **468 to 3,092 bytes**: [old assembly](evidence/ghidra/out/26C5035r-HIServices/trusted-options.asm), lines 1–117; [new](evidence/ghidra/out/26C5047e-HIServices/trusted-options.asm), lines 1–773. The new path calls `_AXPerAppPermissionsFeatureEnabled`, tests its result, parses a target list and reaches per-target decisions. New assembly lines 22–32 show the feature check and target parsing; the matching [pseudocode](evidence/ghidra/out/26C5047e-HIServices/trusted-options.c), lines 139–187, helps identify the calls, but recovered signatures and unrelated trailing decompiler flow are not authoritative.

`_AXPerAppPermissionsFeatureEnabled` supplies the strings **TCC / AX_PER_APP_PERMISSIONS** to an external helper: [feature assembly](evidence/ghidra/feature/26C5047e-HIServices/per-app-feature-implementation.asm), lines 1 onward. `__AXPerAppPermissionsEnabled` is a one-instruction branch to that function: [wrapper](evidence/ghidra/followup/26C5047e-HIServices/per-app-feature.asm), line 1. The helper's runtime return value was not queried.

`__AXPerTargetDecisionForThisProcessToBundleIdentifier` checks availability of TCC and the target-bundle helper, obtains current-process context, constructs a target object, obtains the AccessibilityPerTarget service, and asks an external authorization function before converting its result. [Assembly](evidence/ghidra/out/26C5047e-HIServices/per-target-decision.asm), lines 12–21, 46–72; [pseudocode](evidence/ghidra/out/26C5047e-HIServices/per-target-decision.c), lines 29–80. TCC helper identification uses named local symbol-location functions, not successful runtime resolution. Missing symbols and several failures return zero on this path; zero's full semantic mapping is not assumed.

`_AXShouldCheckPerTargetAccess` returns immediately for a zero first argument, otherwise invokes the supplied block and returns whether its result equals zero: [assembly](evidence/ghidra/out/26C5047e-HIServices/should-check-per-target.asm), lines 1–13. `_AXTrustedCheckIsTrustedForPerTargetDecision` accepts numeric values 1 and 2: [assembly](evidence/ghidra/out/26C5047e-HIServices/per-target-trusted.asm), lines 1–4. These are recovered internal decision encodings, not proposed API signatures or permission bypasses.

**Interpretation:** the installed build contains machinery for deciding Accessibility access by target application alongside broader trust checks. Whether the flag is enabled, which UI exposes it, how existing grants migrate, and whether an existing automation tool changes behavior are unresolved runtime questions. No permission prompts, grant changes or live app probes were performed.

## SkyLight: new per-target event infrastructure

SkyLight's whole-cache export set has no additions or removals, but its internal function-name set changes. `_WSIsPerTargetTCCSupportAvailable` and `_PerTargetTCCSupportDefaultValueFunction` are first observed by name in this comparison (records 53424 and 53392; new function-start evidence lines 900–901).

Ghidra confirms that the availability function checks a cached byte and otherwise calls `__WSFeatureAvailabilityComputeBool` with a default callback: [bounded assembly](evidence/ghidra/bounded/26C5047e-SkyLight/per-target-feature.asm), lines 1–26. The callback supplies **WindowServer / PerTargetTCCSupport** to an external helper: [callback assembly](evidence/ghidra/bounded/26C5047e-SkyLight/per-target-default.asm), lines 1–5, and [original-binary string locations](evidence/ghidra/default-feature-strings.json), address/file-offset records. Its runtime setting remains unknown.

`WSEventIsPerTargetPostableInteraction` reads an event type at offset 8, accepts values selected by mask `0x1640001e`, conditionally calls `WSIsBackCountryAvailable` for mask `0x1c00` or type 14/subtype 7, and otherwise returns false: [bounded assembly](evidence/ghidra/bounded/26C5047e-SkyLight/postable-interaction.asm), lines 1–22. Event labels and actual enforcement effects were not tested. New `kTCCServiceListenEventPerTarget` and `kTCCServicePostEventPerTarget` strings are supporting evidence: records 55136–55137, new SkyLight strings lines 8076 and 8078. This establishes related static infrastructure, not universal availability or a permission bypass.

The paired `validateTokenAndEnvironmentForEvent:processManager:outReason:` method was also exported for context. Its recovered C has unresolved external calls and trailing flow into neighboring code; no new policy or behavior is attributed to that method here.

## Desktop-click and AppKit observations

WindowManagement adds `notifyClickDidEndOnDesktopBackgroundWindow:location:fromTouch:` and `_WMDesktopBackgroundClickInfo` metadata (record 54364 and following records; [new ObjC evidence](../../../snapshots/27.3-26C5047e-arm64e/ObjC/WindowManagement.txt), line 22, and the class's records in the focused ledger). The class/metaclass exports are records 45004–45005.

Ghidra confirms storage rather than just names: the initializer preserves incoming `d0`/`d1`, stores the coordinate pair at object offsets 0x18/0x20, and stores the `fromTouch` byte at offset 8. [Initializer assembly](evidence/ghidra/out/26C5047e-WindowManagement/click-info-init.asm), lines 8–12, 25–31. The new notification method builds an object and a block around the request: [assembly](evidence/ghidra/out/26C5047e-WindowManagement/desktop-click-location-touch.asm), lines 1–93; [pseudocode](evidence/ghidra/out/26C5047e-WindowManagement/desktop-click-location-touch.c), lines 1 onward. External Objective-C dispatch targets remain unresolved. The legacy one-argument selector still exists in both builds, with 316-byte bodies: [old](evidence/ghidra/out/26C5035r-WindowManagement/desktop-click-old.asm) and [new](evidence/ghidra/out/26C5047e-WindowManagement/desktop-click-old.asm), lines 1–79. No desktop gesture or window-state effect was tested.

AppKit adds 310 Objective-C records, loses 36, and changes five; its whole-cache export delta is 14 additions, zero removals. Representative additions:

- `NSCGSDisplay.supportsTouch`: records 53950–53952; [new AppKit metadata](../../../snapshots/27.3-26C5047e-arm64e/ObjC/AppKit.txt), lines 8861, 8880, 8898.
- `_NSPassiveTouchDownGestureRecognizer`: records 54247–54263; the same metadata, lines 101335–101351. `NSCollectionView._needsToBecomeFirstResponderOnTouchDown` is record 53967, line 12642.
- `WindowGestureInstaller`, `_NSIdleUserDetectionInteraction`, changes to context-menu scroll indicators, date-picker stepper internals and text-suggestion selection reporting: [AppKit diff](../../../changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/objc-AppKit.diff), matching class/member identities; precise source lines are retained in the focused ledger.
- `NSDocumentNonModalAlertPopoverController`: record 54029, new metadata line 22387; associated exports records 128–130, 137–138. `NSUpdateCycleSetDelegate` is record 136, new exports line 50960; unhandled-event responder helpers are records 139–140.

These AppKit implementation paths were not decompiled. Touch declarations do not establish touchscreen hardware, event delivery availability, or enabled touch support on this Mac. The AppKit names are unclassified here; an old API test is not current-build revalidation.

## Method, coverage and archive integrity

The existing [function-screen method](../26B118/evidence/fndiff-v2/METHOD.md) screened ten captured images: WindowManagement, MultitouchSupport, CoreDisplay, HIServices, SkyLight, QuartzCore, CoreGraphics, HIToolbox, WindowManager and AppKit. [Per-image results](evidence/fndiff/summary.json) and [run log](evidence/function-screen.log) are candidate generation. Compiler outlining, renumbered anonymous helpers, changed constants/layout and unresolved cache references prevent interpreting candidate counts as confirmed behavior changes. A first attempt used the staging path while capture publication moved it; it failed with missing input before screening. [Diagnostic log](evidence/function-screen-staging-race.log) is retained; the successful run used published snapshots.

Ghidra ran directly using installed tools and scratch input copies; source and copied hashes matched both snapshot inventories. See [input identities](evidence/ghidra/input-identities.json), [selected functions and source intervals](evidence/ghidra/selection-ledger.json), [preparation script](evidence/prepare-ghidra.py), [headless recipe](evidence/run-ghidra.sh), [Ghidra version](evidence/ghidra/ghidra-version.properties) and [Java version](evidence/ghidra/java-version.txt). REA's connected provider reported Ghidra 12.2 unsupported (it accepts 12.1.x), plus a stale Java path, so no REA native target was opened; global configuration was not changed.

Extracted cache images do not include all referenced memory. Ghidra emits unresolved external-memory warnings and analyzer-option conversion warnings. Pseudocode sometimes follows unresolved terminal calls beyond a function's source interval or misassigns floating-point arguments. Assembly and source-bounded addresses are the basis of claims; generated C is not compilable source or a usable header. All 21 selected assembly exports exactly cover their symbol/LC_FUNCTION_STARTS source intervals: [boundary check](evidence/ghidra/boundary-check.json). The initial SkyLight post-script stopped at a missing automatically created function even though the headless process exited zero; its log is retained. Reprocessing the saved scratch projects with [source-bounded extraction](evidence/ghidra/scripts/ExtractBoundedFunctions.java) completed all five SkyLight outputs, with zero missing instructions. The initial old event-validator body also omitted source instructions; its bounded replacement is used for completeness checks. The broad intelligence/Photos images and most implementation-screen candidates remain unexamined; this is a whole-cache surface comparison plus selected code analysis, not a complete macOS behavior audit.

Strict archive verification returned exit 1 with **5,237 pre-existing historical metadata errors**. Both compared snapshots have **zero integrity errors, zero unreadable/placeholders, and zero metadata provenance differences**. No original evidence was accepted or rewritten to silence old exceptions. [Complete verification output](evidence/strict-verify.log) retains diagnostics. The new snapshot contains 664 hashed regular files and the known broken SkyLight symlink. Original captures and historical research remain intact; the current inventory now uses 26C5047e and research retains its own build context.
