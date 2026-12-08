# Review of frozen fndiff.py, round 2

Reviewed tool SHA-256 **6c8094c3d0e8f478210063ddee8952f0839fb99e7fff1584e823ed065bd85539**, exact match to the round prompt. Frozen source lines are saved in [lead-source-excerpts.txt](lead-source-excerpts.txt). The independent full-image comparisons are separate lanes; this lane deliberately loads the lead module to inspect its actual token construction, not to claim an independent derivation.

## Verdict

The rewrite is materially stronger than operand erasure, but “no operand is masked anymore” is too strong. It still equates unresolved identities, omits ADRP/NOP tokens, and contains a concrete partial-read bug for constant-pool pair loads. Two register files are also conflated during address tracking. These are **confirmed tool defects/limits**. They do not by themselves establish a missed OS behavior change in this build pair.

The correct-width follow-up found **no differing full pair-load payload** at matching function ordinal/instruction positions in SkyLight or QuartzCore. Thus I found no actual extra constant-change function caused by the under-read in these images. Do not promote that potential into an invented macOS finding.

## 1. Constant LOADP reads only part of the actual value

`Side.const_load`, source **581–586**, uses `1 << bits31:30` for scalar sizes and then doubles for LOADP. Pair encodings use a different width convention. For SIMD pairs, opc 0/1/2 means two S/D/Q registers: **8/16/32 bytes** total, not 2/4/8. Integer LDP also needs its own width rule. Arm's [LDP instruction reference](https://documentation-service.arm.com/static/67e40f3398aa3c3b6eea6a85) identifies these variants. Source URLs and small paraphrases are saved in [arm-primary-sources.json](arm-primary-sources.json).

Concrete current captured examples:

- QuartzCore `CA::Layer::State::fetch_defaults` at **0x18dcf6090**, word **0xad405d14**, is `ldp q20, q23, [x8]`. The tool token retains **8 bytes**, `000000000000f03f`, from **0x18e10d880**. The instruction loads **32 bytes**. The following three Q-pair loads at `0x18dcf6094/6098/609c` likewise retain 8 of 32 bytes; nonzero matrix diagonal entries occur outside some retained prefixes.
- SkyLight `notify_datagram_handler` at **0x18269d4e8**, word **0xad460500**, is a Q-pair load from **0x182c2e128**. Again the token retains 8 bytes of an actual 32-byte read.

The saved [instruction excerpts](operand-disassembly.json) include exact original binary paths, commands and opcodes. [Inspection results](inspection-results.json) retain the full bytes and token prefix for representative loads. Every tracked text-pool LOADP in this check under-reads: **563 per SkyLight build**, **538 per QuartzCore build**. A change only in an omitted lane can be hidden even with fully resolved addresses. This is independent of the known unresolved-external limitation.

The follow-up reads the actual complete load width and compares payloads at matching function/instruction positions. `same_ordinal_pair_payload_differences` is empty for both images. This is the bounded negative result; it is not a blanket validation of all data references or anonymous pairing in other images.

## 2. SIMD loads incorrectly invalidate integer address registers

`writes_low_reg`, source **85–95**, treats load destinations as general-purpose registers without excluding the SIMD/FP load/store register bank. `transfer`, source **159–162**, then clears X-register state for the destination and second paired destination. Writing `d8` or `q23` does not write `x8` or `x23`; Arm documents the separate [SIMD/FP register bank](https://github.com/ARM-software/abi-aa/blob/main/aapcs64/aapcs64.rst).

Concrete cases found by inspecting real captured instructions and the current tracker state:

- SkyLight **`-[SLContentStreamUpdate cornerRadius]`**, **0x1826b170c**, **0xfd40a908**, `ldr d8,[x8,#0x150]`: the tool discards known integer address **x8 = 0x182c2b000** although only d8 was written.
- QuartzCore **`CA::Layer::property_did_change`**, **0x18dcf7fd4**, **0xad435d16**: a Q-register pair load incorrectly clears known **x23 = 0x1e2d05a70**.
- The two reported `uneven_circle_sampler` variants contain `ldr s10,[x9,...]`, then `ldr s11,[x10,...]`. Invalidating x10 on the first SIMD load prevents normalizing the second base correctly. The independent QuartzCore lane treats these address-only differences as relocations rather than drawing algorithm changes.

The inspection records **166** actual tracked integer-address losses per SkyLight build and **86** per QuartzCore build. These counts exclude known writeback forms; they are occurrences where the implemented transfer actually drops a known address, not merely a search count of all SIMD loads. Examples and original instruction words are saved in `inspection-results.json`.

This usually makes the analysis more conservative and can produce extra raw-immediate/data-layout differences. It is not evidence that the corresponding app behavior changed. The lead's separate `data-layout` label already prevents these examples from being promoted to code-algorithm changes, but the claim of full target identity normalization is not accurate for them.

## 3. Known unresolved references remain unproved identities

`Side.external` returns the same `("UNRESOLVED",)` for every unresolved address (source **505–511**), and tokens compare equal. The METHOD coverage-limit paragraph correctly admits this. An unchanged import set cannot identify each old/new call target; it also cannot rule out call-site retargeting among already imported symbols.

Likewise `("IMPORT", None)` and unnamed `DATA?`/`SECT` tokens are counted but still equal by their coarse labels. Removing ADRP/NOP can be justified for a recognized address-forming rewrite, but when a page's use is not tracked it is an omission, not an identity comparison. These are declared coverage limits, not proof of a missed current change.

Recommended final wording: **“No additional code change detected within the analyzed instruction/reference coverage; unresolved external target identity remains unverified.”** Do not say all 20,581/14,186 functions have proven identical semantics. The independently checked old/new relocation correspondences corroborate the limited result but cannot reconstruct a missing old cache island's contents.

## Other bounded observations

- `value_states` merges values from predecessors that contain the register but does not treat an absent entry on another predecessor as unknown (source **224–230**). The general meet rule should retain a value only when every reachable predecessor supplies that same value. No extra macOS change is attributed to this rule here.
- `ADR` is emitted as an address token but `transfer` does not propagate its computed value. The corpus has 69 SkyLight / 70 QuartzCore ADR propagation misses per side. Many examples are `adr x17, self` used with pointer authentication rather than data-load bases, so the count alone is not a finding that matters to this build's change set. No broader tracker rewrite is needed to answer the present task.
- No text-pool literal-LDR case was encountered by this lane's bounded scan. I do not raise its separate potential content-resolution issue as a blocker for these two images.
- Frozen `summary.json` reports **14,010** SkyLight / **8,545** QuartzCore unchanged functions with unresolved references, differing slightly from the prompt's **14,006/8,538**. Use the exact retained summary when quoting those counts; the changed-function totals agree.

## Required disposition

Please correct full LOADP widths and separate SIMD/FP from integer register invalidation before retaining this as a reusable target-preserving tool, or explicitly retain these limits and the independent wider-payload check in the present report. The build-pair conclusion need not wait for an unrelated general analyzer redesign. Neither bug currently establishes a border/rim/resize benefit or product regression.

## Commands, files and scope

`python3 inspect_method.py` and then `python3 -B inspect_method.py` performed two static corpus inspections; the second added the complete-width payload comparison. Both exited 0. This is static analysis of bytes and token generation, not a compiled test, benchmark or live API probe. The script reads only the frozen binaries/source and writes `inspection-results.json` beside itself. Additional reads used `sed`, `rg`, `nl`, SHA-256 and three bounded pinned `llvm-objdump` calls. Official Arm documentation searches corroborated register/width rules; no non-primary technical source is relied upon.

The first import accidentally created one Python bytecode file beside the frozen tool, `evidence/claude/fndiff/__pycache__/fndiff.cpython-315.pyc`. I removed only that newly created file and its empty directory, then disabled bytecode writes before import. The original frozen source hash remained exactly the expected hash. [Cleanup receipt](cache-artifact-cleanup.json) records the artifact/hash/size. No original lead input was edited. Subsequent inspection used `-B` and `sys.dont_write_bytecode`.

New retained files in this lane: `REPORT.md`, `inspect_method.py`, `inspection-results.json`, `lead-source-excerpts.txt`, `operand-disassembly.json`, `arm-primary-sources.json`, `cache-artifact-cleanup.json`. No product/source/snapshot edit, build, test, timing, live window, app disturbance, remote write or commit. Scratch lane remains empty.
