; 27.3-26C5056a-arm64e SkyLight _WSIsCGEventAttachHIDEvent
; LC_FUNCTION_STARTS interval [0x182785064,0x182785100) size 156
182785064: cmp	w0, #0x1f
182785068: b.hi	0x1827850b0 <_WSIsCGEventAttachHIDEvent+0x4c>
18278506c: mov	x8, x0
182785070: mov	w0, #0x1                ; =1
182785074: lsl	w9, w0, w8
182785078: mov	w10, #0x1c3e            ; =7230
18278507c: movk	w10, #0xf040, lsl #16
182785080: tst	w9, w10
182785084: b.eq	0x18278508c <_WSIsCGEventAttachHIDEvent+0x28>
182785088: ret
18278508c: cmp	w8, #0x12
182785090: b.ne	0x1827850b0 <_WSIsCGEventAttachHIDEvent+0x4c>
182785094: adrp	x8, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
182785098: add	x8, x8, #0xfa7
18278509c: ldarb	w8, [x8]
1827850a0: cbz	w8, 0x1827850b8 <_WSIsCGEventAttachHIDEvent+0x54>
1827850a4: cmp	w8, #0x2
1827850a8: cset	w0, ne
1827850ac: ret
1827850b0: mov	w0, #0x0                ; =0
1827850b4: ret
1827850b8: pacibsp
1827850bc: stp	x29, x30, [sp, #-0x10]!
1827850c0: mov	x29, sp
1827850c4: adrp	x0, 0x1e226d000 <_xpc_uint64_get_value+0x1e226d000>
1827850c8: add	x0, x0, #0x758
1827850cc: adrp	x2, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
1827850d0: add	x2, x2, #0xfa7
1827850d4: adrp	x16, 0x1826ec000 <_CGSPrintVirtualMemoryToFile+0x38>
1827850d8: add	x16, x16, #0xf1c
1827850dc: paciza	x16
1827850e0: mov	x3, x16
1827850e4: mov	w1, #0x1                ; =1
1827850e8: bl	0x1826ecc2c <__WSFeatureAvailabilityComputeBool>
1827850ec: cmp	w0, #0x0
1827850f0: cset	w0, ne
1827850f4: ldp	x29, x30, [sp], #0x10
1827850f8: autibsp
1827850fc: ret
