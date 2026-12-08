; 27.3-26C5056a-arm64e SkyLight _CGXMarkUpSyntheticEvent
; LC_FUNCTION_STARTS interval [0x18288f758,0x18288f96c) size 532
18288f758: pacibsp
18288f75c: sub	sp, sp, #0xb0
18288f760: stp	x24, x23, [sp, #0x70]
18288f764: stp	x22, x21, [sp, #0x80]
18288f768: stp	x20, x19, [sp, #0x90]
18288f76c: stp	x29, x30, [sp, #0xa0]
18288f770: add	x29, sp, #0xa0
18288f774: mov	x19, x0
18288f778: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18288f77c: ldr	x8, [x8, #0x5f0]
18288f780: ldr	x8, [x8]
18288f784: stur	x8, [x29, #-0x38]
18288f788: adrp	x21, 0x1eb1ee000 <_gIdleQueue+0x60>
18288f78c: ldr	x8, [x21, #0x438]
18288f790: cbz	x8, 0x18288f7a0 <_CGXMarkUpSyntheticEvent+0x48>
18288f794: ldr	w9, [x8, #0x4]
18288f798: cmp	w9, #0x34
18288f79c: b.hs	0x18288f7a8 <_CGXMarkUpSyntheticEvent+0x50>
18288f7a0: mov	w20, #0x0               ; =0
18288f7a4: b	0x18288f7c0 <_CGXMarkUpSyntheticEvent+0x68>
18288f7a8: ldur	q0, [x8, #0x14]
18288f7ac: ldur	q1, [x8, #0x24]
18288f7b0: stp	q0, q1, [sp, #0x40]
18288f7b4: add	x0, sp, #0x40
18288f7b8: bl	0x182738484 <_WSAuditTokenGetPostEventsPermissionLevel>
18288f7bc: mov	x20, x0
18288f7c0: cmp	w20, #0x4
18288f7c4: ccmp	w20, #0x2, #0x4, ne
18288f7c8: b.ne	0x18288f7d4 <_CGXMarkUpSyntheticEvent+0x7c>
18288f7cc: ldr	w8, [x19, #0x54]
18288f7d0: tbnz	w8, #0x2, 0x18288f8d8 <_CGXMarkUpSyntheticEvent+0x180>
18288f7d4: ldr	x8, [x21, #0x438]
18288f7d8: cbz	x8, 0x18288f8d8 <_CGXMarkUpSyntheticEvent+0x180>
18288f7dc: ldr	w9, [x8, #0x4]
18288f7e0: cmp	w9, #0x34
18288f7e4: b.lo	0x18288f8d8 <_CGXMarkUpSyntheticEvent+0x180>
18288f7e8: ldur	q0, [x8, #0x14]
18288f7ec: fmov	x9, d0
18288f7f0: mov.d	x10, v0[1]
18288f7f4: mov.16b	v2, v0
18288f7f8: str	q0, [sp, #0x10]
18288f7fc: extr	x10, x10, x9, #0x20
18288f800: lsr	x23, x9, #32
18288f804: fmov	d0, x10
18288f808: str	q0, [sp]
18288f80c: ldr	w22, [x8, #0x30]
18288f810: ldur	q0, [x8, #0x24]
18288f814: ldr	d1, [x8, #0x20]
18288f818: stp	q1, q0, [sp, #0x20]
18288f81c: stp	q2, q0, [sp, #0x40]
18288f820: add	x1, sp, #0x40
18288f824: mov	x0, x19
18288f828: bl	0x18270fbd4 <_SLSEventRecordSetAuditToken>
18288f82c: ldp	q0, q2, [sp, #0x10]
18288f830: ldr	q1, [sp]
18288f834: mov.d	v1[1], v2[0]
18288f838: str	s0, [sp, #0x40]
18288f83c: stur	q1, [sp, #0x44]
18288f840: ldr	q0, [sp, #0x30]
18288f844: ext.16b	v0, v0, v0, #0x4
18288f848: stur	d0, [sp, #0x54]
18288f84c: str	w22, [sp, #0x5c]
18288f850: add	x24, sp, #0x40
18288f854: add	x0, sp, #0x40
18288f858: bl	0x188080ab0 <_objc_msgSend$zeroingContainer+0x534d2b0>
18288f85c: add	x8, x24, #0x8
18288f860: ldp	q0, q1, [sp, #0x10]
18288f864: st1.s	{ v0 }[2], [x8]
18288f868: str	w0, [x19, #0x4c]
18288f86c: str	s0, [sp, #0x40]
18288f870: str	w23, [sp, #0x44]
18288f874: ldr	q0, [sp, #0x30]
18288f878: ext.16b	v0, v1, v0, #0xc
18288f87c: mov.d	v0[0], v1[0]
18288f880: stur	q0, [sp, #0x4c]
18288f884: str	w22, [sp, #0x5c]
18288f888: add	x0, sp, #0x40
18288f88c: bl	0x188080aa0 <_objc_msgSend$zeroingContainer+0x534d2a0>
18288f890: ldp	q2, q1, [sp, #0x10]
18288f894: uzp1.4s	v0, v2, v2
18288f898: ext.16b	v0, v0, v1, #0xc
18288f89c: ldr	q1, [sp, #0x30]
18288f8a0: mov.s	v0[3], v1[1]
18288f8a4: str	w0, [x19, #0x50]
18288f8a8: str	s2, [sp, #0x40]
18288f8ac: str	w23, [sp, #0x44]
18288f8b0: stur	q0, [sp, #0x48]
18288f8b4: add	x8, x24, #0x18
18288f8b8: st1.s	{ v1 }[2], [x8]
18288f8bc: str	w22, [sp, #0x5c]
18288f8c0: add	x0, sp, #0x40
18288f8c4: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
18288f8c8: str	w0, [x19, #0x48]
18288f8cc: ldr	w8, [x19, #0x54]
18288f8d0: orr	w8, w8, #0x4
18288f8d4: str	w8, [x19, #0x54]
18288f8d8: ldr	x8, [x19, #0xe0]
18288f8dc: cbz	x8, 0x18288f8f0 <_CGXMarkUpSyntheticEvent+0x198>
18288f8e0: ldr	x0, [x8, #0x80]
18288f8e4: str	xzr, [x8, #0x80]
18288f8e8: cbz	x0, 0x18288f8f0 <_CGXMarkUpSyntheticEvent+0x198>
18288f8ec: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x533ff80>
18288f8f0: ldr	x8, [x21, #0x438]
18288f8f4: cbz	x8, 0x18288f938 <_CGXMarkUpSyntheticEvent+0x1e0>
18288f8f8: ldr	w9, [x8, #0x4]
18288f8fc: cmp	w9, #0x34
18288f900: b.lo	0x18288f938 <_CGXMarkUpSyntheticEvent+0x1e0>
18288f904: cmp	w20, #0x4
18288f908: b.eq	0x18288f914 <_CGXMarkUpSyntheticEvent+0x1bc>
18288f90c: cmp	w20, #0x2
18288f910: b.ne	0x18288f924 <_CGXMarkUpSyntheticEvent+0x1cc>
18288f914: cmp	w20, #0x2
18288f918: b.ne	0x18288f938 <_CGXMarkUpSyntheticEvent+0x1e0>
18288f91c: mov	w9, #0x2                ; =2
18288f920: b	0x18288f928 <_CGXMarkUpSyntheticEvent+0x1d0>
18288f924: mov	w9, #0x1                ; =1
18288f928: ldur	q0, [x8, #0x14]
18288f92c: ldur	q1, [x8, #0x24]
18288f930: stp	q0, q1, [x19, #0xf0]
18288f934: strb	w9, [x19, #0x110]
18288f938: ldur	x8, [x29, #-0x38]
18288f93c: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18288f940: ldr	x9, [x9, #0x5f0]
18288f944: ldr	x9, [x9]
18288f948: cmp	x9, x8
18288f94c: b.ne	0x18288f968 <_CGXMarkUpSyntheticEvent+0x210>
18288f950: ldp	x29, x30, [sp, #0xa0]
18288f954: ldp	x20, x19, [sp, #0x90]
18288f958: ldp	x22, x21, [sp, #0x80]
18288f95c: ldp	x24, x23, [sp, #0x70]
18288f960: add	sp, sp, #0xb0
18288f964: retab
18288f968: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
