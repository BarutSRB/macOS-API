; 27.3-26C5056a-arm64e SkyLight __ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse
; LC_FUNCTION_STARTS interval [0x18286b770,0x18286b7bc) size 76
18286b770: ldrb	w8, [x0, #0x110]
18286b774: cmp	w8, w1
18286b778: b.ne	0x18286b7b4 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse+0x44>
18286b77c: ldp	x8, x9, [x0, #0xf0]
18286b780: ldp	x10, x11, [x0, #0x100]
18286b784: orr	x8, x8, x9
18286b788: orr	x9, x10, x11
18286b78c: orr	x8, x8, x9
18286b790: cbz	x8, 0x18286b7b4 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse+0x44>
18286b794: ldp	x8, x9, [x0, #0xf0]
18286b798: ldp	x10, x11, [x0, #0x100]
18286b79c: and	x8, x8, x9
18286b7a0: and	x9, x10, x11
18286b7a4: and	x8, x8, x9
18286b7a8: cmn	x8, #0x1
18286b7ac: cset	w0, ne
18286b7b0: ret
18286b7b4: mov	w0, #0x0                ; =0
18286b7b8: ret
