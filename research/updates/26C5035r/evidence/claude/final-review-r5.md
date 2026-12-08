# Claude final review of research/updates/26C5035r/README.md

Candidate SHA-256 `f59c175a933d16f2a0e4536a9ab94ffa0ebb6e6545ae3dc7fb1a247d93b0d4e6`. All eight bound source hashes were re-checked and match. Read-only: nothing in the archive was changed.

## Confirmed

- **Links:** all 41 relative links in the note resolve. The four `evidence/claude/` copies are byte-identical to the task folder's.
- **Counts:** the table at lines 15-19 matches `summary.json`. 4,109 common paths = 4,115 − 6, and `current/README.md` now shows 4,142 libraries (4,115 + 33 − 6).
- **Record ranges:** SkyLight, QuartzCore, the eight WindowManager additions, the AppKit stoplight range and anchored child windows all match the ledger, apart from the two points below.
- **Ghidra table:** all addresses match `boundary-check.json`, which has 13 of 13 exact intervals. `input-identities.json` has 4 of 4 equal source, manifest and copy hashes.
- **Gain-map transaction exports (the two I hadn't read):** both are 54 instructions. After normalising branch addresses, they differ only at line 23: `mov w9,#0x8f` vs `mov w9,#0x90`. So line 50's "same encoding shape" is exact.
- **Other assembly:** the `intersector-*`, `accessibility-touch`, `exclusion-mode`, `edge-swipe-suppression`, `window-gainmap-mode` and `display-gainmap-support` claims all match their exports.
- **"Normal client path" (line 48) holds:** the other branch's strings, read by address from `snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight`, are:

  | Address | String |
  |---|---|
  | `0x182c82051` | `__SLSERVER` |
  | `0x182c8205c` | `__slserver` |
  | `0x182c8ef47` | `SLSDisplaySupportsNonCompositingGainMapMode` |
  | `0x182c8ee01` | `CGSDisplay.cc` |
  | `0x182ca5302` | `!CGSRunningInServer()` |

- **Helper names** in `snapshots/27.3-26C5035r-arm64e/Symbols/SkyLight_function_starts.txt`:

  | Line | Address | Symbol |
  |---|---|---|
  | 26 | `0x1826B3654` | `CGSDisplaySystemState::displayByDisplayID` (mangled) |
  | 5538 | `0x182849578` | `get_current_display_system_state` (mangled) |
  | 2793 | `0x182757338` | `__SLSTransactionEncode_resize` |
  | 2794 | `0x182757498` | `__SLSTransactionEncode_packed64` |

- **Setter:** `__ZN2CA5Layer6setterEj12_CAValueTypePKv` is in the new QuartzCore binary and in `exclusion-mode.c`, so "value-type code" has support.
- **Integrity text:** 4,962 + 31 + 3 + 241 = 5,237, which matches root `README.md:90`. Inventory shows 664 files and 3 symlinks. `SkyLight.framework/SkyLight` is the one broken symlink in both builds.
- **Current inventory and registration:** `current/README.md` shows baseline 27.3-26C5035r-arm64e with 4,939,379 records. The note and my review are both registered in `research/metadata.json`, and the note is linked at `research/README.md:40`.

## Corrections

### README.md

1. **Line 74:** replace "He corrected" with "Claude corrected". Claude's pronouns aren't stated, and the user's global instructions forbid assuming them.
2. **Line 32:** replace "records 220736–220838" with "records 220735–220838". The dataset has 104 records, and #220735 is `NSUserDefaults -AppExposeAppSwapReferenceDistanceInInches`. My earlier #220736 was an example, not the start of the range.
3. **Line 30:** replace "lines 41039–41087" with "lines 40899 and 41039–41087". Record 220538 (`+_autoresizedPositioningRectForTesting:...`) is at line 40899.
4. **Line 49:** "opcode" and "window identifier" are inferences that aren't labelled, and the helper behind "packed" isn't cited. Replace the observation with:

   > Writes leading byte `0x8f` (opcode by inference), then the low 32 bits of the second argument through `__SLSTransactionEncode_packed64` (window identifier by symbol-name inference), then the low byte of the third argument. With a null buffer pointer, the two single-byte writes are skipped while the offset still advances (lines 16–17 → 26–28, 39–40 → 48–50). No server authorization or actual composition effect established. [Assembly](evidence/sol/ghidra/out/26C5035r-SkyLight/gainmap-occludes.asm), lines 1–54; helper names in [function starts](../../../snapshots/27.3-26C5035r-arm64e/Symbols/SkyLight_function_starts.txt), lines 2793–2794.

5. **Line 50:** replace the observation with:

   > Identical instruction sequence except leading byte `0x90` (line 23 of both exports; branch targets differ only by address). [Assembly](evidence/sol/ghidra/out/26C5035r-SkyLight/gainmap-noncompositing.asm), lines 1–54.

6. **Line 48:** "under a lock" is an unlabelled inference, since both calls are unresolved. The citation also omits the branch that supports "client". Replace the observation with:

   > Normal client path looks up the display through `CGSDisplaySystemState::displayByDisplayID` between paired unresolved calls on a fixed global (apparent lock), reads a byte at offset `0x1c2`, and returns its low bit, with false on a zero ID, missing state or failed validity compare. The other branch is a fatal-looking call carrying `!CGSRunningInServer()` and `CGSDisplay.cc`. No installed-display result was queried. [Assembly](evidence/sol/ghidra/out/26C5035r-SkyLight/display-gainmap-support.asm), lines 6–59; helper names in [function starts](../../../snapshots/27.3-26C5035r-arm64e/Symbols/SkyLight_function_starts.txt), lines 26 and 5538; strings in [Claude's review](evidence/claude/final-review-r5.md).

   If you cite that review, copy this file into the note's `evidence/claude/` and register it in `research/metadata.json`.

7. **Lines 29 and 56, AGENTS.md wording:**
   - Line 29: replace "Four new C exports:" with "Four C exports first observed in this archive:". Also reorder the names to match the records and lines that follow: `SLSDisplaySupportsNonCompositingGainMapMode` (179946, line 3338304), then `SLSSetAccessibilityTouchEnabled` (179947, line 3338833). As written, the first name maps to the wrong line.
   - Line 56: replace "the new gain-map transaction/layer surface" with "the gain-map transaction/layer surface first observed in this archive".

### RESULT.md

8. **Line 15:** replace "Two new SkyLight functions" with "Two SkyLight functions first observed in this archive".
9. **REA disclosure:** the user named REA, and PLAN.md:6 requires saying REA did not drive Ghidra. RESULT.md never mentions REA. Replace "No installation was needed." with:

   > REA 6.4.0 rejects the installed Ghidra 12.2, so Ghidra ran directly and REA did not drive it. REA opened the new SkyLight image's metadata, and its `inspect_macho` failed on extracted `__objc_stubs` alignment. No installation was needed for this result; running Ghidra through REA would need a Ghidra 12.1.x install or a REA update.

### Metadata and sequence

10. **`research/metadata.json`, both 26C5035r entries:** the `platform_context` has lost its spaces ("capturedarm64e", "SIPenabled"). Replace it with:

    > macOS 27.3 (26C5035r) vs macOS 27.2 (26B123), captured arm64e cache, Mac16,9, SIP enabled; static analysis 2026-11-04; Xcode 27.0 build 27A5209h, SDK 27.0. No live behavioral tests.

11. **After these edits:** run `./tools/api-history index`, then `status` and plain `verify`. The note's verify paragraph (line 72) was measured before this index pass, and PLAN.md:20 requires a final run. If the totals are unchanged (5,237: 5,209 + 28; no hash errors), line 72 stands. If not, correct it.

## Noted, no change requested

PLAN.md:20 literally places the focused API and Ghidra tables, with old and new addresses, in `RESULT.md`. `RESULT.md` links to the note's tables instead. I accept this, because the note is the report and the link is direct.

## Not checked

- I didn't run `status`, `verify`, search or `index`. `pgrep` found no `api-history` process at my last check, but I don't know the index job's exit status.
- I didn't re-measure the 392.4 seconds or the disk sizes.
- I didn't open `strict-verify.log.gz`.
- I didn't recompute hashes beyond the eight bound files, or fndiff.
- The ledger check is reused from round 4, not recomputed.
