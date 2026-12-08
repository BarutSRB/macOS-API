# Mouse event coalescing, selected current26B123 implementations

This slice reads retained arm64e SkyLight/HIToolbox/AppKit and selected current on-disk cache stubs. It executes no helpers or input API calls and changes no settings. The live build is26B123 and its cache map matches the retained snapshot. Exact input hashes and function ranges are in `index.json`; raw instructions are adjacent. Shared-cache stub/slot bytes and names used by Carbon are retained in `Carbon-stub-targets.json`.

## Confirmed coalescing predicate

`_CGSCanCoalesceEvents`, **0x18269d7d0–0x18269d9e8**, requires both events and compares:

- event type at **+0x8**, which must match;
- **bit31** of flags at **+0x38**, which must match (`EOR; TBNZ #31` at0x18269d80c–818);
- the **32-byte audit token** at `event.appendix(+0xe0)->+0x60`, which must match. Its identity is directly confirmed by `_SLSEventRecordSetAuditToken`0x1826f1af0, whose final `LDP q0,q1; STP q0,q1,[appendix,#0x60]` writes that exact block. It is not the public source-user-data field.

For mouse type bits5/6/7/27 admitted by the supplied coalescing mask, it additionally compares byte **+0x91** (button) and byte **+0x92** (mouse subtype), at0x18269d8c4–8e0. If subtype is1, it also compares the16-bit tablet-device value **+0xa4** at0x18269d8ec–8f8. The public NonCoalesced flag, bit8, is not consulted by this predicate. Event number, pressure, pointer delta and source-user-data are not compared in this mouse branch.

The `_SLEventGetFlags`/`_SLEventSetFlags` bodies establish +0x38 as the public flags storage; the meaning of bit31 remains unknown in this slice. Do not toggle that undocumented bit or alter audit tokens as a workaround.

`WSEventQueueItemCoalesce`,0x182949b40, calls this predicate with mask **0x098000e0** at0x182949b6c–b74, then calls `_CGSCoalesceEvents` if accepted. This is one concrete queue layer; other coalescing layers may exist.

## Concrete public subtype candidate

Current SDK `CGEventTypes.h` identifies **field7 = kCGMouseEventSubtype**, with **Default=0, TabletPoint=1, TabletProximity=2**. The exact header excerpt and hash are in `public-subtype-header.txt`.

The current `_SLEventRecordSetIntegerValue` field7 branch at0x182762414–418 leads to **STRB w20,[event,#0x92]** at **0x182762764**. Thus setting the official subtype field changes the exact mouse coalescing key; this is not an inferred unrelated bit.

A bounded candidate is ordinary subtype0 for the activation drag and official TabletPoint subtype1 for the geometry-changing drag. Their types can both remain `kCGEventLeftMouseDragged`; the differing subtype prevents this particular predicate from merging them. This is a capability candidate, not established successful resize behavior or a general anti-coalescing contract.

The retained AppKit `NSEvent__initWithCGEvent_eventRef_.asm.txt` under `../touch-static/` stores `CGEventGetType` as the NSEvent type at0x18a51fb90. The subtype1 mouse path at0x18a520194–1bc merely supplies tablet pressure if mouse pressure was zero; it does not change type6 into standalone TabletPoint type23. Setting a mouse subtype is different from setting the event's overall type to23. Actual NSEvent type, native gesture state and resulting geometry still require runtime verification.

No tablet-device ID alteration is needed for this 0→1 subtype candidate. Do not interpret the observed predicate as permission to fabricate trusted identities or to assume a pen subtype will satisfy every AppKit recognizer.

## Coalescing-control ownership

`SLSCoalesceEventsInMask`,0x1827f641c, first resolves its supplied connection ID through **client-side `_CGSConnectionByID`**, then gets the client event queue and writes the masked value to queue **+0x44** at0x1827f6474. The accepted client mask is **0x298000e0**. Its server message uses the server port stored in that resolved connection object.

`_CGSConnectionByID`,0x182696da4, first consults `CGSGetKnownConnectionByID`; unrecognized IDs are checked against the client process's initialized connection/thread state and otherwise returnnull. The server consumer `__XCoalesceEventsInMask`,0x182b3ea00, derives the connection from the request's receiving port via **CGXConnectionForPort** at0x182b3ea34, then writes that connection's **+0x120** at0x182b3ea40. It does not accept an arbitrary destination PID/window selector.

`SLSGetCoalesceEventsMask`,0x1827f65c0, likewise reads the resolved client queue's +0x44 into an out pointer. These inspected routes do not demonstrate authority to change a foreign app's coalescing policy.

Current HIToolbox **SetMouseCoalescingEnabled**0x18ef00650 first reads process-global previous state, calls **SLSMainConnectionID**, **SLSGetCoalesceEventsMask**, **SLSMainConnectionID**, then **SLSCoalesceEventsInMask**. The external cache stubs were resolved individually and retained. It clears mask bits **0x098000e0** before maintaining its own process-global coalescing state and event-queue limit. **IsMouseCoalescingEnabled**0x18ef006f8 is simply a load from that process-global byte. Calling these APIs in the controller changes the controller's policy; it does not turn coalescing off inside another app.

## Stop boundary

There is a concrete per-event, public-semantic subtype candidate supported by the actual current predicate. The global/connection APIs inspected are owner-local and are not an established foreign-policy override. No input, event flags, audit identities, queue settings, applications or files outside this evidence folder were changed by this static slice.
