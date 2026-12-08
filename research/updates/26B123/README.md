# 26B118 → 26B123: API surface and implementation evidence

The captured API surface is unchanged. The update rebuilt 98 shared-cache images, mainly media, Photos, AirPlay and Siri setup components. No substantive implementation change was established in the ten captured window-management images. This does not establish equal behavior throughout macOS or runtime compatibility of OmniWM.

Context: macOS 27.2, build **26B123**, compared with **26B118**, captured shared-cache architecture **arm64e**, Mac16,9, SIP enabled. The host reports arm64. Both captures used Xcode 27.0 (27A5209h) and SDK 27.0; no new SDK dataset was collected. Investigation: 2026-10-28, SOL lead with Claude, using the REA skill and Ghidra. [Capture identity](../../../snapshots/27.2-26B123-arm64e/system-info.txt), lines 1–11; [task record](../../../../SharedMemory/tasks/20261028-macos-26b123-api-scan/README.md).

## Capture and API surface

The new [snapshot](../../../snapshots/27.2-26B123-arm64e/manifest.json) completed all 42 datasets and retains 664 regular files. The [generated comparison](../../../changes/27.2-26B118-arm64e--27.2-26B123-arm64e/README.md), lines 5–32, records:

| Captured evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| System-wide cache exports | 0 | 0 | 0 |
| Objective-C declarations/types in ten images | 0 | 0 | 0 |
| Strings in ten images, Dock.app and WindowManager.app | 0 | 0 | 0 |
| SkyLight internal function names | 0 | 0 | 0 |
| Library UUID sets | 0 | 0 | 98 |

The 98 UUID changes identify rebuilt images, not their behavior. None of the ten focused images or ScreenCaptureKit has a changed UUID. The exact list and old/new UUIDs are the 98 `kind: library`, `change: changed` records in [changes.jsonl.gz](../../../changes/27.2-26B118-arm64e--27.2-26B123-arm64e/changes.jsonl.gz), also rendered in [cache_images.diff](../../../changes/27.2-26B118-arm64e--27.2-26B123-arm64e/cache_images.diff). Captured Dock, WindowManager.app and WindowServer executable bytes match between the builds; the copied Dock, WindowManager.app and SkyLight.framework package file contents also match. [Verification](../../../current/26B123-verification.json) retains hashes and file counts.

## Ten-image function comparison

The retained fndiff-v2 tool paired **192,433 functions**. It reported no added/removed functions, no import-set differences, and zero code or constant candidates. There were **21 data-layout candidates**, comprising **36 instruction-word differences**. These are screening results with the reference-resolution limits below. [Per-image results](evidence/sol/fndiff/summary.json), [exact tool](evidence/sol/fndiff/fndiff.py), [original method and limits](../26B118/evidence/fndiff-v2/METHOD.md).

| Image | Paired functions | Data-layout candidates |
|---|---:|---:|
| WindowManagement | 889 | 0 |
| MultitouchSupport | 639 | 0 |
| CoreDisplay | 2,342 | 0 |
| HIServices | 1,905 | 0 |
| SkyLight | 20,591 | 3 |
| QuartzCore | 14,202 | 0 |
| CoreGraphics | 15,292 | 7 |
| HIToolbox | 14,331 | 4 |
| WindowManager | 12,945 | 2 |
| AppKit | 109,297 | 5 |

Claude independently compared aligned instruction words and shared-reference remaps before seeing the fndiff result. All ten images had zero instruction-shape changes; WindowManager moved by −0x7a000 and the other nine retained their text addresses. The remaps were consistent and injective across referring images. Claude predicted the exact 21 residual functions, and the recorded fndiff run matched that prediction. Every residual changes only a scaled load/store offset. The corrected breakdown is ten consistent same-region answers, ten identities lacking offsets, five backward-scan artifacts consistent with slot shifts, and eleven words whose base is not recovered by the in-function ADRP scan. Those eleven involve preceding calls, another control-flow path or a helper parameter; five were not traced further. This is consistency with relocation, not proof that the old and new slots contain the same values. [Corrected report](evidence/claude/REPORT.md), section 2; [residual words](evidence/claude/results/residual-words.json); [remap results](evidence/claude/results/remap-consistency.json).

No new border, rim, corner, focus, gesture or foreign-window resize capability was established. No performance or visual improvement was measured.

## Ghidra and REA checks

REA 6.4.0's native provider rejects installed Ghidra 12.2; it accepts 12.1.x. Ghidra 12.2 requires Java 25. We used the installed Ghidra directly with Java 25.0.5 and identical analysis settings on fresh old/new WindowManagement imports, without replacing tools or changing global settings. [Provider diagnostics](evidence/sol/rea/native-provider-diagnostics.json), [versions](evidence/sol/ghidra/tool-versions.json), [recipe](evidence/sol/ghidra/run.sh), [input hashes](evidence/sol/ghidra/input-identities.json).

Ghidra exported **786 keys per build**, a different function inventory from fndiff's 889. There were no key additions/removals. **784 raw hashes match**; the other two differ only because a relocated GOT load changes from zero offset (`[x8]`) to nonzero (`[x8, #]` after normalization). The raw instruction difference is solely that offset. Both referents remain unresolved `D:__got:?`; equality of the loaded value is unproven. A further record changes only a synthetic external address and contains zero instructions. [Raw comparison](evidence/sol/ghidra/comparison.json); [Claude's cross-check](evidence/claude/GHIDRA-DEPENDENCY-REVIEW.md), section 1.

Three controls were decompiled on each side: `_WMCornerRadii`'s initializer, `_WMWindowConstraints`' initializer and its `minSize` getter. The getter's C, assembly and references are byte-identical. Both constructors retain their instruction forms and field stores, while shared pointer/page operands move. Their raw C and assembly are retained with reference dumps, rather than treating every address change as irrelevant. Decompiled getter C does not faithfully represent the two-double return ABI; assembly is authoritative for that observation. [Old controls](evidence/sol/ghidra/out/26B118-controls/index.tsv), [new controls](evidence/sol/ghidra/out/26B123-controls/index.tsv), [comparison](evidence/sol/ghidra/comparison.json).

This checks Ghidra's reader and selected local functions in WindowManagement. It does not validate the 21 residual functions in other images. Both hash tools collapse unresolved external call targets, so agreement between them is not independent evidence of callee identity or semantics.

REA was also used successfully on the captured WindowManager.app executable for artifact identity, plist inspection and static load-graph parsing. Both builds have **89 identical load records** after normalizing snapshot-directory prefixes. Absolute/shared-cache dependencies remain unresolved by that parser. These are header/load-record observations, not a resolved runtime dependency graph. [Old graph](evidence/sol/rea/load-graph-old.json), [new graph](evidence/sol/rea/load-graph-new.json), [new plist](evidence/sol/rea/windowmanager-plist-new.json), [exported REA evidence](evidence/sol/rea/evidence-bundle.json).

## Rebuilt media images and OmniWM relevance

The 98 rebuilt images have no old full binaries in this archive. We can localize some changes with old/new cache maps and export offsets, but cannot compare their function bodies.

- **MediaRemote:** `__TEXT` shrank 1,220 bytes and `__AUTH_CONST` shrank 96 bytes. Of 2,004 text-export intervals, three changed size: the intervals beginning at `__MRGetVoiceInputDevicesResponseMessageProtobufReadFrom` (8,876 → 8,156 bytes), `__MRPlaybackSessionRequestMessageProtobufReadFrom` (176,076 → 175,744), and `_MRAVReconnaissanceSessionSetExpectedLogicalDevices` (183,544 → 183,540). An interval extends to the next exported symbol and can contain unexported functions; these are not named-function sizes or attributable function-body changes. The six MR functions used by inspected OmniWM source keep their offsets and interval sizes. [Exact intervals](evidence/claude/results/evidence-mediaremote-intervals.txt), lines 1–20.
- **CoreMedia:** its UUID changed, but text-segment size and all 5,937 text-export offsets match. Size-neutral code and data changes remain possible. [Exact offsets](evidence/claude/results/evidence-coremedia-intervals.txt).
- **libswiftCoreMedia.dylib:** rebuilt and directly loaded by the installed app; implementation changes remain unlocalized.

The inspected **installed app** directly loads CoreMedia and libswiftCoreMedia; `omniwmctl` directly loads none of the 98 changed images. No MediaRemote string/reference was found in the installed bundle. The inspected **source tree**, at HEAD `ea87db9d32e4ed64ba3b4cb2fca1d2055c44fc6c` plus concurrent uncommitted changes, loads MediaRemote dynamically in its Now Playing helper and uses CoreMedia/ScreenCaptureKit for previews. These are different artifacts, with source hashes, selected lines, full dirty status and installed-binary hashes retained in [dependency evidence](evidence/sol/omniwm-dependencies.json). [Claude's installed-bundle check](evidence/claude/GHIDRA-DEPENDENCY-REVIEW.md), section 2. Export availability is unchanged; behavior is untested.

## Database and verification

The same [current database](../../../current/README.md) now uses 26B123 for runtime presence and includes this investigation as static research. Existing corrected/rejected signatures, probe results, restrictions, evidence and actual tested contexts are preserved. This investigation adds no live-test context and no API category claims. Public/private/restricted/unknown retain their existing meanings; restricted requires evidence that SIP must be disabled.

The [verification record](../../../current/26B123-verification.json) covers the new snapshot's integrity, database freshness/counts, preservation of existing findings and tested contexts, categories and this investigation's source identities. Older snapshot timestamp/mode exceptions recorded in [the earlier verification](../../../current/verification.json) remain unresolved; this is not a claim that the entire historical archive passes strict verification.

## Limits

- Ten images have captured code, Objective-C metadata and strings. System-wide exports do not cover every declaration, implementation or program outside the shared cache.
- Old coalesced shared-slot contents were not archived. Consistent remaps and unchanged UUIDs do not prove selector, class, constant or external-callee equality. Anonymous/outlined pairing remains heuristic.
- fndiff's coarse data identities can miss changed referenced content. The Ghidra control is WindowManagement-only and cannot repair coverage in the other nine images.
- There are no old full binaries for the 98 rebuilt images, no `mediaremoted` capture, and no implementation localization for libswiftCoreMedia. Stable exports, offsets and intervals do not prove stable bytes or behavior.
- No window-operation probes, app launches, runtime compatibility tests, timings or visual checks were performed. Existing historical tests remain tied to their original builds.
