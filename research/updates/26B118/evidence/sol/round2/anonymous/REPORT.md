# Round 2: changed SkyLight gesture bodies and QuartzCore recorder handlers

Platform: macOS 27.2 **26B118**, arm64e; comparison capture macOS 27.2 **26B5112a**, arm64e. Snapshot inputs are under `/Users/barut/Desktop/macOS-API-Research/snapshots/`. Analysis is static. No source edits, probes, builds, tests, timings, app/window operations, configuration edits, commits or remote writes.

## Confirmed SkyLight identities

The two names `___swift_allocate_value_buffer#anon7/#anon8` are proximity placeholders, not ownership. Their owner is **SkyLight.PKGGestureCoordinator**, reached by **`-[PKGSession ingestEvent:psn:filterOnly:]`**. Exact private Swift source method spellings are not present in the available names; I describe their behavior instead of inventing spellings.

Independent static identity chain:

- Current cache `PKGSession` class `0x1eeaf3480`, class_ro `0x1eeaf3438`, baseMethods `0x182c13380`. Optimized method-list record `0x182c1343c` is exactly selector `ingestEvent:psn:filterOnly:` and IMP **`0x182bd6014`**. Parsed all 19 methods in the same list as a consistency check. The class ivar `_gestureCoordinator` has offset **8**. [Recorded metadata](objc-identity.txt), especially lines 17 and 21–26.
- That IMP loads `self._gestureCoordinator` into Swift context register x20 and calls **`0x182b83934`** at instruction `0x182bd6064`. [Current code](SkyLight-live-selected.txt), lines 3–41.
- Current class metadata identifies `_TtC8SkyLight21PKGGestureCoordinator`. Its static ivar offsets are `activeModels=80`, `lastLeftMouseDownEventNum=88`, `nodeCoordinator=96`, `globalGestureWindows=112`, `gesturesByWindow=144`. [Recorded class/offset data](swift-owner.txt), lines 1–12. The raw-event function accesses the last-left-mouse-down slot at 88, agreeing with that owner; the downstream dispatch function uses activeModels and nodeCoordinator.
- This was obtained from **on-disk current dyld cache bytes**, not a launched helper, live process, or the old build resolved using today's slide. `objc_identity.py` maps the current cache from its mapping tables and recovers the optimized selector base from the exact captured selector, then verifies its 19 neighboring selectors/IMPs. `swift_owner.py` decodes that class's ivar list. These are focused current-build readers, not general dyld fixup decoders.

## Exact gesture change

| Placeholder | 26B5112a | 26B118 | Behavior established by code |
|---|---|---|---|
| anon7 | `0x182b83904`, 916 B | `0x182b83934`, 908 B | Raw `SLSEventRecord` ingestion/conversion before converted mouse-event dispatch. |
| anon8 | `0x182b83c98`, 2380 B | `0x182b83cc0`, 2384 B | Converted mouse-event handling, gesture model admission, active-model delivery and cleanup. |

**anon7:** old instruction `0x182b83940` is `cbz x0, 0x182b83b6c`, immediately after `CGXWindowByID` and copying its result into x22. The new body removes that early return. It still looks up the event's window ID at `SLSEventRecord+0x3c`, handles event kind/gesture subkind, updates `lastLeftMouseDownEventNum`, converts the event, and passes the returned window pointer as anon8's second argument. The register allocation/stack handling changes follow from preserving the process-serial argument around the call. Old/new source disassembly was regenerated directly from both snapshots using llvm-objdump; [old/new code](SkyLight-old-new.txt), old ingestion starts line 2 (old guard line 25), new starts line 240 (downstream call line 392).

**anon8:** the semantic insertion is exactly **`0x182b83e58: cbz x21, 0x182b84020`**, where x21 was initialized from its second argument (the window pointer). It follows an existing event-phase test, and skips the per-window gesture-model creation/admission call at `0x182b83e74` and `CGXWindowGetGestureContainer` at `0x182b83eb0` when the window is null. The destination continues handling already active models at coordinator+80, event IDs/phases, nodeCoordinator at coordinator+96, and eventual recognizer removal. [Old/new body](SkyLight-old-new.txt), old starts line 476, new starts line 1080, inserted guard line 1190; [continued active-model path](SkyLight-live-selected.txt), lines 43–175.

The call identities agree: the metadata accessor is `Gestures.MouseEvent`, the preceding equality is `Gestures.EventPhase.==`, and downstream calls include `GestureNodeCoordinator.sendEvents` and `GestureRecognizerContainer.removeGestureRecognizer`. These names were resolved independently from current cache branch-island instructions → GOT cell → encoded target → this build's raw-export offsets. [Resolved targets](stub-identities.txt), lines 1–6 and 9–10; replay [stub_names.py](stub_names.py).

**Conclusion:** both classified code changes are real and related. They move the null-window guard inward: absence of a current window no longer discards the whole incoming event, while window-specific admission remains guarded. Describing this as continued active-gesture processing is supported. Claiming that it enables starting global gestures without a window, fixes a particular user-visible drag symptom, or improves resizing latency would exceed this static evidence. No new border, rim, shape or resize-setting contract is present in these two bodies. Native system drag/gesture behavior could be affected, but this is an implementation adjustment, not a new callable capability for OmniWM.

## should_emit_tailspins

The third SkyLight code change is also genuine. In 26B5112a the branch where no force-enable override is set defaults to true; in 26B118 it instead consults cached **`SLSSystemIsInternalBuild.internal`**. Explicit override selection and the earlier dyld-shared-cache-override randomized suppression remain. Current branch islands resolve the latter calls as `_dyld_shared_cache_some_image_overridden` and `arc4random_uniform(100)`; the comparison against 85 is unchanged. [Old/new code](SkyLight-old-new.txt), lines 1685–1771; [resolved calls](stub-identities.txt), lines 7–8.

This changes diagnostic collection policy. It does not add a window-manager API or establish a border/resize rendering change.

## QuartzCore: ContextRecorder audit check

The changed `__XContextRecorderAddContext` and `__XContextRecorderRemoveContext` are MIG handlers for Core Animation's context recorder. The new handlers copy an audit token from the validated request trailer, call **`CA::Render::Server::audit_token_cache_lookup`**, and require **bit 8**. Failure writes **`0xfb294001`** through the usual reply error path before accessing the recorder. AddContext begins `0x18e0f022c`; its new check is at `0x18e0f02fc` onward. RemoveContext begins `0x18e0f0dd4`; its check is `0x18e0f0e8c`–`0x18e0f0e9c`. RemoveContext additionally gains a stack-canary check as it now stores a local audit-token copy. The older excerpt bodies lack this entitlement check.

Bit 8 is not an inference from a string search: `audit_token_cache_lookup` loops over 17 entitlement CFStrings and sets result bits with `lsl w8, w0, w24`. Table base is `0x1e0805f38`; index8 at **`0x1e0805f78`** points to CFString **`0x1e2d08050`**, bytes **`0x18e12b940`**, length26: **`com.apple.QuartzCore.debug`**. [Code and both new handler entry paths](QuartzCore-live-selected.txt), lines 1–282; [all 17 decoded entries](recorder-entitlement.txt), line 9 for the required entitlement; replay [recorder_entitlements.py](recorder_entitlements.py).

This is a confirmed restriction on recorder admission/removal, not new layer geometry or native-rim functionality. A bounded current source search `rg -n 'ContextRecorder|com.apple.QuartzCore.debug' Sources` found no OmniWM reference. It establishes no breakage of OmniWM's existing CA rendering calls.

## Commands, writes and limitations

Read task/shared READMEs, archive instructions, memory index/snapshot/private-API notes, the three SkyLight excerpts and the two QuartzCore recorder excerpts. Ran `rg`, `sed`, `head`, `ls`, `wc`, `du`, static `dyld_info -lookup_va/-disassemble`, `llvm-objdump --help/--objc-meta-data/--disassemble`, and the saved Python readers. `capture_excerpts.py` records the full commands that regenerate the old/new function bodies. All saved Python invocations use `-B` when replayed; there are no imports of frozen local analysis modules.

Successful commands generated the evidence linked above. Exploratory limitations/failures: `dyld_info -help` is unsupported (bare invocation displayed usage); extracted-image `dyld_info -objc` reports an existing `__objc_stubs` alignment mismatch and provides no usable method names even with `-no_validate`; llvm-objdump's ObjC dump shows encoded classlist pointers without usable method expansion. These prompted direct static cache parsing. A first ad-hoc entitlement output command failed because its output-path variable was shadowed by an exec'd reader; the saved dedicated `recorder_entitlements.py` corrected that output command. Early raw relative-selector interpretation was explicitly superseded by the verified optimized selector-base decoding; do not use `objc-ingest-reference.txt` or `metadata-raw.txt` as decoded selector evidence.

Only this lane's `evidence/sol/round2/anonymous/` and `/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/anonymous/` were written. Large current image disassemblies and exploratory ObjC dumps are in scratch (~115 MiB). Evidence contains the report, six replay readers plus the excerpt driver, and selected text outputs (~200 KiB). No source/snapshot/changes/lead evidence was changed. The current-cache metadata and branch-island decoder is intentionally limited to the examined pointer shapes; this lane does not independently prove coverage of all functions or absence of all other semantic changes. No further experiment is needed to establish these bounded static findings.
