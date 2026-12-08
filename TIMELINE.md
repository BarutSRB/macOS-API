# macOS Runtime API Timeline

Start with the [current inventory](current/README.md) for the active API list. This timeline is retained as supporting capture history.

Build order follows the archive's recorded capture sequence. Dates are capture dates, not release dates. Additions and removals are observations between captured builds, not proof of the precise introduction/removal release.

| Snapshot | Captured (UTC) | Cache exports | Objective-C coverage |
|---|---|---|---|
| [27.0-26A428-arm64e](snapshots/27.0-26A428-arm64e/manifest.json) | unknown | not_captured | 0 libraries |
| [27.2-26B5091g-arm64e](snapshots/27.2-26B5091g-arm64e/manifest.json) | 2026-10-06T12:13:22Z | captured | 10 libraries |
| [27.2-26B5101f-arm64e](snapshots/27.2-26B5101f-arm64e/manifest.json) | 2026-10-06T12:36:25Z | captured | 10 libraries |
| [27.2-26B5112a-arm64e](snapshots/27.2-26B5112a-arm64e/manifest.json) | 2026-10-14T12:38:14.731933Z | captured | 10 libraries |
| [27.2-26B118-arm64e](snapshots/27.2-26B118-arm64e/manifest.json) | 2026-10-20T02:16:49.519143Z | captured | 10 libraries |
| [27.2-26B123-arm64e](snapshots/27.2-26B123-arm64e/manifest.json) | 2026-10-28T22:17:39.809766Z | captured | 10 libraries |
| [27.3-26C5035r-arm64e](snapshots/27.3-26C5035r-arm64e/manifest.json) | 2026-11-04T17:16:53.931552Z | captured | 10 libraries |
| [27.3-26C5047e-arm64e](snapshots/27.3-26C5047e-arm64e/manifest.json) | 2026-11-17T13:37:07.293678Z | captured | 10 libraries |
| [27.3-26C5056a-arm64e](snapshots/27.3-26C5056a-arm64e/manifest.json) | 2026-12-03T03:58:21.285833Z | captured | 10 libraries |
| [27.3-26C60-arm64e](snapshots/27.3-26C60-arm64e/manifest.json) | 2026-12-08T00:52:39.399433Z | captured | 10 libraries |

## Captured transitions

### [27.0-26A428-arm64e → 27.2-26B5091g-arm64e](changes/27.0-26A428-arm64e--27.2-26B5091g-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Focused SkyLight/WindowManager symbols | 318 | 249 | 0 |
| Objective-C declarations | not captured | not captured | not captured |
| Library UUID sets | not captured | not captured | not captured |
| Supporting strings | not captured | not captured | not captured |
| Internal function names | 262 | 203 | 0 |

Not comparable: cache_exports, cache_images, objc/AppKit, objc/CoreDisplay, objc/CoreGraphics, objc/HIServices, objc/HIToolbox, objc/MultitouchSupport, objc/QuartzCore, objc/SkyLight, objc/WindowManagement, objc/WindowManager, strings/AppKit, strings/CoreDisplay, strings/CoreGraphics, strings/Dock.app, strings/HIServices, strings/HIToolbox, strings/MultitouchSupport, strings/QuartzCore, strings/SkyLight, strings/WindowManagement, strings/WindowManager, strings/WindowManager.app. See the report for each build's coverage.

### [27.2-26B5091g-arm64e → 27.2-26B5101f-arm64e](changes/27.2-26B5091g-arm64e--27.2-26B5101f-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 51872 | 5187 | 0 |
| Objective-C declarations | 693 | 139 | 23 |
| Library UUID sets | 3 | 2 | 4108 |
| Supporting strings | 400 | 276 | 0 |
| Internal function names | 208 | 166 | 0 |

### [27.2-26B5101f-arm64e → 27.2-26B5112a-arm64e](changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 15042 | 1080 | 0 |
| Objective-C declarations | 292 | 45 | 29 |
| Library UUID sets | 0 | 0 | 3907 |
| Supporting strings | 373 | 245 | 0 |
| Internal function names | 96 | 92 | 0 |

### [27.2-26B5112a-arm64e → 27.2-26B118-arm64e](changes/27.2-26B5112a-arm64e--27.2-26B118-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 5639 | 49 | 0 |
| Objective-C declarations | 45 | 19 | 2 |
| Library UUID sets | 2 | 0 | 1191 |
| Supporting strings | 232 | 213 | 0 |
| Internal function names | 0 | 0 | 0 |

### [27.2-26B118-arm64e → 27.2-26B123-arm64e](changes/27.2-26B118-arm64e--27.2-26B123-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 0 | 0 | 0 |
| Objective-C declarations | 0 | 0 | 0 |
| Library UUID sets | 0 | 0 | 98 |
| Supporting strings | 0 | 0 | 0 |
| Internal function names | 0 | 0 | 0 |

### [27.2-26B123-arm64e → 27.3-26C5035r-arm64e](changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 125183 | 90630 | 0 |
| Objective-C declarations | 287 | 132 | 3 |
| Library UUID sets | 33 | 6 | 4107 |
| Supporting strings | 430 | 290 | 0 |
| Internal function names | 292 | 165 | 0 |

### [27.3-26C5035r-arm64e → 27.3-26C5047e-arm64e](changes/27.3-26C5035r-arm64e--27.3-26C5047e-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 25348 | 24029 | 0 |
| Objective-C declarations | 369 | 41 | 57 |
| Library UUID sets | 2 | 3 | 3958 |
| Supporting strings | 504 | 271 | 0 |
| Internal function names | 343 | 231 | 0 |

### [27.3-26C5047e-arm64e → 27.3-26C5056a-arm64e](changes/27.3-26C5047e-arm64e--27.3-26C5056a-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 705 | 119 | 0 |
| Objective-C declarations | 73 | 3 | 53 |
| Library UUID sets | 0 | 0 | 2941 |
| Supporting strings | 230 | 223 | 0 |
| Internal function names | 156 | 157 | 0 |

### [27.3-26C5056a-arm64e → 27.3-26C60-arm64e](changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md)

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Exported symbols | 128 | 22 | 0 |
| Objective-C declarations | 0 | 0 | 0 |
| Library UUID sets | 0 | 0 | 1789 |
| Supporting strings | 217 | 211 | 0 |
| Internal function names | 0 | 0 | 0 |

## Research

[Topic and historical context index](research/README.md)

[AI operating instructions](AGENTS.md) · [Machine-readable catalog](catalog.json) · [Migration receipt](migration.json)
