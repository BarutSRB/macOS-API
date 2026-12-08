# 27.2-26B118-arm64e → 27.2-26B123-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| [cache_exports](cache_exports.diff) | captured → captured | 0 | 0 | 0 |
| [cache_images](cache_images.diff) | captured → captured | 0 | 0 | 98 |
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
| [strings/AppKit](strings-AppKit.diff) | captured → captured | 0 | 0 | 0 |
| [strings/CoreDisplay](strings-CoreDisplay.diff) | captured → captured | 0 | 0 | 0 |
| [strings/CoreGraphics](strings-CoreGraphics.diff) | captured → captured | 0 | 0 | 0 |
| [strings/Dock.app](strings-Dock.app.diff) | captured → captured | 0 | 0 | 0 |
| [strings/HIServices](strings-HIServices.diff) | captured → captured | 0 | 0 | 0 |
| [strings/HIToolbox](strings-HIToolbox.diff) | captured → captured | 0 | 0 | 0 |
| [strings/MultitouchSupport](strings-MultitouchSupport.diff) | captured → captured | 0 | 0 | 0 |
| [strings/QuartzCore](strings-QuartzCore.diff) | captured → captured | 0 | 0 | 0 |
| [strings/SkyLight](strings-SkyLight.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManagement](strings-WindowManagement.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager](strings-WindowManager.diff) | captured → captured | 0 | 0 | 0 |
| [strings/WindowManager.app](strings-WindowManager.app.diff) | captured → captured | 0 | 0 | 0 |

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
