# Whole-cache exports in macOS 27.3, 26C5056a → 26C60

1. **128 export records were added in the comparison and 22 are no longer observed.** Both macOS 27.3 captures cover the arm64e shared cache. The same 4,141 image paths are present in both, with changed UUID sets at 1,789 paths. Retained export identities have zero flag or re-export metadata changes. The counts describe records and binary identities. [Comparison, lines 5–9][summary], [old manifest][old-manifest], [new manifest][new-manifest] and [ledger][ledger] records 1–150 (exports), 151–1939 (UUIDs). A record number is the one-based decompressed JSONL line.

2. **Accessibility Live Activity is the strongest OmniWM-adjacent change.** `libAccessibility.dylib` adds `__AXAPIUsageLiveActivityHiddenForClient`, `__AXAPIUsagePruneLiveActivityHiddenClients`, `__AXAPIUsageSetLiveActivityHiddenForClient`, and `_kAXAPIUsageLiveActivityHiddenClientsDidChangeNotification` (Mach-O spellings). These names point to per-client visibility bookkeeping for the Accessibility usage indicator. Its menu-bar appearance, relation to posted clicks and effects on authorization remain untraced. TCC and AccessibilityFoundation export identities are unchanged in this comparison. [Ledger][ledger] records 147–150 and [26C60 export source][new-exports] lines 4532259–4532261 and 4532842.

3. **The screen-sharing, rendering and desktop hits are adjacent to tiling.** ScreenSharingKit adds eleven records for one `ContinuityClientSessionError` enum, its `serverVersionTooOld` case and associated Swift machinery. CoreComposite adds XR projection-angle get/set names beside existing projection matrix and display texture exports. ASEProcessing's added configuration names concern image-processing controls, including input transfer and scaling. PosterFoundation and WallpaperFoundation changes concern archive extraction, validation and file ownership. The IntelligenceFlow removals concern on-screen context string helpers. No export delta identified a window-frame, Spaces, event-tap, event-posting, menu-bar control, display-reconfiguration or ScreenCaptureKit entry point. SkyLight, HIServices, AppKit, CoreGraphics, CoreDisplay, WindowManagement, WindowManager, HIToolbox and QuartzCore are absent from the export-delta table. Behavior behind retained names is outside this export check. [All affected paths][frameworks], [ledger][ledger] records 10–27, 71–73, 75–89 and 97–109, [26C60 export source][new-exports] lines 626726–626741, 1103467–1103500 and 2821987–2821997.

4. **Every added or no-longer-observed record is included below.** Families follow the owning image and symbol names. Native and iOSSupport copies count as separate image paths. Swift entry points, thunks, metadata and Objective-C class/metaclass entries each count as captured records.

   | Family | Paths | Added | No longer observed | Ledger records and scope |
   |---|---:|---:|---:|---|
   | Accessibility usage indicator | 1 | 4 | 0 | 147–150. `libAccessibility.dylib` per-client Live Activity visibility names. |
   | Continuity screen sharing | 1 | 11 | 0 | 97–107. ScreenSharingKit client session version error. |
   | Image processing and XR projection | 2 | 18 | 0 | 10–27. ASEProcessing controls and CoreComposite projection angle. |
   | Poster and wallpaper | 2 | 11 | 6 | 75–89, 108–109. PosterFoundation gains Apple Archive extraction, manifest and budget names. Six ZIP-named exports are no longer observed. WallpaperFoundation adds owner-access helpers. |
   | Find My and AirTag | 5 | 32 | 0 | 31–55, 90–96. FMIPCore, ProductKit, ProductKitCore, SPOwner and SPShared hardware fault or pairing names. |
   | Home diagnostics and energy | 2 | 29 | 0 | 110–138. iOSSupport HomeEnergyDaemon analytics fields and HomeUI camera/reachability diagnostics. |
   | WebCore data and audio internals | 2 | 8 | 8 | 2–9, 139–146. Native and iOSSupport IndexedDB constructor variants and audio-track destructor thunks. |
   | Health authorization | 1 | 7 | 5 | 58–69. HealthDaemon workout-zone signature variants. |
   | Intelligence on-screen context | 2 | 0 | 3 | 71–73. IntelligenceFlowPlannerSupport and IntelligenceFlowShared string helpers for JSON/context keys. |
   | Security, communications, media and service utilities | 6 | 8 | 0 | 1, 28–30, 56–57, 70, 74. Security keychain-entitlement telemetry, DoNotDisturbServer log IDs, EmailDaemon authentication keys, GameCenterFoundation image-cache checks, IDSFoundation config ivar and MediaRemote soundscape query. |
   | Total | 24 | 128 | 22 | 1–150. |

   [Exact symbol spellings and source references][ledger] and [per-path counts][frameworks]. Static evidence only. No hot path was changed or timed.

[summary]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md
[frameworks]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/FRAMEWORKS.md
[ledger]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/changes.jsonl.gz
[old-manifest]: ../../../../../snapshots/27.3-26C5056a-arm64e/manifest.json
[new-manifest]: ../../../../../snapshots/27.3-26C60-arm64e/manifest.json
[new-exports]: ../../../../../snapshots/27.3-26C60-arm64e/Cache/exports.tsv.gz
