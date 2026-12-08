# 27.3-26C5056a-arm64e → 27.3-26C60-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 128 | 22 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 0 | 0 | 1789 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 0 | 0 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 0 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 24 | 24 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 137 | 131 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 40 | 40 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 2 | 2 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 0 | 0 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/FMIPCore.framework/Versions/A/FMIPCore` | 25 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ASEProcessing.framework/Versions/A/ASEProcessing` | 16 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PosterFoundation.framework/Versions/A/PosterFoundation` | 9 / 6 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI.framework/Versions/A/HomeUI` | 15 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeEnergyDaemon.framework/Versions/A/HomeEnergyDaemon` | 14 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HealthDaemon.framework/Versions/A/HealthDaemon` | 7 / 5 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ScreenSharingKit.framework/Versions/A/ScreenSharingKit` | 11 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/WebKit.framework/Versions/A/Frameworks/WebCore.framework/Versions/A/WebCore` | 4 / 4 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/WebCore.framework/Versions/A/WebCore` | 4 / 4 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SPOwner.framework/Versions/A/SPOwner` | 4 / 0 / 0 | 0 / 0 / 0 |
| `/usr/lib/libAccessibility.dylib` | 4 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CoreComposite.framework/Versions/A/CoreComposite` | 2 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/EmailDaemon.framework/Versions/A/EmailDaemon` | 2 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/GameCenterFoundation.framework/Versions/A/GameCenterFoundation` | 2 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowShared.framework/Versions/A/IntelligenceFlowShared` | 0 / 2 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/WallpaperFoundation.framework/Versions/A/WallpaperFoundation` | 2 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/Security.framework/Versions/A/Security` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/DoNotDisturbServer.framework/Versions/A/DoNotDisturbServer` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IDSFoundation.framework/Versions/A/IDSFoundation` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 0 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/MediaRemote.framework/Versions/A/MediaRemote` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ProductKit.framework/Versions/A/ProductKit` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ProductKitCore.framework/Versions/A/ProductKitCore` | 1 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SPShared.framework/Versions/A/SPShared` | 1 / 0 / 0 | 0 / 0 / 0 |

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
