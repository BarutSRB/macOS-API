18e19dca4	pacibsp
18e19dca8	sub sp,sp,#0x40
18e19dcac	stp x22,x21,[sp, #0x10]
18e19dcb0	stp x20,x19,[sp, #0x20]
18e19dcb4	stp x29,x30,[sp, #0x30]
18e19dcb8	add x29,sp,#0x30
18e19dcbc	mov x19,x1
18e19dcc0	mov x20,x0
18e19dcc4	tbnz w3,#0x0,0x18e19de98
18e19dcc8	mov x21,x2
18e19dccc	adrp x1,0x18e287000
18e19dcd0	add x1,x1,#0xe4c
18e19dcd4	mov x0,x19
18e19dcd8	bl 0x18deb5ed8
18e19dcdc	ldrb w8,[x20, #0x10]
18e19dce0	lsl w21,w21,#0x1
18e19dce4	cmp w8,#0x3
18e19dce8	b.hi 0x18e19dd30
18e19dcec	add w8,w21,#0x2
18e19dcf0	adrp x9,0x18e262000
18e19dcf4	add x9,x9,#0x34a
18e19dcf8	stp x8,x9,[sp]
18e19dcfc	adrp x1,0x18e26e000
18e19dd00	add x1,x1,#0x7cb
18e19dd04	mov x0,x19
18e19dd08	bl 0x18deb5ed8
18e19dd0c	ldrb w8,[x20, #0x10]
18e19dd10	adrp x9,0x1e081a000
18e19dd14	add x9,x9,#0xa58
18e19dd18	ldr x8,[x9, x8, LSL #0x3]
18e19dd1c	str x8,[sp]
18e19dd20	adrp x1,0x18e287000
18e19dd24	add x1,x1,#0xe5c
18e19dd28	mov x0,x19
18e19dd2c	bl 0x18deb5ed8
18e19dd30	ldrb w8,[x20, #0xd]
18e19dd34	tbz w8,#0x0,0x18e19dd68
18e19dd38	add w8,w21,#0x2
18e19dd3c	adrp x9,0x18e262000
18e19dd40	add x9,x9,#0x34a
18e19dd44	stp x8,x9,[sp]
18e19dd48	adrp x1,0x18e26e000
18e19dd4c	add x1,x1,#0x7cb
18e19dd50	mov x0,x19
18e19dd54	bl 0x18deb5ed8
18e19dd58	adrp x1,0x18e287000
18e19dd5c	add x1,x1,#0xe66
18e19dd60	mov x0,x19
18e19dd64	bl 0x18deb5ed8
18e19dd68	ldr s0,[x20, #0x14]
18e19dd6c	fmov s1,0x3f800000
18e19dd70	fcmp s0,s1
18e19dd74	b.pl 0x18e19ddb4
18e19dd78	add w8,w21,#0x2
18e19dd7c	adrp x9,0x18e262000
18e19dd80	add x9,x9,#0x34a
18e19dd84	stp x8,x9,[sp]
18e19dd88	adrp x1,0x18e26e000
18e19dd8c	add x1,x1,#0x7cb
18e19dd90	mov x0,x19
18e19dd94	bl 0x18deb5ed8
18e19dd98	ldr s0,[x20, #0x14]
18e19dd9c	fcvt d0,s0
18e19dda0	str d0,[sp]
18e19dda4	adrp x1,0x18e287000
18e19dda8	add x1,x1,#0xe89
18e19ddac	mov x0,x19
18e19ddb0	bl 0x18deb5ed8
18e19ddb4	ldr w8,[x20, #0xc]
18e19ddb8	tbnz w8,#0x9,0x18e19de24
18e19ddbc	tbnz w8,#0xa,0x18e19de5c
18e19ddc0	tbz w8,#0xb,0x18e19ddf4
18e19ddc4	add w8,w21,#0x2
18e19ddc8	adrp x9,0x18e262000
18e19ddcc	add x9,x9,#0x34a
18e19ddd0	stp x8,x9,[sp]
18e19ddd4	adrp x1,0x18e26e000
18e19ddd8	add x1,x1,#0x7cb
18e19dddc	mov x0,x19
18e19dde0	bl 0x18deb5ed8
18e19dde4	adrp x1,0x18e287000
18e19dde8	add x1,x1,#0xee6
18e19ddec	mov x0,x19
18e19ddf0	bl 0x18deb5ed8
18e19ddf4	adrp x1,0x18e28b000
18e19ddf8	add x1,x1,#0xe92
18e19ddfc	mov x0,x19
18e19de00	ldp x29,x30,[sp, #0x30]
18e19de04	ldp x20,x19,[sp, #0x20]
18e19de08	ldp x22,x21,[sp, #0x10]
18e19de0c	add sp,sp,#0x40
18e19de10	autibsp
18e19de14	eor x16,x30,x30, LSL #0x1
18e19de18	tbz x16,#0x3e,0x18e19de20
18e19de1c	brk #0xc471
18e19de20	b 0x18deb5ed8
18e19de24	add w8,w21,#0x2
18e19de28	adrp x9,0x18e262000
18e19de2c	add x9,x9,#0x34a
18e19de30	stp x8,x9,[sp]
18e19de34	adrp x1,0x18e26e000
18e19de38	add x1,x1,#0x7cb
18e19de3c	mov x0,x19
18e19de40	bl 0x18deb5ed8
18e19de44	adrp x1,0x18e287000
18e19de48	add x1,x1,#0xeab
18e19de4c	mov x0,x19
18e19de50	bl 0x18deb5ed8
18e19de54	ldr w8,[x20, #0xc]
18e19de58	tbz w8,#0xa,0x18e19ddc0
18e19de5c	add w8,w21,#0x2
18e19de60	adrp x9,0x18e262000
18e19de64	add x9,x9,#0x34a
18e19de68	stp x8,x9,[sp]
18e19de6c	adrp x1,0x18e26e000
18e19de70	add x1,x1,#0x7cb
18e19de74	mov x0,x19
18e19de78	bl 0x18deb5ed8
18e19de7c	adrp x1,0x18e287000
18e19de80	add x1,x1,#0xecc
18e19de84	mov x0,x19
18e19de88	bl 0x18deb5ed8
18e19de8c	ldr w8,[x20, #0xc]
18e19de90	tbnz w8,#0xb,0x18e19ddc4
18e19de94	b 0x18e19ddf4
18e19de98	adrp x1,0x18e287000
18e19de9c	add x1,x1,#0xe34
18e19dea0	mov x0,x19
18e19dea4	bl 0x18deb5ed8
18e19dea8	ldrb w8,[x20, #0x10]
18e19deac	cmp x8,#0x3
18e19deb0	b.hi 0x18e19ded4
18e19deb4	adrp x9,0x1e081a000
18e19deb8	add x9,x9,#0xa58
18e19debc	ldr x8,[x9, x8, LSL #0x3]
18e19dec0	str x8,[sp]
18e19dec4	adrp x1,0x18e279000
18e19dec8	add x1,x1,#0xc95
18e19decc	mov x0,x19
18e19ded0	bl 0x18deb5ed8
18e19ded4	ldr w8,[x20, #0xc]
18e19ded8	adrp x9,0x18e287000
18e19dedc	add x9,x9,#0xe43
18e19dee0	adrp x10,0x18e262000
18e19dee4	add x10,x10,#0x34a
18e19dee8	tst w8,#0x200
18e19deec	csel x8,x10,x9,eq
18e19def0	str x8,[sp]
18e19def4	adrp x1,0x18e279000
18e19def8	add x1,x1,#0xc95
18e19defc	mov x0,x19
18e19df00	bl 0x18deb5ed8
18e19df04	ldp x29,x30,[sp, #0x30]
18e19df08	ldp x20,x19,[sp, #0x20]
18e19df0c	ldp x22,x21,[sp, #0x10]
18e19df10	add sp,sp,#0x40
18e19df14	retab
