# 27.3-26C5047e-arm64e → 27.3-26C5056a-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 705 | 119 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 0 | 0 | 2941 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 156 | 157 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 73 | 3 | 1 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 0 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 0 | 0 | 52 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 36 | 27 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 132 | 132 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 1 | 1 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 1 | 4 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 40 | 40 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 8 | 7 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 0 | 0 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 158 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowContext.framework/Versions/A/IntelligenceFlowContext` | 97 / 0 / 0 | 0 / 0 / 0 |
| `AppKit` | 0 / 0 / 0 | 73 / 3 / 1 |
| `/System/Library/PrivateFrameworks/ToolKit.framework/Versions/A/ToolKit` | 60 / 6 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI.framework/Versions/A/HomeUI` | 54 / 0 / 0 | 0 / 0 / 0 |
| `SkyLight` | 0 / 0 / 0 | 0 / 0 / 52 |
| `/System/Library/PrivateFrameworks/GameStoreKit.framework/Versions/A/GameStoreKit` | 36 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/LocalFederatedSearch.framework/Versions/A/LocalFederatedSearch` | 35 / 2 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/FaceTimeNotificationUI.framework/Versions/A/FaceTimeNotificationUI` | 32 / 4 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeKit.framework/Versions/A/HomeKit` | 2 / 31 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Versions/A/HomeKit` | 2 / 31 / 0 | 0 / 0 / 0 |
| `/System/Library/Frameworks/AppIntents.framework/Versions/A/AppIntents` | 32 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowContextRuntime.framework/Versions/A/IntelligenceFlowContextRuntime` | 25 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/ConversationKit.framework/Versions/A/ConversationKit` | 11 / 14 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriSetup.framework/Versions/A/SiriSetup` | 12 / 12 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/TextInputCore.framework/Support/StickersSearchCore.framework/Versions/A/StickersSearchCore` | 22 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AuthenticationServicesCore.framework/Versions/A/AuthenticationServicesCore` | 12 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowRuntime.framework/Versions/A/IntelligenceFlowRuntime` | 4 / 6 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowShared.framework/Versions/A/IntelligenceFlowShared` | 10 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AskToCore.framework/Versions/A/AskToCore` | 9 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlow.framework/Versions/A/IntelligenceFlow` | 7 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerRuntime.framework/Versions/A/IntelligenceFlowPlannerRuntime` | 7 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PowerlogHelperdOperators.framework/Versions/A/PowerlogHelperdOperators` | 8 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PowerlogLiteOperators.framework/Versions/A/PowerlogLiteOperators` | 8 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriSignalsEngine.framework/Versions/A/SiriSignalsEngine` | 8 / 0 / 0 | 0 / 0 / 0 |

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
