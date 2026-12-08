# Existing type1 device, pixel-payload coordinate spaces

Parent construction-only run `builders-02` preserved Began/Moved/Ended phases using an existing deviceType1 sender. Sender-local NSEvent decoding reported `x=rawX`, `y=311.8110237-rawY`, as expected from that device's recorded surfaceSize height. It posted zero events.

The target's window-local result is a different space. In the current digitizer-child block:

1. EventFlags bit2 set enters the pixel branch at0x18a92b55c. With a previous path attribute it reads preciseX/preciseY; otherwise it reads IOHID X/Y directly.
2. DeviceType1 takes the non-type4 branch at0x18a92b6ac.
3. If captured block field+0x40 is nonnil, the decoder sends `bounds` at0x18a92b6b4 and computes `y = bounds.height - rawY` at0x18a92b6b8. That captured object was obtained by sending `_borderView` to the target window at0x18a92a704 (selector0x190006b10). Thus a normal resolved NSWindow supplies its border view's height.
4. If there is no border view, the decoder instead sends `surfaceSize` to the device at0x18a92b6c4 and computes `y = surfaceSize.height - rawY` at0x18a92b6c8.

A controller decoding an event addressed to a foreign window has no local NSWindow, so it takes the device-height fallback. The actual receiving app can resolve its own window and takes the border-view-height route. Equality of sender-local and target-local coordinate values must not be assumed.

For desired target-local point `(Lx,Ly)` and verified border-view height `H`, the payload should contain raw `(Lx,H-Ly)`. A sender lacking that NSWindow should then decode `(Lx,deviceSurfaceHeight-H+Ly)`. This yields a strict, mathematically predicted sender check while retaining a separate target-local receiver check. For the450-high fixture and desiredY225, rawY225; the sender prediction is86.8110237, while the target prediction is225.

Using `rawY=deviceSurfaceHeight-Ly` would satisfy a sender-local equality check but put the target at `H-deviceSurfaceHeight+Ly`, an unintended contact. Therefore that requested inversion is not a valid external-target coordinate recipe.

The current public CGWindow bounds provide the target frame height; for the standard NSWindow fixture the parent should separately confirm the private `_borderView.bounds.height` equals that value before declaring this transform validated. No proof for other device types, view-bridged roots or other toolkit windows is supplied here. The CGEvent's global and window-local envelope locations must be configured independently by the external controller.

Relevant selectors were decoded from current shared-cache ADRP+ADD x1 stubs:0x190006b10=`_borderView`;0x1900455b0=`bounds`;0x190086960=`surfaceSize`. Raw child and parent decoder assembly is retained beside this note. No build, live decoding or input posting was performed by this child during this coordinate diagnosis.

The revised source contract is `BuildDirectTouchEvent(wid, windowLocalLocation, targetSize, phase, identity, metadata)`. The parent passes verified target size explicitly; the helper does not look up a foreign NSWindow. It supports only an existing deviceType1 for this transform and rejects other device types. It encodes the raw pixel point, keeps previous payload coordinates coherent, and strictly checks sender-local decoding against the predicted fallback projection within0.01point in addition to existing type/phase/count checks. Metadata distinguishes desired target point, raw payload point and expected sender point. Target-coordinate validity remains false until receiver logs prove the contact point. The caller configures CGEvent global and window-local envelope positions separately.
