18b4ebc0c	pacibsp
18b4ebc10	stp x28,x27,[sp, #-0x60]!
18b4ebc14	stp x26,x25,[sp, #0x10]
18b4ebc18	stp x24,x23,[sp, #0x20]
18b4ebc1c	stp x22,x21,[sp, #0x30]
18b4ebc20	stp x20,x19,[sp, #0x40]
18b4ebc24	stp x29,x30,[sp, #0x50]
18b4ebc28	add x29,sp,#0x50
18b4ebc2c	sub sp,sp,#0x10
18b4ebc30	mov x22,x20
18b4ebc34	mov x23,x0
18b4ebc38	mov x0,#0x0
18b4ebc3c	bl 0x1900f9560
18b4ebc40	mov x19,x0
18b4ebc44	mov x9,x0
18b4ebc48	ldr x8,[x9, #-0x8]!
18b4ebc4c	mov x16,x8
18b4ebc50	mov x17,x9
18b4ebc54	movk x17,#0x2e3f, LSL #48
18b4ebc58	autda x16,x17
18b4ebc5c	mov x17,x16
18b4ebc60	xpacd x17
18b4ebc64	cmp x16,x17
18b4ebc68	b.eq 0x18b4ebc70
18b4ebc6c	brk #0xc472
18b4ebc70	mov x21,x16
18b4ebc74	mov x16,x8
18b4ebc78	mov x17,x9
18b4ebc7c	movk x17,#0x2e3f, LSL #48
18b4ebc80	autda x16,x17
18b4ebc84	ldr x8,[x16, #0x40]
18b4ebc88	mov x9,x8
18b4ebc8c	adrp x17,0x1e2111000
18b4ebc90	add x17,x17,#0x118
18b4ebc94	ldr x16,[x17]
18b4ebc98	blraa x16,x17
18b4ebc9c	mov x9,sp
18b4ebca0	add x8,x8,#0xf
18b4ebca4	and x8,x8,#-0x10
18b4ebca8	sub x20,x9,x8
18b4ebcac	mov sp,x20
18b4ebcb0	tbz w23,#0x0,0x18b4ebd14
18b4ebcb4	adrp x8,0x1eb4c8000
18b4ebcb8	ldr x28,[x8, #0x4e8]
18b4ebcbc	ldrb w8,[x22, x28]
18b4ebcc0	sub w8,w8,#0x1
18b4ebcc4	cmp w8,#0x1
18b4ebcc8	b.hi 0x18b4ebd5c
18b4ebccc	adrp x8,0x1eb4c8000
18b4ebcd0	ldr x8,[x8, #0x470]
18b4ebcd4	ldr x0,[x22, x8#0x0]
18b4ebcd8	cbz x0,0x18b4ebce4
18b4ebcdc	mov w2,#0x1
18b4ebce0	bl 0x19002ea30
18b4ebce4	sub sp,x29,#0x50
18b4ebce8	ldp x29,x30,[sp, #0x50]
18b4ebcec	ldp x20,x19,[sp, #0x40]
18b4ebcf0	ldp x22,x21,[sp, #0x30]
18b4ebcf4	ldp x24,x23,[sp, #0x20]
18b4ebcf8	ldp x26,x25,[sp, #0x10]
18b4ebcfc	ldp x28,x27,[sp], #0x60
18b4ebd00	autibsp
18b4ebd04	eor x16,x30,x30, LSL #0x1
18b4ebd08	tbz x16,#0x3e,0x18b4ebd10
18b4ebd0c	brk #0xc471
18b4ebd10	b 0x18b4eff54
18b4ebd14	adrp x8,0x1eb4c8000
18b4ebd18	ldr x8,[x8, #0x470]
18b4ebd1c	ldr x0,[x22, x8#0x0]
18b4ebd20	cbz x0,0x18b4ebd2c
18b4ebd24	mov w2,#0x2
18b4ebd28	bl 0x19002ea30
18b4ebd2c	sub sp,x29,#0x50
18b4ebd30	ldp x29,x30,[sp, #0x50]
18b4ebd34	ldp x20,x19,[sp, #0x40]
18b4ebd38	ldp x22,x21,[sp, #0x30]
18b4ebd3c	ldp x24,x23,[sp, #0x20]
18b4ebd40	ldp x26,x25,[sp, #0x10]
18b4ebd44	ldp x28,x27,[sp], #0x60
18b4ebd48	autibsp
18b4ebd4c	eor x16,x30,x30, LSL #0x1
18b4ebd50	tbz x16,#0x3e,0x18b4ebd58
18b4ebd54	brk #0xc471
18b4ebd58	b 0x18b4f09b8
18b4ebd5c	adrp x8,0x1eb4c6000
18b4ebd60	ldr x8,[x8, #0x280]
18b4ebd64	cmn x8,#0x1
18b4ebd68	b.ne 0x18b4ebf6c
18b4ebd6c	adrp x1,0x1eb4c6000
18b4ebd70	add x1,x1,#0x288
18b4ebd74	mov x0,x19
18b4ebd78	bl 0x18b22ada4
18b4ebd7c	mov x1,x0
18b4ebd80	mov x8,x21
18b4ebd84	ldr x9,[x8, #0x10]!
18b4ebd88	mov x0,x20
18b4ebd8c	mov x2,x19
18b4ebd90	mov x17,x8
18b4ebd94	movk x17,#0xe3ba, LSL #48
18b4ebd98	blraa x9,x17
18b4ebd9c	mov x0,x22
18b4ebda0	bl 0x190108f20
18b4ebda4	mov x24,x0
18b4ebda8	bl 0x1900f9540
18b4ebdac	mov x23,x0
18b4ebdb0	bl 0x1900fd080
18b4ebdb4	mov x26,x0
18b4ebdb8	and w1,w0,#0xff
18b4ebdbc	mov x0,x23
18b4ebdc0	bl 0x1900f60c0
18b4ebdc4	cbz w0,0x18b4ebf24
18b4ebdc8	mov w0,#0xc
18b4ebdcc	mov x1,#-0x1
18b4ebdd0	bl 0x190109b70
18b4ebdd4	mov x25,x0
18b4ebdd8	mov w0,#0x20
18b4ebddc	mov x1,#-0x1
18b4ebde0	bl 0x190109b70
18b4ebde4	mov x27,x0
18b4ebde8	adrp x8,0x18b808000
18b4ebdec	ldr d0,[x8, #0x1b0]
18b4ebdf0	stur x0,[x29, #-0x58]
18b4ebdf4	str s0,[x25]
18b4ebdf8	ldrb w8,[x22, x28]
18b4ebdfc	mov x9,#0x7369
18b4ebe00	movk x9,#0x6269, LSL #16
18b4ebe04	movk x9,#0x656c, LSL #32
18b4ebe08	movk x9,#0xee00, LSL #48
18b4ebe0c	mov x10,#0x7566
18b4ebe10	movk x10,#0x6c6c, LSL #16
18b4ebe14	movk x10,#0x4979, LSL #32
18b4ebe18	movk x10,#0x766e, LSL #48
18b4ebe1c	cmp w8,#0x2
18b4ebe20	mov x11,#0x6269
18b4ebe24	movk x11,#0x656c, LSL #16
18b4ebe28	movk x11,#0xec00, LSL #48
18b4ebe2c	mov x12,#0x7566
18b4ebe30	movk x12,#0x6c6c, LSL #16
18b4ebe34	movk x12,#0x5679, LSL #32
18b4ebe38	movk x12,#0x7369, LSL #48
18b4ebe3c	mov x13,#0x6972
18b4ebe40	movk x13,#0x676e, LSL #16
18b4ebe44	movk x13,#0xec00, LSL #48
18b4ebe48	mov x14,#0x6964
18b4ebe4c	movk x14,#0x6173, LSL #16
18b4ebe50	movk x14,#0x7070, LSL #32
18b4ebe54	movk x14,#0x6165, LSL #48
18b4ebe58	csel x12,x12,x14,eq
18b4ebe5c	csel x11,x11,x13,eq
18b4ebe60	mov x13,#0x67
18b4ebe64	movk x13,#0xe900, LSL #48
18b4ebe68	mov x14,#0x7061
18b4ebe6c	movk x14,#0x6570, LSL #16
18b4ebe70	movk x14,#0x7261, LSL #32
18b4ebe74	movk x14,#0x6e69, LSL #48
18b4ebe78	cmp w8,#0x0
18b4ebe7c	csel x10,x10,x14,eq
18b4ebe80	csel x9,x9,x13,eq
18b4ebe84	cmp w8,#0x1
18b4ebe88	csel x0,x12,x10,gt
18b4ebe8c	csel x22,x11,x9,gt
18b4ebe90	sub x2,x29,#0x58
18b4ebe94	mov x1,x22
18b4ebe98	bl 0x18b3eeb40
18b4ebe9c	mov x28,x0
18b4ebea0	mov x0,x22
18b4ebea4	bl 0x1901095f0
18b4ebea8	stur x28,[x25, #0x4]
18b4ebeac	mov x0,x24
18b4ebeb0	bl 0x190108f10
18b4ebeb4	adrp x0,0x18a3cd000
18b4ebeb8	add x0,x0,#0x0
18b4ebebc	adrp x3,0x18b936000
18b4ebec0	add x3,x3,#0x380
18b4ebec4	and w2,w26,#0xff
18b4ebec8	mov x1,x23
18b4ebecc	mov x4,x25
18b4ebed0	mov w5,#0xc
18b4ebed4	bl 0x1900f5b70
18b4ebed8	mov x0,x27
18b4ebedc	bl 0x18b224828
18b4ebee0	mov x0,x27
18b4ebee4	mov x1,#-0x1
18b4ebee8	mov x2,#-0x1
18b4ebeec	bl 0x190109b80
18b4ebef0	mov x0,x25
18b4ebef4	mov x1,#-0x1
18b4ebef8	mov x2,#-0x1
18b4ebefc	bl 0x190109b80
18b4ebf00	mov x0,x23
18b4ebf04	bl 0x190108f10
18b4ebf08	ldr x8,[x21, #0x8]!
18b4ebf0c	mov x0,x20
18b4ebf10	mov x1,x19
18b4ebf14	mov x17,x21
18b4ebf18	movk x17,#0x4f8, LSL #48
18b4ebf1c	blraa x8,x17
18b4ebf20	b 0x18b4ebf4c
18b4ebf24	ldr x8,[x21, #0x8]!
18b4ebf28	mov x0,x20
18b4ebf2c	mov x1,x19
18b4ebf30	mov x17,x21
18b4ebf34	movk x17,#0x4f8, LSL #48
18b4ebf38	blraa x8,x17
18b4ebf3c	mov x0,x24
18b4ebf40	bl 0x190108f10
18b4ebf44	mov x0,x23
18b4ebf48	bl 0x190108f10
18b4ebf4c	sub sp,x29,#0x50
18b4ebf50	ldp x29,x30,[sp, #0x50]
18b4ebf54	ldp x20,x19,[sp, #0x40]
18b4ebf58	ldp x22,x21,[sp, #0x30]
18b4ebf5c	ldp x24,x23,[sp, #0x20]
18b4ebf60	ldp x26,x25,[sp, #0x10]
18b4ebf64	ldp x28,x27,[sp], #0x60
18b4ebf68	retab
18b4ebf6c	adrp x0,0x1eb4c6000
18b4ebf70	add x0,x0,#0x280
18b4ebf74	adrp x16,0x18b3ed000
18b4ebf78	add x16,x16,#0xadc
18b4ebf7c	paciza x16
18b4ebf80	mov x1,x16
18b4ebf84	bl 0x190109ad0
18b4ebf88	b 0x18b4ebd6c
