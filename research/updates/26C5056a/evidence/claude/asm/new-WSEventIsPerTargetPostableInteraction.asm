; 27.3-26C5056a-arm64e SkyLight _WSEventIsPerTargetPostableInteraction
; LC_FUNCTION_STARTS interval [0x18289405c,0x18289410c) size 176
18289405c: pacibsp
182894060: stp	x29, x30, [sp, #-0x10]!
182894064: mov	x29, sp
182894068: ldr	w9, [x0, #0x8]
18289406c: cmp	w9, #0x1c
182894070: b.hi	0x1828940d0 <_WSEventIsPerTargetPostableInteraction+0x74>
182894074: mov	x8, x0
182894078: mov	w0, #0x1                ; =1
18289407c: lsl	w10, w0, w9
182894080: mov	w11, #0x1e              ; =30
182894084: movk	w11, #0x1640, lsl #16
182894088: tst	w10, w11
18289408c: b.ne	0x1828940d4 <_WSEventIsPerTargetPostableInteraction+0x78>
182894090: mov	w10, #0x1               ; =1
182894094: lsl	w10, w10, w9
182894098: tst	w10, #0x1c00
18289409c: b.eq	0x1828940bc <_WSEventIsPerTargetPostableInteraction+0x60>
1828940a0: adrp	x8, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
1828940a4: add	x8, x8, #0xfa0
1828940a8: ldarb	w8, [x8]
1828940ac: cbz	w8, 0x1828940dc <_WSEventIsPerTargetPostableInteraction+0x80>
1828940b0: cmp	w8, #0x2
1828940b4: cset	w0, ne
1828940b8: b	0x1828940d4 <_WSEventIsPerTargetPostableInteraction+0x78>
1828940bc: cmp	w9, #0xe
1828940c0: b.ne	0x1828940d0 <_WSEventIsPerTargetPostableInteraction+0x74>
1828940c4: ldrh	w8, [x8, #0x8a]
1828940c8: cmp	w8, #0x7
1828940cc: b.eq	0x1828940a0 <_WSEventIsPerTargetPostableInteraction+0x44>
1828940d0: mov	w0, #0x0                ; =0
1828940d4: ldp	x29, x30, [sp], #0x10
1828940d8: retab
1828940dc: adrp	x0, 0x1e226d000 <_xpc_uint64_get_value+0x1e226d000>
1828940e0: add	x0, x0, #0x678
1828940e4: adrp	x2, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
1828940e8: add	x2, x2, #0xfa0
1828940ec: adrp	x16, 0x1826ec000 <_CGSPrintVirtualMemoryToFile+0x38>
1828940f0: add	x16, x16, #0xd60
1828940f4: paciza	x16
1828940f8: mov	x3, x16
1828940fc: mov	w1, #0x0                ; =0
182894100: bl	0x1826ecc2c <__WSFeatureAvailabilityComputeBool>
182894104: cmp	w0, #0x0
182894108: b	0x1828940b4 <_WSEventIsPerTargetPostableInteraction+0x58>
