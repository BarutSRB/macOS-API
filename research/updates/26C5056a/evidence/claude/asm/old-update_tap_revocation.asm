; 27.3-26C5047e-arm64e SkyLight __ZL21update_tap_revocationP11CGXEventTap
; LC_FUNCTION_STARTS interval [0x1829eb7d8,0x1829eb97c) size 420
1829eb7d8: pacibsp
1829eb7dc: sub	sp, sp, #0x60
1829eb7e0: stp	x22, x21, [sp, #0x30]
1829eb7e4: stp	x20, x19, [sp, #0x40]
1829eb7e8: stp	x29, x30, [sp, #0x50]
1829eb7ec: add	x29, sp, #0x50
1829eb7f0: mov	x20, x0
1829eb7f4: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1829eb7f8: ldr	x8, [x8, #0x5c8]
1829eb7fc: ldr	x8, [x8]
1829eb800: str	x8, [sp, #0x28]
1829eb804: ldur	q0, [x0, #0xa4]
1829eb808: ldur	q1, [x0, #0xb4]
1829eb80c: stp	q0, q1, [sp]
1829eb810: mov	x0, sp
1829eb814: bl	0x182738748 <_WSAuditTokenGetPostEventsPermissionLevel>
1829eb818: mov	x19, x0
1829eb81c: cmp	w0, #0x2
1829eb820: b.eq	0x1829eb858 <__ZL21update_tap_revocationP11CGXEventTap+0x80>
1829eb824: cmp	w19, #0x1
1829eb828: b.ne	0x1829eb8cc <__ZL21update_tap_revocationP11CGXEventTap+0xf4>
1829eb82c: ldr	w8, [x20, #0x24]
1829eb830: sub	w8, w8, #0x4
1829eb834: cmn	w8, #0x3
1829eb838: cset	w9, lo
1829eb83c: ldrb	w10, [x20, #0x50]
1829eb840: cmp	w10, w9
1829eb844: b.eq	0x1829eb948 <__ZL21update_tap_revocationP11CGXEventTap+0x170>
1829eb848: strb	w9, [x20, #0x50]
1829eb84c: cmn	w8, #0x4
1829eb850: b.hi	0x1829eb864 <__ZL21update_tap_revocationP11CGXEventTap+0x8c>
1829eb854: b	0x1829eb8dc <__ZL21update_tap_revocationP11CGXEventTap+0x104>
1829eb858: ldrb	w8, [x20, #0x50]
1829eb85c: cbz	w8, 0x1829eb948 <__ZL21update_tap_revocationP11CGXEventTap+0x170>
1829eb860: strb	wzr, [x20, #0x50]
1829eb864: strb	wzr, [x20, #0x53]
1829eb868: stp	xzr, xzr, [x20, #0xd8]
1829eb86c: ldr	w8, [x20, #0x3c]
1829eb870: stp	w8, w8, [x20, #0x40]
1829eb874: str	xzr, [x20, #0xe8]
1829eb878: str	wzr, [x20, #0xf0]
1829eb87c: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
1829eb880: ldr	x21, [x8, #0xf68]
1829eb884: mov	x0, x21
1829eb888: mov	w1, #0x0                ; =0
1829eb88c: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
1829eb890: cbz	w0, 0x1829eb948 <__ZL21update_tap_revocationP11CGXEventTap+0x170>
1829eb894: ldr	w8, [x20, #0x20]
1829eb898: ldr	x9, [x20, #0x98]
1829eb89c: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1829eb8a0: ldr	d0, [x10, #0x1d0]
1829eb8a4: str	s0, [sp]
1829eb8a8: str	w8, [sp, #0x4]
1829eb8ac: mov	w8, #0x400              ; =1024
1829eb8b0: strh	w8, [sp, #0x8]
1829eb8b4: stur	w9, [sp, #0xa]
1829eb8b8: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1829eb8bc: add	x0, x0, #0x0
1829eb8c0: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
1829eb8c4: add	x3, x3, #0x642
1829eb8c8: b	0x1829eb934 <__ZL21update_tap_revocationP11CGXEventTap+0x15c>
1829eb8cc: ldrb	w8, [x20, #0x50]
1829eb8d0: tbnz	w8, #0x0, 0x1829eb948 <__ZL21update_tap_revocationP11CGXEventTap+0x170>
1829eb8d4: mov	w8, #0x1                ; =1
1829eb8d8: strb	w8, [x20, #0x50]
1829eb8dc: mov	x0, x20
1829eb8e0: bl	0x1829ee3b8 <__ZL17flush_to_next_tapP11CGXEventTap>
1829eb8e4: str	xzr, [x20, #0xd0]
1829eb8e8: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
1829eb8ec: ldr	x21, [x8, #0xf68]
1829eb8f0: mov	x0, x21
1829eb8f4: mov	w1, #0x0                ; =0
1829eb8f8: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
1829eb8fc: cbz	w0, 0x1829eb948 <__ZL21update_tap_revocationP11CGXEventTap+0x170>
1829eb900: ldr	w8, [x20, #0x20]
1829eb904: ldr	x9, [x20, #0x98]
1829eb908: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1829eb90c: ldr	d0, [x10, #0x1d0]
1829eb910: str	s0, [sp]
1829eb914: str	w8, [sp, #0x4]
1829eb918: mov	w8, #0x400              ; =1024
1829eb91c: strh	w8, [sp, #0x8]
1829eb920: stur	w9, [sp, #0xa]
1829eb924: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1829eb928: add	x0, x0, #0x0
1829eb92c: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
1829eb930: add	x3, x3, #0x5f7
1829eb934: mov	x4, sp
1829eb938: mov	x1, x21
1829eb93c: mov	w2, #0x0                ; =0
1829eb940: mov	w5, #0xe                ; =14
1829eb944: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342fb0>
1829eb948: ldr	x8, [sp, #0x28]
1829eb94c: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1829eb950: ldr	x9, [x9, #0x5c8]
1829eb954: ldr	x9, [x9]
1829eb958: cmp	x9, x8
1829eb95c: b.ne	0x1829eb978 <__ZL21update_tap_revocationP11CGXEventTap+0x1a0>
1829eb960: mov	x0, x19
1829eb964: ldp	x29, x30, [sp, #0x50]
1829eb968: ldp	x20, x19, [sp, #0x40]
1829eb96c: ldp	x22, x21, [sp, #0x30]
1829eb970: add	sp, sp, #0x60
1829eb974: retab
1829eb978: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
