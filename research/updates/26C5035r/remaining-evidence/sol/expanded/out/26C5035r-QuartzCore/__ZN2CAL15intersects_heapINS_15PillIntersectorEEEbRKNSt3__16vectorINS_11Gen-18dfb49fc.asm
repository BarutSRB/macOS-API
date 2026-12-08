18dfb49fc	pacibsp
18dfb4a00	sub sp,sp,#0x60
18dfb4a04	stp x22,x21,[sp, #0x30]
18dfb4a08	stp x20,x19,[sp, #0x40]
18dfb4a0c	stp x29,x30,[sp, #0x50]
18dfb4a10	add x29,sp,#0x50
18dfb4a14	mov x19,x3
18dfb4a18	mov x20,x2
18dfb4a1c	mov x22,x1
18dfb4a20	mov x21,x0
18dfb4a24	adrp x8,0x1e01cb000
18dfb4a28	ldr x8,[x8, #0xd68]
18dfb4a2c	ldr x8,[x8]
18dfb4a30	str x8,[sp, #0x28]
18dfb4a34	ldp x10,x8,[x21]
18dfb4a38	sub x8,x8,x10
18dfb4a3c	asr x9,x8,#0x3
18dfb4a40	cmp x9,w22, UXTW 
18dfb4a44	b.ls 0x18dfb4b94
18dfb4a48	mov w8,w22
18dfb4a4c	mov w1,#0x1
18dfb4a50	bfm w1,w8,#0x1f,#0x1e
18dfb4a54	ldr d0,[x10,x8, lsl #3]
18dfb4a58	uxtl v1.4S,v0.4H
18dfb4a5c	uxtl v0.2D,v1.2S
18dfb4a60	ucvtf v0.2D,v0.2D
18dfb4a64	uxtl2 v1.2D,v1.4S
18dfb4a68	ucvtf v1.2D,v1.2D
18dfb4a6c	stp q0,q1,[sp]
18dfb4a70	fcmle v2.2D,v1.2D,#0.0
18dfb4a74	dup v3.2D,v2.D[0x1]
18dfb4a78	orr v2.16B,v3.16B,v2.16B
18dfb4a7c	fmov x10,d2
18dfb4a80	tbnz x10,#0x3f,0x18dfb4ad4
18dfb4a84	ldur q2,[x20, #0x38]
18dfb4a88	fcmle v3.2D,v2.2D,#0.0
18dfb4a8c	dup v4.2D,v3.D[0x1]
18dfb4a90	orr v3.16B,v4.16B,v3.16B
18dfb4a94	fmov x10,d3
18dfb4a98	tbnz x10,#0x3f,0x18dfb4ad4
18dfb4a9c	ldur q3,[x20, #0x28]
18dfb4aa0	fadd v4.2D,v0.2D,v1.2D
18dfb4aa4	fadd v2.2D,v3.2D,v2.2D
18dfb4aa8	fmaxnm v3.2D,v0.2D,v3.2D
18dfb4aac	fminnm v2.2D,v4.2D,v2.2D
18dfb4ab0	fsub v2.2D,v2.2D,v3.2D
18dfb4ab4	fcmle v2.2D,v2.2D,#0.0
18dfb4ab8	dup v3.2D,v2.D[0x1]
18dfb4abc	orr v2.16B,v3.16B,v2.16B
18dfb4ac0	fmov x10,d2
18dfb4ac4	tbnz x10,#0x3f,0x18dfb4ad4
18dfb4ac8	cmp x9,x1
18dfb4acc	b.ls 0x18dfb4ba4
18dfb4ad0	b 0x18dfb4b58
18dfb4ad4	fcvtn v2.2S,v0.2D
18dfb4ad8	fadd v0.2D,v1.2D,v0.2D
18dfb4adc	fcvtn v1.2S,v0.2D
18dfb4ae0	ldr d3,[x20, #0x48]
18dfb4ae4	fmaxnm v0.2S,v3.2S,v2.2S
18dfb4ae8	fminnm v0.2S,v0.2S,v1.2S
18dfb4aec	fsub v3.2S,v3.2S,v0.2S
18dfb4af0	fcmp s3,#0.0
18dfb4af4	b.pl 0x18dfb4b38
18dfb4af8	ldr d3,[x20, #0x50]
18dfb4afc	fmaxnm v0.2S,v3.2S,v2.2S
18dfb4b00	fminnm v0.2S,v0.2S,v1.2S
18dfb4b04	fsub v1.2S,v3.2S,v0.2S
18dfb4b08	fcmp s1,#0.0
18dfb4b0c	b.gt 0x18dfb4b94
18dfb4b10	fmul v1.2S,v1.2S,v1.2S
18dfb4b14	faddp s1,v1.2S
18dfb4b18	ldr s2,[x20, #0x24]
18dfb4b1c	fcmp s1,s2
18dfb4b20	cset w0,ls
18dfb4b24	cmp x9,x1
18dfb4b28	b.hi 0x18dfb4b5c
18dfb4b2c	fcmp s1,s2
18dfb4b30	b.ls 0x18dfb4b54
18dfb4b34	b 0x18dfb4b5c
18dfb4b38	fmul v3.2S,v3.2S,v3.2S
18dfb4b3c	faddp s3,v3.2S
18dfb4b40	ldr s4,[x20, #0x24]
18dfb4b44	cmp x9,x1
18dfb4b48	b.hi 0x18dfb4b88
18dfb4b4c	fcmp s3,s4
18dfb4b50	b.hi 0x18dfb4b88
18dfb4b54	str d0,[x19]
18dfb4b58	mov w0,#0x1
18dfb4b5c	cmp x9,x1
18dfb4b60	ccmp w0,#0x0,#0x4,hi
18dfb4b64	b.eq 0x18dfb4bb8
18dfb4b68	lsl w8,w8,#0x1
18dfb4b6c	add w22,w8,#0x2
18dfb4b70	mov x0,x21
18dfb4b74	mov x2,x20
18dfb4b78	mov x3,x19
18dfb4b7c	bl 0x18dfb49fc
18dfb4b80	cbz w0,0x18dfb4a34
18dfb4b84	b 0x18dfb4b9c
18dfb4b88	fcmp s3,s4
18dfb4b8c	b.hi 0x18dfb4af8
18dfb4b90	b 0x18dfb4b58
18dfb4b94	mov w0,#0x0
18dfb4b98	b 0x18dfb4bb8
18dfb4b9c	mov w0,#0x1
18dfb4ba0	b 0x18dfb4bb8
18dfb4ba4	mov x0,sp
18dfb4ba8	add x1,x20,#0x28
18dfb4bac	bl 0x18dfb5ebc
18dfb4bb0	mov w0,#0x1
18dfb4bb4	stp s0,s1,[x19]
18dfb4bb8	ldr x8,[sp, #0x28]
18dfb4bbc	adrp x9,0x1e01cb000
18dfb4bc0	ldr x9,[x9, #0xd68]
18dfb4bc4	ldr x9,[x9]
18dfb4bc8	cmp x9,x8
18dfb4bcc	b.ne 0x18dfb4be4
18dfb4bd0	ldp x29,x30,[sp, #0x50]
18dfb4bd4	ldp x20,x19,[sp, #0x40]
18dfb4bd8	ldp x22,x21,[sp, #0x30]
18dfb4bdc	add sp,sp,#0x60
18dfb4be0	retab
18dfb4be4	bl 0x1900f5ac0
