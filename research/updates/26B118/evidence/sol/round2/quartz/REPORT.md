# Independent QuartzCore re-derivation, 2026-10-19

Scope: captured arm64e QuartzCore images for macOS 27.2 builds **26B5112a → 26B118**. Static analysis only. Snapshot originals, lead evidence, OmniWM, running apps and settings were not modified.

## Result

I independently parsed both Mach-O files, LC_FUNCTION_STARTS, nlist symbols, segments and sections, then decoded their disassembly without importing or consulting the lead implementation. The candidate set was generated before reading the lead QuartzCore JSON. **14,202 function starts in each image, including 70 anonymous entries; no unmatched names/ordinals.** The text section grows by 136 bytes, exactly the sum of the two changed function lengths below.

| Function | Old address / bytes | New address / bytes | Finding |
| --- | --- | --- | --- |
| `_XContextRecorderAddContext` (Mach-O spelling `__XContextRecorderAddContext`) | `0x18e0eb22c` / 2,940 | `0x18e0f022c` / 2,984 | Confirmed instruction/control-flow change |
| `_XContextRecorderRemoveContext` (Mach-O spelling `__XContextRecorderRemoveContext`) | `0x18e0ebda8` / 552 | `0x18e0f0dd4` / 644 | Confirmed instruction/control-flow change |

The new openings call `CA::Render::Server::audit_token_cache_lookup(audit_token_t const&)`, test bit 8, and return an error when it is clear. In the add path, the call is at **0x18e0f02fc**, followed by `tbnz w0, #0x8` at **0x18e0f0300**. These are context-recorder message-handler authorization changes, not a new window-geometry API. The inspected old openings lack this call. See [old openings](old-code-openings.txt) and [new openings](new-code-openings.txt). `rg -n 'ContextRecorder|audit_token_cache_lookup' Sources` returned no OmniWM matches.

**I found no additional confirmed instruction/control-flow change beyond the lead's two code candidates.** This is narrower than proving semantic identity of all other functions: the independent process intentionally retains unresolved address cases, described below.

## Independent constant-pool check

The **entire `__TEXT,__const` section is byte-for-byte identical**, all **98,316 bytes**, despite moving from `0x18e0fdd00` to `0x18e102d80`. SHA-256 in both images: `a8536e3730dc4dd985e2e8b6251acc3cf04cc071049215265cb2b14ec71593f5`.

The complete `__DATA,__objc_ivar` section is also identical, all 1,760 bytes; so are the complete `__TEXT,__dlopen_cstrs` (686 bytes) and `__TEXT,__oslogstring` (76,655 bytes). [Section comparison](section-comparison.json), reproduced by [inspect_sections.py](inspect_sections.py).

This independently rules out changed bytes in the captured constant pool, including widths a load-normalizer might accidentally under-read. It does not rule out a function selecting a different constant or effects in other images.

## Candidate-set comparison

The conservative independent CFG pass leaves **21 skeleton candidates**: the two code functions above, plus 19 functions whose remaining differences consist exclusively of memory load/store offset operands. It independently correlates **103,455 referenced addresses** across the other skeleton-identical functions, with **zero forward conflicts and zero reverse conflicts** in that correspondence. A consistent relocation map is evidence of cache relayout, not independent proof of target identity for missing cache islands.

The exact lists and input hash are in [set-comparison.json](set-comparison.json); per-instruction differences and addresses are in [cfg-result.json](cfg-result.json).

**Lead-only five candidates:** `CA::ColorProgram::Cache::lookup_`, `CA::ScanConverter::Path::add_monotonic_cube`, `CA::OGL::(anonymous namespace)::curl_render`, and both `CA::OGL::SW::uneven_circle_sampler` instantiations. Their skeletons match under the independent register analysis. Their raw address operands differ; I do not find evidence of a real arithmetic/control-flow change in them. The const-pool section equality further supports treating their constant accesses as relocation candidates, not a changed corner-rendering algorithm.

**Independent-only ten candidates:** `CAObject_initWithCoder`, `CA::Render::Pattern::new_pattern`, `CA::ColorProgram::Cache::convert_color`, `CAEncodeLayerTreeWithInfo`, `CAMLEncodeLayerTreeWithInfo`, `CA::OGL::SW::scanline`, `native_window_begin_iosurface`, `CA::OGL::MetalContext::create_surface_with_properties`, `CAMetalLayerPrivateNextDrawableLocked`, and the `CAWindowServerDisplay commitBrightness:withBlock:` block. All remaining deltas are address-bearing memory offset operands. These are **unresolved relocation candidates, not confirmed counterexamples to the lead's unchanged classification**.

Independent linear tracing resolves many of those operands to the same named data objects or identical constant bytes. For example, `CAEncodeLayerTreeWithInfo`'s three changed stores address the same named globals at old/new symbol identities. `CAMetalLayerPrivateNextDrawableLocked`'s four changed loads address the same named object. The full comparison deliberately retains entries that linear tracing cannot resolve: [candidate-details.json](candidate-details.json). That trace is supporting evidence only and is not a CFG proof. Pointer words can differ while their containing symbol identity is unchanged.

Among shared candidates, `+[CADistanceFieldLayer defaultValueForKey:]`'s load at **0x18e07fd48 → 0x18e084d48** addresses the same static `color` object: **0x1eb5fe110 → 0x1eb602310**. The zero-initialized payload is unchanged. The changed offset is cache placement, not evidence that distance-field defaults changed.

## Method and falsifiable limits

- [independent.py](independent.py) independently parses Mach-O structures and raw A64 words. [cfg.py](cfg.py) uses `llvm-objdump` assembly operand typing, preserving separate GPR and SIMD register files, and performs a basic CFG reaching-address pass. Branch/address encodings become explicit effective-address references; other instruction words remain raw. Page producers are contextualized by downstream address uses.
- Calls kill x0–x18/x30 address provenance. This is conservative for ordinary ABI calls. Unsupported register effects, address spills/reloads, and indirect branch targets can leave operands unresolved. They are retained as candidates rather than treated as semantic matches.
- **286 words in each image** are emitted by llvm-objdump as `.long` inline data, without an instruction byte-column; they remain raw-word comparisons. Their bytes match, and they do not produce an extra candidate.
- Anonymous entries are paired by stable function ordinal; this is not a general solution to arbitrary function insertion/reordering. Both images have the same function-start count and only the final two code-handler changes add instruction bytes in this independent scan.
- Coalesced external GOT and stub islands are not fully represented in the extracted image or per-image map. E.g. `0x19010ce60 → 0x19010ce70` and `0x1e01c88a8 → 0x1e01c4920` cannot be named from these inputs alone. The initial fully conservative identity pass therefore produced 7,997 address candidates. I did not equate every unresolved target merely because its address correspondence is bijective.
- Consequently, **do not present the independent scan as a proof that only two functions changed semantically across the entire framework**. It corroborates the two real instruction positives, shows the whole captured constant pool is unchanged, and finds no extra confirmed behavior change. It does not close unavailable external-target identity or all data-graph behavior.

## Commands and files

Read the task README and archive AGENTS/README. Ran `llvm-objdump --macho --syms` and `--disassemble` on the two captured QuartzCore images, `otool -l`, `dyld_info -imports` on the extracted image (it reported the extraction's zero-length objc-stub alignment issue), Python-only Mach-O/CFG/section comparisons, `rg` source searches, and file listings. No Swift compiler, builds, tests, timings, live probes, app launches, remote writes or commits.

Reproduction:

```sh
python3 -B independent.py
python3 -B classify.py
python3 -B cfg.py
python3 -B inspect_candidates.py
python3 -B inspect_sections.py
```

`cfg.py` requires scratch `old.disasm` and `new.disasm`, produced with `~/.swiftly/bin/llvm-objdump --macho --disassemble <snapshot>/Binaries/QuartzCore`. All large raw disassembly, relocation maps and exploratory outputs remain under `/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/quartz/`. The initial generated Python bytecode cache was moved there; subsequent invocations use `-B`.

Only files in this SOL evidence directory and the corresponding SOL scratch directory were written. No lead answer is needed for this lane. No new border/rim/resize capability or regression is established by these QuartzCore changes.
