182ab4c68	pacibsp
182ab4c6c	stp x20,x19,[sp, #-0x20]!
182ab4c70	stp x29,x30,[sp, #0x10]
182ab4c74	add x29,sp,#0x10
182ab4c78	mov x19,x0
182ab4c7c	ldr x16,[x0]
182ab4c80	mov x17,x0
182ab4c84	movk x17,#0xc333, LSL #48
182ab4c88	autda x16,x17
182ab4c8c	mov x17,#0x130
182ab4c90	add x16,x16,x17
182ab4c94	ldr x8,[x16]
182ab4c98	movk x16,#0x47a1, LSL #48
182ab4c9c	blraa x8,x16
182ab4ca0	cbz w0,0x182ab4cc8
182ab4ca4	adrp x8,0x1eb129000
182ab4ca8	ldrb w8,[x8, #0x679]
182ab4cac	tbz w8,#0x0,0x182ab4cb8
182ab4cb0	mov w0,#0x1
182ab4cb4	b 0x182ab4cc8
182ab4cb8	adrp x8,0x1eb129000
182ab4cbc	ldrb w8,[x8, #0x678]
182ab4cc0	tbz w8,#0x0,0x182ab4cd4
182ab4cc4	mov w0,#0x0
182ab4cc8	ldp x29,x30,[sp, #0x10]
182ab4ccc	ldp x20,x19,[sp], #0x20
182ab4cd0	retab
182ab4cd4	mov x20,x19
182ab4cd8	movk x20,#0xc333, LSL #48
182ab4cdc	ldr x16,[x19]
182ab4ce0	autda x16,x20
182ab4ce4	mov x17,#0x160
182ab4ce8	add x16,x16,x17
182ab4cec	ldr x8,[x16]
182ab4cf0	mov x0,x19
182ab4cf4	movk x16,#0x4813, LSL #48
182ab4cf8	blraa x8,x16
182ab4cfc	tbnz w0,#0x0,0x182ab4cb0
182ab4d00	ldr x16,[x19]
182ab4d04	autda x16,x20
182ab4d08	mov x17,#0x158
182ab4d0c	add x16,x16,x17
182ab4d10	ldr x1,[x16]
182ab4d14	mov x0,x19
182ab4d18	ldp x29,x30,[sp, #0x10]
182ab4d1c	ldp x20,x19,[sp], #0x20
182ab4d20	autibsp
182ab4d24	eor x17,x30,x30, LSL #0x1
182ab4d28	tbz x17,#0x3e,0x182ab4d30
182ab4d2c	brk #0xc471
182ab4d30	movk x16,#0x4e98, LSL #48
182ab4d34	braa x1,x16
