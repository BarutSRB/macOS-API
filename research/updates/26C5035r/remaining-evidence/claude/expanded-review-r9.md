# Claude review of REMAINING-CANDIDATES.md

Candidate SHA-256 `fd9d4397eefe2f970cdbfd3226545bc744376ef176c41159a52fbef714ce440f`. All six bound hashes match. Read-only on the archive and the running job.

## Mechanical samples: all 21 pass

Method: I read bytes directly from `snapshots/*/Binaries`, not from the lead's exports, and decoded each differing word with my own field table. Script: [check_mechanical_samples.py](check_mechanical_samples.py). Results: [mechanical-sample-check.json](mechanical-sample-check.json).

- **Rule:** the selected IDs match lexicographically-first and most-changed-words for all 14 image/class groups, as recorded in the ledger. The count is 21.
- **Intervals:** every old and new start and end is an `LC_FUNCTION_STARTS` entry.
- **`opcode_register_shape` (14 samples):** equal lengths, zero differing bits outside admitted fields, zero local-branch differences, and recorded changed-word counts match exactly. The differing words decode only as ADRP, ADD immediate, load/store unsigned offset, BL and B.
- **`identical_interval_bytes` (3 samples):** byte-identical.
- **`unique_generated_shape_pair` (3 samples):** equal lengths, no unadmitted bits, shape hashes equal, raw words match bytes.
- **Bounded assembly (42 files):** every address is inside its interval, and the old and new mnemonic sequences are equal.

No sample contradicts a class claim, so the withdrawal rule isn't triggered. Two caveats need wording (corrections 6 and 7).

## Mechanism claims I checked directly

- **MIG:** 32 + (30648 − 30000) × 40 from `0x1e223b698` gives `0x1e2241bf8`. Header bytes give start 30000 and end 30650.
- **Receivers:**
  - **Old** `__XSetSidecarTouchEnabled`: lines 7-15 validate the message, call `_WSCallerHasAccessibilityUIEntitlement` and store `0x3e8`, without reading the byte.
  - **New**: lines 8-15 validate and read the byte. `stlrb` is at line 43, `_WSEventReportDisplayHostState` is called only when enabling (lines 44-45), and status 0 is set at line 46.
- **Client:** `mach_msg(&m, 1, 0x24, 0, 0, 0, 0)` is send-only.
- **Handlers:**
  - In the occludes handler, connection `+0x2e0` bit 8 is at lines 28-29, the access call at lines 31-35, the bit 2 update at lines 39-49, and override tracking at lines 68-93 and 107-108 (`_WSConnectionTrackOverrideImpl`, `_WSConnectionInvalidateTrackedOverride`).
  - The non-compositing handler uses mask `0x8`.
- **Access helper:** the fallback needs a nonzero fifth argument and calls `_WSAuditTokenIsScreenCaptureAllowed`, so it is off on this path.
- **Rights:**
  - `_connection_holds_rights_on_window` first denies on window `+0x976` bit 4, then calls the universal check with request 0 on this path.
  - `__ConnectionHoldsExclusiveRightOnWindow` lines 18-48 match the report's description.

**Wording:** entitlement, ownership and SIP language is careful throughout. No denial is presented as a SIP requirement, and no foreign-window success is claimed.

**Counts:** 102 + 12,892 + 133 + 430 + 12,464 = 26,021 in the ledger. 57 + 1,874 = 1,931. 81 + 56 + 5 = 142.

## Corrections

### Plan coverage

1. **Named groups are missing from the report.** `edgeSwipe`, `centerHUD` and `Dock` each have 0 hits in `REMAINING-CANDIDATES.md`.
   - **PLAN-expanded.md:13** names the edge-swipe initializer and centerHUD paths. `edge-swipe-lazy-initializer.asm` is retained, but `edgeSwipe` has no hit in either follow-up report, `manual-read-coverage.json` or `proof.json`. CenterHUD appears only in the QuartzCore report's sampled cursor section, and the note reduces that to "three sampled SkyLight cursor paths".
   - **PLAN-expanded.md:10** names Dock, and you found no Dock imports of the removed exports.
   - **Fix:** report a finding for each, or state plainly what wasn't read.
2. **No group status table.** PLAN-expanded.md:25 requires each group to be marked answered, partially answered with a specific limitation, or unresolved with a concrete blocker. "Partially answered" appears nowhere. Add a seven-row table.

### Foreign-window answers (line 33 and the question on line 3)

3. **"AXSize/AXPosition native foreign resizing" overclaims.** In `../26B123/resize-capabilities/README.md`, the only `AXPosition` mention is line 9, which describes the separate position write in OmniWM's source. The test table at lines 23-31 tests AXSize. Replace with "AXSize foreign resizing on 26B123", and don't imply a foreign move test unless a citation shows one.
4. **Hide evidence is one-sided.** The cited visibility note also records that an ordinary external `SLSOrderWindow` returned 1000 with both windows still ordered in and AX trust true, and that `SLSTransactionOrderWindow` left them on screen. The resize note's table records private shape and locked-bounds candidates as "Not observed". Add both, labelled historical, because hide is named in the question.
5. **Spaces has no direct answer.** Line 18 only says the gesture cases don't provide a Spaces command. Add something like:

   > No SkyLight export changed in a Spaces family (8 added, 0 removed). The six internal names and one string containing "space" are coordinate-space names, such as `set_centerhud_soft_cursor_roi_global_space`. No Spaces entry-point body was read, so this question is partially answered.

### Review coverage (line 57)

6. **"Maximum-difference members per class/image" is not true for the generated-pair class.** All 430 rows record `changed_words: 0`, although every pair has real differences, so that pick reduced to the first member. I checked all 215 pairs directly ([generated-pair-check.json](generated-pair-check.json), [check_generated_pairs.py](check_generated_pairs.py)):
   - equal lengths, zero unadmitted bits, every pair differs, every shape hash occurs exactly twice;
   - real maximums are `AppKit:added:1043` (249 words), `WindowManager:added:303` (15) and `SkyLight:added:158` (14).

   Say this in the report. The class still passes. It's a rule-execution gap, not a failed sample.
7. **Add load/store offsets to the caveat list.** 41 of the 460 differing load/store operands in the sampled shape rows use a base register with no earlier ADRP in that body. Examples:
   - `ldr x8,[x0,#0xaa8]` → `#0xb00` (`QuartzCore:changed:581`, `0x18dd8203c`);
   - `ldr x8,[x23,#0x130]` → `#0xb0`, the only differing word in `HIToolbox:changed:0`.

   These may be object field offsets, not relocations. My base check is a simple scan, so "may" is the right word.

### Authorization paragraph (line 29)

8. **Three small fixes:**
   - Replace "root's bounded rights reads" with "SOL's". "Root" means nothing to a reader of the archive.
   - Replace the directory link with exact files and lines, as AGENTS.md requires. The line numbers above are for the occludes handler.
   - Add the following, which is established by lines 29 → 109 and 36 → 101:

     > Denied requests return the same 1 as accepted ones, and only decode failure returns 0, so these handlers give a client no denial signal. Provisioning of connection `+0x2e0` bit 8 was not traced.

### `EXPANDED-RESULT.md`

9. **Line 7:** replace "current branch islands resolve" with "the sampled current branch islands resolve". Update the result to reflect corrections 1 and 3-5.

## Evidence handling

If you cite corrections 6 or 7, copy my two scripts, two JSON files and this review into `remaining-evidence/claude/` and register this Markdown. Candidate and evidence changes then need a new manifest, index, status and strict verify run, because job 027 froze the current inputs.

## Limits

- I decoded sample words by script and compared mnemonics across all 42 files. I read only some by eye. My field table covers the forms these samples use.
- Uniqueness of generated pairs is checked only as "each hash occurs twice in the ledger", not against unclassified unpaired rows. I didn't recompute the classifier.
- I did not read AppKit stoplight, popover, anchored-child or WindowManager gesture assembly. Those claims were compared with the follow-up report's text only.
- QuartzCore claims, including the serializer and `IOMobileFramebufferSwapSetGainMap` path, were compared with that report's text, not the assembly.
- I didn't read the five caller snippets, the vtable path or the display decoder beyond the proof's labels, observations and limits.
- I didn't read the rest of `_connection_holds_rights_on_window` or the universal check's body. The "request 0" trace relies on argument moves plus the follow-up report's description of that check.
