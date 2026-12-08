18ad8b27c	pacibsp
18ad8b280	stp x20,x19,[sp, #-0x20]!
18ad8b284	stp x29,x30,[sp, #0x10]
18ad8b288	add x29,sp,#0x10
18ad8b28c	mov x19,x0
18ad8b290	bl 0x190108eb0
18ad8b294	bl 0x19003dec0
18ad8b298	cbz w0,0x18ad8b2d0
18ad8b29c	cbz x19,0x18ad8b2b4
18ad8b2a0	adrp x8,0x1eb4ab000
18ad8b2a4	ldrsw x8,[x8, #0xdc0]
18ad8b2a8	add x8,x19,x8
18ad8b2ac	ldr x8,[x8]
18ad8b2b0	ldr x19,[x8, #0x2d8]
18ad8b2b4	mov x0,x19
18ad8b2b8	bl 0x19008e530
18ad8b2bc	tbnz w0,#0x0,0x18ad8b2cc
18ad8b2c0	mov x0,x19
18ad8b2c4	bl 0x19008e3b0
18ad8b2c8	tbz w0,#0x0,0x18ad8b2dc
18ad8b2cc	mov w0,#0x1
18ad8b2d0	ldp x29,x30,[sp, #0x10]
18ad8b2d4	ldp x20,x19,[sp], #0x20
18ad8b2d8	retab
18ad8b2dc	mov x0,x19
18ad8b2e0	ldp x29,x30,[sp, #0x10]
18ad8b2e4	ldp x20,x19,[sp], #0x20
18ad8b2e8	autibsp
18ad8b2ec	eor x16,x30,x30, LSL #0x1
18ad8b2f0	tbz x16,#0x3e,0x18ad8b2f8
18ad8b2f4	brk #0xc471
18ad8b2f8	b 0x19008e440
