# Current resize path and independent pre-execution review

Reviewed 2026-10-28T23:24:25.964382+00:00. Source inspection at `main`, HEAD `ea87db9d32e4ed64ba3b4cb2fca1d2055c44fc6c`; the inspected AX/SkyLight/LayoutDiffExecutor paths were clean. This is static source and harness review, not a current-build behavior or latency result.

## Current production path

- Foreign native window size is written through public `AXUIElementSetAttributeValue(window.element, kAXSizeAttribute, AXValue(CGSize))`. Position is a separate public call with `kAXPositionAttribute`. The frame writer chooses position-then-size when growing, size-then-position otherwise, and optionally reads the result back.
- `LayoutDiffExecutor.applyFrameUpdates` routes ordinary animation and interactive resize to `applyFramesParallel`. Animation writes normally omit verification; interactive position-only targets omit it while size-bearing targets retain it. Current ordinary animation is AX, despite superseded historical descriptions of SkyLight position animation.
- Local batches group requests by PID and dispatch on per-app run-loop threads. Each app drain loops through individual window requests and public setters. Separate app workers can overlap; there is no production OS batch-resize setter in this inspected path.
- Pending requests are coalesced/replaced by window ID; the ledger suppresses matching pending and verified no-op writes. These optimizations already exist.
- Private `SLSTransactionMoveWindowWithGroup` accepts a `CGPoint`, not a size. `batchMoveWindows` loops position operations into a transaction. It is not a batch native content resize API. `SLSSetWindowShape` is resolved, but its found call is an owned-surface diagnostics test rather than the production foreign-window resize path.

Source references (line numbers identify inspected locations; source wins over old notes):

- [LayoutDiffExecutor.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/LayoutDiffExecutor.swift), line 107; SHA-256 `0840d307cda047175ec780d9089223a08472b68f12b28e5d3d05dce3423a3916`.
- [AXWindowService+FrameWrites.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXWindowService+FrameWrites.swift), line 155; SHA-256 `f1e526a85a3d076fa77596e98b12a1ba69ffbda3305d11c6a8ab3e0f6975cd45`.
- [AXManager+FrameBatching.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXManager+FrameBatching.swift), line 108; SHA-256 `4182dc8cae03c96ba931cd02e0ec73e20051d987aa8f72af831a9fce9dc8bd80`.
- [AppAXContext+FrameDispatch.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AppAXContext+FrameDispatch.swift), line 81; SHA-256 `2a598c01f1825af2578639bc03e71bc2b20dbf532b834c7bef59fe3d79ee7136`.
- [AppAXFrameBatchWriter.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AppAXFrameBatchWriter.swift), line 97; SHA-256 `87b582f90f269ac40e12cf49a886b5c610f58ac3f1bbf23aadb62280c11100a0`.
- [AppAXFrameMailbox.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AppAXFrameMailbox.swift), line 169; SHA-256 `ceecf1c515eb9faff72b2dd1e2900c1900b6e6460a6a614540b87e1f6c4450c6`.
- [SkyLightTransactionFunctions.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/SkyLight/SkyLightTransactionFunctions.swift), line 12; SHA-256 `6b2463df754a66695f9ad005d4492cba93794b547d2c1ff9adebcd8fe696a0e1`.
- [SkyLight.swift](../../../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/SkyLight/SkyLight.swift), line 212; SHA-256 `5dbe62f7a4ed44b5d5d5af042c4efc9423b2d206b88b215545ba46af8fcae69b`.

## Harness review and corrected findings

Outcome: no remaining blocking defect found in the reviewed finite harness after the corrections below. Proceeding to its first controlled run still requires its runtime identity, SIP, AX trust, positive-control and restoration gates. This review ran no builds or probes.

1. The earlier `observe(None)` predicate could classify an origin-only move as a resize. It now requires the native size itself to change, followed by content/draw/WindowServer agreement. The correction was re-read after the final ordering change; it still requires a size change rather than an origin-only move.
2. The final ordering runs all four foreign SPI cases and two own-shape controls before broker actions. Foreign tiling is observed next, and own Fill is last with no subsequent restore or mutation. An owning Fill result that fails to resize keeps the foreign comparison inconclusive; optional method/ABI absence is also inconclusive. A late foreign broker action could confound the final Fill observation on the same window, so the separate probe-03 owning Fill result is the independent positive control, and the final Fill observation is ancillary.
3. Earlier nil-client/transaction/action construction could be labelled submitted. The controller now checks the entire object graph, retains it through process lifetime and reports construction failure without claiming submission.
4. `SLSWindowListSetLockedBounds` uses a void function pointer and no return-based denial inference. Transaction shape uses three arguments, transaction locked bounds passes CGRect by value, and direct shape uses float offsets. These casts were checked against the lead-provided assembly-validated contracts; this review did not independently rederive the assembly ABI.
5. Direct shape uses zero offsets and a zero-origin region: assess its requested size separately from any position change. It is not claimed equivalent because a CGError is zero.
6. Current fixture windows are regular, titled, closable and resizable NSWindows with ordinary content views. The runner rejects a running OmniWM before creating them, avoiding automatic tiling interference without changing user settings. The earlier accessory/no-close opt-out proposal is not used in the final reviewed fixture.
7. Actual PIDs, distinct nonzero CIDs and three distinct window IDs are required. Mutations verify exact target WindowServer owner PID. A missing WindowServer publication is tolerated only for read-only startup state and has its own deadline.
8. Foreign public AX grow/shrink must change both target native/content/draw dimensions and independent WindowServer bounds, with the sentinel unchanged. A separate owning AppKit setFrame control is checked. Baseline full native frame and full CGWindowList bounds are verified between cases with strict content/draw checks. Restoration polls actual state with a three-second failure deadline and records first/final samples plus sample count; elapsed time never establishes readiness.
9. Request IDs separate command replies from asynchronous NSWindowDidResize events. Event receipt drives re-observation; snapshots force app drawing but do not measure presentation. Timeout is not a success criterion. The observation deadline does not prove universal future rejection, and per-command transport deadlines remain separate.
10. The final matrix has four foreign SPI cases and two own-shape controls; it allocates six retained region/transaction objects in the controller and five in the fixture, below each intentional 64-reference cap. Children are registered before readiness waits; the finally path requests quit and waits, with termination confined to owned helper PIDs after failed quit. No user process is selected for mutation.

## Calibration evidence and final ordering recheck

Rechecked 2026-10-28T23:33:35.516439+00:00. Probe 01 stopped before any AX or private case because CGWindowList and native geometry disagreed; both owned children exited zero. In [probe-02-calibration/results.json](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-02-calibration/results.json), animationBehaviorNone yields matching initial/restored native, CGWindowList and SLSGetWindowBounds rectangles. After a known native resize, the app/draw rectangle changes while both server readers still report the preceding rectangle; the next AX phase similarly shows fresh native size and the preceding server size. This supports state-based publication convergence, without increasing geometry tolerance. SLSGetOnscreenWindowBounds returned a nonzero code and is excluded as a trusted channel.

[probe-03/results.json](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-03/results.json) records successful foreign public AX grow/shrink, own setFrame and own Fill native-size observations, all with unchanged sentinel. It has no private cases and both children exited zero. Fill was still animating when restoration was attempted; the run stopped on that nonconvergence. The final driver therefore moves broker actions after all SPI cases and puts Fill last. Its Fill row claims native size change only, not final animation completion. No extra build is needed because final driver checks reuse of the calibration-02 source and binary identities.

## Reviewed harness identities

| File | SHA-256 |
|---|---|
| [ResizeSPI.h](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/ResizeSPI.h) | `5f068a2de3e9c06fc36f5d20f55583d3ec724364867fc0405f79a3cffa8bb854` |
| [ResizeSPI.m](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/ResizeSPI.m) | `e5bfa5dd2776301e3cfcc4553f36b309a9476f7a0a3668b9531a7bc1914d2272` |
| [ResizeFixture.m](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/ResizeFixture.m) | `8238f10b3937245236b31e988d82e6dd67c59a096a93c25e27444bab1e5ddcdc` |
| [ResizeController.m](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/ResizeController.m) | `9805b70195f60ce96b47815b9426c0a26ebcb02ab7f154e9a25d59dab1a3c246` |
| [run-probe.py](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/run-probe.py) | `ad01ccbf6bcbc9d6db7a4bc9f7ebd889bcdd28c536333875c0f85a420ed6b171` |

## Limits

This review establishes source-path and harness readiness only. It does not establish that any private API performs a native resize, bypasses a permission gate, needs SIP disabled, or improves speed. Those require actual current-build geometry results; a no-op or inaccessible API alone does not prove a SIP-disable requirement. No Swift compiler was invoked; standalone Objective-C/C builds use Apple clang, preserving the pinned Swift 6.5-dev rule. Historical AX latency and earlier Ghidra results remain tied to their original source/build context.

## Independent review of completed capability probe 04

Reviewed 2026-10-28T23:36:32.241698+00:00. [Probe 04 results](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-04/results.json) record macOS 27.2 build 26B123, SIP enabled, AX-trusted controller, distinct fixture/controller PIDs (29102/29103) and CIDs (618135/601507). `completed` is true; no failure field is present. Both owned children acknowledged quit and exited zero. This reviewer read retained evidence only and ran no probe, benchmark or build.

| Case | Observed native outcome |
|---|---|
| Foreign public AX grow, two windows | Native, content/draw and CG sizes match 713×527 and 829×613; sentinel unchanged. |
| Foreign public AX shrink, two windows | Native, content/draw and CG sizes match 503×337 and 547×379; sentinel unchanged. |
| Owning AppKit setFrame | Native/content/draw/CG convergence succeeds; sentinel unchanged. |
| Foreign SLSSetWindowShape | No native resize observed in the two-second window; both direct return statuses are zero. |
| Foreign SLSTransactionSetWindowShape, two windows | Submitted; no native resize observed in the two-second window. |
| Foreign SLSTransactionSetWindowLockedBounds, two windows | Submitted; no native resize observed in the two-second window. |
| Foreign SLSWindowListSetLockedBounds, two-window array | Void wrapper returned; no native resize observed in the two-second window; no CGError is read. |
| Owning direct/transaction shape controls | Neither changes native size; owning direct statuses are zero and its first CG observation changes compositor geometry transiently, as detailed below. |
| Foreign WindowManagement tiling transaction | Object graph constructed and submitted; no native resize observed in the two-second window. |
| Final own Fill | Native size change observed; ancillary because a prior foreign broker request could remain pending. Separate probe 03 is the independent own Fill positive control. |

For all six SPI cases, every recorded native frame remains the baseline and the sentinel is unchanged. The ten successful restoration records match full native frames and CG rectangles for all three windows, after 1–3 state reads. I rechecked all observed server-owner PIDs. Public AX settable queries and size setters return success for both target windows. Native content/draw heights are exactly outer height minus the measured 32-point titlebar inset. Fixture/controller logs contain no fatal records or stderr text.

These outcomes establish no usable arbitrary foreign native resize replacement in this matrix. They do not establish OS denial or a SIP-disable requirement: direct shape returned zero for both owners, and other setters are void. No claim is made about unobserved presentation/clipping effects. The final on-screen-bounds diagnostics include both nonzero return codes and zero-code records with negative coordinates; this channel remains unvalidated and is excluded from all acceptance criteria.

The observation interval is not setter latency. Native resize can be visible in the first app snapshot while WindowServer publication is still old; the driver may wait for its observation deadline before taking the next snapshot. No speed comparison or two-second AX latency claim is supported. The negative observation window also does not prove that an asynchronous broker request could never complete later.

## Capability evidence identity checks

- Probe 04 source hashes equal calibration 02 source hashes, and all four frozen C files match the recorded source hashes.
- Frozen driver SHA-256 matches the probe context.
- The actual reused fixture and controller executables match both calibration 02 and probe 04 binary manifests.

| Evidence | SHA-256 |
|---|---|
| [results.json](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-04/results.json) | `893f7234362351f796d47b9b3d3c2e495047d6efdf9068d0fff76aff1d39584a` |
| [context.json](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-04/context.json) | `f82504ab849694343f437aac1b9bb81deffc33228d9a612ee896fe9a79b3cdbf` |
| [frozen driver](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/frozen-capability-v4/run-probe.py) | `ad01ccbf6bcbc9d6db7a4bc9f7ebd889bcdd28c536333875c0f85a420ed6b171` |
| [ResizeFixture binary](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-02-calibration/ResizeFixture) | `a94839aca6d934800ab95d27737e1e9ed018b7e4920e2a76a85f5ef494fe80a3` |
| [ResizeController binary](../../../../../../../../../private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize/probe-02-calibration/ResizeController) | `3071af1df5d8fb3c38e61f059c2bb89ad9a3004612a0439b557e1ffee4f055bf` |

Review verdict: the bounded capability interpretation above is supported by the retained evidence. No confirmed result defect remains. Foreign native resize success, general app compatibility, SIP-disable causality and performance gains are not inferred.

## Owned compositor effect precision check

Checked 2026-10-28T23:46:33.608823+00:00. Probe 04 owning `shape` observation 0 reports CGWindowList rectangles 713×527 at (0,0) and 829×613 at (0,0), while both AppKit frames/content/draw sizes remain at baseline. Observation 1 reports CG rectangles back at baseline. Direct shape returned zero for both windows. This is a positive owned compositor-geometry effect on the SIP-enabled host, not native AppKit content reflow. It supports only the operation-scoped statement that SIP disablement was not required for this owned compositor mutation; foreign authority and native resize remain separate questions. The four foreign SPI cases retain baseline CG rectangles in both observations; own transaction-shape also does so in its recorded observations. No claim that all own CG geometry stayed unchanged is made. No producer data, tolerance or test was changed.
