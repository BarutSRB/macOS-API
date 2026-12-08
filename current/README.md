# Current macOS API inventory

One database for the latest captured API presence and accumulated research. Findings retain tested, analyzed and source context without arrival dates; older API sets are not unioned into current presence.

Baseline: [27.3-26C60-arm64e](../snapshots/27.3-26C60-arm64e/manifest.json), macOS 27.3, build 26C60, arm64e.

The [SQLite database](api.sqlite) contains 4,942,137 distinct observed records. Original evidence remains in the snapshot; records retain its relative path and source line range.

| Record kind | Count |
|---|---:|
| export | 4,732,957 |
| internal_function | 17,815 |
| library | 4,141 |
| objc | 118,919 |
| string | 68,305 |

## Consolidated research

The same database contains 389 structured findings linked to 514 researched APIs, plus 5,286 source assets and 5,914 source-text sections.

Corrected and rejected signatures, probe outcomes, restrictions, exact source lines and tested build context remain attached to findings. Original source claims remain distinguishable from recorded probes and static analysis. All source text is preserved where available; binary and compressed supporting assets retain hashes and evidence paths.

Categories are public, private and restricted. Restricted means evidence establishes that disabling SIP is required. Entitlement gates, ownership checks, AX permission and PAC failures remain separate restrictions. Unknown categories stay explicit; a public framework can contain private APIs. An old test is not a current-build revalidation.

| Researched API category | Count |
|---|---:|
| public | 57 |
| private | 426 |
| restricted | 0 |
| unknown | 31 |

## Coverage

| Dataset | Status | Role | Records |
|---|---|---|---:|
| Cache/dyld_shared_cache_arm64e.map | captured | supplementary | 0 |
| System/Library/CoreServices/Dock.app | withheld_public | supplementary | 0 |
| System/Library/CoreServices/WindowManager.app | withheld_public | supplementary | 0 |
| System/Library/PrivateFrameworks/SkyLight.framework | withheld_public | supplementary | 0 |
| binaries/AppKit | withheld_public | supplementary | 0 |
| binaries/CoreDisplay | withheld_public | supplementary | 0 |
| binaries/CoreGraphics | withheld_public | supplementary | 0 |
| binaries/HIServices | withheld_public | supplementary | 0 |
| binaries/HIToolbox | withheld_public | supplementary | 0 |
| binaries/MultitouchSupport | withheld_public | supplementary | 0 |
| binaries/QuartzCore | withheld_public | supplementary | 0 |
| binaries/SkyLight | withheld_public | supplementary | 0 |
| binaries/WindowManagement | withheld_public | supplementary | 0 |
| binaries/WindowManager | withheld_public | supplementary | 0 |
| cache_exports | captured | indexed | 4,732,957 |
| cache_images | captured | indexed | 4,141 |
| objc/AppKit | captured | indexed | 102,857 |
| objc/CoreDisplay | captured | indexed | 63 |
| objc/CoreGraphics | captured | indexed | 1,947 |
| objc/HIServices | captured | indexed | 30 |
| objc/HIToolbox | captured | indexed | 1,488 |
| objc/MultitouchSupport | captured | indexed | 54 |
| objc/QuartzCore | captured | indexed | 5,720 |
| objc/SkyLight | captured | indexed | 4,640 |
| objc/WindowManagement | captured | indexed | 1,230 |
| objc/WindowManager | captured | indexed | 890 |
| skylight_exports | captured | supplementary | 0 |
| skylight_functions | captured | indexed | 17,815 |
| skylight_sls | captured | supplementary | 0 |
| strings/AppKit | captured | indexed | 25,523 |
| strings/CoreDisplay | captured | indexed | 4,105 |
| strings/CoreGraphics | captured | indexed | 12,266 |
| strings/Dock.app | captured | indexed | 1,308 |
| strings/HIServices | captured | indexed | 1,306 |
| strings/HIToolbox | captured | indexed | 5,617 |
| strings/MultitouchSupport | captured | indexed | 263 |
| strings/QuartzCore | captured | indexed | 7,469 |
| strings/SkyLight | captured | indexed | 9,426 |
| strings/WindowManagement | captured | indexed | 229 |
| strings/WindowManager | captured | indexed | 195 |
| strings/WindowManager.app | captured | indexed | 598 |
| windowmanager_exports | captured | supplementary | 0 |

Missing datasets are unknown, not empty. Explicitly absent-on-host datasets are recorded as absent. Full-cache exports supersede duplicate focused export lists. Supplementary binary copies, maps and other source files remain evidence rather than API declarations.

## Use

Run from the archive root:

```sh
./tools/api-history current
./tools/api-history search SLSWindowQuery --framework SkyLight
./tools/api-history search SLSWindowQueryCreate --research
./tools/api-history search AXUIElement --category public
./tools/api-history search tiling --research --tested-build 26B5112a
./tools/api-history current --rebuild
./tools/api-history capture
```

Capture an installed update only when requested. The capture workflow compares the previous same-architecture baseline, reports additions, removals and changed metadata, and updates this inventory. Historical evidence and comparisons remain available explicitly.

Captured observations cover exported names, selected Objective-C declarations, library UUIDs, strings and internal function names. UUID changes identify binary changes. Equal declarations or names do not prove equal implementation or behavior. Research is consolidated in the same database while legacy SDK captures and historical findings remain distinct from current runtime presence.

The database is derived and can be rebuilt. Source text uses UTF-8 with surrogateescape; JSON fields preserve non-UTF-8 bytes as escaped low surrogates. Source line numbers count LF-delimited decompressed records.

[Archive guide](../README.md) · [Research](../research/README.md)
