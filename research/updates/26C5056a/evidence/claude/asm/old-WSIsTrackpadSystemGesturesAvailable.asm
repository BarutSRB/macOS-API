; 27.3-26C5047e-arm64e SkyLight _WSIsTrackpadSystemGesturesAvailable
; LC_FUNCTION_STARTS interval [0x1826ed130,0x1826ed198) size 104
1826ed130: adrp	x8, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
1826ed134: add	x8, x8, #0xfa8
1826ed138: ldarb	w8, [x8]
1826ed13c: cbz	w8, 0x1826ed14c <_WSIsTrackpadSystemGesturesAvailable+0x1c>
1826ed140: cmp	w8, #0x2
1826ed144: cset	w0, ne
1826ed148: ret
1826ed14c: pacibsp
1826ed150: stp	x29, x30, [sp, #-0x10]!
1826ed154: mov	x29, sp
1826ed158: adrp	x0, 0x1e2269000 <_xpc_uint64_get_value+0x1e2269000>
1826ed15c: add	x0, x0, #0x798
1826ed160: adrp	x3, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
1826ed164: add	x3, x3, #0xfa8
1826ed168: adrp	x16, 0x1826ed000 <_WSIsSystemGesturesAvailable+0x44>
1826ed16c: add	x16, x16, #0x198
1826ed170: paciza	x16
1826ed174: mov	x4, x16
1826ed178: mov	w1, #0x1                ; =1
1826ed17c: mov	w2, #0x1                ; =1
1826ed180: bl	0x1826ecc70 <__WSFeatureAvailabilityComputeBool>
1826ed184: cmp	w0, #0x0
1826ed188: cset	w0, ne
1826ed18c: ldp	x29, x30, [sp], #0x10
1826ed190: autibsp
1826ed194: ret
