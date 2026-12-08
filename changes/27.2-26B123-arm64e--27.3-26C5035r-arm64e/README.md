# 27.2-26B123-arm64e → 27.3-26C5035r-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 125183 | 90630 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 33 | 6 | 4107 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 292 | 165 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 238 | 28 | 3 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 49 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 0 | 104 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 53 | 37 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 131 | 131 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 19 | 4 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 139 | 45 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 66 | 2 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 8 | 53 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 1 | 5 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/IntelligenceSimulation.framework/Versions/A/IntelligenceSimulation` | 10 / 37402 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriInstrumentationManifest.framework/Versions/A/SiriInstrumentationManifest` | 0 / 26232 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CorePersonalizationRuntime.framework/Versions/A/CorePersonalizationRuntime` | 12360 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/GameStoreKit.framework/Versions/A/GameStoreKit` | 633 / 6472 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 6212 / 641 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AdEventsKit.framework/Versions/A/AdEventsKit` | 6757 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/WeatherData.framework/Versions/A/WeatherData` | 3277 / 3429 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CorePersonalization.framework/Versions/A/CorePersonalization` | 4871 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ASOctaneSupport.framework/Versions/A/ASOctaneSupport` | 3232 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AgentManager.framework/Versions/A/AgentManager` | 2953 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosEditing.framework/Versions/A/PhotosEditing` | 1544 / 1259 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosRendering.framework/Versions/A/PhotosRendering` | 1448 / 870 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/LocalFederatedSearch.framework/Versions/A/LocalFederatedSearch` | 2035 / 115 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/WebKit.framework/Versions/A/Frameworks/WebCore.framework/Versions/A/WebCore` | 1149 / 803 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/WebCore.framework/Versions/A/WebCore` | 1086 / 772 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ServicesPlayback.framework/Versions/A/ServicesPlayback` | 1639 / 11 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/ConversationKit.framework/Versions/A/ConversationKit` | 1199 / 362 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PegasusConfiguration.framework/Versions/A/PegasusConfiguration` | 1545 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriAvailability.framework/Versions/A/SiriAvailability` | 1531 / 4 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/PosterKit.framework/Versions/A/PosterKit` | 1510 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SafariSharedUI.framework/Versions/A/SafariSharedUI` | 864 / 646 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/HealthKit.framework/Versions/A/HealthKit` | 1425 / 9 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AppStoreKit.framework/Versions/A/AppStoreKit` | 818 / 590 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/NewsFeed.framework/Versions/A/NewsFeed` | 1114 / 254 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/MusicUI_Mac.framework/Versions/A/MusicUI_Mac` | 0 / 1358 / 0 | 0 / 0 / 0 |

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
