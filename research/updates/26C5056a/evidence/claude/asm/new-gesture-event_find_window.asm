; 27.3-26C5056a-arm64e SkyLight -[WSGestureEventProcessor event_find_window:annotationParams:]
; LC_FUNCTION_STARTS interval [0x18277e5c8,0x18277e8ac) size 740
18277e5c8: pacibsp
18277e5cc: sub	sp, sp, #0x70
18277e5d0: stp	x22, x21, [sp, #0x40]
18277e5d4: stp	x20, x19, [sp, #0x50]
18277e5d8: stp	x29, x30, [sp, #0x60]
18277e5dc: add	x29, sp, #0x60
18277e5e0: mov	x0, x3
18277e5e4: mov	x20, x2
18277e5e8: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18277e5ec: ldr	x8, [x8, #0x5f0]
18277e5f0: ldr	x8, [x8]
18277e5f4: stur	x8, [x29, #-0x28]
18277e5f8: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533b2e0>
18277e5fc: mov	x19, x0
18277e600: ldr	w8, [x20, #0x3c]
18277e604: cbnz	w8, 0x18277e82c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x264>
18277e608: adrp	x8, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
18277e60c: add	x8, x8, #0xfa8
18277e610: ldarb	w8, [x8]
18277e614: cmp	w8, #0x2
18277e618: b.eq	0x18277e7c4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1fc>
18277e61c: cbz	w8, 0x18277e798 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x1d0>
18277e620: str	xzr, [sp, #0x30]
18277e624: movi.2d	v0, #0000000000000000
18277e628: stp	q0, q0, [sp, #0x10]
18277e62c: add	x1, sp, #0x10
18277e630: mov	x0, x20
18277e634: bl	0x182a29088 <_WSWindowHitTestInfoForEvent>
18277e638: ldr	x21, [sp, #0x10]
18277e63c: cbz	x21, 0x18277e690 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xc8>
18277e640: mov	x0, x21
18277e644: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea000>
18277e648: cbz	x0, 0x18277e690 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xc8>
18277e64c: mov	x0, x21
18277e650: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea000>
18277e654: mov	x8, x0
18277e658: mov	x0, x21
18277e65c: mov	w2, w8
18277e660: cbz	x2, 0x18277e670 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xa8>
18277e664: adrp	x8, 0x1e01b1000 <_objc_msgSend$zeroingContainer+0x5d47d800>
18277e668: ldr	x0, [x8, #0xbb0]
18277e66c: bl	0x18801dde0 <_objc_msgSend$zeroingContainer+0x52ea5e0>
18277e670: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533b2e0>
18277e674: mov	x22, x0
18277e678: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea000>
18277e67c: mov	x2, x0
18277e680: mov	x0, x19
18277e684: bl	0x18801c580 <_objc_msgSend$zeroingContainer+0x52e8d80>
18277e688: mov	x0, x22
18277e68c: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e690: adrp	x8, 0x1e0187000 <_objc_msgSend$zeroingContainer+0x5d453800>
18277e694: ldr	x0, [x8, #0x6a0]
18277e698: bl	0x188007f90 <_objc_msgSend$zeroingContainer+0x52d4790>
18277e69c: mov	x22, x0
18277e6a0: ldr	x2, [sp, #0x28]
18277e6a4: cbz	x2, 0x18277e6b0 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xe8>
18277e6a8: mov	x0, x22
18277e6ac: bl	0x188007690 <_objc_msgSend$zeroingContainer+0x52d3e90>
18277e6b0: ldr	x2, [sp, #0x30]
18277e6b4: cbz	x2, 0x18277e6c0 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0xf8>
18277e6b8: mov	x0, x22
18277e6bc: bl	0x188007690 <_objc_msgSend$zeroingContainer+0x52d3e90>
18277e6c0: mov	x0, x22
18277e6c4: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533b2e0>
18277e6c8: mov	x22, x0
18277e6cc: mov	x0, x19
18277e6d0: mov	x2, x22
18277e6d4: bl	0x18801c4d0 <_objc_msgSend$zeroingContainer+0x52e8cd0>
18277e6d8: mov	x0, x22
18277e6dc: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e6e0: cbz	x21, 0x18277e710 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x148>
18277e6e4: mov	x0, x21
18277e6e8: bl	0x18801d800 <_objc_msgSend$zeroingContainer+0x52ea000>
18277e6ec: mov	x21, x0
18277e6f0: lsr	x8, x0, #32
18277e6f4: str	w8, [x20, #0x3c]
18277e6f8: ldr	x0, [x20, #0xe0]
18277e6fc: cbnz	x0, 0x18277e70c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x144>
18277e700: cbz	w21, 0x18277e710 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x148>
18277e704: bl	0x1826b9aec <_CGSEventAppendixCreate>
18277e708: str	x0, [x20, #0xe0]
18277e70c: str	w21, [x0, #0x10]
18277e710: ldur	q0, [sp, #0x18]
18277e714: str	q0, [x20, #0x20]
18277e718: mov	x0, x20
18277e71c: bl	0x182894f84 <_WSEventAddLocalToDesktopTransform>
18277e720: adrp	x8, 0x1eb1e4000 <__OBJC_PROTOCOL_$_MTLDeviceSPI+0x18>
18277e724: ldr	x0, [x8, #0x98]
18277e728: bl	0x18806eae0 <_objc_msgSend$zeroingContainer+0x533b2e0>
18277e72c: mov	x20, x0
18277e730: mov	w1, #0x2                ; =2
18277e734: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
18277e738: cbnz	w0, 0x18277e748 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x180>
18277e73c: mov	x0, x20
18277e740: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e744: b	0x18277e82c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x264>
18277e748: add	x0, sp, #0x10
18277e74c: bl	0x182a28efc <_NSStringFromWSHitTestInfo>
18277e750: bl	0x18806e980 <_objc_msgSend$zeroingContainer+0x533b180>
18277e754: mov	x21, x0
18277e758: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
18277e75c: ldr	d0, [x8, #0x810]
18277e760: str	s0, [sp]
18277e764: stur	x0, [sp, #0x4]
18277e768: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
18277e76c: add	x0, x0, #0x0
18277e770: adrp	x3, 0x182cf0000 <_xpc_uint64_get_value+0x182cf0000>
18277e774: add	x3, x3, #0x82c
18277e778: mov	x4, sp
18277e77c: mov	x1, x20
18277e780: mov	w2, #0x2                ; =2
18277e784: mov	w5, #0xc                ; =12
18277e788: bl	0x188075f40 <_objc_msgSend$zeroingContainer+0x5342740>
18277e78c: mov	x0, x21
18277e790: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e794: b	0x18277e73c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x174>
18277e798: adrp	x0, 0x1e226d000 <_xpc_uint64_get_value+0x1e226d000>
18277e79c: add	x0, x0, #0x778
18277e7a0: adrp	x2, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
18277e7a4: add	x2, x2, #0xfa8
18277e7a8: adrp	x16, 0x1826ec000 <_CGSPrintVirtualMemoryToFile+0x38>
18277e7ac: add	x16, x16, #0xf30
18277e7b0: paciza	x16
18277e7b4: mov	x3, x16
18277e7b8: mov	w1, #0x1                ; =1
18277e7bc: bl	0x1826ecc2c <__WSFeatureAvailabilityComputeBool>
18277e7c0: cbnz	w0, 0x18277e620 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x58>
18277e7c4: stp	xzr, xzr, [sp, #0x10]
18277e7c8: mov	x0, x20
18277e7cc: bl	0x182a28d0c <_WSWindowHitTestQueryTypeForEvent>
18277e7d0: mov	x2, x0
18277e7d4: ldp	d0, d1, [x20, #0x10]
18277e7d8: add	x3, sp, #0x10
18277e7dc: mov	x0, #0x0                ; =0
18277e7e0: mov	w1, #0x1                ; =1
18277e7e4: bl	0x182a28da4 <_WSFindWindowAndHitTestResult>
18277e7e8: cbz	x0, 0x18277e7f4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x22c>
18277e7ec: ldr	w8, [x0]
18277e7f0: b	0x18277e7f8 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x230>
18277e7f4: mov	w8, #0x0                ; =0
18277e7f8: str	w8, [x20, #0x3c]
18277e7fc: ldr	q0, [sp, #0x10]
18277e800: str	q0, [x20, #0x20]
18277e804: mov	x0, x20
18277e808: bl	0x182894f84 <_WSEventAddLocalToDesktopTransform>
18277e80c: ldr	w8, [x20, #0x3c]
18277e810: lsl	x2, x8, #32
18277e814: mov	x0, x19
18277e818: bl	0x18801c580 <_objc_msgSend$zeroingContainer+0x52e8d80>
18277e81c: adrp	x2, 0x1e0187000 <_objc_msgSend$zeroingContainer+0x5d453800>
18277e820: ldr	x2, [x2, #0x840]
18277e824: mov	x0, x19
18277e828: bl	0x18801c4d0 <_objc_msgSend$zeroingContainer+0x52e8cd0>
18277e82c: mov	x0, x19
18277e830: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e834: ldur	x8, [x29, #-0x28]
18277e838: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18277e83c: ldr	x9, [x9, #0x5f0]
18277e840: ldr	x9, [x9]
18277e844: cmp	x9, x8
18277e848: b.ne	0x18277e860 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x298>
18277e84c: ldp	x29, x30, [sp, #0x60]
18277e850: ldp	x20, x19, [sp, #0x50]
18277e854: ldp	x22, x21, [sp, #0x40]
18277e858: add	sp, sp, #0x70
18277e85c: retab
18277e860: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
18277e864: b	0x18277e890 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2c8>
18277e868: b	0x18277e87c <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2b4>
18277e86c: mov	x21, x0
18277e870: mov	x0, x20
18277e874: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e878: b	0x18277e894 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2cc>
18277e87c: mov	x21, x0
18277e880: mov	x0, x22
18277e884: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e888: b	0x18277e894 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2cc>
18277e88c: b	0x18277e890 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2c8>
18277e890: mov	x21, x0
18277e894: mov	x0, x19
18277e898: bl	0x18806ead0 <_objc_msgSend$zeroingContainer+0x533b2d0>
18277e89c: b	0x18277e8a4 <-[WSGestureEventProcessor event_find_window:annotationParams:]+0x2dc>
18277e8a0: mov	x21, x0
18277e8a4: mov	x0, x21
18277e8a8: bl	0x18806c090 <_objc_msgSend$zeroingContainer+0x5338890>
