18e19e388	pacibsp
18e19e38c	sub sp,sp,#0x50
18e19e390	stp x24,x23,[sp, #0x10]
18e19e394	stp x22,x21,[sp, #0x20]
18e19e398	stp x20,x19,[sp, #0x30]
18e19e39c	stp x29,x30,[sp, #0x40]
18e19e3a0	add x29,sp,#0x40
18e19e3a4	mov x19,x1
18e19e3a8	mov x20,x0
18e19e3ac	tbnz w3,#0x0,0x18e19e4a8
18e19e3b0	mov x21,x2
18e19e3b4	adrp x1,0x18e287000
18e19e3b8	add x1,x1,#0xff7
18e19e3bc	mov x0,x19
18e19e3c0	bl 0x18deb5ed8
18e19e3c4	ldrb w8,[x20, #0x10]
18e19e3c8	lsl w9,w21,#0x1
18e19e3cc	add w22,w9,#0x2
18e19e3d0	adrp x23,0x18e262000
18e19e3d4	add x23,x23,#0x34a
18e19e3d8	cmp w8,#0x2
18e19e3dc	b.hi 0x18e19e418
18e19e3e0	stp x22,x23,[sp]
18e19e3e4	adrp x1,0x18e26e000
18e19e3e8	add x1,x1,#0x7cb
18e19e3ec	mov x0,x19
18e19e3f0	bl 0x18deb5ed8
18e19e3f4	ldrb w8,[x20, #0x10]
18e19e3f8	adrp x9,0x1e081a000
18e19e3fc	add x9,x9,#0xa78
18e19e400	ldr x8,[x9, x8, LSL #0x3]
18e19e404	str x8,[sp]
18e19e408	adrp x1,0x18e287000
18e19e40c	add x1,x1,#0xe5c
18e19e410	mov x0,x19
18e19e414	bl 0x18deb5ed8
18e19e418	stp x22,x23,[sp]
18e19e41c	adrp x21,0x18e26e000
18e19e420	add x21,x21,#0x7cb
18e19e424	mov x0,x19
18e19e428	mov x1,x21
18e19e42c	bl 0x18deb5ed8
18e19e430	ldr s0,[x20, #0x14]
18e19e434	fcvt d0,s0
18e19e438	str d0,[sp]
18e19e43c	adrp x1,0x18e288000
18e19e440	add x1,x1,#0x11
18e19e444	mov x0,x19
18e19e448	bl 0x18deb5ed8
18e19e44c	stp x22,x23,[sp]
18e19e450	mov x0,x19
18e19e454	mov x1,x21
18e19e458	bl 0x18deb5ed8
18e19e45c	ldr w8,[x20, #0x18]
18e19e460	str x8,[sp]
18e19e464	adrp x1,0x18e288000
18e19e468	add x1,x1,#0x25
18e19e46c	mov x0,x19
18e19e470	bl 0x18deb5ed8
18e19e474	adrp x1,0x18e28b000
18e19e478	add x1,x1,#0xe92
18e19e47c	mov x0,x19
18e19e480	ldp x29,x30,[sp, #0x40]
18e19e484	ldp x20,x19,[sp, #0x30]
18e19e488	ldp x22,x21,[sp, #0x20]
18e19e48c	ldp x24,x23,[sp, #0x10]
18e19e490	add sp,sp,#0x50
18e19e494	autibsp
18e19e498	eor x16,x30,x30, LSL #0x1
18e19e49c	tbz x16,#0x3e,0x18e19e4a4
18e19e4a0	brk #0xc471
18e19e4a4	b 0x18deb5ed8
18e19e4a8	adrp x1,0x18e287000
18e19e4ac	add x1,x1,#0xfde
18e19e4b0	mov x0,x19
18e19e4b4	bl 0x18deb5ed8
18e19e4b8	ldrb w8,[x20, #0x10]
18e19e4bc	cmp x8,#0x2
18e19e4c0	b.hi 0x18e19e4e4
18e19e4c4	adrp x9,0x1e081a000
18e19e4c8	add x9,x9,#0xa78
18e19e4cc	ldr x8,[x9, x8, LSL #0x3]
18e19e4d0	str x8,[sp]
18e19e4d4	adrp x1,0x18e279000
18e19e4d8	add x1,x1,#0xc95
18e19e4dc	mov x0,x19
18e19e4e0	bl 0x18deb5ed8
18e19e4e4	ldp x29,x30,[sp, #0x40]
18e19e4e8	ldp x20,x19,[sp, #0x30]
18e19e4ec	ldp x22,x21,[sp, #0x20]
18e19e4f0	ldp x24,x23,[sp, #0x10]
18e19e4f4	add sp,sp,#0x50
18e19e4f8	retab
