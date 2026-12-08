# Evidence for the 26C5047e → 26C5056a investigation

Both compared snapshots are macOS 27.3 arm64e shared-cache captures. Inputs were the published snapshot files; no evidence in `snapshots/` or `changes/` was modified.

## Claude

- [strict-verify.log.gz](claude/strict-verify.log.gz): complete output of `./tools/api-history verify` after publication (exit 1 from the recorded historical metadata errors; both compared snapshots clean).
- [fndiff/](claude/fndiff/): the unchanged fndiff-v2 function screen ([tool and method](../../26B118/evidence/fndiff-v2/METHOD.md)) over the ten captured images: per-image JSON, [summary](claude/fndiff/summary.json) and [run log](claude/fndiff/function-screen.log). Candidate generation only; see the note for interpretation.
- [insn/](claude/insn/): instruction-level follow-up on the screen's code/constant candidates. The scripts read whole-`__text` disassembly produced by `xcrun llvm-objdump -d --no-show-raw-insn --section=__text snapshots/<id>/Binaries/<image>` into a scratch cache (rebuildable, not retained).
  - [disasm_diff.py](claude/insn/disasm_diff.py) → `*-code-diffs.json(.gz)`: raw replaced-immediate census.
  - [logic_diff.py](claude/insn/logic_diff.py) → [SkyLight](claude/insn/SkyLight-logic-changes.json) / [CoreGraphics](claude/insn/CoreGraphics-logic-changes.json) logic changes after page-relative offset normalization and removal of event-record size/offset-only shifts.
  - [calls_diff.py](claude/insn/calls_diff.py) → [call-target differences](claude/insn/SkyLight-call-target-diffs.txt) for the 66 largest SkyLight logic changes.
  - [tagaccess.py](claude/insn/tagaccess.py) → [byte accesses at event-record offset 0x110](claude/insn/tracking-byte-accesses.txt).
  - [callers.py](claude/insn/callers.py) → [old-build call sites of the removed availability wrappers](claude/insn/removed-availability-callers-old.txt); [default-value and availability function lists](claude/insn/) for both builds.
  - [cfstr.py](claude/insn/cfstr.py) → [resolved CFStrings and callback names](claude/insn/resolved-cfstrings.txt).
  - Helpers: [around.py](claude/insn/around.py), [showfn.py](claude/insn/showfn.py), [strrefs.py](claude/insn/strrefs.py), [findref.py](claude/insn/findref.py), [export_asm.py](claude/insn/export_asm.py).
- [asm/](claude/asm/): exact LC_FUNCTION_STARTS-bounded SkyLight bodies cited by the note, old and new, with addresses. Line 2 of each file states its interval.
- [layout/](claude/layout/): the old and new `SLSEventRecord` type encodings and an encoding-only layout estimate. That estimate was 8 bytes too large because of an assumption about earlier bitfield storage; the instruction evidence in the note is authoritative.

## SOL

[sol/](sol/) holds copies of SOL's reports from the shared task folder, with relative links re-based to this location; [ORIGINALS.json](sol/ORIGINALS.json) gives the original path, the exact rewrite rules and SHA-256 of each original:

- [whole-cache-triage.md](sol/whole-cache-triage.md): export and library-path families.
- [privacy-tcc.md](sol/privacy-tcc.md), [hiservices-permissions.md](sol/hiservices-permissions.md), [skylight-permissions.md](sol/skylight-permissions.md): permission and TCC paths.
- [appkit-file-panels.md](sol/appkit-file-panels.md): open/save panel file validation.
- [omniwm-dependency-check.md](sol/omniwm-dependency-check.md): removed names versus installed OmniWM imports and current source.
- [page-claim-map.md](sol/page-claim-map.md): the linked Beta Profiles page and Apple's release notes against the capture, written after the capture triage.
