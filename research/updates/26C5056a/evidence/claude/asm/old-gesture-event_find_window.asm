; 27.3-26C5047e-arm64e SkyLight -[WSGestureEventProcessor event_find_window:annotationParams:]
; LC_FUNCTION_STARTS interval [0x18277e870,0x18277eb18) size 680
18277e870: pacibsp
18277e874: sub	sp, sp, #0x70
18277e878: stp	x22, x21, [sp, #0x40]
18277e87c: stp	x20, x19, [sp, #0x50]
18277e880: stp	x29, x30, [sp, #0x60]
18277e884: add	x29, sp, #0x60
18277e888: mov	x0, x3
18277e88c: mov	x20, x2
18277e890: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
18277e894: ldr	x8, [x8, #0x5c8]
18277e898: ldr	x8, [x8]
18277e89c: stur	x8, [x29, #-0x28]
18277e8a0: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533bb20>
18277e8a4: mov	x19, x0
18277e8a8: ldr	w8, [x20, #0x3c]
18277e8ac: cbnz	w8, 0x18277ea48 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1d8>
18277e8b0: bl	0x1826ed130 <_WSIsTrackpadSystemGesturesAvailable>
18277e8b4: cbz	w0, 0x18277e9e0 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x170>
18277e8b8: str	xzr, [sp, #0x30]
18277e8bc: movi.2d	v0, #0000000000000000
18277e8c0: stp	q0, q0, [sp, #0x10]
18277e8c4: add	x1, sp, #0x10
18277e8c8: mov	x0, x20
18277e8cc: bl	0x182a2896c <_WSWindowHitTestInfoForEvent>
18277e8d0: ldr	x21, [sp, #0x10]
18277e8d4: cbz	x21, 0x18277e928 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xb8>
18277e8d8: mov	x0, x21
18277e8dc: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea840>
18277e8e0: cbz	x0, 0x18277e928 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xb8>
18277e8e4: mov	x0, x21
18277e8e8: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea840>
18277e8ec: mov	x8, x0
18277e8f0: mov	x0, x21
18277e8f4: mov	w2, w8
18277e8f8: cbz	x2, 0x18277e908 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x98>
18277e8fc: adrp	x8, 0x1e01ad000 <_objc_msgSend$zeroingContainer+0x5d47a040>
18277e900: ldr	x0, [x8, #0xba8]
18277e904: bl	0x18801dde0 <_objc_msgSend$zeroingContainer+0x52eae20>
18277e908: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533bb20>
18277e90c: mov	x22, x0
18277e910: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea840>
18277e914: mov	x2, x0
18277e918: mov	x0, x19
18277e91c: bl	0x18801c580 <_objc_msgSend$zeroingContainer+0x52e95c0>
18277e920: mov	x0, x22
18277e924: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277e928: adrp	x8, 0x1e0183000 <_objc_msgSend$zeroingContainer+0x5d450040>
18277e92c: ldr	x0, [x8, #0x6a8]
18277e930: bl	0x188007f90 <_objc_msgSend$zeroingContainer+0x52d4fd0>
18277e934: mov	x22, x0
18277e938: ldr	x2, [sp, #0x28]
18277e93c: cbz	x2, 0x18277e948 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xd8>
18277e940: mov	x0, x22
18277e944: bl	0x188007690 <_objc_msgSend$zeroingContainer+0x52d46d0>
18277e948: ldr	x2, [sp, #0x30]
18277e94c: cbz	x2, 0x18277e958 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xe8>
18277e950: mov	x0, x22
18277e954: bl	0x188007690 <_objc_msgSend$zeroingContainer+0x52d46d0>
18277e958: mov	x0, x22
18277e95c: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533bb20>
18277e960: mov	x22, x0
18277e964: mov	x0, x19
18277e968: mov	x2, x22
18277e96c: bl	0x18801c4d0 <_objc_msgSend$zeroingContainer+0x52e9510>
18277e970: mov	x0, x22
18277e974: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277e978: cbz	x21, 0x18277e9a8 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x138>
18277e97c: mov	x0, x21
18277e980: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea840>
18277e984: mov	x21, x0
18277e988: lsr	x8, x0, #32
18277e98c: str	w8, [x20, #0x3c]
18277e990: ldr	x0, [x20, #0xe0]
18277e994: cbnz	x0, 0x18277e9a4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x134>
18277e998: cbz	w21, 0x18277e9a8 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x138>
18277e99c: bl	0x1826b9aec <_CGSEventAppendixCreate>
18277e9a0: str	x0, [x20, #0xe0]
18277e9a4: str	w21, [x0, #0x10]
18277e9a8: ldur	q0, [sp, #0x18]
18277e9ac: str	q0, [x20, #0x20]
18277e9b0: mov	x0, x20
18277e9b4: bl	0x182894a74 <_WSEventAddLocalToDesktopTransform>
18277e9b8: adrp	x8, 0x1eb1e4000 <__OBJC_PROTOCOL_$_MTLDeviceSPI+0x18>
18277e9bc: ldr	x0, [x8, #0x98]
18277e9c0: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533bb20>
18277e9c4: mov	x20, x0
18277e9c8: mov	w1, #0x2                ; =2
18277e9cc: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
18277e9d0: cbnz	w0, 0x18277ea7c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x20c>
18277e9d4: mov	x0, x20
18277e9d8: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277e9dc: b	0x18277ea48 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1d8>
18277e9e0: stp	xzr, xzr, [sp, #0x10]
18277e9e4: mov	x0, x20
18277e9e8: bl	0x182a285f0 <_WSWindowHitTestQueryTypeForEvent>
18277e9ec: mov	x2, x0
18277e9f0: ldp	d0, d1, [x20, #0x10]
18277e9f4: add	x3, sp, #0x10
18277e9f8: mov	x0, #0x0                ; =0
18277e9fc: mov	w1, #0x1                ; =1
18277ea00: bl	0x182a28688 <_WSFindWindowAndHitTestResult>
18277ea04: cbz	x0, 0x18277ea10 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1a0>
18277ea08: ldr	w8, [x0]
18277ea0c: b	0x18277ea14 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1a4>
18277ea10: mov	w8, #0x0                ; =0
18277ea14: str	w8, [x20, #0x3c]
18277ea18: ldr	q0, [sp, #0x10]
18277ea1c: str	q0, [x20, #0x20]
18277ea20: mov	x0, x20
18277ea24: bl	0x182894a74 <_WSEventAddLocalToDesktopTransform>
18277ea28: ldr	w8, [x20, #0x3c]
18277ea2c: lsl	x2, x8, #32
18277ea30: mov	x0, x19
18277ea34: bl	0x18801c580 <_objc_msgSend$zeroingContainer+0x52e95c0>
18277ea38: adrp	x2, 0x1e0183000 <_objc_msgSend$zeroingContainer+0x5d450040>
18277ea3c: ldr	x2, [x2, #0x838]
18277ea40: mov	x0, x19
18277ea44: bl	0x18801c4d0 <_objc_msgSend$zeroingContainer+0x52e9510>
18277ea48: mov	x0, x19
18277ea4c: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277ea50: ldur	x8, [x29, #-0x28]
18277ea54: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
18277ea58: ldr	x9, [x9, #0x5c8]
18277ea5c: ldr	x9, [x9]
18277ea60: cmp	x9, x8
18277ea64: b.ne	0x18277eacc <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x25c>
18277ea68: ldp	x29, x30, [sp, #0x60]
18277ea6c: ldp	x20, x19, [sp, #0x50]
18277ea70: ldp	x22, x21, [sp, #0x40]
18277ea74: add	sp, sp, #0x70
18277ea78: retab
18277ea7c: add	x0, sp, #0x10
18277ea80: bl	0x182a287e0 <_NSStringFromWSHitTestInfo>
18277ea84: bl	0x18806e980 <_objc_msgSend$zeroingContainer+0x533b9c0>
18277ea88: mov	x21, x0
18277ea8c: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
18277ea90: ldr	d0, [x8, #0x30]
18277ea94: str	s0, [sp]
18277ea98: stur	x0, [sp, #0x4]
18277ea9c: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
18277eaa0: add	x0, x0, #0x0
18277eaa4: adrp	x3, 0x182cef000 <_xpc_uint64_get_value+0x182cef000>
18277eaa8: add	x3, x3, #0xfcc
18277eaac: mov	x4, sp
18277eab0: mov	x1, x20
18277eab4: mov	w2, #0x2                ; =2
18277eab8: mov	w5, #0xc                ; =12
18277eabc: bl	0x188075f40 <_objc_msgSend$zeroingContainer+0x5342f80>
18277eac0: mov	x0, x21
18277eac4: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277eac8: b	0x18277e9d4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x164>
18277eacc: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
18277ead0: b	0x18277eae4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x274>
18277ead4: mov	x21, x0
18277ead8: mov	x0, x20
18277eadc: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277eae0: b	0x18277eb00 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x290>
18277eae4: mov	x21, x0
18277eae8: mov	x0, x22
18277eaec: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277eaf0: b	0x18277eb00 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x290>
18277eaf4: b	0x18277eafc <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x28c>
18277eaf8: b	0x18277eafc <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x28c>
18277eafc: mov	x21, x0
18277eb00: mov	x0, x19
18277eb04: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533bb10>
18277eb08: b	0x18277eb10 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2a0>
18277eb0c: mov	x21, x0
18277eb10: mov	x0, x21
18277eb14: bl	0x18806c090 <_objc_msgSend$zeroingContainer+0x53390d0>
