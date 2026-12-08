# SIP-enabled resizing alternatives for OmniWM on 26B123

**Keep the current public AX size setter. No equivalent private foreign-window resize replacement was demonstrated in these tests.** The direct private shape call reported success, and the transaction/list calls could be submitted, while the target applications' native sizes remained unchanged. The recent touch APIs inspected here configure input regions or an owning window's interaction; they do not expose a batch setter for arbitrary foreign content rectangles.

Tested 2026-10-28: macOS **27.2 build 26B123**, **SIP enabled**, ordinary AX-trusted arm64 controller and separate arm64 target, arm64e system-cache evidence. Two genuine regular AppKit NSWindows in one target PID were requested to resize; a third was an unaffected sentinel. Only newly created disposable apps/windows were targeted; no protection/settings changes, injection or OmniWM product edits were involved. [Exact runtime context](evidence/sol/probe-04/context.json), [binary build identities](evidence/sol/runtime-build/binaries.json), [code-signing output](evidence/sol/runtime-build/code-signing.json), [task record](../../../../../SharedMemory/tasks/20261028-macos-26b123-api-scan/README.md).

## What current OmniWM uses

The current source at `ea87db9d32e4ed64ba3b4cb2fca1d2055c44fc6c` calls **`AXUIElementSetAttributeValue(window.element, kAXSizeAttribute, sizeValue)`** to resize. Position is a separate `kAXPositionAttribute` write. [Retained exact source](evidence/sol/current-source/AXWindowService+FrameWrites.swift), lines 143–169. Apple documents the [public attribute setter](https://developer.apple.com/documentation/applicationservices/1460434-axuielementsetattributevalue).

The path is `LayoutDiffExecutor` → `AXManager.applyFramesParallel` → PID-grouped `AppAXContext` workers → `AppAXFrameBatchWriter` → individual `AXWindowService.setFrame` calls. Different apps have separate workers; windows in one app's batch still receive individual setters. Pending writes are coalesced and the frame ledger avoids redundant work. This is local scheduling, not a macOS batch-size setter. Current ordinary animation also reaches AX writes. [Source trace and review](evidence/sol/current-path.md), [source identities](evidence/sol/current-source/identity.json).

`AXUIElementCopyMultipleAttributeValues` is a batch reader. `SLSTransactionMoveWindowWithGroup` takes a `CGPoint`, with no size argument. It is a position operation, not a batch resize. [Geometry reads](evidence/sol/current-source/AXWindowService+Geometry.swift), lines 14–47; [transaction contract](evidence/sol/current-source/SkyLightTransactionFunctions.swift), lines 8–13.

The setter's transport is synchronous and can wait on the target app. That does not establish a fixed per-call delay or uniformly slow resizing. The older responsive NSWindow fixture measured median 0.285 ms for accepted AX size setters on **26B5112a**, excluding readback and screen presentation. Those historical samples are not new-build timings or browser results. [Historical controlled results](../../26B5112a/live-investigation/resize/README.md), lines 29–35. No new latency benchmark was run here.

## Current-build live results

The successful capability run is [probe 04](evidence/sol/probe-04/results.json), `completed: true`, with no failure. Target PID 29102 and controller PID 29103 had different nonzero SkyLight connections; target windows were 179/180 and sentinel 181. Both processes exited 0 through their quit protocol. Each negative observation ended after a two-second deadline, with fresh native and independent server readback. A deadline never counted as success.

| Operation | Tested form | Actual native resize |
|---|---|---|
| Public `AXUIElementSetAttributeValue(AXSize)` | Two foreign windows, growth to 713×527 / 829×613 and shrinkage to 503×337 / 547×379 | **Applied**, with matching AppKit frame, content, draw and independent CGWindowList dimensions. |
| Own AppKit `setFrame:display:` | Owning target changes two windows | **Applied**, same geometry/draw checks. |
| `SLSSetWindowShape` | Two individual foreign calls; repeated from the owning process | **Not observed**. Both foreign and own calls reported `[0, 0]`; the own control briefly changed reported server bounds without native content resize. This is not a demonstrated OS denial. |
| `SLSTransactionSetWindowShape` | Two foreign windows in one transaction; own-window control | **Not observed**. Submission has no acceptance result. |
| `SLSTransactionSetWindowLockedBounds` | Two foreign windows in one transaction | **Not observed**. No native content reflow demonstrated. |
| `SLSWindowListSetLockedBounds` | One list call containing two foreign window IDs and distinct rectangles | **Not observed**. No purported CGError was consumed. |
| `WMClientWindowManager.performWindowTransaction:` with native Left request | Actual published target identifier; checked runtime encodings; request objects and client retained; caller main loop running | **Not observed** within the deadline, despite successful construction/submission. |
| Own `_zoomFill:` control | Independent observation in probe 03, before any foreign native request; ancillary observation last in probe 04 | Native size change **observed**. This is not a claim of final animation completion. |

The sentinel's primary native/server geometry stayed unchanged in every accepted control and private observation. All four foreign private cases and both own-shape controls retained baseline native frame/content/draw sizes. The own direct-shape control initially changed the primary CGWindowList rectangles to 713×527 and 829×613 at (0,0), while AppKit/content/draw dimensions stayed baseline; later server readback was baseline again. After foreign transaction shape, the controller's `SLSGetWindowBounds` also reported the requested 713×527 / 829×613 sizes while the target's native dimensions and CGWindowList stayed baseline. These private query values did not establish native resize. Some auxiliary onscreen-query values also changed or had unvalidated return values; they were excluded from the resize criterion. Do not summarize this as “the private APIs had no effect whatsoever.” The supported negative is **no equivalent native resize observed in this fixture**. [Independent outcome check](evidence/sol/touch/PROBE-04-OUTCOME-REVIEW.md), [recomputed fields and hashes](evidence/sol/touch/probe-04-outcome-check.json).

This covers two foreign windows in one application, not all toolkits, mixed-PID batches or every macOS application. General-purpose layout resizing needs arbitrary native sizes in both directions. Since these private growth requests failed that prerequisite, no speed comparison against AX was justified.

## What the private contracts and gates show

The current machine-call contracts were inspected before invocation. Transaction shape uses **three arguments** `(transaction, windowID, region)`. Transaction locked bounds passes a `CGRect` by value. The bounds-list wrapper accepts `(connection, windowIDs, rectangles, count)` but does not preserve the internal Mach error result before its cleanup tail call. Reading its result as the old catalog's `CGError` would therefore be unreliable on this build. The current probe deliberately treats its result as unused; historical `−1342177280` is not current-build rejection evidence. [Original assembly](evidence/sol/static/SLSWindowListSetLockedBounds.asm), [probe call contracts](evidence/sol/frozen-capability-v4/ResizeSPI.m).

The direct shape path looks up a mapped window through the calling connection; server shape/transaction handlers also use explicit window-access checks. The locked-bounds list handler has a privileged-connection check before applying its operation. These are ownership/connection-authority boundaries. Static access checks do not prove that disabling SIP is necessary or sufficient. Privileged Apple components can hold rights that an ordinary third-party process lacks while SIP remains enabled.

Ghidra 12.2 with Java 25 extracted nine selected functions. One missing entry was created from matching `nm` and `LC_FUNCTION_STARTS` metadata in an owned read-only analysis session. External shared-cache stubs remain unresolved, and some decompiled C has control-flow warnings or misses floating-point ABI details. Use the original assembly for call contracts; the recovered C is supporting analysis. [Selected index](evidence/sol/ghidra/out/index.tsv), [extraction log](evidence/sol/ghidra/logs/finish.stdout.log), [input identity](evidence/sol/analysis-input-identity.json).

The historical catalogs' “WORKING” transaction tokens and return values do not establish native content resizing, 120 Hz behavior or a measured speedup. They remain preserved as historical source claims; these controlled results qualify their use for OmniWM.

## Recent touch and finger-interaction APIs

The selected current functions have concrete server consumers, not just suggestive names:

| API | Inspected operation |
|---|---|
| `SLSTransactionSetWindowDirectTouchResizeEventShape` | Serializes opcode 0x65; server checks window access and attaches a `gesture_resize_region`, updating event-mask/region state. |
| `SLSTransactionSetWindowResizeEventShape` | Opcode 0x64; checked window access and structural `resize_region` attachment. |
| `SLSTransactionSetWindowTouchCornerResizeRegion` | Opcode 0x8e; checked property/region publication. Its local commit action looks up a mapped client-side window. |
| `SLSTransactionSetWindowBoundsPath` | Opcode 0x7b; checked path-field replacement and shadow/frame invalidation. This inspected body does not send an arbitrary app content rectangle. |

AppKit's touch tile-drag handler obtains `self.window` and sends `_attemptTouchWindowDragFromLocation:modifierFlags:` to that local receiver. It does not take a foreign window ID plus size array. These APIs concern admitting/interpreting input and updating associated regions, rather than replacing the foreign app's resize transport.

All **14 selected** SkyLight/AppKit function token sequences match between **26B118 and 26B123** under the retained method. Three AppKit leaves and the BoundsPath client wrapper are raw instruction-byte identical. Unresolved external identities remain a limit. [Static report with exact addresses](evidence/sol/touch/REPORT.md), [comparison](evidence/sol/touch/results-complete/comparison.json), [retained bodies](evidence/sol/touch/SHA256SUMS). No synthetic touch events, physical-finger test or touch performance measurement was performed.

## Controls, failed attempts and interpretation limits

Probe 01 stopped before any AX/private case because native and reported screen bounds did not match during setup. With public opening animations disabled, calibration 02 established matching baseline channels, then showed that AppKit geometry/drawing can update before WindowServer publishes the new bounds. The final harness waits for observed full native/server baseline convergence, with a three-second failure deadline and unchanged strict tolerances. It does not use a sleep as readiness proof.

Probe 03 passed AX growth/shrinkage and own native controls, then stopped before private cases: its Fill animation was still active and overwrote the restored frame. The final driver orders all six shape/bounds observations before broker actions and puts Fill last, with no subsequent restoration. Probe 03's independently observed own Fill supplies the separate positive control; probe 04's final Fill is ancillary and follows a potentially pending foreign request. Neither establishes final animation completion. [Calibration](evidence/sol/probe-02-calibration/results.json), [ordering failure and controls](evidence/sol/probe-03/results.json), [frozen successful driver](evidence/sol/frozen-capability-v4/run-probe.py).

The capability probe uses genuine NSWindows, two-window requests and an untouched sentinel. It checks native frame, content, forced draw bounds and independent server dimensions. A forced draw proves app-side drawing, not display presentation. Observation duration is not setter latency. No browser performance, input-to-pixel latency, animation smoothness or cross-API speedup was measured.

## Recommendation and retained knowledge

**Retain AXSize for real foreign content resizing.** Keep the existing per-app workers, coalescing and verification. No product change is justified by these alternatives. Private status itself is not a disadvantage; the missing evidence is a successful equivalent native operation by an ordinary SIP-enabled caller.

These findings and exact tested/analyzed contexts are registered in the same current database. Original research, rejected signatures and older tested contexts remain intact. No API is classified “restricted” merely because an entitlement/ownership check exists or a submitted request has no visible native result.

Two independent Codex reviewers checked the current source, probe driver, raw outcomes and identities. They caught a move-only false positive, incomplete native-position restoration, nil private-object construction, geometry-publication lag and Fill ordering contamination before the final interpretation. Claude's provider stopped its resumed session with a policy error during permission-check inspection; no Claude approval of this resize extension is claimed. [Source/driver/outcome review](evidence/sol/current-path.md), [independent outcome review](evidence/sol/touch/PROBE-04-OUTCOME-REVIEW.md).

Selected scripts, raw attempts, the final frozen sources and compiled executable inputs are retained here. Rebuildable Ghidra project data stays in task scratch. Earlier failed attempts retain diagnostics and source hashes; the final frozen driver is the reproducible capability recipe. Rerun live probes only when explicitly requested and after checking the then-current ABI and host context.
