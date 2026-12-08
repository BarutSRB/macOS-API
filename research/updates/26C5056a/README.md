# macOS 27.3: 26C5047e → 26C5056a

Question: what changed after the installed macOS update? The user also linked the [Beta Profiles page for macOS 27.3 beta 3](https://betaprofile.dev/macos-27-3-beta-3/) as optional context that should not lead the work. It was consulted only after the capture-based triage below had been written.

The [live check](LIVE-CHECK.md) followed on 2026-12-03, as a fixture reproduction of OmniWM's click sequence run with the user's approval. It confirms the posted-click reporting chain on this build, up to an Accessibility "display in use" Live Activity marked shown. It also resolves level 4: token pid 0, or WindowServer's own pid.

Both sides are **macOS 27.3, arm64e shared-cache captures**, builds **26C5047e → 26C5056a**. The new capture was requested and collected on 2026-12-03 UTC, Mac16,9, SIP enabled. Host kernel architecture is arm64; the captured cache architecture is arm64e. See [new identity](../../../snapshots/27.3-26C5056a-arm64e/system-info.txt), lines 1–10, and [old identity](../../../snapshots/27.3-26C5047e-arm64e/system-info.txt), lines 1–10. Both the [old](../../../snapshots/27.3-26C5047e-arm64e/manifest.json) and [new manifests](../../../snapshots/27.3-26C5056a-arm64e/manifest.json) report all 42 datasets captured, the same collector tooling digest, Xcode 27.0 (27A5209h) and SDK 27.0. No SDK datasets were collected. The linked page and Apple's release notes call 26C5056a "Beta 3"; the archive itself records only the build.

Claude and SOL (Codex) split the work. Claude ran the capture, comparison, strict verification, ten-image function screen and the WindowServer event-path analysis. SOL triaged the whole cache, the Accessibility/TCC and AppKit file-panel paths, the OmniWM dependency check and the page claim map. Each spot-checked the other's cited evidence. See the [evidence index](evidence/README.md).

## Summary

- **The surface change is small.** There are 705 export records first observed in this archive comparison and 119 no longer observed. No library path was added or removed. Apple Intelligence, Siri and Settings scaffolding account for most additions; HomeKit camera-streaming names account for most removals.
- **Window-management code is essentially unchanged.** The function screen detected zero changes in WindowManagement and MultitouchSupport within its coverage; unresolved external references prevent a stronger "identical" claim. WindowManager, CoreDisplay, QuartzCore and HIToolbox show only data-layout candidates. CoreGraphics' one confirmed logic change is in PDF finalization.
- **The substantive change is WindowServer's handling of posted input.** The event record grew from 280 to 288 bytes to hold a new tracking-use byte. Events posted by a process at the broad post-events level (2) are now stamped with the poster's audit token and tagged for a live-activity report. When such an event is routed to a recipient, a new routing path can report the access to TCC as `kTCCServicePostEvent`. The report is subject to the tag, a record flag, the per-target interaction classification, a recipient connection and the poster's level. In 26C5047e these events were not stamped. Apple's Beta 3 notes list a matching resolved issue for CoreGraphics-posted input.
- **Per-app Accessibility permissions are no longer behind feature flags.** HIServices' per-app and display-in-use predicates now return true. SkyLight retired its per-target TCC flag. A new permission level 4, derived from a new "unlimited audit token" check, is exempt from tracking and is treated like level 2 at event-tap sites.
- **AppKit's open/save panel now validates selections** before issuing sandbox extensions, and cancels if a chosen file or folder moved during selection.

Counts are records, not features or public callable APIs. UUID changes identify different binaries, not behavior. Intermediate builds and exact introduction dates are unknown. Nothing here establishes UI presentation, enabled behavior on a particular account, grant migration or performance.

## Captured differences

The [generated comparison](../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/README.md), lines 5–31, and [machine summary](../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/summary.json) cover the whole cache's exports plus the deeper window-management datasets:

| Evidence | Added | No longer observed | Changed metadata |
|---|---:|---:|---:|
| Whole-cache exported-symbol records | 705 | 119 | 0 |
| Library paths / UUID sets | 0 | 0 | 2,941 |
| SkyLight internal function names | 156 | 157 | 0 |
| Objective-C: AppKit | 73 | 3 | 1 |
| Objective-C: SkyLight | 0 | 0 | 52 |
| Objective-C: the other eight images | 0 | 0 | 0 |
| Strings (AppKit, CoreDisplay, CoreGraphics, Dock, HIServices, QuartzCore, SkyLight) | 230 | 223 | 0 |

Here and below, **record** means the 1-based decompressed ordinal in [changes.jsonl.gz](../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/changes.jsonl.gz). Most SkyLight internal-name records are renumbered soft-link helpers; after suffix normalization, nine names are first observed and ten are no longer observed (records 3766–4078, listed below).

## WindowServer: posted input now carries live-activity tracking

### Event record layout

All 52 changed SkyLight Objective-C records (records 4156–4207) are a single type change. `SLSEventRecord` gains a `C` (byte) field between its `{?=[8I]}` audit token and the trailing `^{__CFData}` pointer. The [old](evidence/claude/layout/old.enc) and [new encodings](evidence/claude/layout/new.enc) are retained. `_SLSEventRecordLength` returns **280** in 26C5047e and **288** in 26C5056a: [old](evidence/claude/asm/old-SLSEventRecordLength.asm) and [new](evidence/claude/asm/new-SLSEventRecordLength.asm), line 3. Across SkyLight, 108 instructions in 73 event-record functions change `#0x118` to `#0x120`, and pointer accesses at `[x,#0x110]` move to `[x,#0x118]` ([census](evidence/claude/insn/SkyLight-code-diffs.json.gz)). The new byte therefore sits at offset 0x110, and the trailing pointer moved from 0x110 to 0x118. Clients that construct or parse raw event records by size would see this change. Public CGEvent APIs keep the record opaque.

### The new byte is a tracking-use tag

New `event_is_tracked_for(record, use)` reads byte 0x110 and requires it to equal `use`. It then applies the same audit-token validity test that 26C5047e used alone ([new](evidence/claude/asm/new-event_is_tracked_for.asm), lines 3–17; record 3804). `WSEventIsQuarantined` changes from that token test alone ([old](evidence/claude/asm/old-WSEventIsQuarantined.asm), lines 3–16) to `event_is_tracked_for(event, 1)` ([new](evidence/claude/asm/new-WSEventIsQuarantined.asm), lines 3–4). `live_activity_notify_of_routing` asks for use 2 ([new](evidence/claude/asm/new-live_activity_notify_of_routing.asm), lines 16–17). In short, 1 marks quarantine tracking and 2 marks a pending live-activity report.

The byte is written in nine new places ([access census](evidence/claude/insn/tracking-byte-accesses.txt)):

- `CGXMarkUpSyntheticEvent` sets it to 1 or 2.
- Quarantine admission and delivery, broadcast, event-tap re-posting, sticky-connection and hot-key handling, and the live-activity helper clear it.

Those release paths still reset the audit token exactly as in 26C5047e. A hypothesis that the token was now preserved for attribution was checked and rejected. Event quarantine itself already existed in 26C5047e (`WSEventQuarantineCheck`, `DecideAdmission`, `DecideDelivery`, `Backstop`, `DeferSideEffectIfNecessary`, `ContextApply`). This build adds the tag and an assertion, `WSEventIsQuarantined(event)` in `filter_recipient_allowed`, `WSEventQuarantine.cc` (records 4653–4654).

### Which posts are tagged

In 26C5047e, `CGXMarkUpSyntheticEvent` sets `w21 = (level != 2)` from `WSAuditTokenGetPostEventsPermissionLevel` and stamps the poster's token into the record only when `w21` is set ([old](evidence/claude/asm/old-CGXMarkUpSyntheticEvent.asm), lines 32–34 and 125–133). Posts from level-2 processes therefore carried no stamp. In 26C5056a, levels 2 and 4 enter the existing markup branch (lines 27–30), and the final assignment differs by level ([new](evidence/claude/asm/new-CGXMarkUpSyntheticEvent.asm), lines 110–122):

| Poster's post-events level | 26C5047e | 26C5056a |
|---|---|---|
| 2 (broad right) | no stamp | token stamped, tag 2 (live-activity report) |
| 4 (new; "unlimited" token) | not returned by the 26C5047e getters | no stamp |
| any other | token stamped (quarantine) | token stamped, tag 1 (quarantine) |

### Report on routing

`WSEventLiveActivityNotifyOfRouting` resolves the recipient connection and the existing per-target interaction classification, then calls the helper ([new](evidence/claude/asm/new-WSEventLiveActivityNotifyOfRouting.asm); record 3775). Quarantine admission and delivery compute the same classification before calling the helper ([admission](evidence/claude/asm/new-WSEventQuarantineDecideAdmission.asm), lines 18–19 and 36; [delivery](evidence/claude/asm/new-WSEventQuarantineDecideDelivery.asm), lines 37–43).

`live_activity_notify_of_routing` handles only tag 2, and returns early if a record flag bit at offset 0x80 is set ([new](evidence/claude/asm/new-live_activity_notify_of_routing.asm), lines 16–43; record 3828). Two cases follow:

- If the classification is false, or there is no recipient connection, it clears the tag and token without reporting.
- Otherwise it takes the recipient's audit token from the connection's object (a zero token if that object is absent) and re-reads the poster's level. For level 2 it calls `SLAccessControlAuditTokenNotifyForTarget(poster, recipient)`, then clears the tag and the token.

The classification, [`WSEventIsPerTargetPostableInteraction`](evidence/claude/asm/new-WSEventIsPerTargetPostableInteraction.asm), lines 6–30, determines which events can be reported:

- **Always eligible:** event types 1–4 (left/right mouse down/up), 22 (scroll wheel), 25–26 (other mouse down/up) and 28.
- **Eligible only where the BackCountry feature is available:** types 10–12 (key down/up, flags changed) and type 14 with subtype 7. BackCountry's lazy computation passes default argument 0 (lines 40–45); its runtime value was not read.
- **Not reportable:** mouse moves and drags.

[SOL](evidence/sol/skylight-permissions.md), conclusion 4, found the same masks in both builds.

`SLAccessControlAuditTokenNotifyForTarget` resolves `tcc_authorization_notify_live_activity_of_access` and invokes it with `kTCCServicePostEvent` (record 3767; [SOL, SkyLight conclusion 2](evidence/sol/skylight-permissions.md); [resolved CFString](evidence/claude/insn/resolved-cfstrings.txt)). Quarantine admission and delivery call the helper directly. Event-tap re-posting and annotated-event continuation reach it through the wrapper ([call-target differences](evidence/claude/insn/SkyLight-call-target-diffs.txt); SOL, same conclusion).

TCC adds four exports first observed here: `kTCCAccessCheckOptionNotifyLiveActivity`, `tcc_authorization_notify_live_activity_of_access` and a message-option getter and setter (records 553–556). The target-specific posting check now builds its options with both the prompt and notify-live-activity keys (records 3845–3846; [SOL, conclusion 3](evidence/sol/skylight-permissions.md)).

**Interpretation.** On this build, mouse-button or scroll input posted through CoreGraphics by a process at level 2 and routed to another app should produce a TCC live-activity report that names the poster and the recipient. Key input is reported only where the BackCountry feature is available. Apple's Beta 3 notes describe the same behavior as a resolved issue: CoreGraphics-posted mouse and keyboard input could fail to show a live activity, while Accessibility-API apps and listening taps were unaffected. The code change is consistent with that fix. Visible UI, rate limiting, which grant yields level 2 on a given Mac, and routing cost were not tested.

### Permission levels and event taps

`WSAuditTokenGetPostEventsPermissionLevel` and `…MonitorEventsPermissionLevel` no longer consult the per-target feature flag. They call the new `audit_token_is_unlimited` (record 4078) and can return level 4. The 26C5047e post-events getter returns 2 for a cached broad right. For a cached per-target right it returns 1 when the per-target flag is available and 2 when it is not. Otherwise it returns 0 ([old](evidence/claude/asm/old-WSAuditTokenGetPostEventsPermissionLevel.asm), lines 22–24 and 39–50). The new one returns 4 after `audit_token_is_unlimited` ([new](evidence/claude/asm/new-WSAuditTokenGetPostEventsPermissionLevel.asm), lines 16–18). Per-target rights now stay distinct instead of being folded into level 2 by a flag ([SOL, conclusion 1](evidence/sol/skylight-permissions.md)).

Several sites that tested only level 2 in 26C5047e now accept 4 or 2:

- tap placement: [`__XPlaceTap`](evidence/claude/asm/new-XPlaceTap.asm), lines 138–140
- tap revocation: [`update_tap_revocation`](evidence/claude/asm/new-update_tap_revocation.asm), lines 20–21
- tap owner flags: [`fetch_tap_owner_flags`](evidence/claude/asm/new-fetch_tap_owner_flags.asm), lines 66–68
- the background event mask and the synthetic markup above

Compare the [old tap placement](evidence/claude/asm/old-XPlaceTap.asm), line 111, and [old revocation](evidence/claude/asm/old-update_tap_revocation.asm), line 20.

The largest changed function is `post_filtered_event_tap_data`, the path for events an active tap hands back (348 changed instructions). It now calls the new `classify_tap_path_post(style, …, level)` twice and quarantine admission, and no longer calls the post-events level getter directly (record 3819; [call-target differences](evidence/claude/insn/SkyLight-call-target-diffs.txt)). The classifier's full result encoding was not decoded; part of it is a jump table ([new](evidence/claude/asm/new-classify_tap_path_post.asm)).

### Feature checks inlined, not retired

Seven `_WSIs…Available` wrappers are no longer observed by name (records 3776, 3778–3783). Six of them retain runtime checks: their call sites now inline the cached availability byte and lazy computation ([old call sites](evidence/claude/insn/removed-availability-callers-old.txt)). The seventh, `_WSIsPerTargetTCCSupportAvailable` (record 3781), was retired together with its flag (see the permission-level section above). For example, `-[WSGestureEventProcessor event_find_window:annotationParams:]` calls the trackpad wrapper at [old line 19](evidence/claude/asm/old-gesture-event_find_window.asm). The new body reads the byte at lines 20–21 and computes it at lines 120–128, using the CFString `WSTrackpadSystemGestures` and `_TrackpadSystemGesturesDefaultValueFunction` ([new](evidence/claude/asm/new-gesture-event_find_window.asm); [resolved](evidence/claude/insn/resolved-cfstrings.txt)).

The feature-name strings TrackpadSystemGestures, DirectTouchEventType, BackCountry, SidecarQFA and ModernSidecarProcessor remain in both builds' SkyLight strings. Of ten default-value callbacks, only `_PerTargetTCCSupportDefaultValueFunction` is no longer observed (record 3766; [old](evidence/claude/insn/27.3-26C5047e-arm64e.defaultvalue.txt) and [new lists](evidence/claude/insn/27.3-26C5056a-arm64e.defaultvalue.txt)). Only the per-target TCC flag was retired. The trackpad system gesture, direct-touch, Sidecar, BackCountry and Mach-hoisted BackBoardServices checks remain runtime feature checks.

The new `_WSDirectTouchEventType` returns event type 18 when the direct-touch flag is on and 29 otherwise. The new `_WSIsCGEventAttachHIDEvent` selects event types by mask, adding type 18 under that flag ([new](evidence/claude/asm/new-WSDirectTouchEventType.asm), [new](evidence/claude/asm/new-WSIsCGEventAttachHIDEvent.asm); records 3774, 3777). Both factor out checks that previously used the inlined wrapper.

### Remaining SkyLight screen results

`PKGEventsProposeWindowDragMovement` changes only 14 byte accesses from `[x25,#0xcf8]` to `#0xd08` ([old](evidence/claude/asm/old-PKGEventsProposeWindowDragMovement.asm) and [new](evidence/claude/asm/new-PKGEventsProposeWindowDragMovement.asm), lines 81, 84 and following). This points to a 16-byte growth earlier in an internal structure, with no drag-logic change detected.

Of SkyLight's 311 code/constant candidates, the tooling classed 166 as page-relative offset changes only, 7 as event-record size/offset shifts only, and 138 as other changes ([logic changes](evidence/claude/insn/SkyLight-logic-changes.json)). The call-target comparison of the 66 largest assigns them to the groups above or to stack-frame and register-allocation differences. The 72 smaller ones (at most six changed instructions each) were not individually reviewed.

## Accessibility (HIServices)

- `_AXPerAppPermissionsFeatureEnabled` and `_HIS_AXDisplayInUseEnabled` previously called a feature helper with `TCC` and `AX_PER_APP_PERMISSIONS` or `AX_TRANSPARENCY_INDICATOR`. Both names now alias one body, `mov w0, #1; ret`, at `0x192a1055c` (string records 4563–4565). The function screen's "removal" of the display predicate is this alias. SOL found it ([report, conclusion 1](evidence/sol/hiservices-permissions.md)); Claude re-checked the bytes and both aliases in `nm`.
- `_accessDecisionForRequester` (652 → 964 bytes) adds a lock-guarded, one-entry cache of zero results from the broad check. Entries are keyed by requester token, responsible identity, access epoch and TCC change generation, with an age bound of 5,000,000,000 in the caller's clock units (`_AXGlobalAccessCacheLookup` at `0x192a100bc–0x192a100c8`). See [SOL, conclusion 3](evidence/sol/hiservices-permissions.md); Claude re-checked the constant.
- `AXIsProcessTrustedWithOptions` keeps its 3,092-byte target-parsing path and both target option names. Positive broad authorization still returns directly; the constant predicate removes only the flag lookup in front of the per-app branch. AccessibilityFoundation adds `AXFRecentlyDeniedApplication` ([SOL privacy, conclusion 2](evidence/sol/privacy-tcc.md)). The [26C5047e live Accessibility results](../26C5047e/accessibility/README.md) describe that build and are not revalidated here.

## AppKit

- **Open/save panel.** New `NSOSPFileSelection`, `NSOSPOpenEntry` and `NSOSPSaveEntry` classes replace the name- and path-based paths in `NSRemoteSavePanel` (records 4082–4155). Selections are validated before sandbox extensions are issued. New alert text cancels an open or save when a file or destination moved during selection. AppKit adds an import of the existing `_SANDBOX_EXTENSION_CANONICAL`, and a `/.nofollow` path string appears (record 4215). See [SOL's report](evidence/sol/appkit-file-panels.md). The exact consumer of the canonical flag is unresolved.
- **Menu bar agent.** `NSMenu(MenuBarAgent)` adds `+_agent_presentMainMenuItemFromEvent:`, `+_triggerActionForItem:source:completionHandler:` and `+_triggerActionWithEventForItem:source:completionHandler:`, plus the string `NSMenuTriggerMenuBarItemFromEvent` (records 4079–4081, 4211–4212, 4267). They extend 27 existing `_agent_` methods of that category. "Agent" here is the category name for menu-bar-agent support, not an AI feature. The bodies were not decompiled.
- AppKit's function-screen counts (10,138 changed) are dominated by Swift and outlined-helper renumbering, as in earlier builds. Only the named items above are claims.

## Whole cache

[SOL's triage](evidence/sol/whole-cache-triage.md) groups all 824 export records:

| Family | Added | No longer observed |
|---|---:|---:|
| Intelligence, search, Siri and Settings | 479 | 30 |
| Photos, games, stickers and TV | 72 | 3 |
| Home, HomeKit and HomePod | 66 | 62 |
| FaceTime and ConversationKit | 45 | 24 |
| Access, credentials and containment | 25 | 0 |
| System support | 18 | 0 |

Highlights:

- IntelligenceFlowPlannerSupport (+158) and IntelligenceFlowContext (+97).
- AppIntents Settings schema names (+32).
- The same 31 HomeKit camera, certificate and WebRTC names no longer observed in both the native and the iOSSupport HomeKit.
- TCC's live-activity names, covered above.

These names establish shipped interfaces and metadata, not enabled features.

## OmniWM relevance (static)

- **No missing dependency.** None of the 82 distinct removed export names matches an import of the installed OmniWM executable, `omniwmctl` or the bundled Now Playing library. None matches a name in the source at `a8ca9f543d0e`. The permission entry points OmniWM uses remain exported ([SOL](evidence/sol/omniwm-dependency-check.md)).
- **Posted input and taps.** The source at that commit posts CGEvents from several places:
  - [MouseWarpHandler.swift](../../../../OmniWM/Sources/OmniWM/Core/Controller/MouseWarpHandler.swift), line 41
  - [PointerEdgeBarrier.swift](../../../../OmniWM/Sources/OmniWM/Core/Controller/PointerEdgeBarrier.swift), line 392
  - [HiddenBarClickForwarder.swift](../../../../OmniWM/Sources/OmniWM/UI/HiddenBar/HiddenBarClickForwarder.swift), lines 132–133
  - [CommandPaletteEnvironment.swift](../../../../OmniWM/Sources/OmniWM/UI/CommandPalette/CommandPaletteEnvironment.swift), lines 297–298
  - [MediaController.swift](../../../../OmniWM/Sources/OmniWM/Core/Shell/MediaController.swift), line 396
  - [ShellNotificationAccessibility+History.swift](../../../../OmniWM/Sources/OmniWM/Core/Shell/ShellNotificationAccessibility+History.swift), lines 57 and 116

  It also installs three active taps: [hotkeys](../../../../OmniWM/Sources/OmniWM/Core/Input/Hotkeys.swift), lines 278–281, and [mouse handling](../../../../OmniWM/Sources/OmniWM/Core/Controller/MouseEventHandler+EventTaps.swift), lines 163–166, on the session tap; the [pointer edge barrier](../../../../OmniWM/Sources/OmniWM/Core/Controller/PointerEdgeBarrier.swift), lines 251–254, on the HID tap. A listen-only annotated tap is at lines 106–109 of the mouse-handling file.
- **Hypothesis (not tested).** If OmniWM's posting right resolves to level 2 on this build:
  - Its synthetic mouse-button clicks (hidden-bar forwarding at lines 132–133; the notification clock click at line 116) are tagged and report-eligible when routed to another app, and may appear in macOS's activity transparency for controlling other apps.
  - Its key posts (command palette; the notification Escape sent with `postToPid`, line 57) are eligible only where BackCountry is available. Whether `postToPid` delivery reaches the same routing helper was not traced.
  - Its pointer warps and edge-barrier moves are `.mouseMoved` events, and its media keys are system-defined subtype 8. On the new routing path, the classifier excludes both, so they are cleared there without a report. Other paths were not traced for them.
  - Events handed back by its active taps pass through the new tap classification and quarantine admission.
  - OmniWM's Accessibility-API window operations are a separate path; Apple's note says the original issue did not affect it.
  - The per-event cost of tagging and of the TCC call was not measured.
- No new border, rim, resize or window-movement API was found in this update.

## The linked page

[SOL's claim map](evidence/sol/page-claim-map.md) was written after the capture triage. Claude independently re-read the page and Apple's linked notes for the build identity and the CoreGraphics note.

- **Supported:** build identity (Beta 3 = 26C5056a; Beta 2 = 26C5047e).
- **Supported at code level:** the CoreGraphics posted-input live-activity fix. It appears in Apple's notes and in the page's reproduction of Apple's Privacy & Security resolved issues, though not in the page's top summary. Claude's first re-read missed it there; SOL's map had it right.
- **Supported for the per-app machinery, presentation outside the capture:** granular Privacy & Security permissions.
- **Consistent, but the exports were already present in 26C5047e:** video podcasts, the App Intents video schema, StoreKit multiseat and original-transaction-ID signatures.
- **Outside what the capture can observe:** DriverKit, mBoot, NEURLFilter, CIRAWFilter, Rosetta/printing and similar claims.
- **Contradicted:** the page's statement that Apple lists no known issues. Apple's notes list Shortcuts (Dictate Text) and Siri developer-preview known issues, and the page's "unedited" quotation omits Apple's Privacy & Security bullet list.

## Method, coverage and integrity

- **Capture:** the unchanged capture workflow, exit 0 in 152 s.
- **Function screen:** the unchanged [fndiff-v2 tool](../26B118/evidence/fndiff-v2/METHOD.md), exit 0 in 99 s ([log](evidence/claude/fndiff/function-screen.log)).
- **Instruction follow-up:** `llvm-objdump` text of the archived `Binaries/` images with page-relative normalization ([recipes](evidence/README.md)). Selected bodies are exported with their LC_FUNCTION_STARTS intervals.
- **SOL's checks:** scratch copies whose SHA-256 matched the inventories, `llvm-objdump`, `nm -nm` and Ghidra 12.2 bounded extraction with `-noanalysis`. Its HIServices intervals covered all 829 expected instruction addresses.
- **Limits:** several external shared-cache stubs remain unresolved. Direct-branch scans leave indirect and cross-image callers open. Pseudocode was not used for claims.
- **Integrity:** strict verification exits 1 because of the recorded 5,237 historical metadata errors in older snapshots. 26C5047e and 26C5056a each have zero integrity errors, zero unreadable files and zero provenance differences ([log](evidence/claude/strict-verify.log.gz)). The new snapshot has 664 hashed files and the known broken SkyLight symlink. Original captures and historical research were not modified.

**Not done:** live probes, permission prompts, grant changes, app launches, UI observation or timing. This was the user's update question, answered statically.

## Unresolved

- Whether the indicator is visible on screen. The [live check](LIVE-CHECK.md) confirmed the chain up to a menu-bar Live Activity marked shown, but the menu bar was auto-hidden and no pixels were observed. Also open: how TCC rate-limits or records the routing reports, and which grant yields level 2. Level 4 is resolved in the live check.
- The full result encoding of `classify_tap_path_post` and its effect on events handed back by active taps.
- The identity of the internal structure that grew by 16 bytes (seen in `PKGEventsProposeWindowDragMovement`).
- The consumer of AppKit's canonical sandbox-extension flag.
- The NSMenu menu-bar-agent bodies, and HIToolbox's 29 data-layout candidates in key and menu routines (no code or constant change detected).
