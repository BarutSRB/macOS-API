# macOS 27.3: 26C5056a → 26C60

Question, in the user's words: "see if anything new got added or changed that might be useful for OmniWM or that affects OmniWM as I just did a new macos upgrade", worked "FAST".

Both sides are **macOS 27.3, arm64e shared-cache captures**, builds **26C5056a → 26C60**, Mac16,9, SIP enabled. The new capture was collected on 2026-12-08 UTC with the unchanged capture workflow. See the [new identity](../../../snapshots/27.3-26C60-arm64e/system-info.txt), lines 1–10. Xcode moved from 27.0 (27A5209h) to **27.3 (27C5035i), SDK 27.3**, recorded in the [new manifest](../../../snapshots/27.3-26C60-arm64e/manifest.json). The installed SDK's own `SystemVersion.plist` names build 26C5047b. The archive records only build identities, so it cannot tell whether 26C60 is the public release.

Claude and SOL (Codex) split the work:

- **Claude:** capture, comparison, strict verification, the ten-image function screen, follow-up of its code candidates, the Accessibility Live Activity evidence in System Settings and this note.
- **SOL:** whole-cache triage, the public SDK 27.3 scan, the permission and AppKit carry-forward check, and the OmniWM dependency check.

Each spot-checked the other's cited evidence. See the [evidence](#evidence) section.

## Summary

- **Small update.** 128 export records first observed in this archive and 22 no longer observed. No Objective-C declaration changes in the ten inventoried images, and no SkyLight internal-function-name changes. The strings that changed in AppKit, SkyLight, HIServices and Dock are only build-root paths ([comparison](../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md), lines 5–31).
- **Per-app "Live Activity" switch evidence in 26C60.** `libAccessibility.dylib` adds four names for a hidden-client list. System Settings' Privacy & Security extension contains the getter and setter names, an Accessibility per-app sheet switch identifier, and a "Live Activity" title. Its help text reads: "Show a Live Activity while “%@” is controlling other apps or your Mac. App activity will always appear in the menu bar." The call connecting the switch to the setter was not traced. For OmniWM, this appears to be the user-facing control for the Accessibility "in use" Live Activity that the [26C5056a live check](../26C5056a/LIVE-CHECK.md) saw start for posted clicks. Per the help text, app activity still appears in the menu bar. The switch was not tested, and neither was whether it covers posted clicks.
- **The per-app trust check is now public SDK API.** The 27.3 SDK declares `kAXTrustedCheckOptionTargetBundleIdentifier` and `kAXTrustedCheckTargetAllApplications`. It also states that plain `AXIsProcessTrusted()` can be true when only some apps are allowed. The [26C5047e assessment](../26C5047e/OMNIWM-ASSESSMENT.md), line 37, already identified that some-app versus all-app gap and reached the constants by dynamic lookup. OmniWM at `4227d2af9` still uses only the plain check and never tests for `kAXErrorAPIDisabled`. What is new is that OmniWM can now reference the constants directly behind a 27.3 availability check. Runtime behavior is unchanged from beta 3 and was not tested here.
- **Window-management code is essentially unchanged.** WindowManagement, HIServices and CoreDisplay show zero changed functions within the screen's coverage. SkyLight's one code change is in hang-tailspin diagnostics. WindowManager's three candidates are data layout only. The 26C5056a posted-input tagging, per-app permission predicates and file-panel validation carry forward.
- **Trackpad frames: one new format.** MultitouchSupport's frame dispatcher gains a parser for report type `0x5a` (the new `MTParse_SABinary`). The source device, whether those reports reach the contact-frame callback OmniWM registers, and any gesture or timing effect are unknown.
- **Image and PDF hardening** in CoreGraphics, QuartzCore and AppKit image code. The save panel gains a filename conversion. Neither touches an OmniWM window-management path.

Counts are records, not features or public callable APIs. UUID changes identify different binaries, not behavior. Nothing here was tested live.

## Captured differences

| Evidence | Added | No longer observed | Changed |
|---|---:|---:|---:|
| Whole-cache exported-symbol records | 128 | 22 | 0 |
| Library paths / UUID sets | 0 | 0 | 1,789 |
| SkyLight internal function names | 0 | 0 | 0 |
| Objective-C, all ten images | 0 | 0 | 0 |
| Strings: CoreGraphics / QuartzCore / AppKit / CoreDisplay / SkyLight / HIServices / Dock | 137 / 40 / 24 / 12 / 2 / 1 / 1 | 131 / 40 / 24 / 12 / 2 / 1 / 1 | 0 |

From the [comparison README](../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md) and [summary.json](../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/summary.json). Only two string files contain anything besides build-root paths:

- **CoreGraphics:** five vImage and mask failure messages, plus `CG-SEC-185803178: invalid function for type 6/7 shading`.
- **QuartzCore:** its version string changes from `26C5053a` to `26C51`.

[SOL's triage](evidence/sol/whole-cache-triage.md) groups all 150 export records. Apart from the four `libAccessibility` names, the families are Find My/AirTag, Home, poster/wallpaper archive handling, image processing and XR projection, a ScreenSharingKit Continuity error enum, WebCore and Health signature variants, and three IntelligenceFlow on-screen-context helpers no longer observed. None is a window-frame, Spaces, event-tap, event-posting, menu-bar, display-reconfiguration or ScreenCaptureKit entry point.

## Accessibility Live Activity: per-client hide switch

**Names.** `libAccessibility.dylib` adds four names, first observed in this archive (change records 147–150; [names and strings](evidence/claude/asm/libAccessibility-hidden-clients-names.txt)):

- `_AXAPIUsageLiveActivityHiddenForClient`
- `_AXAPIUsageSetLiveActivityHiddenForClient`
- `_AXAPIUsagePruneLiveActivityHiddenClients`
- `kAXAPIUsageLiveActivityHiddenClientsDidChangeNotification`

The library's strings add the preference key `APIUsageLiveActivityHiddenClients` and the Darwin notification `com.apple.accessibility.api-usage.live-activity-hidden-clients.changed`.

**Behavior** ([disassembly](evidence/claude/asm/libAccessibility-hidden-clients-26C60.asm), live 26C60 cache via `dyld_info -disassemble`):

- The setter rejects a null client.
- It then compares two values obtained through unresolved shared-cache stubs and requires a third value to be positive. A typed reading of those checks was not established.
- It updates an ordered set under `_AXAPIUsageLiveActivityHiddenClientsLock`, writes the set back and posts the change notification.
- Prune applies a filter block to the same set.

**Callers.** No shared-cache image imports these functions: no matches in a full `dyld_info -imports -all_dyld_cache` dump. The System Settings extension `SecurityPrivacyExtension.appex` contains both the getter and setter names as strings, with no matching import entry. That fits a runtime lookup, though the lookup site itself was not traced. The extension also contains the `AccessibilityDestinationsSheet_LiveActivitySwitch` identifier and these English strings ([extract](evidence/claude/settings/security-privacy-extension.txt)):

- `ACCESSIBILITY_LIVE_ACTIVITY_TITLE` = "Live Activity"
- `ACCESSIBILITY_LIVE_ACTIVITY_DETAIL %@` = "Show a Live Activity while “%@” is controlling other apps or your Mac. App activity will always appear in the menu bar."

The extension's strings were read from the installed 26C60 system. The archive does not capture System Settings, so whether the switch existed in 26C5056a is unknown; the library backing it is first observed here.

**OmniWM relevance (hypothesis, not tested).** The 26C5056a live check reproduced OmniWM's hidden-bar click sequence and saw `AXVisualSupportAgent` start an `XVSDisplayInUseLiveActivityAttributes` Live Activity for the poster ([live check](../26C5056a/LIVE-CHECK.md), point 4). On 26C60, the help text says OmniWM's Accessibility sheet has a switch for that Live Activity. The switch-to-setter call was not traced and the switch was not tried. The help text says app activity will still appear in the menu bar. Whether the agent honors the list for posted-event reports, as opposed to Accessibility API use only, was not traced. OmniWM needs no code change to benefit. A short note in OmniWM's permission or onboarding help would tell users where the switch is.

## Accessibility trust: per-app checks now documented

The 27.3 SDK's `AXUIElement.h`, lines 55–84 ([SOL's SDK report](evidence/sol/sdk-27.3-public.md), first table):

- documents `kAXTrustedCheckOptionTargetBundleIdentifier`, which takes a bundle ID or an array of them;
- documents `kAXTrustedCheckTargetAllApplications`;
- states that `AXIsProcessTrusted()` "returns TRUE if the current process is trusted for all applications, or if the user may have allowed it to access at least one application";
- says a request a target app has not allowed "fails with kAXErrorAPIDisabled", and that callers should not cache the result.

Claude re-read those header lines. Both constants are `API_AVAILABLE(macos(27.3))`. They were already exported in 26C5047e and 26C5056a, and the [26C5056a note](../26C5056a/README.md#accessibility-hiservices) found the per-app predicates returning true. HIServices has zero changed functions in this update, so the runtime behavior is the beta 3 behavior; the documentation is what is new.

OmniWM at `4227d2af9` calls `AXIsProcessTrusted()` alone in these places:

- [AccessibilityPermissionMonitor.swift](../../../../OmniWM/Sources/OmniWM/Core/Ax/AccessibilityPermissionMonitor.swift), lines 18, 24 and 31
- [LaunchPermissionsWindowController.swift](../../../../OmniWM/Sources/OmniWM/UI/LaunchPermissionsWindowController.swift), line 103
- `SystemAPIProbes.swift`, line 13
- `ShellNotificationAccessibility.swift`, lines 26, 45 and 63
- `WiFiSettingsJoiner.swift`, line 25
- `CommandPaletteEnvironment.swift`, line 307

Its prompts pass only `kAXTrustedCheckOptionPrompt` (`LaunchPermissionsWindowController.swift`, line 106; `AXManager+Applications.swift`, line 58). A source search finds no handling of `kAXErrorAPIDisabled`.

The [26C5047e assessment](../26C5047e/OMNIWM-ASSESSMENT.md), lines 27–37, called this "a confirmed semantic compatibility/diagnostic gap for that state". It reached the constants by dynamic resolution because no SDK declared them. The gap is still present at `4227d2af9`.

**Hypothesis (not tested).** On 27.3, if a user grants OmniWM access to only some apps, OmniWM reports itself as fully permitted. Its AX reads and writes to the other apps fail with `kAXErrorAPIDisabled`, which surfaces as generic window-management failures. A `macOS 27.3`-gated check and prompt targeting `kAXTrustedCheckTargetAllApplications` would make the permission state and the request exact. OmniWM's deployment target is macOS 26 (`Package.swift`, line 14), so the change needs an availability check. No OmniWM code was changed.

## Function screen

The unchanged [fndiff-v2 tool](../26B118/evidence/fndiff-v2/METHOD.md) ran over the ten images: exit 0 in 101 s ([log](evidence/claude/fndiff-run.log), [summary](evidence/claude/fndiff/summary.json)).

| Image | Paired | Code | Data-layout | Added | Removed |
|---|---:|---:|---:|---:|---:|
| WindowManagement | 900 | 0 | 0 | 0 | 0 |
| HIServices | 2,068 | 0 | 0 | 0 | 0 |
| CoreDisplay | 2,342 | 0 | 0 | 0 | 0 |
| WindowManager | 12,601 | 0 | 3 | 0 | 0 |
| SkyLight | 20,870 | 1 | 6 | 0 | 0 |
| MultitouchSupport | 634 | 2 | 3 | 5 | 0 |
| HIToolbox | 14,331 | 0 | 29 | 0 | 0 |
| QuartzCore | 14,325 | 15 | 10 | 1 | 1 |
| AppKit | 110,042 | 33 | 5 | 0 | 0 |
| CoreGraphics | 15,188 | 147 | 1,175 | 101 | 101 |

**SkyLight.** The only code candidate is `should_emit_tailspins`. In 26C5056a, with no override, it returns true. In 26C60 it instead returns a second, lazily computed byte ([old](evidence/claude/asm/should_emit_tailspins-27.3-26C5056a-arm64e.asm) and [new](evidence/claude/asm/should_emit_tailspins-27.3-26C60-arm64e.asm)). This is hang-diagnostics policy.

The six data-layout candidates are `SLSBinaryLogDClkDown`, `SLSBinaryLogDClkMotionReset`, and `SLCADisplay::process_display_connect` and `process_display_disconnect` with their blocks. None of the 26C5056a event-tagging functions is among them ([SOL, point 2](evidence/sol/permissions-appkit.md)).

**WindowManager.** Data layout only: `PreferencesController.preferences` and two outlined helpers.

**MultitouchSupport.** `mt_ProcessMultitouchFrame` grows from 3,288 to 3,324 bytes. It adds a `cmp w2, #0x5a` case that calls the new `_MTParse_SABinary`, beside the existing `_MTParse_CompactV4BinaryPath`, and reorders the existing 0x28/0x29/0x31 and 0x75–0x77 comparisons ([old](evidence/claude/asm/mtpf-27.3-26C5056a-arm64e.txt) and [new](evidence/claude/asm/mtpf-27.3-26C60-arm64e.txt) normalized bodies). The new parser and its `SABinaryParser` helpers handle "InjExt" data and points. OmniWM's [MultitouchBinding.swift](../../../../OmniWM/Sources/OmniWM/Core/Multitouch/MultitouchBinding.swift), lines 75–84, registers `MTRegisterContactFrameCallbackWithRefcon`. Whether 0x5a reports are delivered to that callback was not traced. Their source device and any effect on gestures were not established either.

**CoreGraphics.** The 147 code candidates concentrate in image decode and PDF paths: `CGImageCreateCopyByApplyingSoftMask` (1,204 → 1,464 bytes), indexed conversion, PDF type 6 shading and inline images. They match the new `CG-SEC` and vImage failure strings. The data-layout set includes OmniWM's `CGSNewRegionWithRect`. Its only difference is the address of a once-initialization literal (`#0xfd8` → `#0xfa8`), with unchanged logic ([old](evidence/claude/asm/region-27.3-26C5056a-arm64e.txt) and [new](evidence/claude/asm/region-27.3-26C60-arm64e.txt)).

**QuartzCore.** Code candidates in the render decoder (`decode_keypath`, `decode_object`, `Layer` decoding), shared-memory bitmap and port handling (`Shmem::new_bitmap`, `Shmem::port`, new `Shmem::new_shmem`), and display initialization and timing. These read as input validation and display bring-up, not compositor behavior that OmniWM controls.

**AppKit.** Most candidates are Swift closure destructors and XPC `perform(action:remoteObject:)` thunks with unchanged size. The named changes:

- `NSBitmapImageRep _fromCGImage:performBlockUsingMutableData:`, with the `CGImageGetOrientation` import no longer present;
- two `NSRemoteSavePanel` save paths, which now call `__NSNavPosixNameForHFSName` ([SOL, point 4](evidence/sol/permissions-appkit.md)). OmniWM's theme export uses `NSSavePanel`; the behavior was not tried.

## Carried forward from 26C5056a

Per [SOL's report](evidence/sol/permissions-appkit.md), points 2–4, within the screen's coverage:

- the posted-input tag and route-report path in SkyLight, including the 288-byte event record;
- the per-app Accessibility predicates returning true (`_AXPerAppPermissionsFeatureEnabled` and `_HIS_AXDisplayInUseEnabled`, still aliased at `0x192a1055c`);
- the open/save panel selection validation.

## OmniWM dependency check

None of the 20 distinct names no longer observed matches an import of the cached Homebrew OmniWM 0.9.0 release, the user-local `OmniWM Dev.app`, `omniwmctl`, the bundled Now Playing library, or a name in the source at `4227d2af9` ([SOL](evidence/sol/omniwm-dependency-check.md), point 1). `/Applications/OmniWM.app` was absent at inspection. The SkyLight movement, transaction, Spaces and menu-bar auto-hide calls OmniWM uses remain exported, and their implementing images show no logic candidates (point 2).

The 27.3 SDK scan found no new public API for moving or resizing other apps' windows, Spaces, display reconfiguration, event posting or taps, or screen capture. It found the AX trust constants above. It also found `NSWindow.disablesDirectTouchSystemGestures` and SwiftUI `directTouchSystemGesturesDisabled(_:)` for app-owned windows; their runtime encodings were already present in 26C5056a ([SDK report](evidence/sol/sdk-27.3-public.md)).

## Evidence

- **Claude:** [fndiff/](evidence/claude/fndiff/) per-image JSON and summary; [asm/](evidence/claude/asm/) the cited bodies and names; [settings/](evidence/claude/settings/security-privacy-extension.txt) the System Settings extension extract; [strict-verify.log.gz](evidence/claude/strict-verify.log.gz).
- **SOL:** copies of its reports with links re-based to this folder: [whole-cache-triage.md](evidence/sol/whole-cache-triage.md), [sdk-27.3-public.md](evidence/sol/sdk-27.3-public.md), [permissions-appkit.md](evidence/sol/permissions-appkit.md) and [omniwm-dependency-check.md](evidence/sol/omniwm-dependency-check.md). [ORIGINALS.json](evidence/sol/ORIGINALS.json) gives each original path, the rewrite rules and the SHA-256.
- **Cross-checks:**
  - Claude re-read the AX header lines and the `CGSNewRegionWithRect` bodies that SOL flagged, and found the hidden-client getter and setter names that SOL left open in the System Settings extension, alongside the switch identifier and help text. The switch-to-setter call itself remains untraced.
  - SOL checked Claude's screen results against the 26C5056a function starts, ObjC encodings and strings.

## Method, coverage and integrity

- **Capture:** `./tools/api-history capture`, exit 0, default baseline 26C5056a.
- **Strict verify:** exits 1 because of the 5,237 historical metadata errors already recorded in older snapshots. 26C5056a and 26C60 each have zero integrity errors, zero unreadable files and zero provenance differences ([log](evidence/claude/strict-verify.log.gz)).
- **Not done:** live probes, permission prompts, app launches, UI observation or timing. OmniWM's checkout was read at `HEAD` only; its uncommitted edits were not read or changed.
- **Limits:** the screen's unresolved shared-cache references; images outside the ten; the System Settings binary is not archived; the hidden-client setter's two unresolved comparisons.

## Unresolved

- Whether `AXVisualSupportAgent` consults the hidden-client list for posted-event (`sendingEvents`) reports as well as for Accessibility API use. Also unresolved: what "App activity will always appear in the menu bar" shows for OmniWM.
- Which hardware emits MultitouchSupport report type 0x5a, and whether those reports reach OmniWM's contact-frame callback.
- The call connecting the Settings switch to `_AXAPIUsageSetLiveActivityHiddenForClient`, and whether the switch existed in 26C5056a.
- OmniWM's real behavior with a partial (per-app) Accessibility grant on 27.3.
