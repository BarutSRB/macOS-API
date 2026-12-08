; 27.3-26C5056a-arm64e SkyLight _audit_token_is_unlimited
; LC_FUNCTION_STARTS interval [0x182738550,0x1827385dc) size 140
182738550: pacibsp
182738554: sub	sp, sp, #0x70
182738558: stp	x20, x19, [sp, #0x50]
18273855c: stp	x29, x30, [sp, #0x60]
182738560: add	x29, sp, #0x60
182738564: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
182738568: ldr	x8, [x8, #0x5f0]
18273856c: ldr	x8, [x8]
182738570: stur	x8, [x29, #-0x18]
182738574: ldp	q0, q1, [x0]
182738578: stp	q0, q1, [sp]
18273857c: ldp	q2, q0, [x0]
182738580: stp	q2, q0, [sp, #0x20]
182738584: add	x0, sp, #0x20
182738588: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
18273858c: mov	x19, x0
182738590: mov	x0, sp
182738594: bl	0x188080a90 <_objc_msgSend$zeroingContainer+0x534d290>
182738598: cbz	w19, 0x1827385ac <_audit_token_is_unlimited+0x5c>
18273859c: bl	0x18806c420 <_objc_msgSend$zeroingContainer+0x5338c20>
1827385a0: cmp	w19, w0
1827385a4: cset	w0, eq
1827385a8: b	0x1827385b0 <_audit_token_is_unlimited+0x60>
1827385ac: mov	w0, #0x1                ; =1
1827385b0: ldur	x8, [x29, #-0x18]
1827385b4: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1827385b8: ldr	x9, [x9, #0x5f0]
1827385bc: ldr	x9, [x9]
1827385c0: cmp	x9, x8
1827385c4: b.ne	0x1827385d8 <_audit_token_is_unlimited+0x88>
1827385c8: ldp	x29, x30, [sp, #0x60]
1827385cc: ldp	x20, x19, [sp, #0x50]
1827385d0: add	sp, sp, #0x70
1827385d4: retab
1827385d8: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
