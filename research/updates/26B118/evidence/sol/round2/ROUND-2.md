# SOL round 2: independent implementation cross-check

2026-10-19 local. Compared captured macOS 27.2 **26B5112a arm64e → 26B118 arm64e**. Reviewed the lead's frozen tool hash `6c8094c3d0e8f478210063ddee8952f0839fb99e7fff1584e823ed065bd85539`. This is a research-round handoff, not acceptance of a final task candidate.

## Verdict and direct answers

**Q1 — the method has two confirmed defects, but no missed OS behavior change was demonstrated from them in this pair.** `const_load` under-reads paired constant loads, and SIMD/FP loads incorrectly invalidate corresponding integer register state. Unresolved references still compare equal by coarse identity, as METHOD's coverage paragraph admits. The normalization is useful screening; it is not a proof that all nominally unchanged functions have unchanged semantics. [Full method review and exact instruction evidence](method/REPORT.md).

**Q2 — the independent scans corroborate the same five substantive code changes.** SkyLight recovers all ten lead candidates; QuartzCore corroborates both code changes, while differing on which relocation-only candidates remain after analysis. No additional confirmed arithmetic/control-flow change was found in lead-unchanged functions, and none of the five lead code positives was rejected. Exact diagnostic-string differences and unresolved address candidates are described below rather than hidden under an unconditional “matching set.”

**Q3 — both anonymous SkyLight bodies belong to `SkyLight.PKGGestureCoordinator`, reached through `-[PKGSession ingestEvent:psn:filterOnly:]`.** The exact private Swift method spellings remain unrecovered. They move a null-window check inward: existing event delivery/phase cleanup can continue when the window lookup returns null, while window-specific gesture admission stays guarded. This does not prove that new gestures can start without a window. [Metadata, call-chain and old/new instructions](anonymous/REPORT.md).

**Q4 — no new border/rim/foreign-resize benefit or regression is established.** The confirmed SkyLight changes concern gesture lifecycle and diagnostic collection. The confirmed QuartzCore changes restrict context-recorder message handlers to callers with `com.apple.QuartzCore.debug`; OmniWM does not use those recorder paths. Relevant rendering-adjacent data/layout candidates do not establish a changed corner or rim algorithm. No product edit is recommended from this evidence.

## Independent re-derivation

The two image lanes used separately written Mach-O parsers, function pairing and address/reference handling. Neither imported/copied the lead normalization or pairing implementation, and both generated their independent candidate sets before consulting the lead JSON. Root's separate *method inspection* intentionally imported the lead module to examine its token construction; that result is not presented as an independent image derivation.

| Image | Independent coverage | Confirmed substantive changes | Comparison with the lead |
| --- | --- | --- | --- |
| SkyLight | All **20,591** functions paired, no additions/removals | `should_emit_tailspins`; raw gesture-event ingestion at **0x182b83904 → 0x182b83934**; converted event handling at **0x182b83c98 → 0x182b83cc0** | All **10** lead candidates emerge: 3 code + 7 data/layout. Eight additional residual candidates comprise two diagnostic-path changes, two numeric constant relocations with identical loaded bytes, and four unresolved shared-slot reloads. None adds a confirmed behavior change. |
| QuartzCore | All **14,202** function starts paired, no additions/removals | `_XContextRecorderAddContext`: **0x18e0eb22c / 2940 B → 0x18e0f022c / 2984 B**; `_XContextRecorderRemoveContext`: **0x18e0ebda8 / 552 B → 0x18e0f0dd4 / 644 B** | Independent conservative candidate set **21** vs lead **16**: **11 common**, **5 lead-only relocation candidates**, **10 independent-only unresolved memory-offset candidates**. Both code positives corroborated; no extra confirmed code change. |

Reproduction and exact set differences: [SkyLight report](skylight/REPORT.md), [SkyLight crosswalk](skylight/comparison.json), [QuartzCore report](quartz/REPORT.md), [QuartzCore crosswalk](quartz/set-comparison.json).

### Lead-unchanged functions with additional observed differences

- SkyLight `CPXLegacyEventProcessor` initializer at **0x1826d1054**, instruction offset **308**, and `CPXSpecialKeyEventProcessor` initializer at **0x1829cea88**, offset **548**, reference source paths whose build-root/temporary directory portions changed. The source file suffixes are the same. These are real content differences intentionally canonicalized away by the lead, **not new window behavior**.
- Four further SkyLight candidates are unresolved exception/complex-flow shared-slot reloads: `SLSDisplayPowerControlClient` initAsync block, `CPXEventDeferringManager updatePolicy:reason:`, `SLSOpenGLShimmedSurface::Shape`, and `SLSFlushSurfaceWithOptionsAndIndex`. The old/new slot pairs repeat consistently elsewhere. Their target identities are unavailable, so they are non-blocking unresolved candidates, not confirmed missed changes.
- QuartzCore independent-only functions are `CAObject_initWithCoder`, `CA::Render::Pattern::new_pattern`, `CA::ColorProgram::Cache::convert_color`, `CAEncodeLayerTreeWithInfo`, `CAMLEncodeLayerTreeWithInfo`, `CA::OGL::SW::scanline`, `native_window_begin_iosurface`, `CA::OGL::MetalContext::create_surface_with_properties`, `CAMetalLayerPrivateNextDrawableLocked`, and the `CAWindowServerDisplay commitBrightness:withBlock:` block. Every residual delta is an address-bearing memory offset. Several resolve to the same named globals/identical constant bytes; the remainder stays unresolved. None is promoted to a behavioral finding.

### Lead candidates eliminated by a different normalization

QuartzCore `CA::ColorProgram::Cache::lookup_`, `CA::ScanConverter::Path::add_monotonic_cube`, `curl_render`, and both `uneven_circle_sampler` instantiations have identical independent instruction skeletons after reference handling. These are the **five lead-only data/layout candidates**. This is a relocation-normalization difference, not rejection of a lead *code* positive. The other nine lead data/layout candidates remain conservative candidates in both scans.

Among those shared candidates, `+[CADistanceFieldLayer defaultValueForKey:]` loads/stores the same static `color` object at **0x1eb5fe110 → 0x1eb602310**, with unchanged zero-initialized payload. Its changed offset is not evidence of a new distance-field default.

## Stronger constant and reference checks

- QuartzCore's entire **98,316-byte `__TEXT,__const`** is byte-identical, SHA-256 `a8536e3730dc4dd985e2e8b6251acc3cf04cc071049215265cb2b14ec71593f5`. The complete **1,760-byte `__DATA,__objc_ivar`**, `__dlopen_cstrs` and `__oslogstring` sections also match. [Section evidence](quartz/section-comparison.json). This independently addresses constant-load width concerns for this image's captured constant pool.
- SkyLight `__TEXT,__const` is **not byte-identical**: **1,606 words / 3,366 bytes** differ, limited to section offsets `0x57d0–0xbfd4`. Interpreting those words as relative references yields **779** matching own-image function/symbol identities and **827** external/unresolved destinations. Do not call the whole SkyLight constant section unchanged. `__ustring` and `__objc_ivar` are byte-identical. [Section comparison](skylight/section-payload-comparison.json), [individual word classification](skylight/const-word-differences.json).
- Root's lead-token inspection reads the full actual LOADP width at matching function ordinal/instruction positions, not just the retained prefix. It found **zero full-payload differences** there in either image. [Inspection results](method/inspection-results.json).
- SkyLight's independently observed **979 unresolved old/new address pairs across 25,803 differing reference sites** are one-to-one. QuartzCore has **103,455** consistent reference correspondences with zero forward/reverse conflicts. These support cache relocation as the explanation. They do **not** prove the contents or names of old shared-cache islands that were not retained.

The precise final negative is **“no additional confirmed code change detected within the analyzed coverage.”** It is not “every other function is proven semantically identical.” No builds, runtime timings or visual checks were used to infer responsiveness.

## Identifying the five substantive changes

**SkyLight raw ingestion / converted-event handling.** Current on-disk ObjC metadata proves selector `ingestEvent:psn:filterOnly:` has IMP **0x182bd6014**, which loads `_gestureCoordinator` at ivar offset **8** and calls **0x182b83934**. Class metadata identifies `PKGGestureCoordinator`; `activeModels` is at offset **80**, `nodeCoordinator` **96**. The old raw-ingestion body has `cbz x0` immediately after `CGXWindowByID`; the new one removes it. The new downstream body adds **`0x182b83e58: cbz x21, 0x182b84020`** before per-window admission and `CGXWindowGetGestureContainer`, then continues the existing active-model path. Root independently reread this metadata chain and both guard sites. [Full evidence](anonymous/REPORT.md).

**SkyLight tailspins.** Without an explicit override, the new default follows cached `SLSSystemIsInternalBuild.internal` instead of unconditional true. Existing override/randomized suppression remains. This is diagnostic policy, not a rendering or resize feature.

**QuartzCore recorder Add/Remove.** Both new handlers obtain the request audit token, call `CA::Render::Server::audit_token_cache_lookup`, require **bit 8**, and fail with **0xfb294001** otherwise. The decoded 17-entry entitlement table proves bit 8 corresponds to **`com.apple.QuartzCore.debug`**. This is recorder authorization. Both the QuartzCore lane and the identity lane independently read the added check; root reread the table entry. No corresponding OmniWM source use was found. [Recorder evidence](anonymous/recorder-entitlement.txt), [old/new openings](quartz/REPORT.md).

Native gesture lifecycle could affect native input behavior; a specific drag symptom or responsiveness benefit remains **unmeasured**. Recorder authorization could affect tools that use those private recorder handlers; it establishes no breakage of OmniWM's existing layer drawing/capture. No additional live experiment is necessary to answer these bounded static questions.

## Points requiring the lead's answer

1. Correct the reusable tool's **LOADP constant width** and **SIMD-vs-integer register invalidation**, or explicitly carry those limitations and the independent wider-payload check into the retained method/result. Both defects have concrete instructions and independent review in [method/REPORT.md](method/REPORT.md). Any re-check can stay limited to these two images; no general analyzer redesign or unrelated build is requested.
2. Adopt the bounded interpretation in the next synthesis: identify both anonymous functions by the proven **PKGGestureCoordinator ownership**, describe the **inward null-window guard**, record the new **QuartzCore.debug recorder check**, and retain unresolved-target limits. Do not infer a new global gesture, faster resizing, changed rim rendering, or a visual regression from these static changes.

## Cross-checks, commands and files

The image scans used independent parsers/pairing/normalization; the lead result set was read only after producing candidate sets. Another helper independently reviewed root's method-defect report and confirmed both concrete defects and its bounded no-payload-difference wording. Root reread decisive metadata/guard/entitlement excerpts, checked the exact frozen tool hash and synthesized the distinct sets without equating unknown identities.

Commands and outputs are recorded in the four reports: Python standard-library Mach-O/CFG/reference/section comparisons, SHA-256, bounded pinned LLVM disassembly, current-cache `dyld_info` static reads, read-only on-disk cache metadata/selector decoding, source searches, git/peer status and official Arm documentation search. No build, test, timing, compiled helper, window creation/write, app launch/replacement/signal, setting change, remote write or commit.

Retained writes are SOL reports/scripts/small results under `evidence/sol/round2/` and large rebuildable outputs under `/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/`. One root import accidentally generated a lead-adjacent `.pyc`; only that newly generated file and empty directory were removed, bytecode writing disabled, and the original frozen source hash rechecked unchanged. [Exact cleanup receipt](method/cache-artifact-cleanup.json). Helper-created caches were moved to SOL scratch; none remains in round2 evidence. No original frozen input or OmniWM source was edited.

Round2 disk when checked: anonymous scratch **115 MiB**, QuartzCore **117 MiB**, SkyLight **93 MiB**, method scratch empty; approximately **1.3 MiB** of round2 evidence. Earlier SOL scratch remains **268 MiB**, total approximately **593 MiB**. Nothing outside task-generated artifacts was deleted. Lead breakage/interpret scratch outputs were not read or shared. Archive verification/registration and final candidate agreement remain with the lead.
