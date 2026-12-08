# Function-level implementation diff v2, 26B5112a → 26B118 (arm64e)

v2 = v1 ([../fndiff/METHOD.md](../fndiff/METHOD.md), tool sha256 `6c8094c3…5539`) plus three corrections. Tool: [fndiff.py](fndiff.py), sha256 `dcb58e1b4d6d1a9e90ec0fdef5b077755d2c51b1c53ede67ad46bfae8d649041`; change from v1: [fndiff-v1-to-v2.diff](fndiff-v1-to-v2.diff). Run: `python3.14 -I -B fndiff.py <26B5112a snapshot> <26B118 snapshot> out-fn-v2 WindowManagement MultitouchSupport CoreDisplay HIServices SkyLight QuartzCore CoreGraphics HIToolbox WindowManager AppKit`, exit 0, 106 s ([run-v2.log](run-v2.log)); results `<image>.json.gz`, totals [summary.json](summary.json).

## Corrections (SOL round 2, `evidence/sol/round2/method/REPORT.md`)

1. Constant-pool loads compare the full access width: scalar loads 1/2/4/8 bytes or 16 for Q registers; pair loads 2×4/2×8 (integer) or 2×4/2×8/2×16 (S/D/Q). v1 read 8 of 32 bytes for Q pairs.
2. SIMD/FP loads (V bit) no longer kill integer-register address state, and LDP's second destination is killed only for integer pairs.
3. `ADR` now sets the register's address value for later base-relative accesses.

The control-flow meet is unchanged and deliberate: a register keeps its address value at a merge when every predecessor that defines it agrees, and loses it on any disagreement or kill; a predecessor that never defined it does not veto. Requiring every predecessor (strict intersection) re-created cross-block false positives at early-exit merges (e.g. `CGSWindowRemoveSurface`). A register that is a parameter on one path and a page base on another could be mis-resolved at the merge; both builds are treated identically, so this biases toward extra candidates rather than hiding a change, but it is not a proof.

## Result of the correction

Code and constant changes are identical to v1 in all ten images. Data-layout candidates dropped: SkyLight 7→5, QuartzCore 14→11, CoreGraphics 11→8, AppKit 4,301→4,299. No new candidate appeared.

| Image | Unchanged | Code | Constant | Data-layout | Added | Removed |
|---|---:|---:|---:|---:|---:|---:|
| WindowManagement | 889 | 0 | 0 | 0 | 0 | 0 |
| MultitouchSupport | 639 | 0 | 0 | 0 | 0 | 0 |
| CoreDisplay | 2,342 | 0 | 0 | 0 | 0 | 0 |
| HIServices | 1,897 | 3 | 0 | 5 | 0 | 0 |
| SkyLight | 20,583 | 3 | 0 | 5 | 0 | 0 |
| QuartzCore | 14,189 | 2 | 0 | 11 | 0 | 0 |
| CoreGraphics | 15,276 | 6 | 1 | 8 | 1 | 0 |
| HIToolbox | 14,269 | 15 | 4 | 33 | 10 | 4 |
| WindowManager | 12,143 | 520 | 98 | 60 | 124 | 28 |
| AppKit | 97,110 | 5,720 | 110 | 4,299 | 2,058 | 1,982 |

AppKit and WindowManager counts are dominated by unexported Swift functions and compiler-outlined helpers whose renumbering the pairing cannot follow; only the named, individually reviewed items are claims (see the interpretation results).

## Limits (bounded wording agreed with SOL)

"No additional code change detected within the analyzed instruction/reference coverage; unresolved external target identity remains unverified." Unresolved references (branch-island targets, cache-uniqued selectors and class references, the shared import-slot table) compare equal only by position and kind; `unchanged_with_unresolved_refs` in summary.json counts the functions that contain them (SkyLight 14,012, QuartzCore 8,548). Jump tables embedded in `__text`, exception landing pads, and base registers set by a caller or an outlined helper are not tracked and show up as data-layout candidates. Only the ten captured images are covered.
