# OmniWM dependency check for macOS 27.3 build 26C60

1. **No observed dependency loss.** Compared macOS 27.3 builds `26C5056a` and `26C60`, both complete `arm64e` cache captures. The 22 no-longer-observed export records represented 20 exact Mach-O names. None matched the six `arm64` import tables below, even before filtering by provider. The new cache still has two of those names under the iOSSupport WebCore, so absence is provider-specific for those. No export metadata changes, image path removals, Objective-C declaration deltas in the ten inventoried frameworks, or SkyLight internal function-name deltas. [Comparison][comparison] lines 3–18, [change records][ledger] 2, 4, 6–7, 58–59, 67–69, 71–73, 84–89, 139, 141, 143–144, [new cache exports][new] lines 4501541–4501542, [old manifest][old-manifest], [new manifest][new-manifest].

   `/Applications/OmniWM.app` was absent at inspection. Both `/opt/homebrew/Caskroom/omniwm/0.9.0/OmniWM.app` and `/opt/homebrew/bin/omniwmctl` link to missing paths there. For the release check, I extracted only the three Mach-Os from the already cached Homebrew `OmniWM-v0.9.0.zip` to scratch. Its SHA-256 `c804b0f2601706f46ce7c51edf1732d4a8e1e11d083439cd9ec399ab2a829157` matches the `omniwm` entry in the local Cask API payload, line 2. The receipt identifies 0.9.0, arm64, and the expected install path. I separately inspected the user-local Dev bundle. The binaries and pinned source are independent inputs. [Cask receipt][receipt], [Cask API payload][cask], [cached release ZIP][zip].

   | Input | Binary under `Contents/` | Arm64 UUID | Import records |
   |---|---|---|---:|
   | Cached Homebrew 0.9.0 release | `MacOS/OmniWM` | `10EBCDAE-1BD1-3E1A-B56B-3D35A83D8800` | 5,101 |
   | Cached Homebrew 0.9.0 release | `MacOS/omniwmctl` | `51E21CC1-C473-3168-9011-77CFF0ED497D` | 472 |
   | Cached Homebrew 0.9.0 release | `Frameworks/libOmniWMNowPlaying.dylib` | `018425A8-C833-3783-AC58-430B0D5B78D6` | 40 |
   | `~/Applications/OmniWM Dev.app` | `MacOS/OmniWM` | `9DFF2B26-6108-3DB0-8CEE-03199DB6EA71` | 5,624 |
   | `~/Applications/OmniWM Dev.app` | `MacOS/omniwmctl` | `BB952A14-A8D3-3308-88EC-7E1242963068` | 752 |
   | `~/Applications/OmniWM Dev.app` | `Frameworks/libOmniWMNowPlaying.dylib` | `C652BA9C-2662-37FC-B5D2-83A85CB38124` | 42 |

   Commands were `/usr/bin/dyld_info -arch arm64 -uuid -linked_dylibs -imports` and a whole-token fixed-string `git grep` over the 2,400 paths under `Sources/` and `Package.swift` at `4227d2af9155626f8267200d5905e3b0b1e13c84`. The binary join included weak imports. The source join included names with and without the Mach-O underscore and returned no matches. This covers source-spelled runtime lookups such as SkyLight, MultitouchSupport, and audio TCC. [SkyLight resolver][resolver] lines 12–27, [multitouch binding][multitouch] lines 69–84, [audio permission][audio] lines 21–26.

2. **Where the build could reach OmniWM.** Source line references here use the pinned commit. Function observations come from Claude's existing `fndiff-v2` screen.

   | Path | Static impact |
   |---|---|
   | AX window operations and trust | AX size/position writes, raises and general process trust remain represented. HIServices has 2,068 paired bodies with zero screen candidates. The four added `libAccessibility` symbols handle live-activity hidden-client state by name. No matching OmniWM dependency emerged and any effect on visible activity is untested. The two TCC audio soft links are still exported. [AX writes][ax-write] lines 155–171, [AX raises][ax-raise] line 119, [AX trust][ax-trust] lines 18–31, [HIServices screen][hi], [new exports][new] lines 54417–54418, 54454, 54456, 3446693, 3446695, 4532259–4532261, 4532842. |
   | SkyLight / CGS movement and Spaces | `SLSMoveWindow`, `SLSTransactionMoveWindowWithGroup`, `SLSCopyManagedDisplaySpaces`, and `SLSGetActiveSpace` remain exported. SkyLight's one code candidate is the internal `should_emit_tailspins` diagnostics helper and WindowManagement has zero. WindowManager's three screen candidates are data-layout. No direct change to a frame or Space operation emerged. [Transactions][transactions] lines 52–60, [Space bindings][spaces] lines 30–43, [SkyLight screen][sl], [WindowManagement screen][wm], [WindowManager screen][wmanager], [new exports][new] lines 3337444, 3337684, 3337989, 3338534. |
   | Event taps and posted input | Hotkeys and mouse handling install active session taps. Pointer edge barrier installs an active HID tap. Current hidden-bar and notification click posts remain plausible users of 26C5056a's posted-input reporting chain. That build's click fixture reached the notification and menu-bar agents. The screen found no changed tap/create/post entry point here, and behavior, visible indication and cost on 26C60 are unmeasured. [Hotkeys][hotkeys] lines 278–281, [mouse taps][mouse-taps] lines 167–170, [pointer barrier][pointer] lines 251–254, [hidden-bar posts][hidden] lines 142–143, [notification posts][notification] lines 57 and 116, [26C5056a live fixture][fixture], [SkyLight screen][sl], [CoreGraphics screen][cg], [new exports][new] lines 92891, 92894, 92921. |
   | Trackpad gestures | MultitouchSupport has a code candidate in `_mt_ProcessMultitouchFrame` (3,288 → 3,324 bytes), one data-layout token in `_MTAlg_IssueContactFrameCallbacks`, and five added internal functions including `_MTParse_SABinary`. OmniWM resolves `MTRegisterContactFrameCallbackWithRefcon`. This is a concrete reason to flag the trackpad frame path, with linkage of the changed blocks to OmniWM's callbacks, gesture behavior and performance untraced. The registration functions are still exported. [Multitouch screen][mt], [multitouch binding][multitouch] lines 75–84, [new exports][new] lines 2217988–2217989. |
   | Display reconfiguration | OmniWM listens for screen-parameter and safe-aperture changes and menu-bar hiding changes. CoreDisplay has zero body candidates. SkyLight marks four connect/disconnect bodies or blocks as data-layout. QuartzCore flags internal display initialization and timing candidates. No change to notification delivery or display topology seen from the app was established. [Display observer][display] lines 25–43, [CoreDisplay screen][cd], [SkyLight screen][sl], [QuartzCore screen][qc]. |
   | Menu bar and capture | The SkyLight menu-bar auto-hide call retains its export. Private ScreenSharingKit's 11 additions describe a Continuity version-error enum. OmniWM's overview, workspace swipe and hidden-bar capture call ScreenCaptureKit; no dependency on those ScreenSharingKit symbols was found. [Menu-bar hold][menu] lines 218–219, [overview capture][preview] line 169, [swipe capture][swipe] lines 49–58, [hidden-bar capture][icon] lines 67 and 93, [new exports][new] lines 2821987–2821997 and 3338241. |
   | Borders, overlays, image paths | Eight CoreGraphics imports used by both main executables have data-layout candidates only: `CGColorSpaceCreateWithName`, `CGColorGetTypeID`, `CGColorCreateCopyByMatchingToColorSpace`, `CGImageGetTypeID`, `CGImageCreate`, `CGImageGetColorSpace`, `CGImageGetAlphaInfo` and `CGPathApplyWithBlock`. In addition, OmniWM resolves `CGSNewRegionWithRect` through its SkyLight handle for new or reshaped surfaces. The tracked provider in both export ledgers is CoreGraphics, with a one-token data-layout candidate in its 132-byte body. The binding is a direct reason to spot-check that candidate. QuartzCore's internal changes and the AppKit/CoreGraphics bitmap edits could reach image users such as hidden-bar or overview previews, with no path to an OmniWM rendering change traced. [Surface bindings][surfaces] lines 56–85, [surface callers][surface-callers] lines 44–50 and 86–91, [transactions][transactions] lines 63–71, [border window][border] lines 24–40, [CoreGraphics screen][cg], [QuartzCore screen][qc], [AppKit screen][appkit], [old exports][old] and [new exports][new] line 95041. |
   | System file panels | Theme selection and export use `NSOpenPanel` and `NSSavePanel`. AppKit flags `_checkOKForSaveModeAndContinue` and the block in `_cancelAndCreateNewDocument:` inside `NSRemoteSavePanel`. This is a plausible direct app-facing surface for the update. The concrete validation changes are covered in the permissions report, and OmniWM panel behavior was not tried. [Theme sheets][theme] lines 187–199, [AppKit screen][appkit], [permissions report](permissions-appkit.md). |

3. **Limits.** This was a static comparison between `arm64` client binaries and the `arm64e` shared-cache capture. Plugin-supplied dynamic names, data behind retained APIs, unresolved function-screen references, and end-to-end compatibility remain outside this check. No OmniWM code or hot path changed and no timing was taken.

[comparison]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md
[ledger]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/changes.jsonl.gz
[old-manifest]: ../../../../../snapshots/27.3-26C5056a-arm64e/manifest.json
[new-manifest]: ../../../../../snapshots/27.3-26C60-arm64e/manifest.json
[old]: ../../../../../snapshots/27.3-26C5056a-arm64e/Cache/exports.tsv.gz
[new]: ../../../../../snapshots/27.3-26C60-arm64e/Cache/exports.tsv.gz
[fixture]: ../../../../../research/updates/26C5056a/LIVE-CHECK.md
[receipt]: <file:///opt/homebrew/Caskroom/omniwm/.metadata/INSTALL_RECEIPT.json>
[cask]: <file:///Users/barut/Library/Caches/Homebrew/api/internal/packages.arm64_golden_gate.jws.json.payload>
[zip]: <file:///Users/barut/Library/Caches/Homebrew/downloads/1a480a766a101d32e45e07afe5107ecb5064af04d0739a75eac9c025bf2af919--OmniWM-v0.9.0.zip>
[resolver]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightSymbolResolver.swift
[multitouch]: ../../../../../../OmniWM/Sources/OmniWM/Core/Multitouch/MultitouchBinding.swift
[audio]: ../../../../../../OmniWM/Sources/OmniWM/Core/Shell/AudioCapturePermission.swift
[ax-write]: ../../../../../../OmniWM/Sources/OmniWM/Core/Ax/AXWindowService+FrameWrites.swift
[ax-raise]: ../../../../../../OmniWM/Sources/OmniWM/Core/Ax/AppAXContext.swift
[ax-trust]: ../../../../../../OmniWM/Sources/OmniWM/Core/Ax/AccessibilityPermissionMonitor.swift
[transactions]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLight+Transactions.swift
[spaces]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightSpaceFunctions.swift
[hotkeys]: ../../../../../../OmniWM/Sources/OmniWM/Core/Input/Hotkeys.swift
[mouse-taps]: ../../../../../../OmniWM/Sources/OmniWM/Core/Controller/MouseEventHandler+EventTaps.swift
[pointer]: ../../../../../../OmniWM/Sources/OmniWM/Core/Controller/PointerEdgeBarrier.swift
[hidden]: ../../../../../../OmniWM/Sources/OmniWM/UI/HiddenBar/HiddenBarClickForwarder.swift
[notification]: ../../../../../../OmniWM/Sources/OmniWM/Core/Shell/ShellNotificationAccessibility+History.swift
[display]: ../../../../../../OmniWM/Sources/OmniWM/Core/Monitor/DisplayConfigurationObserver.swift
[menu]: ../../../../../../OmniWM/Sources/OmniWM/UI/WorkspaceBar/MenuBarAutohideHold.swift
[preview]: ../../../../../../OmniWM/Sources/OmniWM/Core/Overview/PreviewCaptureCoordinator.swift
[swipe]: ../../../../../../OmniWM/Sources/OmniWM/Core/Surface/WorkspaceSwipeDisplaySnapshot.swift
[icon]: ../../../../../../OmniWM/Sources/OmniWM/UI/HiddenBar/HiddenBarIconCaptureService.swift
[surfaces]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightSurfaceFunctions.swift
[surface-callers]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLight+WindowSurfaces.swift
[border]: ../../../../../../OmniWM/Sources/OmniWM/Core/Border/BorderWindow.swift
[theme]: ../../../../../../OmniWM/Sources/OmniWM/UI/AppThemingSheets.swift
[appkit]: ../claude/fndiff/AppKit.json
[cd]: ../claude/fndiff/CoreDisplay.json
[cg]: ../claude/fndiff/CoreGraphics.json
[hi]: ../claude/fndiff/HIServices.json
[mt]: ../claude/fndiff/MultitouchSupport.json
[qc]: ../claude/fndiff/QuartzCore.json
[sl]: ../claude/fndiff/SkyLight.json
[wm]: ../claude/fndiff/WindowManagement.json
[wmanager]: ../claude/fndiff/WindowManager.json
