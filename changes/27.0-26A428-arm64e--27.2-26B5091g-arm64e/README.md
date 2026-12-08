# 27.0-26A428-arm64e → 27.2-26B5091g-arm64e

Runtime evidence for **arm64e**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.

| Dataset | Coverage (old → new) | Added | Removed | Changed |
|---|---|---:|---:|---:|
| cache_exports | not_captured → captured | not captured | not captured | not captured |
| [skylight_exports](skylight_exports.diff) | captured → captured | 8 | 0 | 0 |
| [windowmanager_exports](windowmanager_exports.diff) | captured → captured | 310 | 249 | 0 |
| cache_images | not_captured → captured | not captured | not captured | not captured |
| [skylight_functions](skylight_functions.diff) | captured → captured | 262 | 203 | 0 |
| objc/AppKit | not_captured → captured | not captured | not captured | not captured |
| objc/CoreDisplay | not_captured → captured | not captured | not captured | not captured |
| objc/CoreGraphics | not_captured → captured | not captured | not captured | not captured |
| objc/HIServices | not_captured → captured | not captured | not captured | not captured |
| objc/HIToolbox | not_captured → captured | not captured | not captured | not captured |
| objc/MultitouchSupport | not_captured → captured | not captured | not captured | not captured |
| objc/QuartzCore | not_captured → captured | not captured | not captured | not captured |
| objc/SkyLight | not_captured → captured | not captured | not captured | not captured |
| objc/WindowManagement | not_captured → captured | not captured | not captured | not captured |
| objc/WindowManager | not_captured → captured | not captured | not captured | not captured |
| strings/AppKit | not_captured → captured | not captured | not captured | not captured |
| strings/CoreDisplay | not_captured → captured | not captured | not captured | not captured |
| strings/CoreGraphics | not_captured → captured | not captured | not captured | not captured |
| strings/Dock.app | not_captured → captured | not captured | not captured | not captured |
| strings/HIServices | not_captured → captured | not captured | not captured | not captured |
| strings/HIToolbox | not_captured → captured | not captured | not captured | not captured |
| strings/MultitouchSupport | not_captured → captured | not captured | not captured | not captured |
| strings/QuartzCore | not_captured → captured | not captured | not captured | not captured |
| strings/SkyLight | not_captured → captured | not captured | not captured | not captured |
| strings/WindowManagement | not_captured → captured | not captured | not captured | not captured |
| strings/WindowManager | not_captured → captured | not captured | not captured | not captured |
| strings/WindowManager.app | not_captured → captured | not captured | not captured | not captured |

## Largest observed API differences

| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |
|---|---:|---:|
| `WindowManager.framework` | 310 / 249 / 0 | 0 / 0 / 0 |
| `SkyLight.framework` | 8 / 0 / 0 | 0 / 0 / 0 |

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
