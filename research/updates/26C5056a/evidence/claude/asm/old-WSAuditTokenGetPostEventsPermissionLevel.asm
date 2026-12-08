; 27.3-26C5047e-arm64e SkyLight _WSAuditTokenGetPostEventsPermissionLevel
; LC_FUNCTION_STARTS interval [0x182738748,0x18273884c) size 260
182738748: pacibsp
18273874c: sub	sp, sp, #0x70
182738750: stp	x20, x19, [sp, #0x50]
182738754: stp	x29, x30, [sp, #0x60]
182738758: add	x29, sp, #0x60
18273875c: mov	x19, x0
182738760: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182738764: ldr	x8, [x8, #0x5c8]
182738768: ldr	x8, [x8]
18273876c: stur	x8, [x29, #-0x18]
182738770: ldp	q0, q1, [x0]
182738774: stp	q0, q1, [sp, #0x20]
182738778: adrp	x1, 0x1e0259000 <___block_descriptor_32_e33_v16?0"STMediaStatusDomainData"8l>
18273877c: add	x1, x1, #0x730
182738780: adrp	x16, 0x182739000 <_WSCallerHasDirectScreenCaptureAllowed+0x8c>
182738784: add	x16, x16, #0x95c
182738788: paciza	x16
18273878c: mov	x2, x16
182738790: add	x0, sp, #0x20
182738794: bl	0x1827394f0 <_WSAuditTokenHoldsCachedProcessRight>
182738798: tbz	w0, #0x0, 0x1827387a4 <_WSAuditTokenGetPostEventsPermissionLevel+0x5c>
18273879c: mov	w0, #0x2                ; =2
1827387a0: b	0x182738808 <_WSAuditTokenGetPostEventsPermissionLevel+0xc0>
1827387a4: ldp	q0, q1, [x19]
1827387a8: stp	q0, q1, [sp]
1827387ac: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
1827387b0: ldr	x8, [x8, #0x248]
1827387b4: cmn	x8, #0x1
1827387b8: b.ne	0x182738830 <_WSAuditTokenGetPostEventsPermissionLevel+0xe8>
1827387bc: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
1827387c0: ldrb	w8, [x8, #0x240]
1827387c4: cmp	w8, #0x1
1827387c8: b.ne	0x182738804 <_WSAuditTokenGetPostEventsPermissionLevel+0xbc>
1827387cc: adrp	x1, 0x1e0259000 <___block_descriptor_32_e33_v16?0"STMediaStatusDomainData"8l>
1827387d0: add	x1, x1, #0x760
1827387d4: adrp	x16, 0x182739000 <_WSCallerHasDirectScreenCaptureAllowed+0x8c>
1827387d8: add	x16, x16, #0x754
1827387dc: paciza	x16
1827387e0: mov	x2, x16
1827387e4: mov	x0, sp
1827387e8: bl	0x1827394f0 <_WSAuditTokenHoldsCachedProcessRight>
1827387ec: cbz	w0, 0x182738808 <_WSAuditTokenGetPostEventsPermissionLevel+0xc0>
1827387f0: bl	0x1826ed258 <_WSIsPerTargetTCCSupportAvailable>
1827387f4: cmp	w0, #0x0
1827387f8: mov	w8, #0x1                ; =1
1827387fc: cinc	w0, w8, eq
182738800: b	0x182738808 <_WSAuditTokenGetPostEventsPermissionLevel+0xc0>
182738804: mov	w0, #0x0                ; =0
182738808: ldur	x8, [x29, #-0x18]
18273880c: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182738810: ldr	x9, [x9, #0x5c8]
182738814: ldr	x9, [x9]
182738818: cmp	x9, x8
18273881c: b.ne	0x182738848 <_WSAuditTokenGetPostEventsPermissionLevel+0x100>
182738820: ldp	x29, x30, [sp, #0x60]
182738824: ldp	x20, x19, [sp, #0x50]
182738828: add	sp, sp, #0x70
18273882c: retab
182738830: adrp	x0, 0x1eb1ee000 <_gIdleQueue+0x60>
182738834: add	x0, x0, #0x248
182738838: adrp	x1, 0x1e2242000 <___block_descriptor_76_e8_32r40r_e9_v16?0^v8l+0x18>
18273883c: add	x1, x1, #0x2a8
182738840: bl	0x188076560 <_objc_msgSend$zeroingContainer+0x53435a0>
182738844: b	0x1827387bc <_WSAuditTokenGetPostEventsPermissionLevel+0x74>
182738848: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
