# Prior-candidate drift: 26B5112a → 26B118

Static read-only research on macOS 27.2 **26B118**, against macOS 27.2 **26B5112a**, **arm64e shared-cache evidence**. OmniWM source read at `00ef6a69878da391fa3c86536419e9781c30ddfb`; clean checkout observed. No compilation, timings, tests, helper execution, live-window probe, app launch, process attachment, source edits, archive edits, or remote writes occurred in this lane.

**Result:** none of the prior shortlist's 21 selected added export identities disappeared. Four older AnimationKit initializer identities that had already disappeared in 26B5112a remain absent. The new IntelligenceFlow removals do **not** remove the dark-icon candidate. None of the unchanged declaration evidence establishes a new border/rim/foreign-resize capability or repeats prior live behavior on 26B118.

## Evidence identity and coverage

Both manifests say complete, macOS 27.2/arm64e, with all 42 datasets captured, including cache exports and the relevant selected ObjC files. Both record Xcode 27.0/27A5209h and SDK 27.0. The capture does not include new SDK headers. These are manifest observations; archive integrity verification is the lead's separate pending task. [Manifest extracts](manifest-coverage.json).

The entire latest authoritative comparison was parsed directly. Re-derived totals: cache exports **+5639/−49**, AppKit declarations **+41/−19/~2**, WindowManager declarations **+4**. All comparison dataset counts and the exact prior-candidate identity checks are in [continuity-summary.json](continuity-summary.json). This scan does not treat a missing dataset as an empty API set.

Archive root: `/Users/barut/Desktop/macOS-API-Research`. Source paths below are relative to that root. Exact raw export lines, build identifiers and line numbers are saved in [source-export-excerpts.jsonl](source-export-excerpts.jsonl). [prior-export-continuity.jsonl](prior-export-continuity.jsonl) ties every check to its exact record in `changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/changes.jsonl.gz`; matching uses framework path and mangled symbol, not spelling after demangling.

## Confirmed continuity

| Prior candidate | 26B118 source evidence | What is established |
| --- | --- | --- |
| Explicit dark icon PNG | `snapshots/27.2-26B118-arm64e/Cache/exports.tsv.gz`: **1810130–1810131**; prior 1809794–1809795 | Exact `IconServicesAppIconResolver` async dark-icon function and async continuation export remain. Protocol/default implementation exports remain at **1812570–1812574**. |
| HUD/island obstruction geometry and fence/spring metadata | Same file **2140151**, **2141217**, **2141397**, **2141404**, **2141541**, **2141544** | All six selected prior export identities remain. No read/subscription access to genuine system HUD state was newly established. |
| Gesture options | Same file **1497033**, **1497737**, **1498391**, **1499516** | `ignoreFailedPoints`, `disableBackProjection`, `preferNonAcceleratedScrollingDelta`, `requiresCommonEvents` getters remain. They still belong to four distinct types. |
| Animation lifecycle callbacks | Same file **702077–702080** | Four new initializer/dispatch identities remain. The old forms from prior comparison records 490–493 are absent in **both** comparison endpoints, not newly removed by 26B118. |
| Search-action metadata | Same file **2297715**, **2311521** | Both selected `appIntentData` getters remain. This says nothing new about obtaining real search responses or executing actions. |
| Exposé exit reasons | Same file **3703978**, **3703981** | Both `dismiss` and `selection` case exports remain. This does not establish a native state subscription. |
| AppKit C drag lifecycle helpers | Same file **54026**, **65652** | `_CoreDragSetTrackingEndedProc` and `___CoreDragBeginSlideBackAnimationAsync` remain. |
| Own-view drag recognizers, resize anchors/flag, native tiling selectors | `snapshots/27.2-26B118-arm64e/ObjC/AppKit.txt`, exact matched records and lines in [prior-objc-continuity.json](prior-objc-continuity.json) | All **68** selected AppKit declaration records match byte for byte as sets. This includes the three previously constructed recognizers and the earlier local resize/tiling declarations. |

### IntelligenceFlow removals are unrelated to icons

Latest authoritative comparison records **386–388** remove:

- `IntelligenceFlowPlannerSupport`: Swift.String extension `redactingOnScreenContextJSONValues` (old exports line 1748816).
- `IntelligenceFlowShared`: Swift.String extension `containsOnScreenContextKeys` getter and property descriptor (old exports lines 1815912–1815913).

The exact mangled removed symbols and old line references are retained in [relevant-new-change-records.jsonl](relevant-new-change-records.jsonl). No changed export identity in these records is an icon resolver. Continuing ordinary-client access, correct async binding, actual returned PNGs, nil cases and distinct dark appearance remain **unmeasured**, as they were in the prior queue.

The current launcher still calls `omniwm_launcher_create_icon` from `LauncherIconStore.swift:51`; `OmniWMLauncherSPI.m:434–457` uses ISIconFactory/ISImageDescriptor with size/scale, then NSWorkspace fallback, with no explicit dark variant in this path. Those exact source excerpts are saved in [prior-conclusions-and-current-source.txt](prior-conclusions-and-current-source.txt). The dark-icon candidate therefore retains the same narrow possible unmet behavior, and is an earlier-build research lead rather than a new 26B118 addition.

## Borders, rims and resizing

**No newly observed surface change in this lane justifies changing the accepted native rims or current AX resize path.** This is a scope-limited surface conclusion; the lead is separately comparing changed function implementations.

- Complete `ObjC/WindowManagement.txt`, `ObjC/QuartzCore.txt` and `ObjC/SkyLight.txt` have identical SHA-256 hashes between the endpoints. Relevant sets retain all **122** selected WindowManagement declaration records, **10** selected QuartzCore records, and **21** selected SkyLight records. Exact hashes, records and line numbers are in [prior-objc-continuity.json](prior-objc-continuity.json).
- In particular `_WMCornerRadii`, `_WMWindow.cornerRadii`, snapshot corner fields, `_WMWindowConstraints`, snapshot `windowConstraints`, tear-off hold/release, and native tiling action models have unchanged captured declaration records. This does not revalidate their code or prove foreign-window read access.
- The SkyLight corner getters, `SLSTransactionSetWindowCornerRadii`, `SLSTransactionSetWindowTouchCornerResizeRegion` and `SLSDisplayIsSafeAperture` retained their observed cache exports; see [source-export-excerpts.jsonl](source-export-excerpts.jsonl). No new export delta from SkyLight, QuartzCore, CoreDisplay or WindowManagement appears in the authoritative latest comparison.
- Current `BorderLayerPanel.swift:52,113–119` still sets native `rimOpacity`, `rimWidth`, `rimColor`, and `cornerRadii`. `SkyLightQueryFunctions.swift:47,51` still resolves the two corner getters. That continuity preserves the user's native-rim direction; nothing here is evidence to replace the renderer or claim new radius accuracy.
- The safe-aperture observer proposed by earlier research is already present in current `DisplayConfigurationObserver.swift:30,113`. Its usefulness is existing implemented behavior, not a new integration opportunity from 26B118. The earlier notched-hardware live check remains outside this lane.

### Do not promote superseded early sizing hypotheses

The requested prior `omniwm-opportunities/README.md` contains an early candidate for obtaining authoritative foreign window constraints. Later saved 26B5112a findings narrow that candidate materially:

1. `live-investigation/windowmanagement/README.md:36–38` traces the actual producer to `-[NSWindow(NSFullScreen) _setTileMinSize:tileMaxSize:tilePreferredSize:]`, with values from fullscreen tiling helpers. The captured direct-branch scan names this same producer at `0x18a5313c4`, with three calls at `0x18a53147c`, `0x18a5314f8`, `0x18a531508`. This is **tiling constraint publication**, not established general ordinary-window AX minimum metadata.
2. `live-investigation/resize/target-tiling-session.jsonl:3–5` records metadata changed to min 100×100 / max 200×200 / preferred 150×150; subsequent foreign AX request 400×300 still produced actual frame **600×432**, content/draw bounds **600×400**. The controller result also reports AX min/max unsupported (−25205), not a successful foreign read of those limits.
3. `live-investigation/windowmanagement/README.md:5,14,38` reports no foreign constraints through the tested client/model/snapshot paths. This is a bounded negative result, not a universal impossibility proof.
4. `window-tiling/foreign-probes/README.md:3,11–22` reports tested external native tiling requests returned without fixture/TextEdit geometry changes, while owned Fill and external AX controls worked. Submission success is not successful native foreign resizing.

The small raw historical scan/controller/provenance/target records were independently read and are saved with original-source SHA-256s in [historical-small-result-copies.json](historical-small-result-copies.json). The report excerpts and source line numbers are saved in [prior-conclusions-and-current-source.txt](prior-conclusions-and-current-source.txt). These are **26B5112a historical observations**, not runtime tests repeated on 26B118. Unchanged 26B118 surface declarations do not reopen them as demonstrated capabilities or establish unchanged native filtering/enforcement.

## Remaining hypotheses and stop boundary

The dark-icon, genuine system HUD geometry, gesture arbitration and animation-lifecycle leads retain the same unresolved useful-result criteria in the prior handoff. This update supplies no new authority/binding evidence for them in this lane. `_WMWindow.cornerRadii` outbound/local ownership and scalar behavior, WindowServer drag authorization, and new-build code effects require implementation evidence to revise earlier conclusions; a UUID change alone does not supply it. The lead's frozen bindiff and breakage lanes own that remaining implementation/availability cross-check.

No answer is required from the parent for this completed subtask. Recommended synthesis: retain the prior research queue as prior, preserve the later negative resize findings, and avoid describing the IntelligenceFlow removals as loss of dark icons.

## Commands, files and results

- Reads: `cat`, `sed -n`, `head`, `rg -n` over the governance, memory, prior reports and current OmniWM files named above; Python standard-library `gzip/json` parsing over the two endpoint export streams and the prior/latest authoritative comparisons; `hashlib.sha256` on the small full ObjC capture files and copied historical results.
- Reproducible static extraction: `python3 check_prior.py` (exit 0). The second execution followed a summary-format correction adding the prior record's added/removed classification, so older already-removed AnimationKit forms cannot be misread as newly lost candidates. [Extractor](check_prior.py). It makes no input changes or live calls.
- Checkout check: `git rev-parse HEAD` → `00ef6a69878da391fa3c86536419e9781c30ddfb`; `git status --short` → empty.
- Files written: this report, `check_prior.py`, `continuity-summary.json`, `manifest-coverage.json`, `prior-export-continuity.jsonl`, `source-export-excerpts.jsonl`, `relevant-new-change-records.jsonl`, `prior-objc-continuity.json`, `prior-conclusions-and-current-source.txt`, `historical-small-result-copies.json`, all in this evidence directory. No source, fixtures, snapshot, comparison or lead-output file changed.
- Scratch: `/private/tmp/peer/20261019-macos-26b118-api-scan/sol/prior-drift/check-prior.stdout.json` (rebuildable extraction stdout only; directory 8 KiB when checked). Evidence directory approximately 304 KiB before this report.
