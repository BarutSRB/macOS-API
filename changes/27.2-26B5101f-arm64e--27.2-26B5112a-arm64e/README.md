# 27.2-26B5101f-arm64e → 27.2-26B5112a-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 15042 | 1080 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 0 | 0 | 3907 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 96 | 92 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 240 | 42 | 8 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 15 | 1 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 0 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 0 | 0 | 21 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 28 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 9 | 2 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 74 | 42 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 143 | 131 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 3 | 3 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 40 | 3 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 30 | 2 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 39 | 39 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 10 | 9 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 6 | 2 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 6 | 1 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 10 | 1 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/HomeKitDaemonFoundation.framework/Versions/A/HomeKitDaemonFoundation` | 2731 / 2 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Versions/A/HomeKit` | 2002 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeKit.framework/Versions/A/HomeKit` | 1888 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 1039 / 21 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/HomeDataModel.framework/Versions/A/HomeDataModel` | 1038 / 21 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriSetup.framework/Versions/A/SiriSetup` | 445 / 111 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/OmniSearch.framework/Versions/A/OmniSearch` | 396 / 5 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 267 / 78 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/ConversationKit.framework/Versions/A/ConversationKit` | 238 / 56 / 0 | 0 / 0 / 0 |
| `AppKit` | 0 / 0 / 0 | 240 / 42 / 8 |
| `/System/Library/PrivateFrameworks/FindMyCore.framework/Versions/A/FindMyCore` | 288 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CoreHAP.framework/Versions/A/CoreHAP` | 230 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhoneSnippetUI.framework/Versions/A/PhoneSnippetUI` | 196 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ProductKit.framework/Versions/A/ProductKit` | 183 / 0 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeUI.framework/Versions/A/HomeUI` | 172 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriInstrumentation.framework/Versions/A/SiriInstrumentation` | 163 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CloudAttestation.framework/Versions/A/CloudAttestation` | 157 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/Gestures.framework/Versions/A/Gestures` | 135 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/FamilyCircle.framework/Versions/A/FamilyCircle` | 131 / 2 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AgentCanvasUICore.framework/Versions/A/AgentCanvasUICore` | 52 / 79 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/AutoUnlockDaemon.framework/Versions/A/AutoUnlockDaemon` | 124 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/FaceTimeMessageStore.framework/Versions/A/FaceTimeMessageStore` | 76 / 41 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/WindowManager.framework/Versions/A/WindowManager` | 97 / 17 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/HomeAccessoryControlUI.framework/Versions/A/HomeAccessoryControlUI` | 113 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ProductKitCore.framework/Versions/A/ProductKitCore` | 105 / 0 / 0 | 0 / 0 / 0 |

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
