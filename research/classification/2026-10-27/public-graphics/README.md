# Public graphics API classification

Static inspection on 2026-10-27. Host: macOS 27.2 build 26B118, arm64e; Xcode 27.0 build 27A5209h; installed public SDK macOS 27.0. [Exact identity](sdk-identity.json). No compile, API invocation, live behavior probe, capture, or protection change was performed.

| API identity | Category | Affirmative or bounded evidence |
|---|---|---|
| `NSWindow` (AppKit type) | public | Public SDK class declaration and exact Apple DocC class identity. |
| `CADisplayLink` (QuartzCore type) | public | Public SDK class declaration with macOS availability and exact Apple DocC class identity. |
| `CALayer` (QuartzCore type) | public | Public SDK class declaration and exact Apple DocC class identity. |
| `CGDisplayCreateUUIDFromDisplayID` (ColorSync function) | public | Public ColorSync header and exact Apple DocC C identity. |
| `CGColorSpaceCreateWithICCData` (CoreGraphics function) | public | Public CoreGraphics header and exact C identity behind the documented Swift initializer. |
| `CGPDFContextBeginNonStructuralMarkedContentSequence` (CoreGraphics function) | public | Current Apple DocC exact C identity and declaration; installed SDK lacks it. |
| `CGPDFPageAddXObject` (CoreGraphics function) | unknown | Archived runtime export, but no affirmative public/private contract found within the bounded source checks. |

## Evidence and limits

[Recommendations](recommendations.json) contains the exact original name/framework/kind tuples, archive-relative evidence line ranges, source URLs, static context and per-entry limits. [Public SDK excerpts](sdk-declarations.txt) preserve original source paths, original line numbers and complete-header hashes. [Official declarations](official-declarations.txt) preserve exact DocC external identities, declarations, retrieval times and fetched-payload hashes; [structured metadata](official-declarations.json) keeps the matching source URLs.

For the documented non-structural PDF function, the exact official external identity is `c:@F@CGPDFContextBeginNonStructuralMarkedContentSequence`, and its Objective-C/C declaration has CGContextRef and CGPDFTagType arguments. The current Apple Core Graphics web listing was labeled Beta. [The installed public-header search](pdf-sdk-search.json) found neither PDF name across all 50 CoreGraphics public headers; the online documentation and local SDK are different snapshots. This is not an API arrival-date claim.

[Bounded PDF documentation checks](pdf-documentation-checks.json) retain the two unsuccessful conventional exact-name URLs and the current CGPDFPage public reference list. An exact-name Apple-site search returned no indexed result for CGPDFPageAddXObject. These negative checks do not establish private status or justify inventing a signature.

Public class identity does not make private NSWindow selectors or CALayer SPI public. Public declaration/module identity is also distinct from runtime implementation ownership or transitive lookup: CGDisplayCreateUUIDFromDisplayID is declared by ColorSync, and the archive's ColorSync runtime-owner observation and original lookup context remain separate evidence.

None of these results establishes a SIP-disabled requirement. The original tested-build contexts and prior probe outcomes remain unchanged; all new context is static analysis.
