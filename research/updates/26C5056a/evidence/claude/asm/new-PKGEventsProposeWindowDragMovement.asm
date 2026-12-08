; 27.3-26C5056a-arm64e SkyLight _PKGEventsProposeWindowDragMovement
; LC_FUNCTION_STARTS interval [0x1828b683c,0x1828b7684) size 3656
1828b683c: pacibsp
1828b6840: stp	d15, d14, [sp, #-0xa0]!
1828b6844: stp	d13, d12, [sp, #0x10]
1828b6848: stp	d11, d10, [sp, #0x20]
1828b684c: stp	d9, d8, [sp, #0x30]
1828b6850: stp	x28, x27, [sp, #0x40]
1828b6854: stp	x26, x25, [sp, #0x50]
1828b6858: stp	x24, x23, [sp, #0x60]
1828b685c: stp	x22, x21, [sp, #0x70]
1828b6860: stp	x20, x19, [sp, #0x80]
1828b6864: stp	x29, x30, [sp, #0x90]
1828b6868: add	x29, sp, #0x90
1828b686c: sub	sp, sp, #0x210
1828b6870: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b6874: ldr	x8, [x8, #0x5f0]
1828b6878: ldr	x8, [x8]
1828b687c: stur	x8, [x29, #-0xa0]
1828b6880: cbz	x0, 0x1828b7608 <_PKGEventsProposeWindowDragMovement+0xdcc>
1828b6884: mov	x26, x3
1828b6888: mov	x21, x2
1828b688c: mov.16b	v8, v4
1828b6890: mov	x19, x1
1828b6894: mov.16b	v13, v3
1828b6898: mov.16b	v9, v2
1828b689c: mov.16b	v10, v1
1828b68a0: mov.16b	v11, v0
1828b68a4: mov	x22, x0
1828b68a8: adrp	x28, 0x1eb1ef000 <__ZZZ20SLSDFRSetDimmingStepEUb_E6handle>
1828b68ac: ldr	x8, [x28, #0x8d0]
1828b68b0: stp	q6, q5, [sp, #0xc0]
1828b68b4: cbz	x8, 0x1828b68c8 <_PKGEventsProposeWindowDragMovement+0x8c>
1828b68b8: ldr	x8, [x8, #0x20]
1828b68bc: cbz	x8, 0x1828b68c8 <_PKGEventsProposeWindowDragMovement+0x8c>
1828b68c0: ldr	x23, [x8, #0xd8]
1828b68c4: b	0x1828b68cc <_PKGEventsProposeWindowDragMovement+0x90>
1828b68c8: mov	x23, #0x0               ; =0
1828b68cc: ldr	w0, [x22]
1828b68d0: adrp	x1, 0x182c9d000 <__ZL26hid_usb_apple_2_adb_keymap+0x1d490>
1828b68d4: add	x1, x1, #0x967
1828b68d8: bl	0x1828355a0 <__ZN2WS9Telemetry8Packages10WindowDragEjPKc>
1828b68dc: str	d8, [x23, #0x358]
1828b68e0: mov.16b	v0, v9
1828b68e4: mov.16b	v1, v13
1828b68e8: bl	0x182b18b5c <_PKGDisplayBestMatchingPoint>
1828b68ec: mov	x25, x0
1828b68f0: cbz	x0, 0x1828b6908 <_PKGEventsProposeWindowDragMovement+0xcc>
1828b68f4: mov	x0, x25
1828b68f8: bl	0x1827cf90c <__ZL31managed_display_for_pkg_displayPK10PKGDisplay>
1828b68fc: cbz	x0, 0x1828b6908 <_PKGEventsProposeWindowDragMovement+0xcc>
1828b6900: ldr	x24, [x0, #0x40]
1828b6904: b	0x1828b690c <_PKGEventsProposeWindowDragMovement+0xd0>
1828b6908: mov	x24, #0x0               ; =0
1828b690c: mov	x0, x22
1828b6910: bl	0x18295907c <_WSCurrentUntransformedWindowBounds>
1828b6914: stp	d0, d1, [sp, #0x98]
1828b6918: mov.16b	v4, v2
1828b691c: mov.16b	v5, v3
1828b6920: ldrb	w1, [x23, #0xc4]
1828b6924: mov	x0, x22
1828b6928: mov.16b	v0, v9
1828b692c: mov.16b	v1, v13
1828b6930: ldp	q3, q2, [sp, #0xc0]
1828b6934: stp	d5, d4, [sp, #0xe0]
1828b6938: mov	x2, x23
1828b693c: bl	0x1828b4470 <__ZL58_addDraggedWindowToDragSpaceAndUpdateFadeEffectAsNecessaryP9CGXWindow7CGPointb6CGRectP21CGXSessionPackageData>
1828b6940: ldr	x8, [x22, #0x208]
1828b6944: stp	d10, d8, [sp, #0x78]
1828b6948: str	d11, [sp, #0x70]
1828b694c: cbz	x8, 0x1828b69f0 <_PKGEventsProposeWindowDragMovement+0x1b4>
1828b6950: ldp	q1, q0, [sp, #0xc0]
1828b6954: mov.d	v0[1], v1[0]
1828b6958: frinta.2d	v0, v0
1828b695c: ldr	w8, [x22, #0x20]
1828b6960: str	q0, [sp, #0xd0]
1828b6964: mov	d12, v0[1]
1828b6968: cmp	w8, #0x18
1828b696c: b.gt	0x1828b757c <_PKGEventsProposeWindowDragMovement+0xd40>
1828b6970: adrp	x25, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6974: ldrb	w8, [x25, #0xd08]
1828b6978: tbnz	w8, #0x0, 0x1828b698c <_PKGEventsProposeWindowDragMovement+0x150>
1828b697c: mov	w8, #0x1                ; =1
1828b6980: strb	w8, [x25, #0xd08]
1828b6984: mov	x0, #0x0                ; =0
1828b6988: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b698c: ldr	x8, [x28, #0x8d0]
1828b6990: mov	w20, #0x1               ; =1
1828b6994: adrp	x27, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6998: ldrb	w9, [x27, #0xcd8]
1828b699c: tbz	w9, #0x5, 0x1828b69c0 <_PKGEventsProposeWindowDragMovement+0x184>
1828b69a0: cbz	x8, 0x1828b69c0 <_PKGEventsProposeWindowDragMovement+0x184>
1828b69a4: ldr	x9, [x8, #0x20]
1828b69a8: cbz	x9, 0x1828b69c0 <_PKGEventsProposeWindowDragMovement+0x184>
1828b69ac: ldr	x9, [x9, #0xd0]
1828b69b0: cbz	x9, 0x1828b69c0 <_PKGEventsProposeWindowDragMovement+0x184>
1828b69b4: ldrb	w9, [x9, #0x9e]
1828b69b8: tst	w9, #0x8
1828b69bc: cset	w20, eq
1828b69c0: ldp	d0, d1, [sp, #0xe0]
1828b69c4: stp	d1, d0, [sp, #0x100]
1828b69c8: ldr	q0, [sp, #0xd0]
1828b69cc: frinta	d10, d0
1828b69d0: frinta	d8, d12
1828b69d4: stp	d10, d8, [sp, #0xf0]
1828b69d8: str	w26, [sp, #0x5c]
1828b69dc: cbz	x8, 0x1828b6a18 <_PKGEventsProposeWindowDragMovement+0x1dc>
1828b69e0: ldr	x8, [x8, #0x20]
1828b69e4: cbz	x8, 0x1828b6a18 <_PKGEventsProposeWindowDragMovement+0x1dc>
1828b69e8: ldr	x26, [x8, #0xd8]
1828b69ec: b	0x1828b6a1c <_PKGEventsProposeWindowDragMovement+0x1e0>
1828b69f0: bl	0x182bc2eb4 <_PKGWindowInteractionDebugGetDragAlignment>
1828b69f4: ldp	q1, q0, [sp, #0xc0]
1828b69f8: mov.d	v0[1], v1[0]
1828b69fc: cmp	w0, #0x1
1828b6a00: b.eq	0x1828b6afc <_PKGEventsProposeWindowDragMovement+0x2c0>
1828b6a04: cbnz	w0, 0x1828b695c <_PKGEventsProposeWindowDragMovement+0x120>
1828b6a08: fcvtn	v0.2s, v0.2d
1828b6a0c: frintm.2s	v0, v0
1828b6a10: fcvtl	v0.2d, v0.2s
1828b6a14: b	0x1828b695c <_PKGEventsProposeWindowDragMovement+0x120>
1828b6a18: mov	x26, #0x0               ; =0
1828b6a1c: ldrb	w8, [x25, #0xd08]
1828b6a20: tbnz	w8, #0x0, 0x1828b6a34 <_PKGEventsProposeWindowDragMovement+0x1f8>
1828b6a24: mov	w8, #0x1                ; =1
1828b6a28: strb	w8, [x25, #0xd08]
1828b6a2c: mov	x0, #0x0                ; =0
1828b6a30: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6a34: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6a38: ldrb	w8, [x8, #0xc98]
1828b6a3c: mov.16b	v0, v8
1828b6a40: mov.16b	v1, v10
1828b6a44: cmp	w8, #0x1
1828b6a48: stp	d13, d9, [sp, #0x60]
1828b6a4c: b.ne	0x1828b6eb8 <_PKGEventsProposeWindowDragMovement+0x67c>
1828b6a50: ldr	x0, [x26, #0x340]
1828b6a54: mov.16b	v0, v8
1828b6a58: mov.16b	v1, v10
1828b6a5c: cbz	x0, 0x1828b6eb8 <_PKGEventsProposeWindowDragMovement+0x67c>
1828b6a60: ucvtf	d0, x19
1828b6a64: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6a68: ldr	d1, [x8, #0xb58]
1828b6a6c: fdiv	d2, d0, d1
1828b6a70: mov.16b	v0, v9
1828b6a74: mov.16b	v1, v13
1828b6a78: bl	0x182770a98 <_SLSSnappingInfoAddMovement>
1828b6a7c: cbz	w20, 0x1828b6a88 <_PKGEventsProposeWindowDragMovement+0x24c>
1828b6a80: ldr	x8, [x26, #0xe8]
1828b6a84: cbz	x8, 0x1828b6b34 <_PKGEventsProposeWindowDragMovement+0x2f8>
1828b6a88: ldrb	w8, [x25, #0xd08]
1828b6a8c: tbnz	w8, #0x0, 0x1828b6aa0 <_PKGEventsProposeWindowDragMovement+0x264>
1828b6a90: mov	w8, #0x1                ; =1
1828b6a94: strb	w8, [x25, #0xd08]
1828b6a98: mov	x0, #0x0                ; =0
1828b6a9c: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6aa0: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6aa4: ldrb	w8, [x8, #0xc99]
1828b6aa8: cmp	w8, #0x1
1828b6aac: b.ne	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6ab0: ldr	x8, [x26, #0xe8]
1828b6ab4: cbz	x8, 0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6ab8: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
1828b6abc: ldr	x25, [x8, #0xf68]
1828b6ac0: mov	x0, x25
1828b6ac4: mov	w1, #0x0                ; =0
1828b6ac8: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
1828b6acc: cbz	w0, 0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6ad0: strh	wzr, [sp, #0x150]
1828b6ad4: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6ad8: add	x0, x0, #0x0
1828b6adc: adrp	x3, 0x182cf7000 <_xpc_uint64_get_value+0x182cf7000>
1828b6ae0: add	x3, x3, #0x47d
1828b6ae4: add	x4, sp, #0x150
1828b6ae8: mov	x1, x25
1828b6aec: mov	w2, #0x0                ; =0
1828b6af0: mov	w5, #0x2                ; =2
1828b6af4: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342770>
1828b6af8: b	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6afc: str	q0, [sp, #0xd0]
1828b6b00: mov	x0, x25
1828b6b04: bl	0x182b1abb8 <_PKGDisplayGetResolution>
1828b6b08: fcmp	s0, #0.0
1828b6b0c: b.le	0x1828b6b2c <_PKGEventsProposeWindowDragMovement+0x2f0>
1828b6b10: fcvt	d0, s0
1828b6b14: dup.2d	v1, v0[0]
1828b6b18: ldr	q2, [sp, #0xd0]
1828b6b1c: fmul.2d	v0, v2, v0[0]
1828b6b20: frinta.2d	v0, v0
1828b6b24: fdiv.2d	v0, v0, v1
1828b6b28: b	0x1828b695c <_PKGEventsProposeWindowDragMovement+0x120>
1828b6b2c: ldr	q0, [sp, #0xd0]
1828b6b30: b	0x1828b695c <_PKGEventsProposeWindowDragMovement+0x120>
1828b6b34: ldr	x0, [x26, #0x340]
1828b6b38: cbz	x0, 0x1828b6b44 <_PKGEventsProposeWindowDragMovement+0x308>
1828b6b3c: ldr	x20, [x0, #0x10]
1828b6b40: b	0x1828b6b48 <_PKGEventsProposeWindowDragMovement+0x30c>
1828b6b44: mov	x20, #0x0               ; =0
1828b6b48: add	x1, sp, #0xf0
1828b6b4c: ldp	d0, d1, [sp, #0x98]
1828b6b50: ldp	d3, d2, [sp, #0xe0]
1828b6b54: mov	w2, #0xf                ; =15
1828b6b58: bl	0x182770380 <__ZL41_CGSnappingInfoSnapOriginWithFrameOnEdgesP14CGSnappingInfo6CGRectPS1_m>
1828b6b5c: ldrb	w8, [x25, #0xd08]
1828b6b60: tbnz	w8, #0x0, 0x1828b6b74 <_PKGEventsProposeWindowDragMovement+0x338>
1828b6b64: mov	w8, #0x1                ; =1
1828b6b68: strb	w8, [x25, #0xd08]
1828b6b6c: mov	x0, #0x0                ; =0
1828b6b70: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6b74: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6b78: ldrb	w8, [x8, #0xcd9]
1828b6b7c: ldr	d13, [sp, #0x60]
1828b6b80: tbz	w8, #0x0, 0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6b84: ldr	x8, [x28, #0x8d0]
1828b6b88: ldr	x8, [x8, #0x20]
1828b6b8c: ldr	x8, [x8, #0xd8]
1828b6b90: ldr	x9, [x8, #0x340]
1828b6b94: cbz	x9, 0x1828b6ba4 <_PKGEventsProposeWindowDragMovement+0x368>
1828b6b98: ldr	x9, [x9, #0x10]
1828b6b9c: mvn	x9, x9
1828b6ba0: b	0x1828b6ba8 <_PKGEventsProposeWindowDragMovement+0x36c>
1828b6ba4: mov	x9, #-0x1               ; =-1
1828b6ba8: ands	x20, x20, x9
1828b6bac: b.eq	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6bb0: ldr	d11, [x8, #0x350]
1828b6bb4: adrp	x10, 0x1e0188000 <_objc_msgSend$zeroingContainer+0x5d454800>
1828b6bb8: ldr	x10, [x10, #0xaf8]
1828b6bbc: ldr	d9, [x10, #0x8]
1828b6bc0: mov	w9, #0x5                ; =5
1828b6bc4: tst	x20, x9
1828b6bc8: b.eq	0x1828b6c04 <_PKGEventsProposeWindowDragMovement+0x3c8>
1828b6bcc: ldr	d0, [x8, #0x348]
1828b6bd0: ldr	d1, [sp, #0x68]
1828b6bd4: fsub	d13, d1, d0
1828b6bd8: ldr	d0, [sp, #0x98]
1828b6bdc: fadd	d0, d0, d13
1828b6be0: str	d0, [sp, #0xf0]
1828b6be4: mov.16b	v0, v10
1828b6be8: mov.16b	v1, v8
1828b6bec: ldp	d3, d2, [sp, #0xe0]
1828b6bf0: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534b670>
1828b6bf4: ldr	d1, [sp, #0xf0]
1828b6bf8: fsub	d0, d0, d1
1828b6bfc: fsub	d13, d0, d13
1828b6c00: b	0x1828b6c08 <_PKGEventsProposeWindowDragMovement+0x3cc>
1828b6c04: ldr	d13, [x10]
1828b6c08: mov	w8, #0xa                ; =10
1828b6c0c: tst	x20, x8
1828b6c10: b.eq	0x1828b6c48 <_PKGEventsProposeWindowDragMovement+0x40c>
1828b6c14: ldr	d0, [sp, #0x60]
1828b6c18: fsub	d9, d0, d11
1828b6c1c: ldr	d0, [sp, #0xa0]
1828b6c20: fadd	d0, d0, d9
1828b6c24: str	d0, [sp, #0xf8]
1828b6c28: mov.16b	v0, v10
1828b6c2c: mov.16b	v1, v8
1828b6c30: ldp	d3, d2, [sp, #0xe0]
1828b6c34: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534b680>
1828b6c38: add	x8, sp, #0xf0
1828b6c3c: ldur	d1, [x8, #0x8]
1828b6c40: fsub	d0, d0, d1
1828b6c44: fsub	d9, d0, d9
1828b6c48: fcvt	s0, d13
1828b6c4c: frintm	s0, s0
1828b6c50: fcvt	s1, d9
1828b6c54: frintm	s11, s1
1828b6c58: fcmp	s0, #0.0
1828b6c5c: ldr	d13, [sp, #0x60]
1828b6c60: b.ne	0x1828b6c6c <_PKGEventsProposeWindowDragMovement+0x430>
1828b6c64: fcmp	s11, #0.0
1828b6c68: b.eq	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6c6c: fcvt	d13, s0
1828b6c70: fcvt	d9, s11
1828b6c74: fneg	d0, d13
1828b6c78: fneg	d1, d9
1828b6c7c: ldr	x8, [x28, #0x8d0]
1828b6c80: ldr	x8, [x8, #0x20]
1828b6c84: ldr	x8, [x8, #0xd8]
1828b6c88: ldr	x0, [x8, #0x468]
1828b6c8c: mov	w2, #0x0                ; =0
1828b6c90: bl	0x188017c40 <_objc_msgSend$zeroingContainer+0x52e4440>
1828b6c94: ldrb	w8, [x25, #0xd08]
1828b6c98: tbz	w8, #0x0, 0x1828b6ca8 <_PKGEventsProposeWindowDragMovement+0x46c>
1828b6c9c: ldr	w8, [x27, #0xcd8]
1828b6ca0: tbnz	w8, #0x9, 0x1828b6ce4 <_PKGEventsProposeWindowDragMovement+0x4a8>
1828b6ca4: b	0x1828b6d24 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b6ca8: mov	w8, #0x1                ; =1
1828b6cac: strb	w8, [x25, #0xd08]
1828b6cb0: mov	x0, #0x0                ; =0
1828b6cb4: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6cb8: ldrb	w9, [x25, #0xd08]
1828b6cbc: ldr	w8, [x27, #0xcd8]
1828b6cc0: tbnz	w8, #0x9, 0x1828b6ccc <_PKGEventsProposeWindowDragMovement+0x490>
1828b6cc4: tbz	w9, #0x0, 0x1828b6d14 <_PKGEventsProposeWindowDragMovement+0x4d8>
1828b6cc8: b	0x1828b6d24 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b6ccc: tbnz	w9, #0x0, 0x1828b6ce4 <_PKGEventsProposeWindowDragMovement+0x4a8>
1828b6cd0: mov	w8, #0x1                ; =1
1828b6cd4: strb	w8, [x25, #0xd08]
1828b6cd8: mov	x0, #0x0                ; =0
1828b6cdc: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6ce0: ldr	w8, [x27, #0xcd8]
1828b6ce4: tbz	w8, #0xb, 0x1828b6dc0 <_PKGEventsProposeWindowDragMovement+0x584>
1828b6ce8: mov	x8, #-0x1               ; =-1
1828b6cec: stp	x8, x8, [sp, #0x150]
1828b6cf0: add	x0, sp, #0x150
1828b6cf4: bl	0x182891afc <_CGXGetCurrentCursorLocation>
1828b6cf8: ldp	d0, d1, [sp, #0xf0]
1828b6cfc: ldp	d2, d3, [sp, #0x100]
1828b6d00: ldp	d4, d5, [sp, #0x150]
1828b6d04: bl	0x18807ede0 <_objc_msgSend$zeroingContainer+0x534b5e0>
1828b6d08: cbz	w0, 0x1828b6dc0 <_PKGEventsProposeWindowDragMovement+0x584>
1828b6d0c: ldrb	w8, [x25, #0xd08]
1828b6d10: tbnz	w8, #0x0, 0x1828b6d24 <_PKGEventsProposeWindowDragMovement+0x4e8>
1828b6d14: mov	w8, #0x1                ; =1
1828b6d18: strb	w8, [x25, #0xd08]
1828b6d1c: mov	x0, #0x0                ; =0
1828b6d20: bl	0x1829c09a8 <_CGLoadSnappingPrefsFromDictionary>
1828b6d24: adrp	x8, 0x1eb1f0000 <__ZN6LegacyL20update_signpost_dataE+0x280>
1828b6d28: ldrb	w8, [x8, #0xc99]
1828b6d2c: cmp	w8, #0x1
1828b6d30: ldr	d13, [sp, #0x60]
1828b6d34: b.ne	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6d38: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
1828b6d3c: ldr	x25, [x8, #0xf68]
1828b6d40: mov	x0, x25
1828b6d44: mov	w1, #0x0                ; =0
1828b6d48: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
1828b6d4c: cbz	w0, 0x1828b6d88 <_PKGEventsProposeWindowDragMovement+0x54c>
1828b6d50: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6d54: ldr	d0, [x8, #0x8b8]
1828b6d58: str	s0, [sp, #0x150]
1828b6d5c: add	x8, sp, #0x55
1828b6d60: stur	d9, [x8, #0xff]
1828b6d64: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6d68: add	x0, x0, #0x0
1828b6d6c: adrp	x3, 0x182cf7000 <_xpc_uint64_get_value+0x182cf7000>
1828b6d70: add	x3, x3, #0x4a7
1828b6d74: add	x4, sp, #0x150
1828b6d78: mov	x1, x25
1828b6d7c: mov	w2, #0x0                ; =0
1828b6d80: mov	w5, #0xc                ; =12
1828b6d84: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342770>
1828b6d88: mov	w8, #-0x3cea0000        ; =-1021968384
1828b6d8c: fmov	s0, w8
1828b6d90: fcmp	s11, s0
1828b6d94: b.pl	0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6d98: mov	x0, x25
1828b6d9c: mov	w1, #0x0                ; =0
1828b6da0: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
1828b6da4: cbz	w0, 0x1828b6ea8 <_PKGEventsProposeWindowDragMovement+0x66c>
1828b6da8: strh	wzr, [sp, #0x150]
1828b6dac: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1828b6db0: add	x0, x0, #0x0
1828b6db4: adrp	x3, 0x182cf7000 <_xpc_uint64_get_value+0x182cf7000>
1828b6db8: add	x3, x3, #0x4f0
1828b6dbc: b	0x1828b6ae4 <_PKGEventsProposeWindowDragMovement+0x2a8>
1828b6dc0: bl	0x18271312c <_PKGAnimationTransactionBegin>
1828b6dc4: ldr	w20, [x22]
1828b6dc8: mov	w0, #0x80               ; =128
1828b6dcc: mov	x1, x22
1828b6dd0: bl	0x182b30bb0 <_PKGWindowAnimationCreate>
1828b6dd4: add	x8, sp, #0x150
1828b6dd8: stp	xzr, x8, [sp, #0x150]
1828b6ddc: adrp	x9, 0x182c5e000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x848>
1828b6de0: ldr	d0, [x9, #0x238]
1828b6de4: str	d0, [sp, #0x160]
1828b6de8: add	x9, x8, #0x18
1828b6dec: adrp	x16, 0x182c42000 <____ZN3SLS15TokenizedCoding16VersionedDecoderILNS0_7VersionE1EE12with_slice_bEmU13block_pointerFvRS3_E_block_invoke+0x4c>
1828b6df0: add	x16, x16, #0xf98
1828b6df4: pacia	x16, x9
1828b6df8: str	x16, [sp, #0x168]
1828b6dfc: add	x9, x8, #0x20
1828b6e00: adrp	x16, 0x182c42000 <____ZN3SLS15TokenizedCoding16VersionedDecoderILNS0_7VersionE1EE12with_slice_bEmU13block_pointerFvRS3_E_block_invoke+0x4c>
1828b6e04: add	x16, x16, #0xfa4
1828b6e08: pacia	x16, x9
1828b6e0c: adrp	x9, 0x182c81000 <__ZL26hid_usb_apple_2_adb_keymap+0x1490>
1828b6e10: add	x9, x9, #0x240
1828b6e14: stp	x16, x9, [sp, #0x170]
1828b6e18: adrp	x9, 0x1e0188000 <_objc_msgSend$zeroingContainer+0x5d454800>
1828b6e1c: ldr	x9, [x9, #0xaf8]
1828b6e20: ldr	q0, [x9]
1828b6e24: str	q0, [sp, #0x180]
1828b6e28: add	x9, sp, #0x110
1828b6e2c: adrp	x16, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b6e30: ldr	x16, [x16, #0x5d0]
1828b6e34: mov	x17, x9
1828b6e38: movk	x17, #0x6ae1, lsl #48
1828b6e3c: pacda	x16, x17
1828b6e40: str	x16, [sp, #0x110]
1828b6e44: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6e48: ldr	d0, [x10, #0x808]
1828b6e4c: str	d0, [sp, #0x118]
1828b6e50: add	x9, x9, #0x10
1828b6e54: adrp	x16, 0x1828ba000 <___copy_helper_block_e8_32b40b+0x2c>
1828b6e58: add	x16, x16, #0x2c0
1828b6e5c: pacia	x16, x9
1828b6e60: adrp	x9, 0x1e224d000 <__ZL16PKGEventHandlers+0xa0>
1828b6e64: add	x9, x9, #0xc0
1828b6e68: stp	x16, x9, [sp, #0x120]
1828b6e6c: str	w20, [sp, #0x148]
1828b6e70: stp	d13, d9, [sp, #0x138]
1828b6e74: str	x8, [sp, #0x130]
1828b6e78: adrp	x3, 0x1e2268000 <___block_literal_global.14.7934+0x18>
1828b6e7c: add	x3, x3, #0xc48
1828b6e80: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6e84: ldr	d0, [x8, #0xb08]
1828b6e88: add	x2, sp, #0x110
1828b6e8c: mov	w1, #0x3                ; =3
1828b6e90: bl	0x182712c08 <_PKGAnimationPush>
1828b6e94: bl	0x182713178 <_PKGAnimationTransactionCommit>
1828b6e98: add	x0, sp, #0x150
1828b6e9c: mov	w1, #0x8                ; =8
1828b6ea0: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5338820>
1828b6ea4: ldr	d13, [sp, #0x60]
1828b6ea8: ldr	d0, [sp, #0x68]
1828b6eac: str	d0, [x26, #0x348]
1828b6eb0: str	d13, [x26, #0x350]
1828b6eb4: ldp	d1, d0, [sp, #0xf0]
1828b6eb8: fcmp	d1, d10
1828b6ebc: ldr	q2, [sp, #0xd0]
1828b6ec0: fcsel	d11, d1, d2, ne
1828b6ec4: fcmp	d0, d8
1828b6ec8: fcsel	d8, d0, d12, ne
1828b6ecc: ldr	x8, [x28, #0x8d0]
1828b6ed0: cbz	x8, 0x1828b6f00 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6ed4: ldr	x8, [x8, #0x20]
1828b6ed8: cbz	x8, 0x1828b6f00 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6edc: ldr	x8, [x8, #0xd8]
1828b6ee0: cbz	x8, 0x1828b6f00 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6ee4: ldr	x8, [x8, #0x228]
1828b6ee8: cbz	x8, 0x1828b6f00 <_PKGEventsProposeWindowDragMovement+0x6c4>
1828b6eec: ldr	x8, [x8, #0x10]
1828b6ef0: cmp	x8, #0x1
1828b6ef4: cset	w8, eq
1828b6ef8: str	w8, [sp, #0x58]
1828b6efc: b	0x1828b6f04 <_PKGEventsProposeWindowDragMovement+0x6c8>
1828b6f00: str	wzr, [sp, #0x58]
1828b6f04: mov	w0, #0x7                ; =7
1828b6f08: movk	w0, #0x1, lsl #16
1828b6f0c: bl	0x1827cdd84 <_PKGCopySpacesWithOptions>
1828b6f10: mov	x26, x0
1828b6f14: add	x8, sp, #0x150
1828b6f18: adrp	x16, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b6f1c: ldr	x16, [x16, #0x5d0]
1828b6f20: mov	x17, x8
1828b6f24: movk	x17, #0x6ae1, lsl #48
1828b6f28: pacda	x16, x17
1828b6f2c: str	x16, [sp, #0x150]
1828b6f30: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6f34: ldr	d0, [x9, #0x848]
1828b6f38: str	d0, [sp, #0x158]
1828b6f3c: add	x8, x8, #0x10
1828b6f40: adrp	x16, 0x1828ba000 <___copy_helper_block_e8_32b40b+0x2c>
1828b6f44: add	x16, x16, #0x730
1828b6f48: pacia	x16, x8
1828b6f4c: adrp	x8, 0x1e025e000 <___block_descriptor_36_e22_v16?0^{WSWorkspace=}8l+0x10>
1828b6f50: add	x8, x8, #0x170
1828b6f54: stp	x16, x8, [sp, #0x160]
1828b6f58: str	x22, [sp, #0x170]
1828b6f5c: adrp	x16, 0x18283a000 <_WSCompositorCopySurface+0xcc>
1828b6f60: add	x16, x16, #0x8ac
1828b6f64: paciza	x16
1828b6f68: mov	x1, x16
1828b6f6c: add	x2, sp, #0x150
1828b6f70: bl	0x18271c4fc <_x_list_filter>
1828b6f74: mov	x25, x0
1828b6f78: cbz	x26, 0x1828b6f90 <_PKGEventsProposeWindowDragMovement+0x754>
1828b6f7c: ldr	x20, [x26, #0x8]
1828b6f80: mov	x0, x26
1828b6f84: bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x5338bd0>
1828b6f88: mov	x26, x20
1828b6f8c: cbnz	x20, 0x1828b6f7c <_PKGEventsProposeWindowDragMovement+0x740>
1828b6f90: sub	x8, x29, #0xc0
1828b6f94: stp	xzr, x8, [x29, #-0xc0]
1828b6f98: adrp	x8, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b6f9c: ldr	d9, [x8, #0x820]
1828b6fa0: stur	d9, [x29, #-0xb0]
1828b6fa4: mov	x8, #-0x5555555555555556 ; =-6148914691236517206
1828b6fa8: stur	x8, [x29, #-0xa8]
1828b6fac: ldr	x8, [x28, #0x8d0]
1828b6fb0: adrp	x26, 0x1e224a000 <__ZZL31SLEventGetFieldDecodeDescriptorIN3SLS15TokenizedCoding5TokenILNS1_7VersionE3EEENS1_16VersionedDecoderILS3_3EEEEPK28SLEventFieldDecodeDescriptorIT_T0_ES8_E11descriptors+0xa20>
1828b6fb4: add	x26, x26, #0x830
1828b6fb8: cbz	x8, 0x1828b704c <_PKGEventsProposeWindowDragMovement+0x810>
1828b6fbc: ldr	x8, [x8, #0x20]
1828b6fc0: cbz	x8, 0x1828b704c <_PKGEventsProposeWindowDragMovement+0x810>
1828b6fc4: ldr	x8, [x8, #0xd8]
1828b6fc8: cbz	x8, 0x1828b704c <_PKGEventsProposeWindowDragMovement+0x810>
1828b6fcc: ldr	x8, [x8, #0x228]
1828b6fd0: cbz	x8, 0x1828b704c <_PKGEventsProposeWindowDragMovement+0x810>
1828b6fd4: ldr	x8, [x8, #0x10]
1828b6fd8: cbz	x8, 0x1828b704c <_PKGEventsProposeWindowDragMovement+0x810>
1828b6fdc: bl	0x18807efe0 <_objc_msgSend$zeroingContainer+0x534b7e0>
1828b6fe0: ldur	x8, [x29, #-0xb8]
1828b6fe4: str	x0, [x8, #0x18]
1828b6fe8: add	x8, sp, #0x110
1828b6fec: adrp	x16, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b6ff0: ldr	x16, [x16, #0x5d0]
1828b6ff4: mov	x17, x8
1828b6ff8: movk	x17, #0x6ae1, lsl #48
1828b6ffc: pacda	x16, x17
1828b7000: str	x16, [sp, #0x110]
1828b7004: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b7008: ldr	d0, [x9, #0x808]
1828b700c: str	d0, [sp, #0x118]
1828b7010: add	x8, x8, #0x10
1828b7014: adrp	x16, 0x1828ba000 <___copy_helper_block_e8_32b40b+0x2c>
1828b7018: add	x16, x16, #0x758
1828b701c: pacia	x16, x8
1828b7020: stp	x16, x26, [sp, #0x120]
1828b7024: sub	x8, x29, #0xc0
1828b7028: str	x8, [sp, #0x130]
1828b702c: cbz	x25, 0x1828b7074 <_PKGEventsProposeWindowDragMovement+0x838>
1828b7030: mov	x20, x25
1828b7034: ldr	x0, [x20]
1828b7038: add	x1, sp, #0x110
1828b703c: bl	0x18283a96c <__ZL20_apply_foreach_blockPvS_>
1828b7040: ldr	x20, [x20, #0x8]
1828b7044: cbnz	x20, 0x1828b7034 <_PKGEventsProposeWindowDragMovement+0x7f8>
1828b7048: b	0x1828b7074 <_PKGEventsProposeWindowDragMovement+0x838>
1828b704c: bl	0x182ae10a8 <__ZN2WS8Displays9CAManagerEv>
1828b7050: ldr	x16, [x0]
1828b7054: mov	x17, x0
1828b7058: movk	x17, #0x80ec, lsl #48
1828b705c: autda	x16, x17
1828b7060: ldr	x8, [x16, #0xf0]!
1828b7064: movk	x16, #0x7a64, lsl #48
1828b7068: blraa	x8, x16
1828b706c: ldur	x8, [x29, #-0xb8]
1828b7070: str	x0, [x8, #0x18]
1828b7074: sub	x27, x29, #0xe0
1828b7078: stp	xzr, x27, [x29, #-0xe0]
1828b707c: stur	d9, [x29, #-0xd0]
1828b7080: bl	0x18807efe0 <_objc_msgSend$zeroingContainer+0x534b7e0>
1828b7084: stur	x0, [x29, #-0xc8]
1828b7088: add	x8, sp, #0x198
1828b708c: adrp	x16, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b7090: ldr	x16, [x16, #0x5d0]
1828b7094: mov	x17, x8
1828b7098: movk	x17, #0x6ae1, lsl #48
1828b709c: pacda	x16, x17
1828b70a0: str	x16, [sp, #0x198]
1828b70a4: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1828b70a8: ldr	d0, [x9, #0x808]
1828b70ac: str	d0, [sp, #0x1a0]
1828b70b0: add	x20, x8, #0x10
1828b70b4: adrp	x16, 0x1828ba000 <___copy_helper_block_e8_32b40b+0x2c>
1828b70b8: add	x16, x16, #0x7f0
1828b70bc: pacia	x16, x20
1828b70c0: stp	x16, x26, [sp, #0x1a8]
1828b70c4: str	x27, [sp, #0x1b8]
1828b70c8: cbz	x25, 0x1828b70f0 <_PKGEventsProposeWindowDragMovement+0x8b4>
1828b70cc: ldr	x1, [x25]
1828b70d0: ldr	x8, [sp, #0x1a8]
1828b70d4: add	x0, sp, #0x198
1828b70d8: blraa	x8, x20
1828b70dc: ldr	x26, [x25, #0x8]
1828b70e0: mov	x0, x25
1828b70e4: bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x5338bd0>
1828b70e8: mov	x25, x26
1828b70ec: cbnz	x26, 0x1828b70cc <_PKGEventsProposeWindowDragMovement+0x890>
1828b70f0: ldur	x8, [x29, #-0xb8]
1828b70f4: ldr	x26, [x8, #0x18]
1828b70f8: ldur	x8, [x29, #-0xd8]
1828b70fc: ldr	x25, [x8, #0x18]
1828b7100: sub	x0, x29, #0xe0
1828b7104: mov	w1, #0x8                ; =8
1828b7108: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5338820>
1828b710c: sub	x0, x29, #0xc0
1828b7110: mov	w1, #0x8                ; =8
1828b7114: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5338820>
1828b7118: mov	x0, x26
1828b711c: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534b910>
1828b7120: str	d3, [sp, #0x88]
1828b7124: mov	x0, x26
1828b7128: mov.16b	v0, v11
1828b712c: mov.16b	v1, v8
1828b7130: ldp	d3, d2, [sp, #0xe0]
1828b7134: bl	0x18807eff0 <_objc_msgSend$zeroingContainer+0x534b7f0>
1828b7138: mov	x27, x0
1828b713c: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534b910>
1828b7140: mov.16b	v9, v1
1828b7144: cbz	x27, 0x1828b7150 <_PKGEventsProposeWindowDragMovement+0x914>
1828b7148: mov	x0, x27
1828b714c: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x533ff80>
1828b7150: ldr	d0, [sp, #0xa0]
1828b7154: fcmp	d9, d0
1828b7158: fccmp	d9, d8, #0x4, ls
1828b715c: fsub	d0, d9, d8
1828b7160: fadd	d0, d8, d0
1828b7164: fcsel	d14, d8, d0, le
1828b7168: adrp	x8, 0x1e0188000 <_objc_msgSend$zeroingContainer+0x5d454800>
1828b716c: ldr	x8, [x8, #0xad8]
1828b7170: ldp	d1, d0, [x8]
1828b7174: stp	d0, d1, [sp, #0xb8]
1828b7178: ldp	d1, d0, [x8, #0x10]
1828b717c: stp	d0, d1, [sp, #0xa8]
1828b7180: cbz	x24, 0x1828b71c4 <_PKGEventsProposeWindowDragMovement+0x988>
1828b7184: mov	x0, x24
1828b7188: bl	0x1827d68e0 <_PKGManagedSpaceCopyManagedShape>
1828b718c: mov	x27, x0
1828b7190: cbz	x0, 0x1828b71ac <_PKGEventsProposeWindowDragMovement+0x970>
1828b7194: mov	x0, x27
1828b7198: bl	0x18807f110 <_objc_msgSend$zeroingContainer+0x534b910>
1828b719c: stp	d1, d0, [sp, #0xb8]
1828b71a0: stp	d3, d2, [sp, #0xa8]
1828b71a4: mov	x0, x27
1828b71a8: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x533ff80>
1828b71ac: ldr	x0, [x24]
1828b71b0: mov	x1, x22
1828b71b4: bl	0x1827d18f8 <_PKGSpaceContainsWindow>
1828b71b8: tbnz	w0, #0x0, 0x1828b71c4 <_PKGEventsProposeWindowDragMovement+0x988>
1828b71bc: mov	w8, #0x1                ; =1
1828b71c0: strb	w8, [x23, #0xc4]
1828b71c4: mov	x0, x25
1828b71c8: bl	0x18807f440 <_objc_msgSend$zeroingContainer+0x534bc40>
1828b71cc: mov	x24, x0
1828b71d0: adrp	x8, 0x182c5e000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x848>
1828b71d4: ldr	d0, [x8, #0x240]
1828b71d8: str	d0, [sp, #0x90]
1828b71dc: mov.16b	v12, v14
1828b71e0: mov.16b	v0, v11
1828b71e4: str	q0, [sp, #0xd0]
1828b71e8: ldr	d0, [sp, #0xa0]
1828b71ec: fabd	d11, d14, d0
1828b71f0: mov	x0, x24
1828b71f4: bl	0x18807f420 <_objc_msgSend$zeroingContainer+0x534bc20>
1828b71f8: cbz	x0, 0x1828b7554 <_PKGEventsProposeWindowDragMovement+0xd18>
1828b71fc: ldp	d10, d8, [x0]
1828b7200: ldp	d9, d13, [x0, #0x10]
1828b7204: mov.16b	v0, v10
1828b7208: mov.16b	v1, v8
1828b720c: mov.16b	v2, v9
1828b7210: mov.16b	v3, v13
1828b7214: ldr	q4, [sp, #0xd0]
1828b7218: mov.16b	v5, v12
1828b721c: ldp	d7, d6, [sp, #0xe0]
1828b7220: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534b6d0>
1828b7224: cbz	w0, 0x1828b71f0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b7228: ldp	d1, d0, [sp, #0xb8]
1828b722c: ldp	d3, d2, [sp, #0xa8]
1828b7230: bl	0x18807eee0 <_objc_msgSend$zeroingContainer+0x534b6e0>
1828b7234: tbnz	w0, #0x0, 0x1828b7258 <_PKGEventsProposeWindowDragMovement+0xa1c>
1828b7238: ldp	d1, d0, [sp, #0xb8]
1828b723c: ldp	d3, d2, [sp, #0xa8]
1828b7240: mov.16b	v4, v10
1828b7244: mov.16b	v5, v8
1828b7248: mov.16b	v6, v9
1828b724c: mov.16b	v7, v13
1828b7250: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534b6d0>
1828b7254: cbz	w0, 0x1828b71f0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b7258: ldp	d1, d0, [sp, #0x90]
1828b725c: fcmp	d11, d1
1828b7260: cset	w20, ge
1828b7264: ldr	d1, [sp, #0xa0]
1828b7268: ldp	d3, d2, [sp, #0xe0]
1828b726c: mov.16b	v4, v10
1828b7270: mov.16b	v5, v8
1828b7274: mov.16b	v6, v9
1828b7278: mov.16b	v7, v13
1828b727c: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534b6d0>
1828b7280: orr	w8, w0, w20
1828b7284: tbz	w8, #0x0, 0x1828b7330 <_PKGEventsProposeWindowDragMovement+0xaf4>
1828b7288: mov.16b	v0, v10
1828b728c: mov.16b	v1, v8
1828b7290: mov.16b	v2, v9
1828b7294: mov.16b	v3, v13
1828b7298: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534b670>
1828b729c: mov.16b	v14, v0
1828b72a0: ldr	q0, [sp, #0xd0]
1828b72a4: mov.16b	v1, v12
1828b72a8: ldp	d3, d2, [sp, #0xe0]
1828b72ac: bl	0x18807ee70 <_objc_msgSend$zeroingContainer+0x534b670>
1828b72b0: fcmp	d14, d0
1828b72b4: fccmp	d0, d0, #0x1, le
1828b72b8: fcsel	d1, d14, d0, vs
1828b72bc: fcmp	d14, d14
1828b72c0: fcsel	d14, d0, d1, vs
1828b72c4: mov.16b	v0, v10
1828b72c8: mov.16b	v1, v8
1828b72cc: mov.16b	v2, v9
1828b72d0: mov.16b	v3, v13
1828b72d4: bl	0x18807ee30 <_objc_msgSend$zeroingContainer+0x534b630>
1828b72d8: mov.16b	v15, v0
1828b72dc: ldr	q0, [sp, #0xd0]
1828b72e0: mov.16b	v1, v12
1828b72e4: ldp	d3, d2, [sp, #0xe0]
1828b72e8: bl	0x18807ee30 <_objc_msgSend$zeroingContainer+0x534b630>
1828b72ec: fcmp	d15, d0
1828b72f0: fccmp	d0, d0, #0x1, pl
1828b72f4: fcsel	d1, d15, d0, vs
1828b72f8: fcmp	d15, d15
1828b72fc: fcsel	d15, d0, d1, vs
1828b7300: mov.16b	v0, v10
1828b7304: mov.16b	v1, v8
1828b7308: mov.16b	v2, v9
1828b730c: mov.16b	v3, v13
1828b7310: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534b680>
1828b7314: fsub	d2, d15, d14
1828b7318: ldr	d3, [sp, #0x88]
1828b731c: fsub	d1, d0, d3
1828b7320: mov	x0, x26
1828b7324: mov.16b	v0, v14
1828b7328: bl	0x18807f150 <_objc_msgSend$zeroingContainer+0x534b950>
1828b732c: tbnz	w0, #0x0, 0x1828b71f0 <_PKGEventsProposeWindowDragMovement+0x9b4>
1828b7330: ldr	w8, [sp, #0x58]
1828b7334: cbz	w8, 0x1828b7394 <_PKGEventsProposeWindowDragMovement+0xb58>
1828b7338: ldp	d0, d1, [sp, #0x98]
1828b733c: ldp	d3, d2, [sp, #0xe0]
1828b7340: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534b680>
1828b7344: mov.16b	v14, v0
1828b7348: mov.16b	v0, v10
1828b734c: mov.16b	v1, v8
1828b7350: mov.16b	v2, v9
1828b7354: mov.16b	v3, v13
1828b7358: bl	0x18807ee40 <_objc_msgSend$zeroingContainer+0x534b640>
1828b735c: fcmp	d14, d0
1828b7360: fccmp	d0, d0, #0x1, pl
1828b7364: fcsel	d1, d14, d0, vs
1828b7368: fcmp	d14, d14
1828b736c: fcsel	d11, d0, d1, vs
1828b7370: ldr	q0, [sp, #0xd0]
1828b7374: mov.16b	v1, v12
1828b7378: ldp	d3, d2, [sp, #0xe0]
1828b737c: bl	0x18807ee80 <_objc_msgSend$zeroingContainer+0x534b680>
1828b7380: fcmp	d11, d0
1828b7384: fcsel	d14, d11, d12, gt
1828b7388: ldr	q0, [sp, #0xd0]
1828b738c: mov.16b	v11, v0
1828b7390: b	0x1828b7514 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b7394: stp	d10, d8, [sp]
1828b7398: stp	d9, d13, [sp, #0x10]
1828b739c: ldp	d0, d1, [sp, #0x98]
1828b73a0: ldp	d3, d2, [sp, #0xe0]
1828b73a4: ldr	q4, [sp, #0xd0]
1828b73a8: mov.16b	v5, v12
1828b73ac: mov.16b	v6, v2
1828b73b0: mov.16b	v7, v3
1828b73b4: mov	w0, #0x1                ; =1
1828b73b8: mov	w1, #0x0                ; =0
1828b73bc: bl	0x1828ba3bc <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b73c0: str	d1, [sp, #0x50]
1828b73c4: str	d3, [sp, #0x40]
1828b73c8: mov.16b	v15, v0
1828b73cc: mov.16b	v14, v2
1828b73d0: stp	d9, d13, [sp, #0x10]
1828b73d4: stp	d10, d8, [sp]
1828b73d8: ldp	d0, d1, [sp, #0x98]
1828b73dc: ldp	d3, d2, [sp, #0xe0]
1828b73e0: ldr	q4, [sp, #0xd0]
1828b73e4: mov.16b	v5, v12
1828b73e8: mov.16b	v6, v2
1828b73ec: mov.16b	v7, v3
1828b73f0: mov	w0, #0x0                ; =0
1828b73f4: mov	w1, #0x1                ; =1
1828b73f8: bl	0x1828ba3bc <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b73fc: str	d1, [sp, #0x48]
1828b7400: stp	d3, d2, [sp, #0x30]
1828b7404: mov.16b	v11, v0
1828b7408: mov.16b	v0, v15
1828b740c: ldr	d1, [sp, #0x50]
1828b7410: mov.16b	v2, v14
1828b7414: ldr	d3, [sp, #0x40]
1828b7418: mov.16b	v4, v10
1828b741c: mov.16b	v5, v8
1828b7420: mov.16b	v6, v9
1828b7424: mov.16b	v7, v13
1828b7428: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534b6d0>
1828b742c: mov	x27, x0
1828b7430: mov.16b	v0, v11
1828b7434: ldr	d1, [sp, #0x48]
1828b7438: ldp	d3, d2, [sp, #0x30]
1828b743c: mov.16b	v4, v10
1828b7440: mov.16b	v5, v8
1828b7444: mov.16b	v6, v9
1828b7448: mov.16b	v7, v13
1828b744c: bl	0x18807eed0 <_objc_msgSend$zeroingContainer+0x534b6d0>
1828b7450: mov.16b	v2, v14
1828b7454: str	d11, [sp, #0x28]
1828b7458: eor	w8, w0, #0x1
1828b745c: orr	w9, w27, w8
1828b7460: mov.16b	v11, v15
1828b7464: ldr	d14, [sp, #0x50]
1828b7468: tbz	w9, #0x0, 0x1828b7514 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b746c: eor	w9, w27, #0x1
1828b7470: orr	w10, w0, w9
1828b7474: ldr	d11, [sp, #0x28]
1828b7478: ldr	d14, [sp, #0x48]
1828b747c: tbz	w10, #0x0, 0x1828b7514 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b7480: and	w8, w8, w9
1828b7484: cmp	w8, #0x1
1828b7488: b.ne	0x1828b74e0 <_PKGEventsProposeWindowDragMovement+0xca4>
1828b748c: mov.16b	v0, v15
1828b7490: ldr	d1, [sp, #0x50]
1828b7494: ldr	d3, [sp, #0x40]
1828b7498: ldr	q4, [sp, #0xd0]
1828b749c: mov.16b	v5, v12
1828b74a0: ldp	d7, d6, [sp, #0xe0]
1828b74a4: bl	0x1828ba66c <__ZL19rectDistanceSquared6CGRectS_>
1828b74a8: ldr	d11, [sp, #0x28]
1828b74ac: mov.16b	v14, v0
1828b74b0: mov.16b	v0, v11
1828b74b4: ldr	d1, [sp, #0x48]
1828b74b8: ldp	d3, d2, [sp, #0x30]
1828b74bc: ldr	q4, [sp, #0xd0]
1828b74c0: mov.16b	v5, v12
1828b74c4: ldp	d7, d6, [sp, #0xe0]
1828b74c8: bl	0x1828ba66c <__ZL19rectDistanceSquared6CGRectS_>
1828b74cc: fcmp	d14, d0
1828b74d0: fcsel	d11, d15, d11, mi
1828b74d4: ldp	d1, d0, [sp, #0x48]
1828b74d8: fcsel	d14, d0, d1, mi
1828b74dc: b	0x1828b7514 <_PKGEventsProposeWindowDragMovement+0xcd8>
1828b74e0: stp	d10, d8, [sp]
1828b74e4: stp	d9, d13, [sp, #0x10]
1828b74e8: ldp	d0, d1, [sp, #0x98]
1828b74ec: ldp	d3, d2, [sp, #0xe0]
1828b74f0: ldr	q4, [sp, #0xd0]
1828b74f4: mov.16b	v5, v12
1828b74f8: mov.16b	v6, v2
1828b74fc: mov.16b	v7, v3
1828b7500: mov	w0, #0x1                ; =1
1828b7504: mov	w1, #0x1                ; =1
1828b7508: bl	0x1828ba3bc <__ZL29ejectMotionFromInteriorOfRect6CGRectS_S_bb>
1828b750c: mov.16b	v11, v0
1828b7510: mov.16b	v14, v1
1828b7514: ldp	d1, d0, [sp, #0xb8]
1828b7518: ldp	d3, d2, [sp, #0xa8]
1828b751c: mov.16b	v4, v10
1828b7520: mov.16b	v5, v8
1828b7524: mov.16b	v6, v9
1828b7528: mov.16b	v7, v13
1828b752c: bl	0x18807edf0 <_objc_msgSend$zeroingContainer+0x534b5f0>
1828b7530: tbnz	w0, #0x0, 0x1828b71dc <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b7534: ldr	q0, [sp, #0xd0]
1828b7538: fcmp	d11, d0
1828b753c: b.ne	0x1828b7548 <_PKGEventsProposeWindowDragMovement+0xd0c>
1828b7540: fcmp	d14, d12
1828b7544: b.eq	0x1828b71dc <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b7548: mov	w8, #0x1                ; =1
1828b754c: strb	w8, [x23, #0xc4]
1828b7550: b	0x1828b71dc <_PKGEventsProposeWindowDragMovement+0x9a0>
1828b7554: mov	x0, x24
1828b7558: bl	0x18807f4c0 <_objc_msgSend$zeroingContainer+0x534bcc0>
1828b755c: cbz	x26, 0x1828b7568 <_PKGEventsProposeWindowDragMovement+0xd2c>
1828b7560: mov	x0, x26
1828b7564: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x533ff80>
1828b7568: ldp	d13, d9, [sp, #0x60]
1828b756c: cbz	x25, 0x1828b7578 <_PKGEventsProposeWindowDragMovement+0xd3c>
1828b7570: mov	x0, x25
1828b7574: bl	0x188073780 <_objc_msgSend$zeroingContainer+0x533ff80>
1828b7578: ldr	w26, [sp, #0x5c]
1828b757c: ldr	x8, [x28, #0x8d0]
1828b7580: cbz	x8, 0x1828b7594 <_PKGEventsProposeWindowDragMovement+0xd58>
1828b7584: ldr	x9, [x8, #0x20]
1828b7588: cbz	x9, 0x1828b7598 <_PKGEventsProposeWindowDragMovement+0xd5c>
1828b758c: ldr	x9, [x9, #0xb0]
1828b7590: b	0x1828b7598 <_PKGEventsProposeWindowDragMovement+0xd5c>
1828b7594: mov	x9, #0x0                ; =0
1828b7598: ldrb	w10, [x9, #0x18]
1828b759c: tbz	w10, #0x1, 0x1828b75e0 <_PKGEventsProposeWindowDragMovement+0xda4>
1828b75a0: ldr	w9, [x9, #0x14]
1828b75a4: cbz	w9, 0x1828b75e0 <_PKGEventsProposeWindowDragMovement+0xda4>
1828b75a8: ldr	w1, [x22]
1828b75ac: mov	w0, #0x533              ; =1331
1828b75b0: ldp	d0, d1, [sp, #0x70]
1828b75b4: mov.16b	v2, v9
1828b75b8: mov.16b	v3, v13
1828b75bc: mov	x2, x19
1828b75c0: ldr	d4, [sp, #0x80]
1828b75c4: ldr	q5, [sp, #0xd0]
1828b75c8: mov.16b	v6, v12
1828b75cc: mov	x3, x21
1828b75d0: mov	x4, x26
1828b75d4: mov	w5, #0x0                ; =0
1828b75d8: bl	0x1828b65b4 <__ZL33postWindowManagerDragNotification22CGPackagesNotificationj7CGPointS0_ydS0_bbb>
1828b75dc: b	0x1828b7604 <_PKGEventsProposeWindowDragMovement+0xdc8>
1828b75e0: ldr	x8, [x8, #0x20]
1828b75e4: ldr	x8, [x8, #0xd8]
1828b75e8: ldr	x0, [x8, #0x468]
1828b75ec: ldr	q0, [sp, #0xd0]
1828b75f0: mov.16b	v1, v12
1828b75f4: mov.16b	v2, v9
1828b75f8: mov.16b	v3, v13
1828b75fc: mov	x2, x19
1828b7600: bl	0x1880179b0 <_objc_msgSend$zeroingContainer+0x52e41b0>
1828b7604: bl	0x1828b6038 <__ZL46_setPressureConfigurationOverrideForWindowDragv>
1828b7608: ldur	x8, [x29, #-0xa0]
1828b760c: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1828b7610: ldr	x9, [x9, #0x5f0]
1828b7614: ldr	x9, [x9]
1828b7618: cmp	x9, x8
1828b761c: b.ne	0x1828b7650 <_PKGEventsProposeWindowDragMovement+0xe14>
1828b7620: add	sp, sp, #0x210
1828b7624: ldp	x29, x30, [sp, #0x90]
1828b7628: ldp	x20, x19, [sp, #0x80]
1828b762c: ldp	x22, x21, [sp, #0x70]
1828b7630: ldp	x24, x23, [sp, #0x60]
1828b7634: ldp	x26, x25, [sp, #0x50]
1828b7638: ldp	x28, x27, [sp, #0x40]
1828b763c: ldp	d9, d8, [sp, #0x30]
1828b7640: ldp	d11, d10, [sp, #0x20]
1828b7644: ldp	d13, d12, [sp, #0x10]
1828b7648: ldp	d15, d14, [sp], #0xa0
1828b764c: retab
1828b7650: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
1828b7654: mov	x19, x0
1828b7658: add	x0, sp, #0x150
1828b765c: b	0x1828b766c <_PKGEventsProposeWindowDragMovement+0xe30>
1828b7660: b	0x1828b7664 <_PKGEventsProposeWindowDragMovement+0xe28>
1828b7664: mov	x19, x0
1828b7668: sub	x0, x29, #0xc0
1828b766c: mov	w1, #0x8                ; =8
1828b7670: bl	0x18806c020 <_objc_msgSend$zeroingContainer+0x5338820>
1828b7674: b	0x1828b767c <_PKGEventsProposeWindowDragMovement+0xe40>
1828b7678: mov	x19, x0
1828b767c: mov	x0, x19
1828b7680: bl	0x18806c090 <_objc_msgSend$zeroingContainer+0x5338890>
