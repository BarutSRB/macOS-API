# 27.3-26C5035r-arm64e → 27.3-26C5047e-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 25348 | 24029 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 2 | 3 | 3958 |
| [skylight_functions](skylight_functions.diff) | captured → captured | 343 | 231 | 0 |
| [objc/AppKit](objc-AppKit.diff) | captured → captured | 310 | 36 | 5 |
| [objc/CoreDisplay](objc-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [objc/CoreGraphics](objc-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIServices](objc-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [objc/HIToolbox](objc-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [objc/MultitouchSupport](objc-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [objc/QuartzCore](objc-QuartzCore.diff) | captured → captured | 1 | 0 | 0 |
| [objc/SkyLight](objc-SkyLight.diff) | captured → captured | 40 | 5 | 52 |
| [objc/WindowManagement](objc-WindowManagement.diff) | captured → captured | 18 | 0 | 0 |
| [objc/WindowManager](objc-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 74 | 36 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 12 | 12 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 131 | 131 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 3 | 1 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 163 | 2 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 46 | 71 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 68 | 18 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 5 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 2 | 0 | 0 |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `/System/Library/PrivateFrameworks/CorePersonalizationRuntime.framework/Versions/A/CorePersonalizationRuntime` | 0 / 12360 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/CorePersonalization.framework/Versions/A/CorePersonalization` | 0 / 4871 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosEditing.framework/Versions/A/PhotosEditing` | 1353 / 1644 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PhotosRendering.framework/Versions/A/PhotosRendering` | 1372 / 1208 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerSupport.framework/Versions/A/IntelligenceFlowPlannerSupport` | 1985 / 216 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ModelCatalog.framework/Versions/A/ModelCatalog` | 1000 / 7 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligencePlatformLibrary.framework/Versions/A/IntelligencePlatformLibrary` | 762 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/OmniSearch.framework/Versions/A/OmniSearch` | 547 / 129 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ToolKit.framework/Versions/A/ToolKit` | 659 / 1 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/ServicesAnalyticsDaemon.framework/Versions/A/ServicesAnalyticsDaemon` | 637 / 18 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowProto.framework/Versions/A/IntelligenceFlowProto` | 651 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SecureMessaging.framework/Versions/A/SecureMessaging` | 484 / 69 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/LocalFederatedSearch.framework/Versions/A/LocalFederatedSearch` | 481 / 51 / 0 | 0 / 0 / 0 |
| `/usr/lib/libTelephonyCapabilities.dylib` | 0 / 521 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/WorkflowKit.framework/Versions/A/WorkflowKit` | 289 / 175 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriCrossDeviceArbitration.framework/Versions/A/SiriCrossDeviceArbitration` | 457 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowPlannerRuntime.framework/Versions/A/IntelligenceFlowPlannerRuntime` | 320 / 131 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/PrivateMLClient.framework/Versions/A/PrivateMLClient` | 422 / 2 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlowShared.framework/Versions/A/IntelligenceFlowShared` | 380 / 43 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/RegionalSafetyAnalysis.framework/Versions/A/RegionalSafetyAnalysis` | 421 / 0 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/SiriSetup.framework/Versions/A/SiriSetup` | 248 / 154 / 0 | 0 / 0 / 0 |
| `/System/iOSSupport/System/Library/PrivateFrameworks/WorkflowKit.framework/Versions/A/WorkflowKit` | 219 / 164 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/IntelligenceFlow.framework/Versions/A/IntelligenceFlow` | 323 / 34 / 0 | 0 / 0 / 0 |
| `/System/Library/PrivateFrameworks/Mail.framework/Versions/A/Mail` | 339 / 14 / 0 | 0 / 0 / 0 |
| `AppKit` | 0 / 0 / 0 | 310 / 36 / 5 |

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
