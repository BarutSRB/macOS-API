# Whole-cache changes in macOS 27.3, 26C5047e → 26C5056a

1. **The library roster stayed the same.** The arm64e dyld shared cache has the same 4,141 image paths in both builds: zero first observed and zero no longer observed. The UUID sets changed for 2,941 paths. This establishes a binary identity change at those paths. The export comparison reports 705 additions and 119 removals over 46 paths, with zero changes to flags or re-export metadata for retained export identities. See [comparison, lines 5–9][summary], [old manifest][old-manifest], [new manifest][new-manifest] and [ledger][ledger] records 1–824 (exports) and 825–3765 (UUID sets). Here a record number is the one-based line in decompressed `changes.jsonl.gz`.

2. **Settings and Apple Intelligence/Siri scaffolding explain most additions.** This grouping accounts for 479 of 705 export additions. The largest individual changes are IntelligenceFlowPlannerSupport (+158) and IntelligenceFlowContext (+97). Names cover Settings tools and descriptors, remote-device contexts, search ranking, Mail search and tool execution. AppIntents has 32 added Settings schema names with examples for Location Services, display brightness, VoiceOver, Siri and Wi-Fi. The 24 SiriSetup additions/removals include source-line renumbering of preview-registry symbols. The matching names establish shipped interfaces and metadata. Siri availability, release feature flags and user-visible settings support remain untested. [Full path counts][frameworks] and [ledger][ledger] records 1–32, 42–57, 77–78, 150–502, 519–550, 582–653, 694–695. Specific anchors include records 5–17, 22–32 (Settings), 158–160 and 255 (remote contexts), 294–319 (Settings descriptors), 466–499 (search) and 519/531 (SiriSetup preview).

3. **HomeKit accounts for the largest export losses.** The same 31 names are no longer observed in each of two paths, native HomeKit and the iOSSupport variant. They cover camera streaming, buffers, certificates, keys and WebRTC/RTP service metadata. Both paths gain two HomePod Siri onboarding acknowledgment keys. HomeUI's 54 added exports are in iOSSupport, including Siri locale/settings classes. This identifies churn in interfaces used for Home and Home accessories. Camera or HomePod behavior on an installed device is outside the comparison. [Full path counts][frameworks] and [ledger][ledger] records 116–149, 654–686, 759–819 (including 766, 796–797, 804–805 for HomeUI).

4. **Smaller families cover communications, media, access and system support.** Counts below group all 824 records by family. The native and iOSSupport copies count as separate paths, and Swift entry points, thunks and metadata count separately.

   | Family | Paths | Added | No longer observed | Representative evidence |
   |---|---:|---:|---:|---|
   | Intelligence, search, Siri and Settings | 19 | 479 | 30 | See conclusion 2. |
   | Home, HomeKit and HomePod | 6 | 66 | 62 | See conclusion 3. |
   | FaceTime and ConversationKit | 4 | 45 | 24 | Service-specific diagnostic banner titles, an iOSSupport camera-layout constructor change and a FaceTime notification expansion coordinator. Records 71–76, 696–758, especially 712–720, 721–723 and 744–757. |
   | Photos, games, stickers and TV | 7 | 72 | 3 | Portrait aspect-ratio filters, a Photos picker thumbnail signature change, GameStoreKit purchase-history and achievement-card symbols, sticker/emoji search limits and a video-podcast UI capability query. Records 33–39, 79–115, 557–580, 687–693. |
   | Access, credentials and containment | 6 | 25 | 0 | Recently denied Accessibility app class, external passkey assertion interfaces, Classroom app-lock key, SwiftCRLite database path, TCC live-activity options, USD strict asset containment. Records 40–41, 58–70, 551–556, 821–824. |
   | System support | 4 | 18 | 0 | PowerLog operators, Tightbeam decode helper and display update ingestion key. Records 503–518, 581, 820. |

   Per-path source data and exact symbol spellings are in [the framework table][frameworks] and [change records][ledger]. Categories describe the observed symbol names and image families. They establish neither SDK API availability nor enabled features.

5. **The deeper capture catches changes beyond exported names.** AppKit and SkyLight report zero export differences. AppKit nonetheless added selected Objective-C methods and file-panel types, and SkyLight changed the layout carried in 52 Objective-C records. Those are distinct datasets. Runtime permission grants, performance, on-screen indicators and end-to-end compatibility were outside this static comparison. [Comparison, lines 9–31 and 65–78][summary].

[summary]: ../../../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/README.md
[frameworks]: ../../../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/FRAMEWORKS.md
[ledger]: ../../../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/changes.jsonl.gz
[old-manifest]: ../../../../../snapshots/27.3-26C5047e-arm64e/manifest.json
[new-manifest]: ../../../../../snapshots/27.3-26C5056a-arm64e/manifest.json
