# Native tiling tests on foreign windows

**The tested native calls are not a demonstrated replacement for OmniWM's AX geometry writes.** On macOS 27.2 build 26B5112a, ordinary external native tiling requests returned without error but did not change the tested windows. The owning application's native Fill action worked without invoking its AX setters. External AX controls moved and resized both test applications successfully.

Tested on 2026-10-16, arm64 host and arm64e system frameworks, with SIP enabled. The targets were a disposable AppKit fixture in a separate process and a new TextEdit instance containing only a disposable text document. Both were closed after testing; TextEdit's original geometry was restored first. OmniWM was not launched, replaced, or modified.

## Live results

| Mechanism | Target | Observed result |
| --- | --- | --- |
| `WindowManager.synchronouslyTileWindow`, explicit `.window(CGWindowID)` | AppKit fixture | Left returned without throwing. No native resize callback and no geometry change. The caller stayed alive with its shared object retained and its main runloop running. |
| Same API, guarded `.frontmostWindow` | AppKit fixture | Left, Top Left, Center, Fill, and Untile returned without throwing. No new native callback and no geometry change. Target foreground PID was checked before selecting this target form. |
| Same API, explicit window and frontmost forms | TextEdit | Explicit Left, frontmost Left, and frontmost Fill returned without throwing. Repeated independent WindowServer queries observed no geometry change during each bounded observation. |
| External `_WMRequestTilingPositionActionInfo` in `WMWindowTransaction` | AppKit fixture | An ordinary `WMClientWindowManager` submitted Right using the target's actual `_wmWindow.windowIdentifier`. The client remained alive. No new target native callback and no geometry change. Submission has no acceptance return value. |
| Owning fixture's `-[NSWindow _zoomFill:]` | AppKit fixture | Native callback ran and the frame changed from `[140, 180, 820, 560]` to `[0, 0, 2560, 1440]` in AppKit coordinates. AX position and size setter counters stayed zero. |
| External AX position and size setters | AppKit fixture | Applied a `901 × 613` frame at WindowServer origin `(303, 211)`. The fixture recorded exactly one AX position setter and one AX size setter. |
| External AX position and size setters | TextEdit | Applied exactly `{X:303, Y:211, Width:901, Height:613}`. Both setters returned 0. Original `{X:309, Y:75, Width:656, Height:422}` was restored and independently verified. |
| `SLSTransactionMoveWindowWithGroup` and commit | TextEdit | The ordinary controller reported AX trust, submitted a 6-point offset, and exited normally. Independent geometry queries still observed the original frame; the movement was not demonstrated. |

Primary observations are [fixture results](results.json), [fixture event stream](target-events.json), [fixture stdout summary](run.stdout.jsonl), [TextEdit results](textedit-results.json), and [TextEdit stdout summary](textedit-run.stdout.jsonl). AppKit frames use a bottom-left origin; WindowServer and AX coordinates here use a top-left origin. The fixture's `[303, 616, 901, 613]` AppKit frame is therefore consistent with the server/AX rectangle at `(303, 211)` on the 1440-point display.

Each native request was judged by target callbacks and actual geometry, not by successful submission or return. The fixture observation deadline was three seconds waiting for a real native-completion event. TextEdit was sampled through independent `CGWindowListCopyWindowInfo` queries for at most three seconds per request. A deadline expiry was recorded as no observed application, never as success. These bounded negative observations do not establish a universal prohibition or identify the daemon's precise filtering rule.

## Binding and lifecycle checks

The native Swift caller uses the current framework's real request initializer. Disassembly of the initializer, synchronous method, and XPC wrapper agrees on window ID at byte 0, target tag at byte 4, and position tag at byte 5. Runtime exported enum constants establish the case tags. Clang's `swiftcall`, `swift_context`, `swift_indirect_result`, and `swift_error_result` contracts supply the required ABI registers. A synthetic Swift NSError propagated through the same bridge, and the following success call cleared the error channel.

The held caller keeps `WindowManager.shared` retained and services stdin on its main runloop until explicit quit. Both short-lived and held callers were tested, so an immediate caller exit does not explain all the negative results. The Objective-C client was also explicitly retained until its controller stop command. No privileged entitlement, universal-owner claim, injection, or protection change was used.

The sources are [Swift caller](swift-abi-hold/main.swift), [C Swift ABI bridge](swift-abi-hold/NativeABI.c), [generated bridge assembly](swift-abi-hold/NativeABI.s), [native XPC body](swift-abi-hold/WindowManager-tile-xpc-body.asm.txt), [XPC request initializer](swift-abi-hold/WindowManager-xpc-request-init.asm.txt), [Objective-C transaction caller](NativeTransaction.m), [target instrumentation](NativeTarget.m), and [independent geometry controller](WindowState.m). The [original ABI analysis](swift-abi/README.md) explains the register mapping and build commands. The fixture's own native completion wrapper has signature `void (^)(BOOL)`; the BOOL is a completion/finished result, and actual geometry remains the acceptance evidence.

The [fixture runner](run.py), [TextEdit runner](textedit_test.py), [build record](target-build.json), and [run provenance](run-provenance.json) retain commands, PIDs, binary identities, OS build, and cleanup status. The TextEdit runner records the exact PID and window ID used in this run; rerunning requires a newly identified disposable instance. Earlier attempts remain under [initial one-shot results](initial-one-shot/) and [initial publication attempt](initial-publication-attempt/). The latter stopped before issuing a native request because the first state query preceded WindowServer publication; the final runner waits for actual publication without a readiness sleep.

## What the native geometry objects actually do

The current AppKit callback path is:

```text
WMClientWindowManager.performResizeWindowRequest:
 → NSWMWindowCoordinator.clientWindowManager:performResizeWindowRequest:
 → NSApp._windowWithWindowIdentifier:
 → NSWindow._resizeFromWindowManagerWithTargetGeometry:springSettings:completion:
 → NSWindow._setFrameCommon:display:fromServer:
```

The native setter uses the owning application's actual `NSWindow`, validates size, applies screen constraints unless disabled, and has immediate and animated application paths. This is a real app-side geometry route that can avoid AX setters, as the fixture's own Fill control demonstrates. It does not make an external process's locally constructed `_WMWindow` into a proxy for a foreign `NSWindow`.

`_WMResizeTargetGeometry` can carry an arbitrary frame or size, and `_WMClientResizeWindowRequest` carries that geometry. The inspected resize request is an **incoming callback to the owning application**, whose coordinator looks up its own app's window. It is not an established outbound arbitrary-frame setter available to OmniWM for other apps.

Evidence: [AppKit callback and setter assembly](resize-appkit-callpath.asm.txt), [resolved callback selectors](resize-selector-resolve.stdout.txt), and [resolved internal selectors](resize-internal-selector-resolve.stdout.txt). Captured declarations: [WindowManagement](../../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), lines 610–627 and 737–762; [AppKit](../../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), lines 4179, 78000, and 79077. This identifies the inspected client-side path; it does not prove that every macOS window-management backend avoids AX.

## Fit for OmniWM

Niri and Dwindle submit arbitrary rectangles, including viewport offsets, ratios, gaps, pixel rounding, and offscreen placement. Their common submission owner is [LayoutDiffExecutor.swift](../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutDiffExecutor.swift), line 109. The current write boundary is [AXWindowService+FrameWrites.swift](../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXWindowService+FrameWrites.swift), lines 46 and 143, with convergence and stale-result ownership in [AXFrameApplicationLedger.swift](../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXFrameApplicationLedger.swift), line 248.

Native half/quarter/Fill commands alone cannot express those layouts. The live external tests also did not demonstrate native snapping through the tested callers. There is no evidence-backed geometry replacement to integrate from these APIs. The existing native movement wrapper in [SkyLight.swift](../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/SkyLight/SkyLight.swift), line 193, is a separate position-only mechanism; its existence does not establish successful foreign movement, and the ordinary TextEdit probe did not apply it.

No product changes, allocation reductions, AX-call reductions, latency improvements, or responsiveness improvements are claimed. The tested native request route creates request/action objects and crosses IPC; performance would require a successful operation with equivalent geometry before comparison. No OmniWM build or test suite was needed for this standalone investigation. The fixture and bridge were compiled with Xcode's Apple clang/Swift 6.4; the current OmniWM checkout separately selects Swift 6.5-dev and language mode 6.

## REA evidence and cleanup

REA launched the ordinary movement helper under LLDB and observed calls to `SLSTransactionMoveWindowWithGroup` and `SLSTransactionCommit`: Evidence `ev_35ca477d8e9cd1466bd044a935f25df12fabb27b243c8e8714df44acd00df723` in [REA native movement evidence](rea-native-move-evidence.json). The helper exited 0 and all requested breakpoints resolved. The debugger run reported AX trust **false**, unlike the separate ordinary controller's **true**, so it is only corroborating call-entry evidence; the ordinary run is the relevant trusted-client behavior test. The observer does not record floating-point arguments or return values and does not measure normal execution latency. [Independent post-replay state](textedit-after-debug-replay.json) still showed the original TextEdit rectangle.

The fixture's recorded exit was 0. [TextEdit cleanup](textedit-cleanup.json) requested normal termination of only the newly created TextEdit process after verified restoration. The `open -W` lifecycle completed with exit 0. All REA native resources were closed. Original API snapshots and historical research remain intact.
