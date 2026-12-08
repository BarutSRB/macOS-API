; 27.3-26C5056a-arm64e SkyLight __ZL21update_tap_revocationP11CGXEventTap
; LC_FUNCTION_STARTS interval [0x1829ebd20,0x1829ebebc) size 412
1829ebd20: pacibsp
1829ebd24: sub	sp, sp, #0x60
1829ebd28: stp	x22, x21, [sp, #0x30]
1829ebd2c: stp	x20, x19, [sp, #0x40]
1829ebd30: stp	x29, x30, [sp, #0x50]
1829ebd34: add	x29, sp, #0x50
1829ebd38: mov	x20, x0
1829ebd3c: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829ebd40: ldr	x8, [x8, #0x5f0]
1829ebd44: ldr	x8, [x8]
1829ebd48: str	x8, [sp, #0x28]
1829ebd4c: ldur	q0, [x0, #0xa4]
1829ebd50: ldur	q1, [x0, #0xb4]
1829ebd54: stp	q0, q1, [sp]
1829ebd58: mov	x0, sp
1829ebd5c: bl	0x182738484 <_WSAuditTokenGetPostEventsPermissionLevel>
1829ebd60: mov	x19, x0
1829ebd64: cmp	w0, #0x4
1829ebd68: ccmp	w0, #0x2, #0x4, ne
1829ebd6c: b.ne	0x1829ebd78 <__ZL21update_tap_revocationP11CGXEventTap+0x58>
1829ebd70: mov	w8, #0x0                ; =0
1829ebd74: b	0x1829ebd90 <__ZL21update_tap_revocationP11CGXEventTap+0x70>
1829ebd78: cmp	w19, #0x1
1829ebd7c: b.ne	0x1829ebe0c <__ZL21update_tap_revocationP11CGXEventTap+0xec>
1829ebd80: ldr	w8, [x20, #0x24]
1829ebd84: sub	w8, w8, #0x4
1829ebd88: cmn	w8, #0x3
1829ebd8c: cset	w8, lo
1829ebd90: ldrb	w9, [x20, #0x50]
1829ebd94: cmp	w9, w8
1829ebd98: b.eq	0x1829ebe88 <__ZL21update_tap_revocationP11CGXEventTap+0x168>
1829ebd9c: strb	w8, [x20, #0x50]
1829ebda0: cbnz	w8, 0x1829ebe1c <__ZL21update_tap_revocationP11CGXEventTap+0xfc>
1829ebda4: strb	wzr, [x20, #0x53]
1829ebda8: stp	xzr, xzr, [x20, #0xd8]
1829ebdac: ldr	w8, [x20, #0x3c]
1829ebdb0: stp	w8, w8, [x20, #0x40]
1829ebdb4: str	xzr, [x20, #0xe8]
1829ebdb8: str	wzr, [x20, #0xf0]
1829ebdbc: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
1829ebdc0: ldr	x21, [x8, #0xf68]
1829ebdc4: mov	x0, x21
1829ebdc8: mov	w1, #0x0                ; =0
1829ebdcc: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
1829ebdd0: cbz	w0, 0x1829ebe88 <__ZL21update_tap_revocationP11CGXEventTap+0x168>
1829ebdd4: ldr	w8, [x20, #0x20]
1829ebdd8: ldr	x9, [x20, #0x98]
1829ebddc: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1829ebde0: ldr	d0, [x10, #0x9b0]
1829ebde4: str	s0, [sp]
1829ebde8: str	w8, [sp, #0x4]
1829ebdec: mov	w8, #0x400              ; =1024
1829ebdf0: strh	w8, [sp, #0x8]
1829ebdf4: stur	w9, [sp, #0xa]
1829ebdf8: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1829ebdfc: add	x0, x0, #0x0
1829ebe00: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
1829ebe04: add	x3, x3, #0xea2
1829ebe08: b	0x1829ebe74 <__ZL21update_tap_revocationP11CGXEventTap+0x154>
1829ebe0c: ldrb	w8, [x20, #0x50]
1829ebe10: tbnz	w8, #0x0, 0x1829ebe88 <__ZL21update_tap_revocationP11CGXEventTap+0x168>
1829ebe14: mov	w8, #0x1                ; =1
1829ebe18: strb	w8, [x20, #0x50]
1829ebe1c: mov	x0, x20
1829ebe20: bl	0x1829ee8c4 <__ZL17flush_to_next_tapP11CGXEventTap>
1829ebe24: str	xzr, [x20, #0xd0]
1829ebe28: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
1829ebe2c: ldr	x21, [x8, #0xf68]
1829ebe30: mov	x0, x21
1829ebe34: mov	w1, #0x0                ; =0
1829ebe38: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
1829ebe3c: cbz	w0, 0x1829ebe88 <__ZL21update_tap_revocationP11CGXEventTap+0x168>
1829ebe40: ldr	w8, [x20, #0x20]
1829ebe44: ldr	x9, [x20, #0x98]
1829ebe48: adrp	x10, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
1829ebe4c: ldr	d0, [x10, #0x9b0]
1829ebe50: str	s0, [sp]
1829ebe54: str	w8, [sp, #0x4]
1829ebe58: mov	w8, #0x400              ; =1024
1829ebe5c: strh	w8, [sp, #0x8]
1829ebe60: stur	w9, [sp, #0xa]
1829ebe64: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
1829ebe68: add	x0, x0, #0x0
1829ebe6c: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
1829ebe70: add	x3, x3, #0xe57
1829ebe74: mov	x4, sp
1829ebe78: mov	x1, x21
1829ebe7c: mov	w2, #0x0                ; =0
1829ebe80: mov	w5, #0xe                ; =14
1829ebe84: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342770>
1829ebe88: ldr	x8, [sp, #0x28]
1829ebe8c: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829ebe90: ldr	x9, [x9, #0x5f0]
1829ebe94: ldr	x9, [x9]
1829ebe98: cmp	x9, x8
1829ebe9c: b.ne	0x1829ebeb8 <__ZL21update_tap_revocationP11CGXEventTap+0x198>
1829ebea0: mov	x0, x19
1829ebea4: ldp	x29, x30, [sp, #0x50]
1829ebea8: ldp	x20, x19, [sp, #0x40]
1829ebeac: ldp	x22, x21, [sp, #0x30]
1829ebeb0: add	sp, sp, #0x60
1829ebeb4: retab
1829ebeb8: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
