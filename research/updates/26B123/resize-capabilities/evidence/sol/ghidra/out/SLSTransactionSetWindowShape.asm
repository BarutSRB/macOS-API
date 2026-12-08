18273ba78	pacibsp
18273ba7c	sub sp,sp,#0x90
18273ba80	stp x24,x23,[sp, #0x50]
18273ba84	stp x22,x21,[sp, #0x60]
18273ba88	stp x20,x19,[sp, #0x70]
18273ba8c	stp x29,x30,[sp, #0x80]
18273ba90	add x29,sp,#0x80
18273ba94	mov x20,x2
18273ba98	mov x21,x1
18273ba9c	mov x19,x0
18273baa0	adrp x8,0x1e01cc000
18273baa4	ldr x8,[x8, #0x7f0]
18273baa8	ldr x8,[x8]
18273baac	stur x8,[x29, #-0x38]
18273bab0	ldp x8,x9,[x0, #0x28]
18273bab4	add x8,x8,#0x1
18273bab8	cmp x8,x9
18273babc	b.ls 0x18273bacc
18273bac0	add x0,x19,#0x20
18273bac4	mov w1,#0x1
18273bac8	bl 0x18273a0c4
18273bacc	ldur x8,[x19, #0x20]
18273bad0	cbz x8,0x18273baf4
18273bad4	ldr x9,[x19, #0x28]
18273bad8	add x10,x9,#0x1
18273badc	str x10,[x19, #0x28]
18273bae0	adds x8,x9,x8
18273bae4	b.eq 0x18273bb00
18273bae8	mov w9,#0xb
18273baec	strb w9,[x8]
18273baf0	b 0x18273bb00
18273baf4	ldr x8,[x19, #0x28]
18273baf8	add x8,x8,#0x1
18273bafc	str x8,[x19, #0x28]
18273bb00	mov w1,w21
18273bb04	add x0,x19,#0x20
18273bb08	bl 0x18273a224
18273bb0c	str xzr,[sp, #0x40]
18273bb10	str wzr,[sp, #0x3c]
18273bb14	add x1,sp,#0x40
18273bb18	add x2,sp,#0x3c
18273bb1c	mov x0,x20
18273bb20	bl 0x18807f330
18273bb24	mov x22,x0
18273bb28	ldr w8,[sp, #0x3c]
18273bb2c	cmp w0,#0x0
18273bb30	csel w1,w8,wzr,eq
18273bb34	add x0,x19,#0x20
18273bb38	bl 0x18273a224
18273bb3c	cbz w22,0x18273bbd0
18273bb40	mov x0,x20
18273bb44	bl 0x188073790
18273bb48	add x8,sp,#0x8
18273bb4c	adrp x16,0x1e01cc000
18273bb50	ldr x16,[x16, #0x7d0]
18273bb54	mov x17,x8
18273bb58	movk x17,#0x6ae1, LSL #48
18273bb5c	pacda x16,x17
18273bb60	str x16,[sp, #0x8]
18273bb64	adrp x9,0x182c2b000
18273bb68	ldr d0,[x9, #0x108]
18273bb6c	str d0,[sp, #0x10]
18273bb70	add x8,x8,#0x10
18273bb74	adrp x16,0x18273b000
18273bb78	add x16,x16,#0xc34
18273bb7c	pacia x16,x8
18273bb80	adrp x8,0x1e023a000
18273bb84	add x8,x8,#0xc68
18273bb88	stp x16,x8,[sp, #0x18]
18273bb8c	str w21,[sp, #0x38]
18273bb90	stp x20,x19,[sp, #0x28]
18273bb94	add x1,sp,#0x8
18273bb98	mov x0,x19
18273bb9c	bl 0x18273a8dc
18273bba0	ldur x8,[x29, #-0x38]
18273bba4	adrp x9,0x1e01cc000
18273bba8	ldr x9,[x9, #0x7f0]
18273bbac	ldr x9,[x9]
18273bbb0	cmp x9,x8
18273bbb4	b.ne 0x18273bc30
18273bbb8	ldp x29,x30,[sp, #0x80]
18273bbbc	ldp x20,x19,[sp, #0x70]
18273bbc0	ldp x22,x21,[sp, #0x60]
18273bbc4	ldp x24,x23,[sp, #0x50]
18273bbc8	add sp,sp,#0x90
18273bbcc	retab
18273bbd0	ldr x23,[sp, #0x40]
18273bbd4	ldr w22,[sp, #0x3c]
18273bbd8	ldp x8,x9,[x19, #0x28]
18273bbdc	add x8,x8,x22
18273bbe0	cmp x8,x9
18273bbe4	b.ls 0x18273bbf4
18273bbe8	add x0,x19,#0x20
18273bbec	mov x1,x22
18273bbf0	bl 0x18273a0c4
18273bbf4	ldur x8,[x19, #0x20]
18273bbf8	cbz x8,0x18273bc20
18273bbfc	ldr x9,[x19, #0x28]
18273bc00	add x10,x9,x22
18273bc04	str x10,[x19, #0x28]
18273bc08	adds x0,x9,x8
18273bc0c	b.eq 0x18273bb40
18273bc10	mov x1,x23
18273bc14	mov x2,x22
18273bc18	bl 0x18806c550
18273bc1c	b 0x18273bb40
18273bc20	ldr x8,[x19, #0x28]
18273bc24	add x8,x8,x22
18273bc28	str x8,[x19, #0x28]
18273bc2c	b 0x18273bb40
18273bc30	bl 0x18806c140
