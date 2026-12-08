# 27.2-26B5091g-arm64e → 27.2-26B5101f-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 51872 | 5187 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 3 | 2 | 4108 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 208 | 166 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 600 | 131 | 23 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 10 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 24 | 6 | 0 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 31 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 28 | 2 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 143 | 74 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 131 | 131 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 12 | 5 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 8 | 3 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 49 | 41 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 19 | 6 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 7 | 2 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 10 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 8 | 1 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/IntelligenceSimulation.framework/Versions/A/IntelligenceSimulation` | 37488 / 5 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosRendering.framework/Versions/A/PhotosRendering` | 1416 / 362 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosEditing.framework/Versions/A/PhotosEditing` | 1074 / 661 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ExchangeSync.framework/Versions/A/ExchangeSync` | 413 / 477 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ServicesAnalyticsDaemon.framework/Versions/A/ServicesAnalyticsDaemon` | 692 / 155 / 0 | 0 / 0 / 0 |
| `AppKit` | 0 / 0 / 0 | 600 / 131 / 23 |
| `/System/Library/PrivateFrameworks/AXCoreUtilities.framework/Versions/A/AXCoreUtilities` | 620 / 32 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriSetup.framework/Versions/A/SiriSetup` | 324 / 201 / 0 | 0 / 0 / 0 |
| `/usr/lib/libTelephonyCapabilities.dylib` | 0 / 521 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/MTInferenceToolLib.framework/Versions/A/MTInferenceToolLib` | 0 / 418 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/VisualIntelligenceCore.framework/Versions/A/VisualIntelligenceCore` | 291 / 114 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/ConversationKit.framework/Versions/A/ConversationKit` | 277 / 77 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeKit.framework/Versions/A/HomeKit` | 269 / 46 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Versions/A/HomeKit` | 269 / 46 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/Gestures.framework/Versions/A/Gestures` | 241 / 57 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI2.framework/Versions/A/HomeUI2` | 212 / 72 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/MenuBarClient.framework/Versions/A/MenuBarClient` | 239 / 30 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ConversationKit.framework/Versions/A/ConversationKit` | 200 / 68 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AskToCore.framework/Versions/A/AskToCore` | 217 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/GameStoreKit.framework/Versions/A/GameStoreKit` | 139 / 65 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/OmniSearch.framework/Versions/A/OmniSearch` | 201 / 3 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 96 / 103 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 96 / 102 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 164 / 30 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AssistantActionSuggestion.framework/Versions/A/AssistantActionSuggestion` | 185 / 0 / 0 | 0 / 0 / 0 |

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

The original UUID report counted 4,120 rows because duplicate path records expanded a join. This report compares each library's complete UUID set and counts distinct paths.
