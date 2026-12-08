# Consolidated API research

[current/api.sqlite](../current/api.sqlite) contains both the latest captured runtime observations and the accumulated research. Runtime presence and research conclusions are different facts: an API tested on an older build can retain useful findings without being asserted present or working on the current baseline.

## What is stored

| Tables | Contents |
|---|---|
| `records`, `datasets`, `libraries` | Latest captured names, declarations and supporting observations, with source lines and API category fields. |
| `research_sources` | Every regular non-symlink research and legacy asset, its path, SHA-256, availability, storage policy and stated source context. |
| `research_sections` | Recognized plain-text sources, preserved losslessly in ordered sections with LF line ranges. This includes notes, headers, probe sources/results and generated text evidence. |
| `research_findings` | Complete structured findings: corrected/rejected signatures, observations, restrictions, probe results, evidence references and context. |
| `research_apis`, `finding_apis` | API identities, category claims and links to findings. Contradictory claims remain visible. |

Binary and compressed assets remain linked by original path and hash; their content is not decoded or executed during consolidation. Unavailable cloud evidence is reported explicitly without hydration. Source text is stored as ASCII JSON so non-UTF-8 bytes survive as escaped low surrogates. Ordered `text_json` sections reconstruct the original UTF-8/surrogateescape bytes exactly. Binary/compressed assets remain in their original locations.

The curated records cover the original 77-section catalog, recorded working-API probes and corrections, update/probe investigations, Spaces claims/proposals and targeted legacy findings. Importing source text preserves the remaining material without treating every sentence or generated symbol listing as a verified API finding.

## Categories

| Category | Meaning and evidence |
|---|---|
| `public` | API-specific public-interface evidence, such as a preserved public-header declaration or explicit documentation reference. Public-framework membership alone is insufficient. |
| `private` | Undocumented/private API evidence or a private-framework location. This does not imply a universal ability to call it successfully. |
| `restricted` | Evidence establishes that SIP must be disabled. Entitlement denial, ownership restrictions, missing AX permission, PAC crashes or an ineffective call alone do not establish this requirement. |
| `unknown` | Evidence does not establish a category, or classification claims conflict. Supporting strings/library observations are not API declarations and use this category. |

Visibility and SIP requirement are stored separately. Each finding retains its classification evidence and scope. An ordinary successful probe can establish that SIP was not required for that tested operation, while a different operation using the same API can remain constrained. Conflicts remain explicit rather than selecting the newest claim automatically.

No API is assigned `restricted` merely to fill the category. A category count of zero means no consolidated evidence establishes the SIP requirement.

## Search

Run from the archive root:

```sh
./tools/api-history search SLSWindowQueryCreate --research --json
./tools/api-history search SLSTransactionSetWindowTransform3D --research
./tools/api-history search AXUIElement --category public
./tools/api-history search tiling --research --tested-build 26B5112a
./tools/api-history search entitlement --research
```

Corrections appear before recorded probes, static findings, source claims and proposals. Captured records follow curated findings; full source sections follow captures. `--research` omits captured observations. `--category` filters APIs/findings with established categories; source-only excerpts are omitted because they have no per-API classification. JSON output includes full findings, evidence lines and context.

`tested_contexts` records actual historical live tests. `analyzed_contexts` identifies static analysis; `source_contexts` preserves a document's platform claims. `--tested-build` filters only actual recorded test context and excludes source-only excerpts. None of these fields records an arrival version. Consolidation does not rerun probes or freshly validate older claims.

## Maintain findings

Original evidence remains unchanged. Add or update derived records in [curated/](curated/), then run `./tools/api-history index`. The source corpus and curated inputs are fingerprinted; changes cause a staged rebuild of the same database. An invalid evidence reference or parse failure leaves the prior database in place. Use `current --rebuild` to force regeneration, including after a derived schema change.

Each curated JSON file is a list of findings. A finding has a unique `id`, `title`, `finding_type`, `status`, `summary`, `apis`, `signatures`, context arrays, `restrictions`, `probe_results`, `evidence` and `supersedes`. Each API names its framework, precise function/class/qualified selector, kind, `visibility` and `sip_requirement`. Evidence references use archive-relative `path`, `line_start`, `line_end` and `role`; the importer checks files and LF ranges. Signatures carry their own status, including rejected historical forms. Never replace a rejected signature silently with a correction.

Finding status is `source_claim`, `probe_observation`, `static_analysis`, `correction` or `proposal`. These describe retained evidence, not a fresh verification stamp. Do not copy a source's word "verified" into a claim of present-day validation.

The original source documents and complete findings remain authoritative for scope. Categories and summaries help find evidence; they do not replace reading it.
