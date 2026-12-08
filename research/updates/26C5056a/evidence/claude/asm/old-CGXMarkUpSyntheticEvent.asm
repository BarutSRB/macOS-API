; 27.3-26C5047e-arm64e SkyLight _CGXMarkUpSyntheticEvent
; LC_FUNCTION_STARTS interval [0x18288f368,0x18288f5b4) size 588
18288f368: pacibsp
18288f36c: sub	sp, sp, #0xb0
18288f370: stp	x24, x23, [sp, #0x70]
18288f374: stp	x22, x21, [sp, #0x80]
18288f378: stp	x20, x19, [sp, #0x90]
18288f37c: stp	x29, x30, [sp, #0xa0]
18288f380: add	x29, sp, #0xa0
18288f384: mov	x19, x0
18288f388: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
18288f38c: ldr	x8, [x8, #0x5c8]
18288f390: ldr	x8, [x8]
18288f394: stur	x8, [x29, #-0x38]
18288f398: adrp	x20, 0x1eb1ee000 <_gIdleQueue+0x60>
18288f39c: ldr	x8, [x20, #0x448]
18288f3a0: cbz	x8, 0x18288f3b0 <_CGXMarkUpSyntheticEvent+0x48>
18288f3a4: ldr	w9, [x8, #0x4]
18288f3a8: cmp	w9, #0x33
18288f3ac: b.hi	0x18288f3cc <_CGXMarkUpSyntheticEvent+0x64>
18288f3b0: mov	w21, #0x1               ; =1
18288f3b4: cbz	x8, 0x18288f3c4 <_CGXMarkUpSyntheticEvent+0x5c>
18288f3b8: ldr	w9, [x8, #0x4]
18288f3bc: cmp	w9, #0x34
18288f3c0: b.hs	0x18288f448 <_CGXMarkUpSyntheticEvent+0xe0>
18288f3c4: cbnz	x19, 0x18288f538 <_CGXMarkUpSyntheticEvent+0x1d0>
18288f3c8: b	0x18288f550 <_CGXMarkUpSyntheticEvent+0x1e8>
18288f3cc: ldur	q0, [x8, #0x14]
18288f3d0: ldur	q1, [x8, #0x24]
18288f3d4: stp	q0, q1, [sp, #0x40]
18288f3d8: add	x0, sp, #0x40
18288f3dc: bl	0x182738748 <_WSAuditTokenGetPostEventsPermissionLevel>
18288f3e0: cmp	w0, #0x2
18288f3e4: cset	w21, ne
18288f3e8: b.ne	0x18288f5a4 <_CGXMarkUpSyntheticEvent+0x23c>
18288f3ec: ldr	w8, [x19, #0x54]
18288f3f0: tbz	w8, #0x2, 0x18288f5a4 <_CGXMarkUpSyntheticEvent+0x23c>
18288f3f4: ldr	x8, [x19, #0xe0]
18288f3f8: cbz	x8, 0x18288f574 <_CGXMarkUpSyntheticEvent+0x20c>
18288f3fc: ldr	x0, [x8, #0x80]
18288f400: str	xzr, [x8, #0x80]
18288f404: cbz	x0, 0x18288f574 <_CGXMarkUpSyntheticEvent+0x20c>
18288f408: ldur	x8, [x29, #-0x38]
18288f40c: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
18288f410: ldr	x9, [x9, #0x5c8]
18288f414: ldr	x9, [x9]
18288f418: cmp	x9, x8
18288f41c: b.ne	0x18288f5b0 <_CGXMarkUpSyntheticEvent+0x248>
18288f420: ldp	x29, x30, [sp, #0xa0]
18288f424: ldp	x20, x19, [sp, #0x90]
18288f428: ldp	x22, x21, [sp, #0x80]
18288f42c: ldp	x24, x23, [sp, #0x70]
18288f430: add	sp, sp, #0xb0
18288f434: autibsp
18288f438: eor	x16, x30, x30, lsl #1
18288f43c: tbz	x16, #0x3e, 0x18288f444 <_CGXMarkUpSyntheticEvent+0xdc>
18288f440: brk	#0xc471
18288f444: b	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
18288f448: ldur	q0, [x8, #0x14]
18288f44c: fmov	x9, d0
18288f450: mov.d	x10, v0[1]
18288f454: mov.16b	v2, v0
18288f458: str	q0, [sp, #0x10]
18288f45c: extr	x10, x10, x9, #0x20
18288f460: lsr	x23, x9, #32
18288f464: fmov	d0, x10
18288f468: str	q0, [sp]
18288f46c: ldr	w22, [x8, #0x30]
18288f470: ldur	q0, [x8, #0x24]
18288f474: ldr	d1, [x8, #0x20]
18288f478: stp	q1, q0, [sp, #0x20]
18288f47c: stp	q2, q0, [sp, #0x40]
18288f480: add	x1, sp, #0x40
18288f484: mov	x0, x19
18288f488: bl	0x18270ff18 <_SLSEventRecordSetAuditToken>
18288f48c: ldp	q0, q2, [sp, #0x10]
18288f490: ldr	q1, [sp]
18288f494: mov.d	v1[1], v2[0]
18288f498: str	s0, [sp, #0x40]
18288f49c: stur	q1, [sp, #0x44]
18288f4a0: ldr	q0, [sp, #0x30]
18288f4a4: ext.16b	v0, v0, v0, #0x4
18288f4a8: stur	d0, [sp, #0x54]
18288f4ac: str	w22, [sp, #0x5c]
18288f4b0: add	x24, sp, #0x40
18288f4b4: add	x0, sp, #0x40
18288f4b8: bl	0x188080ab0 <_objc_msgSend$zeroingContainer+0x534daf0>
18288f4bc: add	x8, x24, #0x8
18288f4c0: ldp	q0, q1, [sp, #0x10]
18288f4c4: st1.s	{ v0 }[2], [x8]
18288f4c8: str	w0, [x19, #0x4c]
18288f4cc: str	s0, [sp, #0x40]
18288f4d0: str	w23, [sp, #0x44]
18288f4d4: ldr	q0, [sp, #0x30]
18288f4d8: ext.16b	v0, v1, v0, #0xc
18288f4dc: mov.d	v0[0], v1[0]
18288f4e0: stur	q0, [sp, #0x4c]
18288f4e4: str	w22, [sp, #0x5c]
18288f4e8: add	x0, sp, #0x40
18288f4ec: bl	0x188080aa0 <_objc_msgSend$zeroingContainer+0x534dae0>
18288f4f0: ldp	q2, q1, [sp, #0x10]
18288f4f4: uzp1.4s	v0, v2, v2
18288f4f8: ext.16b	v0, v0, v1, #0xc
18288f4fc: ldr	q1, [sp, #0x30]
18288f500: mov.s	v0[3], v1[1]
18288f504: str	w0, [x19, #0x50]
18288f508: str	s2, [sp, #0x40]
18288f50c: str	w23, [sp, #0x44]
18288f510: stur	q0, [sp, #0x48]
18288f514: add	x8, x24, #0x18
18288f518: st1.s	{ v1 }[2], [x8]
18288f51c: str	w22, [sp, #0x5c]
18288f520: add	x0, sp, #0x40
18288f524: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534dac0>
18288f528: str	w0, [x19, #0x48]
18288f52c: ldr	w8, [x19, #0x54]
18288f530: orr	w8, w8, #0x4
18288f534: str	w8, [x19, #0x54]
18288f538: ldr	x8, [x19, #0xe0]
18288f53c: cbz	x8, 0x18288f550 <_CGXMarkUpSyntheticEvent+0x1e8>
18288f540: ldr	x0, [x8, #0x80]
18288f544: str	xzr, [x8, #0x80]
18288f548: cbz	x0, 0x18288f550 <_CGXMarkUpSyntheticEvent+0x1e8>
18288f54c: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
18288f550: cbz	w21, 0x18288f574 <_CGXMarkUpSyntheticEvent+0x20c>
18288f554: ldr	x8, [x20, #0x448]
18288f558: cbz	x8, 0x18288f574 <_CGXMarkUpSyntheticEvent+0x20c>
18288f55c: ldr	w9, [x8, #0x4]
18288f560: cmp	w9, #0x34
18288f564: b.lo	0x18288f574 <_CGXMarkUpSyntheticEvent+0x20c>
18288f568: ldur	q0, [x8, #0x14]
18288f56c: ldur	q1, [x8, #0x24]
18288f570: stp	q0, q1, [x19, #0xf0]
18288f574: ldur	x8, [x29, #-0x38]
18288f578: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
18288f57c: ldr	x9, [x9, #0x5c8]
18288f580: ldr	x9, [x9]
18288f584: cmp	x9, x8
18288f588: b.ne	0x18288f5b0 <_CGXMarkUpSyntheticEvent+0x248>
18288f58c: ldp	x29, x30, [sp, #0xa0]
18288f590: ldp	x20, x19, [sp, #0x90]
18288f594: ldp	x22, x21, [sp, #0x80]
18288f598: ldp	x24, x23, [sp, #0x70]
18288f59c: add	sp, sp, #0xb0
18288f5a0: retab
18288f5a4: ldr	x8, [x20, #0x448]
18288f5a8: cbnz	x8, 0x18288f3b8 <_CGXMarkUpSyntheticEvent+0x50>
18288f5ac: b	0x18288f3c4 <_CGXMarkUpSyntheticEvent+0x5c>
18288f5b0: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
