# HIServices classification evidence — 2026-10-27

All twelve requested researched identities remain **unknown**. The investigation established ten captured exports and found no requested names in the installed macOS 27.0 public SDK headers or Swift interfaces. It did not retrieve exact API-specific Apple public declarations or explicit Apple/WebKit SPI designations sufficient to resolve the categories. Header omission alone is not promoted to private proof. No SIP-required evidence was found.

This is a bounded static analysis on host macOS 27.2 build `26B118`; it adds no live API tests. The existing `26A428` and `26B5112a` test contexts are unchanged and referenced in the machine-readable recommendations.

## Per-API recommendation

| Name | Kind | Category | Positive evidence and remaining gap |
|---|---|---|---|
| `AXMinSize` | attribute | unknown | Raw AX attribute string; prior target-specific unsupported-attribute probe. Distinct from public NSWindow size properties. |
| `AXMaxSize` | attribute | unknown | Raw AX attribute string; prior target-specific unsupported-attribute probe. Distinct from public NSWindow size properties. |
| `AXObserverAddNotificationAsync` | function | unknown | Captured HIServices export at decompressed line 53802; no exact public/SPI designation established. |
| `AXUIElementCopyHierarchy` | function | unknown | Captured HIServices export at decompressed line 53825; no exact public/SPI designation established. |
| `CoreDockGetAutoHideEnabled` | function | unknown | Captured HIServices export at decompressed line 53867; no exact public/SPI designation established. |
| `CoreDockGetOrientationAndPinning` | function | unknown | Captured HIServices export at decompressed line 53877; no exact public/SPI designation established. |
| `_AXUIElementGetIsProcessSuspended` | function | unknown | Captured HIServices export at decompressed line 54296; no exact public/SPI designation established. |
| `kAXUIElementCopyHierarchyMaxArrayCountKey` | constant | unknown | Captured HIServices export at decompressed line 54407; no exact public/SPI designation established. |
| `kAXUIElementCopyHierarchyMaxDepthKey` | constant | unknown | Captured HIServices export at decompressed line 54408; no exact public/SPI designation established. |
| `kAXUIElementCopyHierarchyReturnAttributeErrorsKey` | constant | unknown | Captured HIServices export at decompressed line 54412; no exact public/SPI designation established. |
| `kAXUIElementCopyHierarchySkipInspectionForAttributesKey` | constant | unknown | Captured HIServices export at decompressed line 54413; no exact public/SPI designation established. |
| `kAXUIElementCopyHierarchyTruncateStringsKey` | constant | unknown | Captured HIServices export at decompressed line 54414; no exact public/SPI designation established. |

## Evidence files

- [Machine recommendations](recommendations.json): exact original identity tuples, evidence references, static analysis contexts, limitations, and prior test references.
- [Public SDK scan](public-header-scan.json): SDK/Xcode identity, exact command, no-match exit status, and interpretation limit.
- [Captured export evidence](captured-exports.json): exact latest-capture library/symbol and decompressed source line. Export presence does not establish public/private or SIP access.
- [SDK public control excerpts](SDK-control-excerpts.txt): bounded excerpts for the distinct public AX attribute reader, synchronous observer registration, and AXSize constant; original header paths, hashes and line numbers retained.
- [Primary source lookup log](primary-source-lookups.json): URLs, retrieval context and negative exact-name lookup outcomes.

## Primary sources and limits

The [WebKit HIServices SPI header](https://raw.githubusercontent.com/WebKit/WebKit/main/Source/WebCore/PAL/pal/spi/mac/HIServicesSPI.h) demonstrates an Apple-internal SDK branch but contains none of these twelve exact identities. It therefore does not classify them. Apple documentation exists for the distinct [NSWindow.minSize](https://developer.apple.com/documentation/appkit/nswindow/minsize) and [NSWindow.maxSize](https://developer.apple.com/documentation/appkit/nswindow/maxsize) properties; those owning-app properties do not establish the AXMinSize/AXMaxSize strings as public AX attributes.

The archived private catalogs call these APIs private in their broader framing, but that framing, community reconstructed headers, underscore spelling, and a public SDK export list are not used as decisive API-specific public/private proof. The prior probe outcomes still matter for use: accessibility trust, options dictionaries, hardware state and ownership can limit behavior without proving that SIP must be disabled.

No captures, app/window probes, SIP/entitlement changes or process changes were performed. The stop boundary is reached: remaining classification gaps require an exact published declaration, explicit primary SPI/private designation, or separately authorized stronger evidence.
