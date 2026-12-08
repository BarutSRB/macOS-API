# Independent SkyLight whole-image change scan

Compared macOS 27.2 26B5112a arm64e against macOS 27.2 26B118 arm64e. Static evidence only; 2026-10-19.

## Result

All **10** functions reported changed by the lead independently emerge as candidates. No lead change is missing from my independent scan, and I confirmed **no additional behavioral code change** and no reverse classification. The independent scan additionally exposes **two changed assertion-source path constants** that the lead treats as unchanged by canonicalizing Apple build roots. These are actual byte/content changes but do not establish different window-manager behavior.

The substantive instruction/size changes are the same three functions:

| Function | Old address | New address | Bytes old → new |
|---|---|---|---|
| `should_emit_tailspins` | `0x182ae5f48` | `0x182ae5f48` | 116 → 164 |
| anchor `___swift_allocate_value_buffer`, ordinal 7 | `0x182b83904` | `0x182b83934` | 916 → 908 |
| anchor `___swift_allocate_value_buffer`, ordinal 8 | `0x182b83c98` | `0x182b83cc0` | 2380 → 2384 |

The other seven matching candidates are `DrawMesh` at `0x1826d90fc`, `SLSBinaryLogDClkDown` at `0x1826fb988`, `SLSBinaryLogDClkMotionReset` at `0x1826fbb34`, `MeshTransformPoint` at `0x182851bc4`, `SLSOpenGLShimmedSurface::~SLSOpenGLShimmedSurface` at `0x18291d254`, `CGSWindowRemoveSurface` at `0x1829983a8`, and `SLSOrderSurface` at `0x1829b1278`. Their sizes are unchanged. These match the lead's data-layout classification; my independent pass establishes the instruction-operand differences, rather than assigning a new behavioral interpretation.

See [comparison.json](comparison.json) for exact candidate addresses, sizes, all extra-candidate checks and lead comparison. [candidates.json](candidates.json) retains the independent residual deltas.

## Independent method and coverage

I wrote [independent_scan.py](independent_scan.py) and [relocation_scan.py](relocation_scan.py) without importing, copying or reading the lead's normalization or pairing implementation. The later [resolve_candidates.py](resolve_candidates.py) reads the lead JSON only after producing the independent candidate set, to compare the results.

1. Parse each extracted Mach-O's section and symbol tables independently. Pair function-start records by nearest named anchor plus ordinal within that anchor, stripping the numeric `+offset` label. All 20,591 old/new keys match, with no additions or removals. This ordinal assumption has the usual stripped-code insertion/reordering limitation; it is supported here by equal anchor counts and all three size changes staying within the same surrounding function-start sequence, but is not proof of source identity.
2. Retain every raw non-PC-relative instruction word. Decode direct branches, ADR/ADRP and literal references separately. Decode immediate ADD and unsigned immediate memory accesses when the base comes from an address. A local block-flow pass propagates known page/address values, kills caller-clobbered registers on calls, and intersects incoming addresses at joins. Own-image code targets use the independently paired function plus byte offset; own-image strings retain their full content; own data use symbol+offset; imported GOT entries use the Mach-O indirect symbol table where available.
3. Keep unresolved addresses explicit. A function is not called equivalent merely because its instruction skeleton agrees. Excluding unresolved-address-only differences is a candidate-filtering step; it does **not** establish resolved target equivalence.
4. Read bounded old/new disassembly with LLVM's ordinary Mach-O disassembler for the extra candidates, then inspect exact loaded bytes or other occurrences of the same unresolved address pair. Those observations remain separate from automated equivalence.

Counts in [relocation-summary.json](relocation-summary.json): all 20,591 functions covered; 7,679 functions have identical raw words; 13,229 have equal independently normalized tokens; 7,362 differ, overwhelmingly because shared-cache hoisted pointer slots lie outside every captured image section. The independent block-flow pass is deliberately conservative around exception landing pads and scalar/vector register interactions. Of the 18 non-unresolved-only residual candidates, 10 match the lead, two are build-root diagnostics, two are byte-identical constant relocations, and four are unresolved shared-slot reloads on exception/complex-control-flow paths. This is an independently bounded candidate result, **not** a complete semantic-equivalence proof for the image.

[unresolved-relocation-correlations.json](unresolved-relocation-correlations.json) records 979 distinct old/new unresolved address pairs across 25,803 differing reference sites. Every observed pair is one-to-one: no old address maps to multiple new addresses, and no new address maps to multiple old addresses. This supports relocation as the explanation but does not prove the target contents or names are unchanged.

## Eight extra candidates, resolved or limited

- `CPXLegacyEventProcessor init...` at `0x1826d1054`, instruction offset 308, and `CPXSpecialKeyEventProcessor init...` at `0x1829cea88`, instruction offset 548: the pointed-to source paths change only their build-root and temporary directory portions. Their suffixes remain `SkyLight/SkyLight/Server/Processes/EventProcessors/Legacy/CPXLegacyEventProcessor.mm` and `.../Modern/CPXSpecialKeyEventProcessor.mm`, respectively. These are diagnostic-string differences, not evidence of added border/rim/resize behavior. A literal claim that all operands or all string content are unchanged would need this exception stated.
- `__f32_colormatch` at `0x18281150c`, offsets 208 and 240: old `0x182c2d8d0` → new `0x182c2d8f0`; loaded four bytes are identical, `f0bf7f49`. Same scalar-FP instructions; relocation only at these sites.
- `WS::Displays::SLCADisplay::evaluate_geometry` at `0x182ab0a6c`, offset 2380: old `0x182c2b750` → new `0x182c2b770`; loaded eight bytes are identical, `0000006066663940`. Same scalar-FP instructions; relocation only at this site.
- `SLSDisplayPowerControlClient initAsync...` block at `0x182756c00`, offset 160: old shared slot `0x1e016dda0` → new `0x1e0169d38`. The same pair appears at 486 other independently decoded sites. The raw differing load uses the same x22 page established earlier in both builds; my conservative merge loses it on another edge. Target identity remains unresolved.
- `CPXEventDeferringManager updatePolicy:reason:` at `0x1828f34d0`, offset 1632: shared slot `0x1e018a4b0` → `0x1e0186440`, the same pair appearing at six decoded sites. Target identity remains unresolved.
- `SLSOpenGLShimmedSurface::Shape` at `0x18291d3e0`, offset 372, and `SLSFlushSurfaceWithOptionsAndIndex` at `0x1829b19e4`, offset 1808: exception-path loads use shared slot `0x1e0175fb0` → `0x1e0171f50`, the same pair appearing at 256 decoded sites. Linear nearest-ADRP evidence and identical cleanup call patterns support relocation; no old cache backing bytes are present for these hoisted slots. Target identity remains unresolved.

[extra-candidate-disassembly.txt](extra-candidate-disassembly.txt) gives bounded old/new excerpts. LLVM's nearest-symbol comments in external images are not treated as target identities.

## Scope and commands

Wrote only this evidence directory and `/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/skylight/`. No source/snapshot/lead-evidence edits, builds, tests, timings, helper compilation, live-window work, app launching, probes, remote writes or commits.

Commands executed: `cat`/`head`/`sed`/`rg`/`ls` for governing instructions and snapshot metadata; Python standard-library Mach-O parsing; `python3 .../independent_scan.py`; three development runs of `python3 .../relocation_scan.py`; `python3 .../resolve_candidates.py`; bounded `llvm-objdump --disassemble --no-show-raw-insn --start-address=... --stop-address=... Binaries/SkyLight`; read-only SHA-256 hashing. All final scripts exit 0. One exploratory Python expression had a parenthesis syntax error and was corrected. An exploratory `llvm-objdump --macho` invocation ignored address bounds and returned whole-image text; it was replaced with ordinary disassembly for bounded excerpts. Rebuildable large JSON and Python bytecode reside in scratch; only scripts/small results are retained here. Use `python3 -B` to rerun without task-folder bytecode caches.

No lead answer is required from this lane. The root method-review lane owns any stronger assertion about missed constant-load widths or normalization defects.

## Bounded section-payload cross-check

[section_compare.py](section_compare.py) independently reads exact section bytes; [section-payload-comparison.json](section-payload-comparison.json) records hashes and addresses. SkyLight's `__TEXT,__const` has equal size (185,136 bytes) but different bytes. [const-word-differences.json](const-word-differences.json) records all 1,606 differing four-byte words (3,366 differing bytes), confined to offsets `0x57d0`–`0xbfd4`. Interpreting each changed word as a signed self-relative reference produces the same own-function/symbol identity in 779 cases and external unresolved addresses in 827 cases, with no other target-category differences. This is consistent with metadata relocation but does not resolve the external references or prove all backing metadata contents identical. It would be wrong to claim SkyLight's whole constant section is byte-identical.

The complete `__TEXT,__ustring` (74 bytes) and `__DATA,__objc_ivar` (2,720 bytes) sections are byte-identical. Numeric pool bytes directly checked for the two extra FP-load candidates are also identical as documented above. No new functional candidate emerged from this bounded check.
