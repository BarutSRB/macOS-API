; 27.3-26C5047e-arm64e SkyLight _WSEventIsQuarantined
; LC_FUNCTION_STARTS interval [0x18286b790,0x18286b7d0) size 64
18286b790: ldp	x8, x9, [x0, #0xf0]
18286b794: ldp	x10, x11, [x0, #0x100]
18286b798: orr	x8, x8, x9
18286b79c: orr	x9, x10, x11
18286b7a0: orr	x8, x8, x9
18286b7a4: cbz	x8, 0x18286b7c8 <_WSEventIsQuarantined+0x38>
18286b7a8: ldp	x8, x9, [x0, #0xf0]
18286b7ac: ldp	x10, x11, [x0, #0x100]
18286b7b0: and	x8, x8, x9
18286b7b4: and	x9, x10, x11
18286b7b8: and	x8, x8, x9
18286b7bc: cmn	x8, #0x1
18286b7c0: cset	w0, ne
18286b7c4: ret
18286b7c8: mov	w0, #0x0                ; =0
18286b7cc: ret
