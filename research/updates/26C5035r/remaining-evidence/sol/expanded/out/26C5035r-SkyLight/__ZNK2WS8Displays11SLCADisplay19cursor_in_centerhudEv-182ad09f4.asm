182ad09f4	pacibsp
182ad09f8	stp d15,d14,[sp, #-0x60]!
182ad09fc	stp d13,d12,[sp, #0x10]
182ad0a00	stp d11,d10,[sp, #0x20]
182ad0a04	stp d9,d8,[sp, #0x30]
182ad0a08	stp x20,x19,[sp, #0x40]
182ad0a0c	stp x29,x30,[sp, #0x50]
182ad0a10	add x29,sp,#0x50
182ad0a14	mov x19,x0
182ad0a18	ldr d0,[x0, #0x6c0]
182ad0a1c	ldr d1,[x0, #0x6c8]
182ad0a20	ldr d2,[x0, #0x6d0]
182ad0a24	ldr d3,[x0, #0x6d8]
182ad0a28	ldr d4,[x0, #0x6e0]
182ad0a2c	ldr d5,[x0, #0x6e8]
182ad0a30	bl 0x18807eee0
182ad0a34	mov v8.16B,v0.16B
182ad0a38	mov v9.16B,v1.16B
182ad0a3c	mov v10.16B,v2.16B
182ad0a40	mov v11.16B,v3.16B
182ad0a44	add x0,x19,#0x720
182ad0a48	bl 0x18806ebf0
182ad0a4c	ldr d12,[x19, #0x700]
182ad0a50	ldr d13,[x19, #0x708]
182ad0a54	ldr d14,[x19, #0x710]
182ad0a58	ldr d15,[x19, #0x718]
182ad0a5c	add x0,x19,#0x720
182ad0a60	bl 0x18806c600
182ad0a64	mov v0.16B,v12.16B
182ad0a68	mov v1.16B,v13.16B
182ad0a6c	mov v2.16B,v14.16B
182ad0a70	mov v3.16B,v15.16B
182ad0a74	bl 0x18807eec0
182ad0a78	tbz w0,#0x0,0x182ad0a9c
182ad0a7c	mov w0,#0x0
182ad0a80	ldp x29,x30,[sp, #0x50]
182ad0a84	ldp x20,x19,[sp, #0x40]
182ad0a88	ldp d9,d8,[sp, #0x30]
182ad0a8c	ldp d11,d10,[sp, #0x20]
182ad0a90	ldp d13,d12,[sp, #0x10]
182ad0a94	ldp d15,d14,[sp], #0x60
182ad0a98	retab
182ad0a9c	ldrsb w8,[x19, #0xae0]
182ad0aa0	adrp x9,0x1eb1b6000
182ad0aa4	add x9,x9,#0x5d0
182ad0aa8	adrp x10,0x1eb1b6000
182ad0aac	add x10,x10,#0x5e0
182ad0ab0	cmp w8,#0x0
182ad0ab4	csel x8,x10,x9,lt
182ad0ab8	ldrb w8,[x8]
182ad0abc	mov x9,#0x4050000000000000
182ad0ac0	fmov d0,x9
182ad0ac4	movi v1.2D,#0x0
182ad0ac8	fcsel d0,d0,d1,lt
182ad0acc	adrp x9,0x1eb1b6000
182ad0ad0	add x9,x9,#0x5d8
182ad0ad4	adrp x10,0x1eb1b6000
182ad0ad8	add x10,x10,#0x5c8
182ad0adc	csel x9,x9,x10,lt
182ad0ae0	ldr d1,[x9]
182ad0ae4	cmp w8,#0x0
182ad0ae8	fcsel d0,d1,d0,ne
182ad0aec	fneg d4,d0
182ad0af0	mov v0.16B,v12.16B
182ad0af4	mov v1.16B,v13.16B
182ad0af8	mov v2.16B,v14.16B
182ad0afc	mov v3.16B,v15.16B
182ad0b00	mov v5.16B,v4.16B
182ad0b04	bl 0x18807ee60
182ad0b08	mov v4.16B,v0.16B
182ad0b0c	mov v5.16B,v1.16B
182ad0b10	mov v6.16B,v2.16B
182ad0b14	mov v7.16B,v3.16B
182ad0b18	mov v0.16B,v8.16B
182ad0b1c	mov v1.16B,v9.16B
182ad0b20	mov v2.16B,v10.16B
182ad0b24	mov v3.16B,v11.16B
182ad0b28	ldp x29,x30,[sp, #0x50]
182ad0b2c	ldp x20,x19,[sp, #0x40]
182ad0b30	ldp d9,d8,[sp, #0x30]
182ad0b34	ldp d11,d10,[sp, #0x20]
182ad0b38	ldp d13,d12,[sp, #0x10]
182ad0b3c	ldp d15,d14,[sp], #0x60
182ad0b40	autibsp
182ad0b44	eor x16,x30,x30, LSL #0x1
182ad0b48	tbz x16,#0x3e,0x182ad0b50
182ad0b4c	brk #0xc471
182ad0b50	b 0x18807ee90
