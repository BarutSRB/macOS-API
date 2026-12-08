# Hiding one window without hiding its application

Tested 2026-10-14 on **macOS 27.2 build 26B5112a, SIP enabled**. A newly compiled arm64 AppKit fixture created two independent windows in one process. Ordinary external controllers had AX trust. No user windows, OmniWM source, running WM, protections, or settings were changed.

**Answer:** macOS provides genuine per-window hiding for the owning app, and external AX minimization works per window. The tested ordinary external SkyLight order-out calls did not hide the foreign window. This is a bounded result about those calls, not proof that every possible external mechanism is unavailable.

| Mechanism | Current result | Distinction |
| --- | --- | --- |
| `NSWindow.orderOut(nil)` inside owning app | Window A became invisible and, after its order operation reached WindowServer, ordered-out/offscreen. B stayed visible and ordered-in. Neither minimized; application remained unhidden. | Genuine own-window hiding. Restore using the owning app's order-front operation. |
| `SLSOrderWindow(connection, windowID, 0, 0)` inside owner | Returned 0. One control recorded A ordered-out/offscreen with B still ordered-in; AppKit's visibility flag remained true. A subsequent control had a pending AppKit restore overwrite the direct order-out. | Per-window server operation exists, but server state and app-owned visibility bookkeeping differ; pending owner operations can override it. |
| Same direct `SLSOrderWindow` from ordinary external controller | Returned **1000, `kCGErrorFailure`**. A and B remained ordered-in/on-screen. AX trust was true. | Export presence and Accessibility trust do not establish successful foreign order-out. Error 1000 is generic; this test alone does not identify the exact server restriction. |
| `SLSTransactionOrderWindow(transaction, windowID, 0, 0)` from ordinary external controller | Commit API returns no status. Follow-up server/target reads kept A and B ordered-in/on-screen. | Submission/normal helper exit are not hide success. Foreign transaction hide was not demonstrated. |
| `AXUIElementSetAttributeValue(window, kAXMinimizedAttribute, true)` externally | Attribute was settable; setter returned 0. A became miniaturized and offscreen, B stayed visible/unminimized, application remained unhidden. Restoration succeeded. | Supported single-window minimization, rather than non-minimized hiding. |

AppKit's documented [orderOut](https://developer.apple.com/documentation/appkit/nswindow/orderout(_:)) removes that window from the screen list while retaining the window object. Apple documents [AXMinimized](https://developer.apple.com/documentation/applicationservices/kaxminimizedattribute) as the window's Dock minimization state. Cmd+H/application hide is a different operation that affects the app's windows.

## OmniWM's existing practical solution

Focus the desired managed window and assign it to an unused hidden scratchpad slot:

```sh
omniwmctl scratchpad assign 1
omniwmctl scratchpad toggle 1
```

Assignment to a hidden slot parks that window; toggle reveals/hides the slot. Keep only that window in the slot if the goal is independent control. The implementation moves it offscreen; it does not minimize or use native order-out. Sources: [scratchpad command contract](../../../../../OmniWM/OmniWM/Sources/OmniWMIPC/IPCAutomationManifest+Commands.swift), line 408; [assignment](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/WMController+ScratchpadCommands.swift), line 9; [hiding owner](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutRefreshController+WindowHiding.swift), line 144.

OmniWM already has a `transactionHide` wrapper but no current callers. Its ABI uses the same transaction ordering tested here. [Wrapper](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/SkyLight/SkyLight+Transactions.swift), line 66; [function bindings](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightTransactionFunctions.swift), lines 8–12. No implementation change is recommended from an export name alone.

## Reproducibility and limits

[VisibilityProbe.m](VisibilityProbe.m) is both the target and separate controller. [run.py](run.py) builds it, launches only its own two-window target, verifies target PID/window ownership before controller writes, restores A after each attempt, and closes its target in cleanup. [results.json](results.json), [build.json](build.json), [provenance.json](provenance.json), and [target stderr](target.stderr.txt) retain current results and identities. The target exited 0.

Initial and animated variants are preserved as `initial-*` and `animated-*`. The later fixture disables its own default AppKit ordering animation to simplify state observations; no product or system animation setting changed. Creation and immediate AppKit visibility flags are not server-completion proof: initial windows were still awaiting publication, and order-out/restore can be deferred. Server readback and subsequent target states establish the observations above; no readiness sleep was added. The owner direct-order control demonstrates why return status must be separated from lasting visibility.

The transaction event's `direct_order_error: 1006` is a **not-attempted sentinel** for the direct path, not a returned transaction error. Interpret the actual direct-controller event for error 1000. No privileged connection, universal-owner claim, restricted entitlement, process injection, or protection change was attempted. Alpha/transparency was not tested and would not establish the same visibility semantics.

Current snapshot [SkyLight exports](../../../../snapshots/27.2-26B5112a-arm64e/Symbols/SkyLight_exports.txt) include `SLSOrderWindow` at line 1731 and the per-window ordered-in getter at line 2462. These are existing APIs on the current build, not claimed new additions in this update.
