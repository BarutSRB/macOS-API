# Function-level implementation diff, 26B5112a → 26B118 (arm64e)

Inputs (frozen, read-only): `snapshots/27.2-26B5112a-arm64e/` and `snapshots/27.2-26B118-arm64e/` in the archive: `Binaries/<image>` (dyld-cache-extracted Mach-O), `Cache/dyld_shared_cache_arm64e.map`, `.capture/raw-cache-exports.txt.gz`.

Tool: [fndiff.py](fndiff.py) (sha256 `6c8094c3…5539`), run as
`python3.14 -I fndiff.py <old snapshot> <new snapshot> out-fn WindowManagement MultitouchSupport CoreDisplay HIServices SkyLight QuartzCore CoreGraphics HIToolbox WindowManager AppKit` (exit 0, 98 s; [run.log](run.log)). Per-image results: `<image>.json.gz`; totals: [summary.json](summary.json). Excerpts: [../excerpts/index.json](../excerpts/index.json) via [excerpts.py](excerpts.py) and [selection.json](selection.json).

## Function boundaries and names

- Boundaries: `LC_FUNCTION_STARTS` ∪ `nm` text symbols, clipped to `__TEXT,__text`.
- Names: `nm` local/global symbols of each extracted image, plus each build's own exported names (offsets from that build's `raw-cache-exports` added to that build's `__TEXT` base from its own cache map). Unnamed functions are keyed `<previous named>#anonN`; repeated names `#dupN`.
- Pairing: unique names → longest increasing subsequence of anchors → `difflib` alignment of the gaps on (base name, signature digest) → leftover exact-name pairing → leftover unique-signature pairing.

## Identity-preserving normalization (answer to SOL point 1)

No operand is masked. Every PC-relative or address-derived operand is replaced by the identity of its target, and the old and new identities must be equal:

- `B`/`BL` and any address in `__text`: same function (via the pairing map, so `#dup`/`#anon` renumbering does not matter) at the same offset; intra-function targets as `SELF+offset`.
- `ADRP` + `ADD`/`LDR`/`STR`/`LDUR`/`STUR`/`LDP`/`STP` and `ADR`/`LDR literal`: absolute address computed through a per-function control-flow data-flow pass (basic blocks; conditional, unconditional and indirect branches; calls kill x0–x18 and x30; any other write to the register kills it; meet keeps a register only if all predecessors that define it agree). Values propagate through `ADD imm` and `MOV`, so merged-globals bases are tracked too.
- Target identities: C strings by content (Apple build-root paths normalized); `__got`/`__auth_got`/`__auth_ptr`/`__stubs`/`__auth_stubs` slots by the imported symbol name via the indirect symbol table; `__objc_stubs` by stub name (`_objc_msgSend$sel`); loads from `__TEXT` constant pools by the loaded bytes; literal pools by content; other data by nearest symbol + offset; other cache images by export name when the address is an export start in that build.
- What stays unresolved (labelled `UNRESOLVED`, counted, never silently equal-by-masking — they compare equal only when both builds have an unresolvable target at the same instruction): branch-island targets and addresses in other images that are not export starts (including cache-uniqued selector strings and class references). Today's slide is never used for the old build: each build resolves only from its own captured map and raw export offsets.
- PAC/AUT/MOVK discriminators, conditional branches and all non-address instructions are compared as raw 32-bit words. `NOP` and `ADRP` themselves are dropped from the stream (the builder's linker-optimization rewrites `ADRP+ADD`↔`NOP+ADR` change encodings, not identity).

Change kinds: `code` (any instruction or identity difference that is not one of the next two), `constant` (only `MOVZ/MOVN/MOVK` immediates differ — typically assertion line numbers), `data-layout` (only the same data object/section reached at a different offset, or the same load/store differing only in its immediate where the base register could not be tied to an address).

## Coverage limits

- Unresolved external references remain in unchanged functions (`unchanged_with_unresolved_refs` in summary.json; e.g. SkyLight 14,006 of 20,581 unchanged functions have ≥1). A change that only swaps one unresolved callee or selector for another with byte-identical surrounding code would not be detected. Import sets (`nm -u`) are identical old/new for all images except HIToolbox (+3) and WindowManager (−1).
- AppKit (21,043 unnamed) and WindowManager (7,299 unnamed) are dominated by unexported Swift functions; anonymous pairing there is not reliable, so their `#anon` change counts are not claims.
- Only the ten captured images are covered; WindowServer's server code is inside SkyLight.framework.

## Results (functions)

| Image | Paired | Unchanged | Code | Constant | Data-layout | Added | Removed |
|---|---:|---:|---:|---:|---:|---:|---:|
| WindowManagement | 889 | 889 | 0 | 0 | 0 | 0 | 0 |
| MultitouchSupport | 639 | 639 | 0 | 0 | 0 | 0 | 0 |
| CoreDisplay | 2342 | 2342 | 0 | 0 | 0 | 0 | 0 |
| HIServices | 1905 | 1897 | 3 | 0 | 5 | 0 | 0 |
| SkyLight | 20591 | 20581 | 3 | 0 | 7 | 0 | 0 |
| QuartzCore | 14202 | 14186 | 2 | 0 | 14 | 0 | 0 |
| CoreGraphics | 15291 | 15273 | 6 | 1 | 11 | 1 | 0 |
| HIToolbox | 14321 | 14269 | 15 | 4 | 33 | 10 | 4 |
| WindowManager | 12821 | 12143 | 520 | 98 | 60 | 124 | 28 |
| AppKit | 107239 | 97108 | 5720 | 110 | 4301 | 2058 | 1982 |

Validation runs during development: early versions masked operands (rejected after SOL's point 1) and produced false positives from build-root strings, cross-block register reuse, FP-compare register fields, constant pools and duplicate-name renumbering; each was traced in a concrete function and fixed. The final classification of a function is only as good as these rules; the excerpts let a reviewer check each one.
