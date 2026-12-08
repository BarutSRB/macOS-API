; 27.3-26C5047e-arm64e SkyLight _PKGEventsProposeWindowDragMovement
; LC_FUNCTION_STARTS interval [0x1828b62ec,0x1828b7134) size 3656
1828b62ec: pacibsp
1828b62f0: stp	d15, d14, [sp, #-0xa0]!
1828b62f4: stp	d13, d12, [sp, #0x10]
1828b62f8: stp	d11, d10, [sp, #0x20]
1828b62fc: stp	d9, d8, [sp, #0x30]
1828b6300: stp	x28, x27, [sp, #0x40]
1828b6304: stp	x26, x25, [sp, #0x50]
1828b6308: stp	x24, x23, [sp, #0x60]
1828b630c: stp	x22, x21, [sp, #0x70]
1828b6310: stp	x20, x19, [sp, #0x80]
1828b6314: stp	x29, x30, [sp, #0x90]
1828b6318: add	x29, sp, #0x90
1828b631c: sub	sp, sp, #0x210
1828b6320: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b6324: ldr	x8, [x8, #0x5c8]
1828b6328: ldr	x8, [x8]
1828b632c: stur	x8, [x29, #-0xa0]
1828b6330: cbz	x0, 0x1828b70b8 <_PKGEventsProposeWindowDragMovement+0xdcc>
1828b6334: mov	x26, x3
1828b6338: mov	x21, x2
1828b633c: mov.16b	v8, v4
1828b6340: mov	x19, x1
1828b6344: mov.16b	v13, v3
1828b6348: mov.16b	v9, v2
1828b634c: mov.16b	v10, v1
1828b6350: mov.16b	v11, v0
1828b6354: mov	x22, x0
1828b6358: adrp	x28, 0x1eb1ef000 <__ZZ20SLSDFRSetDimmingStepE4once>
1828b635c: ldr	x8, [x28, #0x8c0]
1828b6360: stp	q6, q5, [sp, #0xc0]
1828b6364: cbz	x8, 0x1828b6378 <_PKGEventsProposeWindowDragMovement+0x8c>
1828b6368: ldr	x8, [x8, #0x20]
1828b636c: cbz	x8, 0x1828b6378 <_PKGEventsProposeWindowDragMovement+0x8c>
1828b6370: ldr	x23, [x8, #0xd8]
1828b6374: b	0x1828b637c <_PKGEventsProposeWindowDragMovement+0x90>
1828b6378: mov	x23, #0x0               ; =0
1828b637c: ldr	w0, [x22]
1828b6380: adrp	x1, 0x182c9d000 <__ZL26hid_usb_apple_2_adb_keymap+0x1dc80>
1828b6384: add	x1, x1, #0x119
1828b6388: bl	0x1828355f8 <__ZN2WS9Telemetry8Packages10WindowDragEjPKc>
1828b638c: str	d8, [x23, #0x358]
1828b6390: mov.16b	v0, v9
1828b6394: mov.16b	v1, v13
1828b6398: bl	0x182b183cc <_PKGDisplayBestMatchingPoint>
1828b639c: mov	x25, x0
1828b63a0: cbz	x0, 0x1828b63b8 <_PKGEventsProposeWindowDragMovement+0xcc>
1828b63a4: mov	x0, x25
1828b63a8: bl	0x1827cf964 <__ZL31managed_display_for_pkg_displayPK10PKGDisplay>
1828b63ac: cbz	x0, 0x1828b63b8 <_PKGEventsProposeWindowDragMovement+0xcc>
1828b63b0: ldr	x24, [x0, #0x40]
1828b63b4: b	0x1828b63bc <_PKGEventsProposeWindowDragMovement+0xd0>
1828b63b8: mov	x24, #0x0               ; =0
1828b63bc: mov	x0, x22
1828b63c0: bl	0x182958b20 <_WSCurrentUntransformedWindowBounds>
1828b63c4: stp	d0, d1, [sp, #0x98]
1828b63c8: mov.16b	v4, v2
1828b63cc: mov.16b	v5, v3
1828b63d0: ldrb	w1, [x23, #0xc4]
1828b63d4: mov	x0, x22
1828b63d8: mov.16b	v0, v9
1828b63dc: mov.16b	v1, v13
1828b63e0: ldp	q3, q2, [sp, #0xc0]
1828b63e4: stp	d5, d4, [sp, #0xe0]
1828b63e8: mov	x2, x23
1828b63ec: bl	0x1828b3f1c <__ZL58_addDraggedWindowToDragSpaceAndUpdateFadeEffectAsNecessaryP9CGXWindow7CGPointb6CGRectP21CGXSessionPackageData>
1828b63f0: ldr	x8, [x22, #0x208]
1828b63f4: stp	d10, d8, [sp, #0x78]
1828b63f8: str	d11, [sp, #0x70]
1828b63fc: cbz	x8, 0x1828b64a0 <_PKGEventsProposeWindowDragMovement+0x1b4>
1828b6400: ldp	q1, q0, [sp, #0xc0]
1828b6404: mov.d	v0[1], v1[0]
1828b6408: frinta.2d	v0, v0
1828b640c: ldr	w8, [x22, #0x20]
1828b6410: str	q0, [sp, #0xd0]
1828b6414: mov	d12, v0[1]
1828b6418: cmp	w8, #0x18
1828b641c: b.gt	0x1828b702c <_PKGEventsProposeWindowDragMovement+0xd40>
1828b6420: adrp	x25, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b6424: ldrb	w8, [x25, #0xcf8]
1828b6428: tbnz	w8, #0x0, 0x1828b643c <_PKGEventsProposeWindowDragMovement+0x150>
1828b642c: mov	w8, #0x1                ; =1
1828b6430: strb	w8, [x25, #0xcf8]
1828b6434: mov	x0, #0x0                ; =0
1828b6438: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b643c: ldr	x8, [x28, #0x8c0]
1828b6440: mov	w20, #0x1               ; =1
1828b6444: adrp	x27, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b6448: ldrb	w9, [x27, #0xcc8]
1828b644c: tbz	w9, #0x5, 0x1828b6470 <_PKGEventsProposeWindowDragMovement+0x184>
1828b6450: cbz	x8, 0x1828b6470 <_PKGEventsProposeWindowDragMovement+0x184>
1828b6454: ldr	x9, [x8, #0x20]
1828b6458: cbz	x9, 0x1828b6470 <_PKGEventsProposeWindowDragMovement+0x184>
1828b645c: ldr	x9, [x9, #0xd0]
1828b6460: cbz	x9, 0x1828b6470 <_PKGEventsProposeWindowDragMovement+0x184>
1828b6464: ldrb	w9, [x9, #0x9e]
1828b6468: tst	w9, #0x8
1828b646c: cset	w20, eq
1828b6470: ldp	d0, d1, [sp, #0xe0]
1828b6474: stp	d1, d0, [sp, #0x100]
1828b6478: ldr	q0, [sp, #0xd0]
1828b647c: frinta	d10, d0
1828b6480: frinta	d8, d12
1828b6484: stp	d10, d8, [sp, #0xf0]
1828b6488: str	w26, [sp, #0x5c]
1828b648c: cbz	x8, 0x1828b64c8 <_PKGEventsProposeWindowDragMovement+0x1dc>
1828b6490: ldr	x8, [x8, #0x20]
1828b6494: cbz	x8, 0x1828b64c8 <_PKGEventsProposeWindowDragMovement+0x1dc>
1828b6498: ldr	x26, [x8, #0xd8]
1828b649c: b	0x1828b64cc <_PKGEventsProposeWindowDragMovement+0x1e0>
1828b64a0: bl	0x182bc26c8 <_PKGWindowInteractionDebugGetDragAlignment>
1828b64a4: ldp	q1, q0, [sp, #0xc0]
1828b64a8: mov.d	v0[1], v1[0]
1828b64ac: cmp	w0, #0x1
1828b64b0: b.eq	0x1828b65ac <_PKGEventsProposeWindowDragMovement+0x2c0>
1828b64b4: cbnz	w0, 0x1828b640c <_PKGEventsProposeWindowDragMovement+0x120>
1828b64b8: fcvtn	v0.2s, v0.2d
1828b64bc: frintm.2s	v0, v0
1828b64c0: fcvtl	v0.2d, v0.2s
1828b64c4: b	0x1828b640c <_PKGEventsProposeWindowDragMovement+0x120>
1828b64c8: mov	x26, #0x0               ; =0
1828b64cc: ldrb	w8, [x25, #0xcf8]
1828b64d0: tbnz	w8, #0x0, 0x1828b64e4 <_PKGEventsProposeWindowDragMovement+0x1f8>
1828b64d4: mov	w8, #0x1                ; =1
1828b64d8: strb	w8, [x25, #0xcf8]
1828b64dc: mov	x0, #0x0                ; =0
1828b64e0: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b64e4: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b64e8: ldrb	w8, [x8, #0xc88]
1828b64ec: mov.16b	v0, v8
1828b64f0: mov.16b	v1, v10
1828b64f4: cmp	w8, #0x1
1828b64f8: stp	d13, d9, [sp, #0x60]
1828b64fc: b.ne	0x1828b6968 <_PKGEventsProposeWindowDragMovement+0x67c>
1828b6500: ldr	x0, [x26, #0x340]
1828b6504: mov.16b	v0, v8
1828b6508: mov.16b	v1, v10
1828b650c: cbz	x0, 0x1828b6968 <_PKGEventsProposeWindowDragMovement+0x67c>
1828b6510: ucvtf	d0, x19
1828b6514: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6518: ldr	d1, [x8, #0x378]
1828b651c: fdiv	d2, d0, d1
1828b6520: mov.16b	v0, v9
1828b6524: mov.16b	v1, v13
1828b6528: bl	0x182770d7c <_SLSSnappingInfoAddMovement>
1828b652c: cbz	w20, 0x1828b6538 <_PKGEventsProposeWindowDragMovement+0x24c>
1828b6530: ldr	x8, [x26, #0xe8]
1828b6534: cbz	x8, 0x1828b65e4 <_PKGEventsProposeWindowDragMovement+0x2f8>
1828b6538: ldrb	w8, [x25, #0xcf8]
1828b653c: tbnz	w8, #0x0, 0x1828b6550 <_PKGEventsProposeWindowDragMovement+0x264>
1828b6540: mov	w8, #0x1                ; =1
1828b6544: strb	w8, [x25, #0xcf8]
1828b6548: mov	x0, #0x0                ; =0
1828b654c: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b6550: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b6554: ldrb	w8, [x8, #0xc89]
1828b6558: cmp	w8, #0x1
1828b655c: b.ne	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6560: ldr	x8, [x26, #0xe8]
1828b6564: cbz	x8, 0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6568: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
1828b656c: ldr	x25, [x8, #0xf68]
1828b6570: mov	x0, x25
1828b6574: mov	w1, #0x0                ; =0
1828b6578: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
1828b657c: cbz	w0, 0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6580: strh	wzr, [sp, #0x150]
1828b6584: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6588: add	x0, x0, #0x0
1828b658c: adrp	x3, 0x182cf6000 <_xpc_uint64_get_value+0x182cf6000>
1828b6590: add	x3, x3, #0xc1d
1828b6594: add	x4, sp, #0x150
1828b6598: mov	x1, x25
1828b659c: mov	w2, #0x0                ; =0
1828b65a0: mov	w5, #0x2                ; =2
1828b65a4: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342fb0>
1828b65a8: b	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b65ac: str	q0, [sp, #0xd0]
1828b65b0: mov	x0, x25
1828b65b4: bl	0x182b1a428 <_PKGDisplayGetResolution>
1828b65b8: fcmp	s0, #0.0
1828b65bc: b.le	0x1828b65dc <_PKGEventsProposeWindowDragMovement+0x2f0>
1828b65c0: fcvt	d0, s0
1828b65c4: dup.2d	v1, v0[0]
1828b65c8: ldr	q2, [sp, #0xd0]
1828b65cc: fmul.2d	v0, v2, v0[0]
1828b65d0: frinta.2d	v0, v0
1828b65d4: fdiv.2d	v0, v0, v1
1828b65d8: b	0x1828b640c <_PKGEventsProposeWindowDragMovement+0x120>
1828b65dc: ldr	q0, [sp, #0xd0]
1828b65e0: b	0x1828b640c <_PKGEventsProposeWindowDragMovement+0x120>
1828b65e4: ldr	x0, [x26, #0x340]
1828b65e8: cbz	x0, 0x1828b65f4 <_PKGEventsProposeWindowDragMovement+0x308>
1828b65ec: ldr	x20, [x0, #0x10]
1828b65f0: b	0x1828b65f8 <_PKGEventsProposeWindowDragMovement+0x30c>
1828b65f4: mov	x20, #0x0               ; =0
1828b65f8: add	x1, sp, #0xf0
1828b65fc: ldp	d0, d1, [sp, #0x98]
1828b6600: ldp	d3, d2, [sp, #0xe0]
1828b6604: mov	w2, #0xf                ; =15
1828b6608: bl	0x182770664 <__ZL41_CGSnappingInfoSnapOriginWithFrameOnEdgesP14CGSnappingInfo6CGRectPS1_m>
1828b660c: ldrb	w8, [x25, #0xcf8]
1828b6610: tbnz	w8, #0x0, 0x1828b6624 <_PKGEventsProposeWindowDragMovement+0x338>
1828b6614: mov	w8, #0x1                ; =1
1828b6618: strb	w8, [x25, #0xcf8]
1828b661c: mov	x0, #0x0                ; =0
1828b6620: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b6624: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b6628: ldrb	w8, [x8, #0xcc9]
1828b662c: ldr	d13, [sp, #0x60]
1828b6630: tbz	w8, #0x0, 0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6634: ldr	x8, [x28, #0x8c0]
1828b6638: ldr	x8, [x8, #0x20]
1828b663c: ldr	x8, [x8, #0xd8]
1828b6640: ldr	x9, [x8, #0x340]
1828b6644: cbz	x9, 0x1828b6654 <_PKGEventsProposeWindowDragMovement+0x368>
1828b6648: ldr	x9, [x9, #0x10]
1828b664c: mvn	x9, x9
1828b6650: b	0x1828b6658 <_PKGEventsProposeWindowDragMovement+0x36c>
1828b6654: mov	x9, #-0x1               ; =-1
1828b6658: ands	x20, x20, x9
1828b665c: b.eq	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6660: ldr	d11, [x8, #0x350]
1828b6664: adrp	x10, 0x1e0184000 <_objc_msgSend$zeroingContainer+0x5d451040>
1828b6668: ldr	x10, [x10, #0xaf0]
1828b666c: ldr	d9, [x10, #0x8]
1828b6670: mov	w9, #0x5                ; =5
1828b6674: tst	x20, x9
1828b6678: b.eq	0x1828b66b4 <_PKGEventsProposeWindowDragMovement+0x3c8>
1828b667c: ldr	d0, [x8, #0x348]
1828b6680: ldr	d1, [sp, #0x68]
1828b6684: fsub	d13, d1, d0
1828b6688: ldr	d0, [sp, #0x98]
1828b668c: fadd	d0, d0, d13
1828b6690: str	d0, [sp, #0xf0]
1828b6694: mov.16b	v0, v10
1828b6698: mov.16b	v1, v8
1828b669c: ldp	d3, d2, [sp, #0xe0]
1828b66a0: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534beb0>
1828b66a4: ldr	d1, [sp, #0xf0]
1828b66a8: fsub	d0, d0, d1
1828b66ac: fsub	d13, d0, d13
1828b66b0: b	0x1828b66b8 <_PKGEventsProposeWindowDragMovement+0x3cc>
1828b66b4: ldr	d13, [x10]
1828b66b8: mov	w8, #0xa                ; =10
1828b66bc: tst	x20, x8
1828b66c0: b.eq	0x1828b66f8 <_PKGEventsProposeWindowDragMovement+0x40c>
1828b66c4: ldr	d0, [sp, #0x60]
1828b66c8: fsub	d9, d0, d11
1828b66cc: ldr	d0, [sp, #0xa0]
1828b66d0: fadd	d0, d0, d9
1828b66d4: str	d0, [sp, #0xf8]
1828b66d8: mov.16b	v0, v10
1828b66dc: mov.16b	v1, v8
1828b66e0: ldp	d3, d2, [sp, #0xe0]
1828b66e4: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534bec0>
1828b66e8: add	x8, sp, #0xf0
1828b66ec: ldur	d1, [x8, #0x8]
1828b66f0: fsub	d0, d0, d1
1828b66f4: fsub	d9, d0, d9
1828b66f8: fcvt	s0, d13
1828b66fc: frintm	s0, s0
1828b6700: fcvt	s1, d9
1828b6704: frintm	s11, s1
1828b6708: fcmp	s0, #0.0
1828b670c: ldr	d13, [sp, #0x60]
1828b6710: b.ne	0x1828b671c <_PKGEventsProposeWindowDragMovement+0x430>
1828b6714: fcmp	s11, #0.0
1828b6718: b.eq	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b671c: fcvt	d13, s0
1828b6720: fcvt	d9, s11
1828b6724: fneg	d0, d13
1828b6728: fneg	d1, d9
1828b672c: ldr	x8, [x28, #0x8c0]
1828b6730: ldr	x8, [x8, #0x20]
1828b6734: ldr	x8, [x8, #0xd8]
1828b6738: ldr	x0, [x8, #0x468]
1828b673c: mov	w2, #0x0                ; =0
1828b6740: bl	0x188017c40 <_objc_msgSend$zeroingContainer+0x52e4c80>
1828b6744: ldrb	w8, [x25, #0xcf8]
1828b6748: tbz	w8, #0x0, 0x1828b6758 <_PKGEventsProposeWindowDragMovement+0x46c>
1828b674c: ldr	w8, [x27, #0xcc8]
1828b6750: tbnz	w8, #0x9, 0x1828b6794 <_PKGEventsProposeWindowDragMovement+0x4a8>
1828b6754: b	0x1828b67d4 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b6758: mov	w8, #0x1                ; =1
1828b675c: strb	w8, [x25, #0xcf8]
1828b6760: mov	x0, #0x0                ; =0
1828b6764: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b6768: ldrb	w9, [x25, #0xcf8]
1828b676c: ldr	w8, [x27, #0xcc8]
1828b6770: tbnz	w8, #0x9, 0x1828b677c <_PKGEventsProposeWindowDragMovement+0x490>
1828b6774: tbz	w9, #0x0, 0x1828b67c4 <_PKGEventsProposeWindowDragMovement+0x4d8>
1828b6778: b	0x1828b67d4 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b677c: tbnz	w9, #0x0, 0x1828b6794 <_PKGEventsProposeWindowDragMovement+0x4a8>
1828b6780: mov	w8, #0x1                ; =1
1828b6784: strb	w8, [x25, #0xcf8]
1828b6788: mov	x0, #0x0                ; =0
1828b678c: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b6790: ldr	w8, [x27, #0xcc8]
1828b6794: tbz	w8, #0xb, 0x1828b6870 <_PKGEventsProposeWindowDragMovement+0x584>
1828b6798: mov	x8, #-0x1               ; =-1
1828b679c: stp	x8, x8, [sp, #0x150]
1828b67a0: add	x0, sp, #0x150
1828b67a4: bl	0x18289173c <_CGXGetCurrentCursorLocation>
1828b67a8: ldp	d0, d1, [sp, #0xf0]
1828b67ac: ldp	d2, d3, [sp, #0x100]
1828b67b0: ldp	d4, d5, [sp, #0x150]
1828b67b4: bl	0x18807ede0 <_objc_msgSend$zeroingContainer+0x534be20>
1828b67b8: cbz	w0, 0x1828b6870 <_PKGEventsProposeWindowDragMovement+0x584>
1828b67bc: ldrb	w8, [x25, #0xcf8]
1828b67c0: tbnz	w8, #0x0, 0x1828b67d4 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b67c4: mov	w8, #0x1                ; =1
1828b67c8: strb	w8, [x25, #0xcf8]
1828b67cc: mov	x0, #0x0                ; =0
1828b67d0: bl	0x1829c0454 <_CGLoadSnappingPrefsFromDictionary>
1828b67d4: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x290>
1828b67d8: ldrb	w8, [x8, #0xc89]
1828b67dc: cmp	w8, #0x1
1828b67e0: ldr	d13, [sp, #0x60]
1828b67e4: b.ne	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b67e8: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
1828b67ec: ldr	x25, [x8, #0xf68]
1828b67f0: mov	x0, x25
1828b67f4: mov	w1, #0x0                ; =0
1828b67f8: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
1828b67fc: cbz	w0, 0x1828b6838 <_PKGEventsProposeWindowDragMovement+0x54c>
1828b6800: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6804: ldr	d0, [x8, #0xd8]
1828b6808: str	s0, [sp, #0x150]
1828b680c: add	x8, sp, #0x55
1828b6810: stur	d9, [x8, #0xff]
1828b6814: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6818: add	x0, x0, #0x0
1828b681c: adrp	x3, 0x182cf6000 <_xpc_uint64_get_value+0x182cf6000>
1828b6820: add	x3, x3, #0xc47
1828b6824: add	x4, sp, #0x150
1828b6828: mov	x1, x25
1828b682c: mov	w2, #0x0                ; =0
1828b6830: mov	w5, #0xc                ; =12
1828b6834: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342fb0>
1828b6838: mov	w8, #-0x3cea0000        ; =-1021968384
1828b683c: fmov	s0, w8
1828b6840: fcmp	s11, s0
1828b6844: b.pl	0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6848: mov	x0, x25
1828b684c: mov	w1, #0x0                ; =0
1828b6850: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
1828b6854: cbz	w0, 0x1828b6958 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6858: strh	wzr, [sp, #0x150]
1828b685c: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6860: add	x0, x0, #0x0
1828b6864: adrp	x3, 0x182cf6000 <_xpc_uint64_get_value+0x182cf6000>
1828b6868: add	x3, x3, #0xc90
1828b686c: b	0x1828b6594 <_PKGEventsProposeWindowDragMovement+0x2a8>
1828b6870: bl	0x182713470 <_PKGAnimationTransactionBegin>
1828b6874: ldr	w20, [x22]
1828b6878: mov	w0, #0x80               ; =128
1828b687c: mov	x1, x22
1828b6880: bl	0x182b30420 <_PKGWindowAnimationCreate>
1828b6884: add	x8, sp, #0x150
1828b6888: stp	xzr, x8, [sp, #0x150]
1828b688c: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6890: ldr	d0, [x9, #0xa58]
1828b6894: str	d0, [sp, #0x160]
1828b6898: add	x9, x8, #0x18
1828b689c: adrp	x16, 0x182c42000 <____ZL25SpatialConnectLibraryCorePPc_block_invoke.5719+0x4>
1828b68a0: add	x16, x16, #0x7ac
1828b68a4: pacia	x16, x9
1828b68a8: str	x16, [sp, #0x168]
1828b68ac: add	x9, x8, #0x20
1828b68b0: adrp	x16, 0x182c42000 <____ZL25SpatialConnectLibraryCorePPc_block_invoke.5719+0x4>
1828b68b4: add	x16, x16, #0x7b8
1828b68b8: pacia	x16, x9
1828b68bc: adrp	x9, 0x182c80000 <__ZL26hid_usb_apple_2_adb_keymap+0xc80>
1828b68c0: add	x9, x9, #0xa50
1828b68c4: stp	x16, x9, [sp, #0x170]
1828b68c8: adrp	x9, 0x1e0184000 <_objc_msgSend$zeroingContainer+0x5d451040>
1828b68cc: ldr	x9, [x9, #0xaf0]
1828b68d0: ldr	q0, [x9]
1828b68d4: str	q0, [sp, #0x180]
1828b68d8: add	x9, sp, #0x110
1828b68dc: adrp	x16, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b68e0: ldr	x16, [x16, #0x5a8]
1828b68e4: mov	x17, x9
1828b68e8: movk	x17, #0x6ae1, lsl #48
1828b68ec: pacda	x16, x17
1828b68f0: str	x16, [sp, #0x110]
1828b68f4: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b68f8: ldr	d0, [x10, #0x28]
1828b68fc: str	d0, [sp, #0x118]
1828b6900: add	x9, x9, #0x10
1828b6904: adrp	x16, 0x1828b9000 <__ZL12lmdownEvProc16CPSProcessSerNumP14SLSEventRecord>
1828b6908: add	x16, x16, #0xd70
1828b690c: pacia	x16, x9
1828b6910: adrp	x9, 0x1e2249000 <__ZL16PKGEventHandlers+0x80>
1828b6914: add	x9, x9, #0xe0
1828b6918: stp	x16, x9, [sp, #0x120]
1828b691c: str	w20, [sp, #0x148]
1828b6920: stp	d13, d9, [sp, #0x138]
1828b6924: str	x8, [sp, #0x130]
1828b6928: adrp	x3, 0x1e2264000 <___block_literal_global.9+0x18>
1828b692c: add	x3, x3, #0xc68
1828b6930: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6934: ldr	d0, [x8, #0x328]
1828b6938: add	x2, sp, #0x110
1828b693c: mov	w1, #0x3                ; =3
1828b6940: bl	0x182712f4c <_PKGAnimationPush>
1828b6944: bl	0x1827134bc <_PKGAnimationTransactionCommit>
1828b6948: add	x0, sp, #0x150
1828b694c: mov	w1, #0x8                ; =8
1828b6950: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5339060>
1828b6954: ldr	d13, [sp, #0x60]
1828b6958: ldr	d0, [sp, #0x68]
1828b695c: str	d0, [x26, #0x348]
1828b6960: str	d13, [x26, #0x350]
1828b6964: ldp	d1, d0, [sp, #0xf0]
1828b6968: fcmp	d1, d10
1828b696c: ldr	q2, [sp, #0xd0]
1828b6970: fcsel	d11, d1, d2, ne
1828b6974: fcmp	d0, d8
1828b6978: fcsel	d8, d0, d12, ne
1828b697c: ldr	x8, [x28, #0x8c0]
1828b6980: cbz	x8, 0x1828b69b0 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6984: ldr	x8, [x8, #0x20]
1828b6988: cbz	x8, 0x1828b69b0 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b698c: ldr	x8, [x8, #0xd8]
1828b6990: cbz	x8, 0x1828b69b0 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6994: ldr	x8, [x8, #0x228]
1828b6998: cbz	x8, 0x1828b69b0 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b699c: ldr	x8, [x8, #0x10]
1828b69a0: cmp	x8, #0x1
1828b69a4: cset	w8, eq
1828b69a8: str	w8, [sp, #0x58]
1828b69ac: b	0x1828b69b4 <_PKGEventsProposeWindowDragMovement+0x6c8>
1828b69b0: str	wzr, [sp, #0x58]
1828b69b4: mov	w0, #0x7                ; =7
1828b69b8: movk	w0, #0x1, lsl #16
1828b69bc: bl	0x1827cdddc <_PKGCopySpacesWithOptions>
1828b69c0: mov	x26, x0
1828b69c4: add	x8, sp, #0x150
1828b69c8: adrp	x16, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b69cc: ldr	x16, [x16, #0x5a8]
1828b69d0: mov	x17, x8
1828b69d4: movk	x17, #0x6ae1, lsl #48
1828b69d8: pacda	x16, x17
1828b69dc: str	x16, [sp, #0x150]
1828b69e0: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b69e4: ldr	d0, [x9, #0x68]
1828b69e8: str	d0, [sp, #0x158]
1828b69ec: add	x8, x8, #0x10
1828b69f0: adrp	x16, 0x1828ba000 <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb+0x194>
1828b69f4: add	x16, x16, #0x1e0
1828b69f8: pacia	x16, x8
1828b69fc: adrp	x8, 0x1e025a000 <___block_descriptor_48_e9_v16?0^v8l>
1828b6a00: add	x8, x8, #0x120
1828b6a04: stp	x16, x8, [sp, #0x160]
1828b6a08: str	x22, [sp, #0x170]
1828b6a0c: adrp	x16, 0x18283a000 <_WSCompositorCopySurface+0x74>
1828b6a10: add	x16, x16, #0x904
1828b6a14: paciza	x16
1828b6a18: mov	x1, x16
1828b6a1c: add	x2, sp, #0x150
1828b6a20: bl	0x18271c840 <_x_list_filter>
1828b6a24: mov	x25, x0
1828b6a28: cbz	x26, 0x1828b6a40 <_PKGEventsProposeWindowDragMovement+0x754>
1828b6a2c: ldr	x20, [x26, #0x8]
1828b6a30: mov	x0, x26
1828b6a34: bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x5339410>
1828b6a38: mov	x26, x20
1828b6a3c: cbnz	x20, 0x1828b6a2c <_PKGEventsProposeWindowDragMovement+0x740>
1828b6a40: sub	x8, x29, #0xc0
1828b6a44: stp	xzr, x8, [x29, #-0xc0]
1828b6a48: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6a4c: ldr	d9, [x8, #0x40]
1828b6a50: stur	d9, [x29, #-0xb0]
1828b6a54: mov	x8, #-0x5555555555555556 ; =-6148914691236517206
1828b6a58: stur	x8, [x29, #-0xa8]
1828b6a5c: ldr	x8, [x28, #0x8c0]
1828b6a60: adrp	x26, 0x1e2246000 <__ZZL31SLEventGetFieldDecodeDescriptorIN3SLS15TokenizedCoding5TokenILNS1_7VersionE3EEENS1_16VersionedDecoderILS3_3EEEEPK28SLEventFieldDecodeDescriptorIT_T0_ES8_E11descriptors+0x9e0>
1828b6a64: add	x26, x26, #0x870
1828b6a68: cbz	x8, 0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x810>
1828b6a6c: ldr	x8, [x8, #0x20]
1828b6a70: cbz	x8, 0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x810>
1828b6a74: ldr	x8, [x8, #0xd8]
1828b6a78: cbz	x8, 0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x810>
1828b6a7c: ldr	x8, [x8, #0x228]
1828b6a80: cbz	x8, 0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x810>
1828b6a84: ldr	x8, [x8, #0x10]
1828b6a88: cbz	x8, 0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x810>
1828b6a8c: bl	0x18807efe0 <_objc_msgSend$zeroingContainer+0x534c020>
1828b6a90: ldur	x8, [x29, #-0xb8]
1828b6a94: str	x0, [x8, #0x18]
1828b6a98: add	x8, sp, #0x110
1828b6a9c: adrp	x16, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b6aa0: ldr	x16, [x16, #0x5a8]
1828b6aa4: mov	x17, x8
1828b6aa8: movk	x17, #0x6ae1, lsl #48
1828b6aac: pacda	x16, x17
1828b6ab0: str	x16, [sp, #0x110]
1828b6ab4: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6ab8: ldr	d0, [x9, #0x28]
1828b6abc: str	d0, [sp, #0x118]
1828b6ac0: add	x8, x8, #0x10
1828b6ac4: adrp	x16, 0x1828ba000 <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb+0x194>
1828b6ac8: add	x16, x16, #0x208
1828b6acc: pacia	x16, x8
1828b6ad0: stp	x16, x26, [sp, #0x120]
1828b6ad4: sub	x8, x29, #0xc0
1828b6ad8: str	x8, [sp, #0x130]
1828b6adc: cbz	x25, 0x1828b6b24 <_PKGEventsProposeWindowDragMovement+0x838>
1828b6ae0: mov	x20, x25
1828b6ae4: ldr	x0, [x20]
1828b6ae8: add	x1, sp, #0x110
1828b6aec: bl	0x18283a9c4 <__ZL20_apply_foreach_blockPvS_>
1828b6af0: ldr	x20, [x20, #0x8]
1828b6af4: cbnz	x20, 0x1828b6ae4 <_PKGEventsProposeWindowDragMovement+0x7f8>
1828b6af8: b	0x1828b6b24 <_PKGEventsProposeWindowDragMovement+0x838>
1828b6afc: bl	0x182ae0918 <__ZN2WS8Displays9CAManagerEv>
1828b6b00: ldr	x16, [x0]
1828b6b04: mov	x17, x0
1828b6b08: movk	x17, #0x80ec, lsl #48
1828b6b0c: autda	x16, x17
1828b6b10: ldr	x8, [x16, #0xf0]!
1828b6b14: movk	x16, #0x7a64, lsl #48
1828b6b18: blraa	x8, x16
1828b6b1c: ldur	x8, [x29, #-0xb8]
1828b6b20: str	x0, [x8, #0x18]
1828b6b24: sub	x27, x29, #0xe0
1828b6b28: stp	xzr, x27, [x29, #-0xe0]
1828b6b2c: stur	d9, [x29, #-0xd0]
1828b6b30: bl	0x18807efe0 <_objc_msgSend$zeroingContainer+0x534c020>
1828b6b34: stur	x0, [x29, #-0xc8]
1828b6b38: add	x8, sp, #0x198
1828b6b3c: adrp	x16, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b6b40: ldr	x16, [x16, #0x5a8]
1828b6b44: mov	x17, x8
1828b6b48: movk	x17, #0x6ae1, lsl #48
1828b6b4c: pacda	x16, x17
1828b6b50: str	x16, [sp, #0x198]
1828b6b54: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6b58: ldr	d0, [x9, #0x28]
1828b6b5c: str	d0, [sp, #0x1a0]
1828b6b60: add	x20, x8, #0x10
1828b6b64: adrp	x16, 0x1828ba000 <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb+0x194>
1828b6b68: add	x16, x16, #0x2a0
1828b6b6c: pacia	x16, x20
1828b6b70: stp	x16, x26, [sp, #0x1a8]
1828b6b74: str	x27, [sp, #0x1b8]
1828b6b78: cbz	x25, 0x1828b6ba0 <_PKGEventsProposeWindowDragMovement+0x8b4>
1828b6b7c: ldr	x1, [x25]
1828b6b80: ldr	x8, [sp, #0x1a8]
1828b6b84: add	x0, sp, #0x198
1828b6b88: blraa	x8, x20
1828b6b8c: ldr	x26, [x25, #0x8]
1828b6b90: mov	x0, x25
1828b6b94: bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x5339410>
1828b6b98: mov	x25, x26
1828b6b9c: cbnz	x26, 0x1828b6b7c <_PKGEventsProposeWindowDragMovement+0x890>
1828b6ba0: ldur	x8, [x29, #-0xb8]
1828b6ba4: ldr	x26, [x8, #0x18]
1828b6ba8: ldur	x8, [x29, #-0xd8]
1828b6bac: ldr	x25, [x8, #0x18]
1828b6bb0: sub	x0, x29, #0xe0
1828b6bb4: mov	w1, #0x8                ; =8
1828b6bb8: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5339060>
1828b6bbc: sub	x0, x29, #0xc0
1828b6bc0: mov	w1, #0x8                ; =8
1828b6bc4: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5339060>
1828b6bc8: mov	x0, x26
1828b6bcc: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534c150>
1828b6bd0: str	d3, [sp, #0x88]
1828b6bd4: mov	x0, x26
1828b6bd8: mov.16b	v0, v11
1828b6bdc: mov.16b	v1, v8
1828b6be0: ldp	d3, d2, [sp, #0xe0]
1828b6be4: bl	0x18807eff0 <_objc_msgSend$zeroingContainer+0x534c030>
1828b6be8: mov	x27, x0
1828b6bec: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534c150>
1828b6bf0: mov.16b	v9, v1
1828b6bf4: cbz	x27, 0x1828b6c00 <_PKGEventsProposeWindowDragMovement+0x914>
1828b6bf8: mov	x0, x27
1828b6bfc: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
1828b6c00: ldr	d0, [sp, #0xa0]
1828b6c04: fcmp	d9, d0
1828b6c08: fccmp	d9, d8, #0x4, ls
1828b6c0c: fsub	d0, d9, d8
1828b6c10: fadd	d0, d8, d0
1828b6c14: fcsel	d14, d8, d0, le
1828b6c18: adrp	x8, 0x1e0184000 <_objc_msgSend$zeroingContainer+0x5d451040>
1828b6c1c: ldr	x8, [x8, #0xad8]
1828b6c20: ldp	d1, d0, [x8]
1828b6c24: stp	d0, d1, [sp, #0xb8]
1828b6c28: ldp	d1, d0, [x8, #0x10]
1828b6c2c: stp	d0, d1, [sp, #0xa8]
1828b6c30: cbz	x24, 0x1828b6c74 <_PKGEventsProposeWindowDragMovement+0x988>
1828b6c34: mov	x0, x24
1828b6c38: bl	0x1827d6938 <_PKGManagedSpaceCopyManagedShape>
1828b6c3c: mov	x27, x0
1828b6c40: cbz	x0, 0x1828b6c5c <_PKGEventsProposeWindowDragMovement+0x970>
1828b6c44: mov	x0, x27
1828b6c48: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534c150>
1828b6c4c: stp	d1, d0, [sp, #0xb8]
1828b6c50: stp	d3, d2, [sp, #0xa8]
1828b6c54: mov	x0, x27
1828b6c58: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
1828b6c5c: ldr	x0, [x24]
1828b6c60: mov	x1, x22
1828b6c64: bl	0x1827d1950 <_PKGSpaceContainsWindow>
1828b6c68: tbnz	w0, #0x0, 0x1828b6c74 <_PKGEventsProposeWindowDragMovement+0x988>
1828b6c6c: mov	w8, #0x1                ; =1
1828b6c70: strb	w8, [x23, #0xc4]
1828b6c74: mov	x0, x25
1828b6c78: bl	0x18807f440 <_objc_msgSend$zeroingContainer+0x534c480>
1828b6c7c: mov	x24, x0
1828b6c80: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
1828b6c84: ldr	d0, [x8, #0xa60]
1828b6c88: str	d0, [sp, #0x90]
1828b6c8c: mov.16b	v12, v14
1828b6c90: mov.16b	v0, v11
1828b6c94: str	q0, [sp, #0xd0]
1828b6c98: ldr	d0, [sp, #0xa0]
1828b6c9c: fabd	d11, d14, d0
1828b6ca0: mov	x0, x24
1828b6ca4: bl	0x18807f420 <_objc_msgSend$zeroingContainer+0x534c460>
1828b6ca8: cbz	x0, 0x1828b7004 <_PKGEventsProposeWindowDragMovement+0xd18>
1828b6cac: ldp	d10, d8, [x0]
1828b6cb0: ldp	d9, d13, [x0, #0x10]
1828b6cb4: mov.16b	v0, v10
1828b6cb8: mov.16b	v1, v8
1828b6cbc: mov.16b	v2, v9
1828b6cc0: mov.16b	v3, v13
1828b6cc4: ldr	q4, [sp, #0xd0]
1828b6cc8: mov.16b	v5, v12
1828b6ccc: ldp	d7, d6, [sp, #0xe0]
1828b6cd0: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534bf10>
1828b6cd4: cbz	w0, 0x1828b6ca0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b6cd8: ldp	d1, d0, [sp, #0xb8]
1828b6cdc: ldp	d3, d2, [sp, #0xa8]
1828b6ce0: bl	0x18807eee0 <_objc_msgSend$zeroingContainer+0x534bf20>
1828b6ce4: tbnz	w0, #0x0, 0x1828b6d08 <_PKGEventsProposeWindowDragMovement+0xa1c>
1828b6ce8: ldp	d1, d0, [sp, #0xb8]
1828b6cec: ldp	d3, d2, [sp, #0xa8]
1828b6cf0: mov.16b	v4, v10
1828b6cf4: mov.16b	v5, v8
1828b6cf8: mov.16b	v6, v9
1828b6cfc: mov.16b	v7, v13
1828b6d00: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534bf10>
1828b6d04: cbz	w0, 0x1828b6ca0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b6d08: ldp	d1, d0, [sp, #0x90]
1828b6d0c: fcmp	d11, d1
1828b6d10: cset	w20, ge
1828b6d14: ldr	d1, [sp, #0xa0]
1828b6d18: ldp	d3, d2, [sp, #0xe0]
1828b6d1c: mov.16b	v4, v10
1828b6d20: mov.16b	v5, v8
1828b6d24: mov.16b	v6, v9
1828b6d28: mov.16b	v7, v13
1828b6d2c: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534bf10>
1828b6d30: orr	w8, w0, w20
1828b6d34: tbz	w8, #0x0, 0x1828b6de0 <_PKGEventsProposeWindowDragMovement+0xaf4>
1828b6d38: mov.16b	v0, v10
1828b6d3c: mov.16b	v1, v8
1828b6d40: mov.16b	v2, v9
1828b6d44: mov.16b	v3, v13
1828b6d48: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534beb0>
1828b6d4c: mov.16b	v14, v0
1828b6d50: ldr	q0, [sp, #0xd0]
1828b6d54: mov.16b	v1, v12
1828b6d58: ldp	d3, d2, [sp, #0xe0]
1828b6d5c: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534beb0>
1828b6d60: fcmp	d14, d0
1828b6d64: fccmp	d0, d0, #0x1, le
1828b6d68: fcsel	d1, d14, d0, vs
1828b6d6c: fcmp	d14, d14
1828b6d70: fcsel	d14, d0, d1, vs
1828b6d74: mov.16b	v0, v10
1828b6d78: mov.16b	v1, v8
1828b6d7c: mov.16b	v2, v9
1828b6d80: mov.16b	v3, v13
1828b6d84: bl	0x18807ee30 <_objc_msgSend$zeroingContainer+0x534be70>
1828b6d88: mov.16b	v15, v0
1828b6d8c: ldr	q0, [sp, #0xd0]
1828b6d90: mov.16b	v1, v12
1828b6d94: ldp	d3, d2, [sp, #0xe0]
1828b6d98: bl	0x18807ee30 <_objc_msgSend$zeroingContainer+0x534be70>
1828b6d9c: fcmp	d15, d0
1828b6da0: fccmp	d0, d0, #0x1, pl
1828b6da4: fcsel	d1, d15, d0, vs
1828b6da8: fcmp	d15, d15
1828b6dac: fcsel	d15, d0, d1, vs
1828b6db0: mov.16b	v0, v10
1828b6db4: mov.16b	v1, v8
1828b6db8: mov.16b	v2, v9
1828b6dbc: mov.16b	v3, v13
1828b6dc0: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534bec0>
1828b6dc4: fsub	d2, d15, d14
1828b6dc8: ldr	d3, [sp, #0x88]
1828b6dcc: fsub	d1, d0, d3
1828b6dd0: mov	x0, x26
1828b6dd4: mov.16b	v0, v14
1828b6dd8: bl	0x18807f150 <_objc_msgSend$zeroingContainer+0x534c190>
1828b6ddc: tbnz	w0, #0x0, 0x1828b6ca0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b6de0: ldr	w8, [sp, #0x58]
1828b6de4: cbz	w8, 0x1828b6e44 <_PKGEventsProposeWindowDragMovement+0xb58>
1828b6de8: ldp	d0, d1, [sp, #0x98]
1828b6dec: ldp	d3, d2, [sp, #0xe0]
1828b6df0: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534bec0>
1828b6df4: mov.16b	v14, v0
1828b6df8: mov.16b	v0, v10
1828b6dfc: mov.16b	v1, v8
1828b6e00: mov.16b	v2, v9
1828b6e04: mov.16b	v3, v13
1828b6e08: bl	0x18807ee40 <_objc_msgSend$zeroingContainer+0x534be80>
1828b6e0c: fcmp	d14, d0
1828b6e10: fccmp	d0, d0, #0x1, pl
1828b6e14: fcsel	d1, d14, d0, vs
1828b6e18: fcmp	d14, d14
1828b6e1c: fcsel	d11, d0, d1, vs
1828b6e20: ldr	q0, [sp, #0xd0]
1828b6e24: mov.16b	v1, v12
1828b6e28: ldp	d3, d2, [sp, #0xe0]
1828b6e2c: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534bec0>
1828b6e30: fcmp	d11, d0
1828b6e34: fcsel	d14, d11, d12, gt
1828b6e38: ldr	q0, [sp, #0xd0]
1828b6e3c: mov.16b	v11, v0
1828b6e40: b	0x1828b6fc4 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b6e44: stp	d10, d8, [sp]
1828b6e48: stp	d9, d13, [sp, #0x10]
1828b6e4c: ldp	d0, d1, [sp, #0x98]
1828b6e50: ldp	d3, d2, [sp, #0xe0]
1828b6e54: ldr	q4, [sp, #0xd0]
1828b6e58: mov.16b	v5, v12
1828b6e5c: mov.16b	v6, v2
1828b6e60: mov.16b	v7, v3
1828b6e64: mov	w0, #0x1                ; =1
1828b6e68: mov	w1, #0x0                ; =0
1828b6e6c: bl	0x1828b9e6c <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b6e70: str	d1, [sp, #0x50]
1828b6e74: str	d3, [sp, #0x40]
1828b6e78: mov.16b	v15, v0
1828b6e7c: mov.16b	v14, v2
1828b6e80: stp	d9, d13, [sp, #0x10]
1828b6e84: stp	d10, d8, [sp]
1828b6e88: ldp	d0, d1, [sp, #0x98]
1828b6e8c: ldp	d3, d2, [sp, #0xe0]
1828b6e90: ldr	q4, [sp, #0xd0]
1828b6e94: mov.16b	v5, v12
1828b6e98: mov.16b	v6, v2
1828b6e9c: mov.16b	v7, v3
1828b6ea0: mov	w0, #0x0                ; =0
1828b6ea4: mov	w1, #0x1                ; =1
1828b6ea8: bl	0x1828b9e6c <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b6eac: str	d1, [sp, #0x48]
1828b6eb0: stp	d3, d2, [sp, #0x30]
1828b6eb4: mov.16b	v11, v0
1828b6eb8: mov.16b	v0, v15
1828b6ebc: ldr	d1, [sp, #0x50]
1828b6ec0: mov.16b	v2, v14
1828b6ec4: ldr	d3, [sp, #0x40]
1828b6ec8: mov.16b	v4, v10
1828b6ecc: mov.16b	v5, v8
1828b6ed0: mov.16b	v6, v9
1828b6ed4: mov.16b	v7, v13
1828b6ed8: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534bf10>
1828b6edc: mov	x27, x0
1828b6ee0: mov.16b	v0, v11
1828b6ee4: ldr	d1, [sp, #0x48]
1828b6ee8: ldp	d3, d2, [sp, #0x30]
1828b6eec: mov.16b	v4, v10
1828b6ef0: mov.16b	v5, v8
1828b6ef4: mov.16b	v6, v9
1828b6ef8: mov.16b	v7, v13
1828b6efc: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534bf10>
1828b6f00: mov.16b	v2, v14
1828b6f04: str	d11, [sp, #0x28]
1828b6f08: eor	w8, w0, #0x1
1828b6f0c: orr	w9, w27, w8
1828b6f10: mov.16b	v11, v15
1828b6f14: ldr	d14, [sp, #0x50]
1828b6f18: tbz	w9, #0x0, 0x1828b6fc4 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b6f1c: eor	w9, w27, #0x1
1828b6f20: orr	w10, w0, w9
1828b6f24: ldr	d11, [sp, #0x28]
1828b6f28: ldr	d14, [sp, #0x48]
1828b6f2c: tbz	w10, #0x0, 0x1828b6fc4 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b6f30: and	w8, w8, w9
1828b6f34: cmp	w8, #0x1
1828b6f38: b.ne	0x1828b6f90 <_PKGEventsProposeWindowDragMovement+0xca4>
1828b6f3c: mov.16b	v0, v15
1828b6f40: ldr	d1, [sp, #0x50]
1828b6f44: ldr	d3, [sp, #0x40]
1828b6f48: ldr	q4, [sp, #0xd0]
1828b6f4c: mov.16b	v5, v12
1828b6f50: ldp	d7, d6, [sp, #0xe0]
1828b6f54: bl	0x1828ba11c <__ZL19rectDistanceSquared6CGRectS_>
1828b6f58: ldr	d11, [sp, #0x28]
1828b6f5c: mov.16b	v14, v0
1828b6f60: mov.16b	v0, v11
1828b6f64: ldr	d1, [sp, #0x48]
1828b6f68: ldp	d3, d2, [sp, #0x30]
1828b6f6c: ldr	q4, [sp, #0xd0]
1828b6f70: mov.16b	v5, v12
1828b6f74: ldp	d7, d6, [sp, #0xe0]
1828b6f78: bl	0x1828ba11c <__ZL19rectDistanceSquared6CGRectS_>
1828b6f7c: fcmp	d14, d0
1828b6f80: fcsel	d11, d15, d11, mi
1828b6f84: ldp	d1, d0, [sp, #0x48]
1828b6f88: fcsel	d14, d0, d1, mi
1828b6f8c: b	0x1828b6fc4 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b6f90: stp	d10, d8, [sp]
1828b6f94: stp	d9, d13, [sp, #0x10]
1828b6f98: ldp	d0, d1, [sp, #0x98]
1828b6f9c: ldp	d3, d2, [sp, #0xe0]
1828b6fa0: ldr	q4, [sp, #0xd0]
1828b6fa4: mov.16b	v5, v12
1828b6fa8: mov.16b	v6, v2
1828b6fac: mov.16b	v7, v3
1828b6fb0: mov	w0, #0x1                ; =1
1828b6fb4: mov	w1, #0x1                ; =1
1828b6fb8: bl	0x1828b9e6c <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b6fbc: mov.16b	v11, v0
1828b6fc0: mov.16b	v14, v1
1828b6fc4: ldp	d1, d0, [sp, #0xb8]
1828b6fc8: ldp	d3, d2, [sp, #0xa8]
1828b6fcc: mov.16b	v4, v10
1828b6fd0: mov.16b	v5, v8
1828b6fd4: mov.16b	v6, v9
1828b6fd8: mov.16b	v7, v13
1828b6fdc: bl	0x18807edf0 <_objc_msgSend$zeroingContainer+0x534be30>
1828b6fe0: tbnz	w0, #0x0, 0x1828b6c8c <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b6fe4: ldr	q0, [sp, #0xd0]
1828b6fe8: fcmp	d11, d0
1828b6fec: b.ne	0x1828b6ff8 <_PKGEventsProposeWindowDragMovement+0xd0c>
1828b6ff0: fcmp	d14, d12
1828b6ff4: b.eq	0x1828b6c8c <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b6ff8: mov	w8, #0x1                ; =1
1828b6ffc: strb	w8, [x23, #0xc4]
1828b7000: b	0x1828b6c8c <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b7004: mov	x0, x24
1828b7008: bl	0x18807f4c0 <_objc_msgSend$zeroingContainer+0x534c500>
1828b700c: cbz	x26, 0x1828b7018 <_PKGEventsProposeWindowDragMovement+0xd2c>
1828b7010: mov	x0, x26
1828b7014: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
1828b7018: ldp	d13, d9, [sp, #0x60]
1828b701c: cbz	x25, 0x1828b7028 <_PKGEventsProposeWindowDragMovement+0xd3c>
1828b7020: mov	x0, x25
1828b7024: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x53407c0>
1828b7028: ldr	w26, [sp, #0x5c]
1828b702c: ldr	x8, [x28, #0x8c0]
1828b7030: cbz	x8, 0x1828b7044 <_PKGEventsProposeWindowDragMovement+0xd58>
1828b7034: ldr	x9, [x8, #0x20]
1828b7038: cbz	x9, 0x1828b7048 <_PKGEventsProposeWindowDragMovement+0xd5c>
1828b703c: ldr	x9, [x9, #0xb0]
1828b7040: b	0x1828b7048 <_PKGEventsProposeWindowDragMovement+0xd5c>
1828b7044: mov	x9, #0x0                ; =0
1828b7048: ldrb	w10, [x9, #0x18]
1828b704c: tbz	w10, #0x1, 0x1828b7090 <_PKGEventsProposeWindowDragMovement+0xda4>
1828b7050: ldr	w9, [x9, #0x14]
1828b7054: cbz	w9, 0x1828b7090 <_PKGEventsProposeWindowDragMovement+0xda4>
1828b7058: ldr	w1, [x22]
1828b705c: mov	w0, #0x533              ; =1331
1828b7060: ldp	d0, d1, [sp, #0x70]
1828b7064: mov.16b	v2, v9
1828b7068: mov.16b	v3, v13
1828b706c: mov	x2, x19
1828b7070: ldr	d4, [sp, #0x80]
1828b7074: ldr	q5, [sp, #0xd0]
1828b7078: mov.16b	v6, v12
1828b707c: mov	x3, x21
1828b7080: mov	x4, x26
1828b7084: mov	w5, #0x0                ; =0
1828b7088: bl	0x1828b6064 <__ZL33postWindowManagerDragNotification22CGPackagesNotificationj7CGPointS0_ydS0_bbb>
1828b708c: b	0x1828b70b4 <_PKGEventsProposeWindowDragMovement+0xdc8>
1828b7090: ldr	x8, [x8, #0x20]
1828b7094: ldr	x8, [x8, #0xd8]
1828b7098: ldr	x0, [x8, #0x468]
1828b709c: ldr	q0, [sp, #0xd0]
1828b70a0: mov.16b	v1, v12
1828b70a4: mov.16b	v2, v9
1828b70a8: mov.16b	v3, v13
1828b70ac: mov	x2, x19
1828b70b0: bl	0x1880179b0 <_objc_msgSend$zeroingContainer+0x52e49f0>
1828b70b4: bl	0x1828b5ae8 <__ZL46_setPressureConfigurationOverrideForWindowDragv>
1828b70b8: ldur	x8, [x29, #-0xa0]
1828b70bc: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1828b70c0: ldr	x9, [x9, #0x5c8]
1828b70c4: ldr	x9, [x9]
1828b70c8: cmp	x9, x8
1828b70cc: b.ne	0x1828b7100 <_PKGEventsProposeWindowDragMovement+0xe14>
1828b70d0: add	sp, sp, #0x210
1828b70d4: ldp	x29, x30, [sp, #0x90]
1828b70d8: ldp	x20, x19, [sp, #0x80]
1828b70dc: ldp	x22, x21, [sp, #0x70]
1828b70e0: ldp	x24, x23, [sp, #0x60]
1828b70e4: ldp	x26, x25, [sp, #0x50]
1828b70e8: ldp	x28, x27, [sp, #0x40]
1828b70ec: ldp	d9, d8, [sp, #0x30]
1828b70f0: ldp	d11, d10, [sp, #0x20]
1828b70f4: ldp	d13, d12, [sp, #0x10]
1828b70f8: ldp	d15, d14, [sp], #0xa0
1828b70fc: retab
1828b7100: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
1828b7104: mov	x19, x0
1828b7108: add	x0, sp, #0x150
1828b710c: b	0x1828b711c <_PKGEventsProposeWindowDragMovement+0xe30>
1828b7110: b	0x1828b7114 <_PKGEventsProposeWindowDragMovement+0xe28>
1828b7114: mov	x19, x0
1828b7118: sub	x0, x29, #0xc0
1828b711c: mov	w1, #0x8                ; =8
1828b7120: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5339060>
1828b7124: b	0x1828b712c <_PKGEventsProposeWindowDragMovement+0xe40>
1828b7128: mov	x19, x0
1828b712c: mov	x0, x19
1828b7130: bl	0x18806c090 <_objc_msgSend$zeroingContainer+0x53390d0>
