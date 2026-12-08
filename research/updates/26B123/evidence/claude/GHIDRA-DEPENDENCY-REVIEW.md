# Claude review: paired Ghidra control and installed dependency listing (26B118 → 26B123)

Inputs reviewed: archive `research/updates/26B123/evidence/sol/ghidra/` (`comparison.json`, `run.sh`, `tool-versions.json`, `out/26B1{18,23}-controls/`) and `research/updates/26B123/evidence/sol/omniwm-dependencies.json`. Task job `runs/007-job-ghidra-paired-control` exited 0 in 14.7 s. Ghidra 12.2 with OpenJDK 25.0.5.0.2. All checks were read-only.

## Ghidra control (WindowManagement only)

- `ExportFunctionHashes.java` and `ApplyNamesFast.java` are byte-identical to the 26B118 originals (`research/updates/26B118/evidence/ghidra/scripts/`). Both builds were imported fresh under one Ghidra version with the same settings.
- **Counts:** Ghidra produced 786 function records per build; fndiff produced 889. The two tools use different function-boundary sources (Ghidra analysis versus LC_FUNCTION_STARTS plus names), so the counts are not expected to match.
- **Two hash differences.** These are `+[WMWindowTransactionAction actionForOrderingAllWindowsFrontWithFences:]` (instruction 0x18ee445d8) and `-[WMXPCWindowTransactionAction initWithCoder:]` (0x18ee4679c). In both, the raw words are LDR unsigned-offset loads with identical non-immediate bits; the 12-bit offset field goes from 0 to 472. Ghidra prints a zero offset as `[x8]`, which the script's `#…` → `#` normalization cannot equate with `[x8, #…]`. These are text-normalization artifacts of a relocated slot offset, not instruction changes. Their referents are `D:__got:?` on both sides, so the comparison does not establish referent identity.
- **One other record difference:** the `___stack_chk_fail` external thunk record (0 instructions) has a different synthetic external address (0x2e6592d00 → 0x2e658ed00). This is not code.
- **Controls:**
  - `constraints-min`: C, assembly and references are byte-identical.
  - `corner-init`: assembly differs only in ADRP pages and LDR offsets; the following `add …,#0xd20` immediate is identical. Resolved with both cache maps (`owner_identity_diff.py` MapOwners):
    - GOT slot 0x1e0883e68 → 0x1e088bd28 is WindowManagement `__DATA_CONST`+5096 in both builds.
    - Descriptor argument 0x1f5225d20 → 0x1f520dd20 is RO#46+66,690,336 in both builds.
    - Ghidra's stored-pointer reference, 0x1000006ebd0fc8 → …6ebb8fc8, is WindowManagement `__AUTH`+1200 in both builds if the low 36 bits are read as an address. That decoding is my interpretation.
  - `constraints-init`: the same pattern. The adjacent `__DATA_CONST` slot is 0x1e0883e70 → 0x1e088bd30, the same +0x7ec0 segment move; the descriptor page moves 0x1f5225000 → 0x1f520d000.
- **Interpretation:** this confirms that the Ghidra 12.2 reader and decompiler run and produce consistent paired output on this image. It agrees with the aligned-word and remap evidence. It does not cover the 21 fndiff data-layout functions or other images, and does not prove external callee or shared-slot content identity: `tool-versions.json` states both limits.

## Installed dependency listing

- `/Applications/OmniWM.app/Contents/MacOS/OmniWM` (sha256 `b05749a79055…`) directly loads two of the 98 rebuilt images, CoreMedia and `/usr/lib/swift/libswiftCoreMedia.dylib`. `omniwmctl` (`4006e5d33283…`) loads none. I re-derived this intersection from the retained `load_commands` and `changed_images` lists.
- **Additional read-only check (mine):** `grep -a` over every file in `/Applications/OmniWM.app` found no `MRMediaRemote` or `MediaRemote.framework` string, and the bundle contains no NowPlaying helper. The installed build (MacOS binaries dated 2026-10-08) therefore shows no evidence of MediaRemote use. MediaRemote use exists only in the inspected source (HEAD `ea87db9d` plus the dirty tree recorded in `omniwm-dependencies.json`). The installed app and that source are different artifacts.
- **libswiftCoreMedia** is in the changed set but was not localized in my round-1 evidence; only CoreMedia was.
