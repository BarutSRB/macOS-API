# Resize candidates: retained evidence and current touch-operation ownership

Question: do the selected touch/resize-region APIs expose arbitrary foreign native window resizing or batching with SIP enabled? This report covers static operation kind and prior actual resize controls. It establishes no new SIP-enabled runtime result or performance result.

Current static inputs are captured macOS 27.2 build **26B123**, arm64e SkyLight and AppKit, compared with captured **26B118**. The current capture recorded SIP enabled, but static analysis does not execute a resizing operation under that state. [Input identities](results-complete/input-identities.json) retain source paths and SHA-256. [Reproduction script](inspect-static.py) reads snapshots without modifying them; [comparison](results-complete/comparison.json) retains function bounds, tokens, unresolved-reference counts and producer commands.

## Current selected transaction operations

The client wrappers serialize transaction operations and return without performing the server-side window action themselves. `__SLSTransactionEncode_resize` grows the transaction byte buffer; its name does not mean it resizes an application window.

| Wrapper | 26B123 address / size | Serialized operation |
|---|---|---|
| `SLSTransactionSetWindowResizeEventShape` | `0x182747f64`, 340 bytes | Opcode `0x64`, packed window ID, serialized region length and bytes. |
| `SLSTransactionSetWindowDirectTouchResizeEventShape` | `0x1827480b8`, 340 bytes | Same form, opcode `0x65`. |
| `SLSTransactionSetWindowTouchCornerResizeRegion` | `0x1827443f4`, 472 bytes | Opcode `0x8e`, packed window ID and serialized region, plus a local commit action. |
| `SLSTransactionSetWindowBoundsPath` | `0x182742560`, 348 bytes | Opcode `0x7b`, packed window ID and object byte payload. External object-conversion helper identities remain unresolved here. |

These are per-window records inside a transaction. Grouping their serialization into one commit is not proof of a batch native content-size write.

## Named server consumers

The corresponding named server consumers make the operation kind more specific than the export names alone:

- `PKGTransactionSetWindowResizeEventShape`, `0x182a6133c`, 876 bytes, decodes the window ID and region. At `0x182a61444` it calls `_PKGTransactionCheckWindowAccess` with access mode **2**. It calls `window_create_masked_resize_event_shape(window, region, false)` at `0x182a61468`, updates structural region state at the window's auxiliary object, and calls `resize_region::attach()` at `0x182a615f8`. Its event-mask component is **2**. The region container's `geometry_changed_if_visible` is event-region geometry, not evidence that app content was resized.
- `PKGTransactionSetWindowDirectTouchResizeEventShape`, `0x182a616a8`, 884 bytes, checks access mode **2** at `0x182a617b0`, calls the same masked-region builder with **true** at `0x182a617d4`, attaches `gesture_resize_region` at `0x182a61964`, writes event-mask component **0x20040000**, and calls `_PKGEventsWindowRegionsDidChange` at `0x182a6199c`.
- `PKGTransactionSetWindowBoundsPath`, `0x182a6382c`, 384 bytes, checks access mode **1** at `0x182a6393c`, compares/replaces the decoded path-like object at window field **+0x8a0**, calls `CGXWindow::invalidate_shadow_frame(CGXConnection*)` at `0x182a63978`, and sets associated dirty flags. The inspected body does not submit native app content dimensions. Several external path/object helpers are unresolved, so the entire path's rendering semantics are not claimed.
- `PKGTransactionSetWindowTouchCornerResizeRegion`, `0x182a64f1c`, 292 bytes, checks access mode **1** at `0x182a65020`, then calls `CGXWindow::set_property(CFString const*, void const*)` at `0x182a65034` with the decoded region and constant key. The exact current key string and downstream property consumers were not traced in this slice.

The touch-corner local commit block is `0x1827445cc`, 168 bytes. It gets `_SLSMainConnection()`, calls `_CGSWindowGetMappedImpl(connection, wid, 1)` at `0x1827445f4`, and skips its local property update if no mapped client-side window exists. This does not establish a proxy to a foreign process's NSWindow.

Raw assembly is under [old SkyLight](results-complete/26B118/SkyLight/) and [new SkyLight](results-complete/26B123/SkyLight/), with filenames matching the tags in comparison.json. The region-builder helper was retained as context, not exhaustively interpreted.

## Access gate

`_PKGTransactionCheckWindowAccess`, `0x182a57c68`, resolves the window with `window_by_id`, then calls `_connection_holds_rights_on_window` at `0x182a57cc8` using the supplied mode. It returns null when the rights check fails unless an additional optional flag permits a distinct screen-capture audit-token fallback. All four inspected consumers pass that additional flag as **zero**.

This proves a current explicit rights gate exists. It does not identify all rights providers, assign a universal meaning to numeric modes 1 and 2, establish that SIP disablement is required or sufficient, or show an ordinary caller passed the gate. The underlying rights routine and universal-owner mechanisms were not audited here.

## AppKit touch-drag ownership

Three current AppKit leaves are retained under [old AppKit](results-complete/26B118/AppKit/) and [new AppKit](results-complete/26B123/AppKit/):

- `-[NSToolbarFullScreenContentView _handleTileDragGestureRecognizer:]`, `0x18ae98dfc`, 176 bytes. It requires recognizer state **1**, performs the modal-state guard chain, then uses its own view's window and the recognizer's point/modifiers to send `_attemptTouchWindowDragFromLocation:modifierFlags:` to that window.
- `-[NSWindow(NSEventRouting) _attemptTouchWindowDragFromLocation:modifierFlags:]`, `0x18adf4e24`, 152 bytes. It checks predicates on its own NSWindow receiver and modifier bits, then forwards the point and two zero arguments through an external dispatch stub. It takes no foreign window ID, rectangle array or batch-size argument.
- `-[NSToolbarFullScreenWindow _attemptTouchWindowDragFromLocation:modifierFlags:]`, `0x18aece724`, 8 bytes.

The prior 26B118 selector annotations are at archive path `research/updates/26B118/evidence/sol/appkit/appkit-26B118-disassembly.txt`, lines **621–665**. They name the own `window`, `locationInView:`, `modifierFlags` and final touch-drag selector. Those annotations are retained prior-build evidence; current shared-stub selector contents were not independently decoded in this slice. The leaves' current receiver ownership and argument shapes do not expose an arbitrary external frame-write contract.

## Comparison with 26B118

All **14** selected functions have equal retained fndiff-v2 token sequences, equal addresses and equal sizes across the two captures. All three selected AppKit leaves are **raw instruction-byte identical**. `SLSTransactionSetWindowBoundsPath` is also raw instruction-byte identical. Other selected SkyLight bodies contain relocated address operands; exact differing-word counts are in comparison.json.

Unresolved reference counts remain nonzero. fndiff's external identities and some data identities are coarse; equality does not establish equal external callees, selector contents or data-slot contents. This targeted check reuses the previously retained tool and does not upgrade the wider update scan into semantic-equivalence proof.

## Prior actual resize evidence and limits

The following archive-relative paths are the decisive earlier records. They are historical results, not new 26B123 tests:

- `research/updates/26B5112a/live-investigation/resize/README.md`, lines **3–33**: macOS 27.2 **26B5112a, SIP enabled**, separate arm64 controller/target, AX trust true. Foreign AX size writes really changed target native geometry while obeying its minimum/maximum. Genuine NSWindow setter timings were median **0.285 ms**, p95 **1.356 ms**, max **3.484 ms** for 80 accepted writes; fresh replay median **0.282 ms**, p95 **2.314 ms**, max **4.362 ms**. These responsive-fixture setter timings exclude readback and do not represent browser, complete-frame or presentation latency.
- `research/updates/26B5112a/window-tiling/foreign-probes/README.md`, lines **3–22, 24–50**: on the same SIP-enabled build, ordinary external `WindowManager.synchronouslyTileWindow` and Objective-C tiling transactions produced no observed foreign geometry change despite held callers. The owning fixture's native Fill resized with zero AX setter calls; foreign AX successfully resized both fixture and TextEdit. Submission or normal exit was not treated as completed geometry.
- The latter report, lines **34–50**, traces `_WMClientResizeWindowRequest` as an incoming owner callback through `NSApp._windowWithWindowIdentifier:` to its own NSWindow native setter. Constructing a local `_WMWindow` with a foreign identifier does not demonstrate remote geometry authority.
- `research/updates/26B5112a/live-investigation/ghidra/FINDINGS.md`, lines **17–36**, and the controlled resize report lines **17–25**: publishing `_WMWindowConstraints` changed model metadata independently of native minimum enforcement. `performUpdatesUsingBlock:` is model publication batching, not established batch foreign resizing.
- `research/private-apis/workingapi.md`, lines **3–9, 164–166, 201–221**: older **26A428** claims include transaction tokens, group movement, shape operations and a multi-PID `SLSWindowListSetLockedBounds` denial **−1342177280**. SIP state is not recorded, and the native content/draw evidence is much weaker. They must not be promoted to proof of either current native resize success or a SIP-disable requirement. The old locked-bounds prototype remains a source claim requiring current ABI inspection before invocation.
- `research/private-apis/workingapi.md`, lines **30–42**, corrects `SLSTransactionSetWindowTransform3D` to three arguments `(tx, wid, &transform)`, unlike the five-argument 2D form. A transform/locked presentation bound is not sufficient proof of native app content reflow.

Related relocated transport evidence is at `/Users/barut/OmniWM/Research/Analysis/ax-api-re-2026-09-27/findings.md`, lines **5–11, 15–43, 47–60, 76–85**. On **26B5091g** it traces public AX to a synchronous Mach send/reply and target callback, with no async/batch setter found. That boot had SIP **disabled**, and no target mutation was attempted. Its static transport result is useful, but not SIP-enabled execution proof; its old animation-position source map is superseded by later/current source.

Historical native tiling runners use a prebuilt Swift 6.4 helper. New Swift builds must use the user's pinned Swift 6.5-dev; old compiler commands/binaries are not a permitted new verification toolchain. The controlled resize replay compiles Objective-C only. A new benchmark would first require a successful equivalent native resize, correct ownership and current trust/SIP context.

## Reproduction and stop boundary

Run the script with Python 3 and a new output directory, for example `python3 -B inspect-static.py --archive /Users/barut/macOS-API-Research --output /absolute/new/output`. It uses only static `nm`/`otool` reads and the retained Python decoder. Every selected body requires a normal otool exit, no stderr, and one four-byte instruction line per word in the selected interval. No compiler, Ghidra import, live API call, benchmark or helper app is run.

[The first driver diagnostic](driver-attempt-1.json) preserves the initial consumer-pipe issue. The final driver drains remaining otool output to obtain the producer's real exit status and validates complete selected instruction coverage. Failed partial output was not treated as success.

Stop boundary reached: selected serializers, named server consumers, explicit rights gate and own-window touch leaves are identified with current assembly and bounded old/new comparisons. The inspected touch operations configure event regions/properties; they do not demonstrate arbitrary foreign native content resizing or a faster batch geometry path. Broader property behavior, external shared targets, exact admission rights and runtime performance remain untested.
