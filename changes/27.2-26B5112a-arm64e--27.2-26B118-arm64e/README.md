# 27.2-26B5112a-arm64e → 27.2-26B118-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 5639 | 49 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 2 | 0 | 1191 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 0 | 0 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 41 | 19 | 2 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 0 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 4 | 0 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 35 | 26 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 132 | 132 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 2 | 1 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 6 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 39 | 39 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 2 | 2 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 3 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 0 | 0 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/iOSSupport/System/Library/PrivateFrameworks/SpeakerGroupSetupKit.framework/Versions/A/SpeakerGroupSetupKit` | 2369 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SpeakerGroupSetupKit.framework/Versions/A/SpeakerGroupSetupKit` | 1766 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI.framework/Versions/A/HomeUI` | 715 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 258 / 21 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 258 / 21 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI2.framework/Versions/A/HomeUI2` | 94 / 0 / 0 | 0 / 0 / 0 |
| `AppKit` | 0 / 0 / 0 | 41 / 19 / 2 |
| `/System/Library/PrivateFrameworks/AppleMediaServices.framework/Versions/A/AppleMediaServices` | 38 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/Home.framework/Versions/A/Home` | 21 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ASEProcessing.framework/Versions/A/ASEProcessing` | 16 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeEnergyDaemon.framework/Versions/A/HomeEnergyDaemon` | 14 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeKit.framework/Versions/A/HomeKit` | 13 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Versions/A/HomeKit` | 13 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/SwiftUICore.framework/Versions/A/SwiftUICore` | 9 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/WindowManager.framework/Versions/A/WindowManager` | 8 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/WebKit.framework/Versions/A/Frameworks/WebCore.framework/Versions/A/WebCore` | 6 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AirPlaySupport.framework/Versions/A/AirPlaySupport` | 6 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeAccessoryControlUI.framework/Versions/A/HomeAccessoryControlUI` | 5 / 1 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/WebCore.framework/Versions/A/WebCore` | 6 / 0 / 0 | 0 / 0 / 0 |
| `WindowManager` | 0 / 0 / 0 | 4 / 0 / 0 |
| `/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit` | 2 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/WebKit.framework/Versions/A/WebKit` | 3 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/TVRemoteCore.framework/Versions/A/TVRemoteCore` | 3 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/LinkPresentation.framework/Versions/A/LinkPresentation` | 2 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AirPlaySender.framework/Versions/A/AirPlaySender` | 2 / 0 / 0 | 0 / 0 / 0 |

[All affected frameworks and libraries](FRAMEWORKS.md)

## Interpretation

- Export additions/removals are observed symbol presence differences. Changed exports represent flag or re-export metadata changes.
- Objective-C changes compare class/member identity and runtime type metadata. They do not automatically establish a breaking API change.
- Changed library UUID sets establish binary changes, counted once per library. They do not identify changed behavior.
- Strings and internal function names are supporting evidence, not public API declarations.
- Missing datasets remain unknown. A library explicitly absent on the captured host can be compared as absent; a failed or missing dump cannot.
- Full cache exports replace focused export summaries when both builds have them, avoiding double counting.

[Machine-readable summary](summary.json) · [Change records](changes.jsonl.gz)

Evidence paths in the change records are relative to the archive root; line numbers refer to decompressed text where applicable.

Detailed `.diff` files use `-` for old records and `+` for new records. A metadata change has both lines; the structured records classify it as `changed`.

Non-UTF-8 source bytes are preserved with Python's `surrogateescape`: JSON uses escaped low surrogates and readable diffs escape them. Consult the original byte stream for exact spelling.

Original historical reports remain unchanged inside each snapshot's `Diff/` folder.
