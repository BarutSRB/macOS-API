# OmniWM dependency check for macOS 27.3 build 26C5056a

1. **No removed cache export matched an installed OmniWM import.** I inspected the arm64 slices of the installed main executable, command-line client and bundled Now Playing library with `/usr/bin/dyld_info -imports`, `-linked_dylibs` and `-uuid`. Both required and weak entries were included. The new arm64e cache has zero library path removals. The 119 removed export records represent 82 exact Mach-O names. The import intersection was empty even before provider filtering, and a lookup of all 82 names across the newer export TSV found zero remaining provider or re-export records for them. Thus no candidate required deciding whether a different provider could satisfy the import. [Comparison, lines 5–8][comparison] and [ledger][ledger] records 1–824, filtered to `cache_exports` / `removed`; [new exports][exports].

   | File under `/Applications/OmniWM.app/Contents` | arm64 UUID | Import records |
   |---|---|---:|
   | `MacOS/OmniWM` | `4A35A68C-0EA4-3669-95FA-58B44F738059` | 4,912 |
   | `MacOS/omniwmctl` | `4953470D-44B0-36FD-8265-EB55DEF6CE97` | 439 |
   | `Frameworks/libOmniWMNowPlaying.dylib` | `DF2FE415-2635-3A87-ACBC-8CCCA343AF27` | 40 |

2. **No removed name matched the current product source.** The tracked checkout was clean at commit `a8ca9f543d0ee343594876aa2624b1f936fd91bb`. I intersected spellings of the 82 names with 2,329 tracked source files under `Sources/` and the package manifest, including C names without the Mach-O leading underscore and Objective-C class aliases. A separate pass found zero references to the three no-longer-observed AppKit selectors or their first components. The selectors are internal `NSRemoteSavePanel` methods, [ledger][ledger] records 4144, 4145 and 4149. Source anchors for lookup coverage include [SkyLight's resolver][skylight] lines 12–27, [the MultitouchSupport names][multitouch] lines 69–116 and [TCC soft links][audio] lines 21–26.

3. **OmniWM’s existing permission entry points remain represented in the capture.** The installed executable has `_AXIsProcessTrusted` and `_AXIsProcessTrustedWithOptions` imports from ApplicationServices at dyld import indices `0x02A8` and `0x02A9`. HIServices still exports them (new export lines 54417–54418). Current source uses general Accessibility trust in its permission monitor and separately looks up `TCCAccessPreflight` and `TCCAccessRequest` for audio. Both audio-related symbol names still appear under TCC (lines 3446622 and 3446624). [New exports][exports], [Accessibility permission monitor][monitor] lines 18–31 and [audio capture permission][audio] lines 21–26.

4. **Scope of the result.** This compares installed arm64 import identities and source-spelled runtime lookups with the old/new arm64e shared-cache records. It does not exercise code paths in the installed app, dynamic names supplied by plugins or omitted by the source scan, frameworks outside the capture, or changed behavior behind retained names. The installed binary identities and the source revision are independent. This was a static check with no product code changes or hot-path measurements.

[comparison]: ../../../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/README.md
[ledger]: ../../../../../changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/changes.jsonl.gz
[exports]: ../../../../../snapshots/27.3-26C5056a-arm64e/Cache/exports.tsv.gz
[skylight]: ../../../../../../OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightSymbolResolver.swift
[multitouch]: ../../../../../../OmniWM/Sources/OmniWM/Core/Multitouch/MultitouchBinding.swift
[monitor]: ../../../../../../OmniWM/Sources/OmniWM/Core/Ax/AccessibilityPermissionMonitor.swift
[audio]: ../../../../../../OmniWM/Sources/OmniWM/Core/Shell/AudioCapturePermission.swift
