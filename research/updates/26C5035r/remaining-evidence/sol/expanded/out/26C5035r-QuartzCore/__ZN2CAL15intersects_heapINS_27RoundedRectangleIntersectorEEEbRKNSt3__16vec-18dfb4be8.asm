18dfb4be8	pacibsp
18dfb4bec	sub sp,sp,#0x70
18dfb4bf0	stp x24,x23,[sp, #0x30]
18dfb4bf4	stp x22,x21,[sp, #0x40]
18dfb4bf8	stp x20,x19,[sp, #0x50]
18dfb4bfc	stp x29,x30,[sp, #0x60]
18dfb4c00	add x29,sp,#0x60
18dfb4c04	mov x19,x3
18dfb4c08	mov x21,x2
18dfb4c0c	mov x23,x1
18dfb4c10	mov x22,x0
18dfb4c14	adrp x8,0x1e01cb000
18dfb4c18	ldr x8,[x8, #0xd68]
18dfb4c1c	ldr x8,[x8]
18dfb4c20	str x8,[sp, #0x28]
18dfb4c24	add x20,x2,#0x28
18dfb4c28	add x24,x2,#0x48
18dfb4c2c	ldp x10,x8,[x22]
18dfb4c30	sub x8,x8,x10
18dfb4c34	asr x9,x8,#0x3
18dfb4c38	cmp x9,w23, UXTW 
18dfb4c3c	b.ls 0x18dfb4e84
18dfb4c40	mov w8,w23
18dfb4c44	mov w1,#0x1
18dfb4c48	bfm w1,w8,#0x1f,#0x1e
18dfb4c4c	ldr d0,[x10,x8, lsl #3]
18dfb4c50	uxtl v1.4S,v0.4H
18dfb4c54	uxtl v0.2D,v1.2S
18dfb4c58	ucvtf v0.2D,v0.2D
18dfb4c5c	uxtl2 v1.2D,v1.4S
18dfb4c60	ucvtf v2.2D,v1.2D
18dfb4c64	stp q0,q2,[sp]
18dfb4c68	fcmle v1.2D,v2.2D,#0.0
18dfb4c6c	dup v3.2D,v1.D[0x1]
18dfb4c70	orr v1.16B,v3.16B,v1.16B
18dfb4c74	fmov x10,d1
18dfb4c78	tbnz x10,#0x3f,0x18dfb4d1c
18dfb4c7c	ldur q1,[x21, #0x38]
18dfb4c80	fcmle v3.2D,v1.2D,#0.0
18dfb4c84	dup v4.2D,v3.D[0x1]
18dfb4c88	orr v3.16B,v4.16B,v3.16B
18dfb4c8c	fmov x10,d3
18dfb4c90	tbnz x10,#0x3f,0x18dfb4ccc
18dfb4c94	ldur q3,[x21, #0x28]
18dfb4c98	fadd v4.2D,v0.2D,v2.2D
18dfb4c9c	fadd v1.2D,v3.2D,v1.2D
18dfb4ca0	fmaxnm v3.2D,v0.2D,v3.2D
18dfb4ca4	fminnm v1.2D,v4.2D,v1.2D
18dfb4ca8	fsub v1.2D,v1.2D,v3.2D
18dfb4cac	fcmle v1.2D,v1.2D,#0.0
18dfb4cb0	dup v3.2D,v1.D[0x1]
18dfb4cb4	orr v1.16B,v3.16B,v1.16B
18dfb4cb8	fmov x10,d1
18dfb4cbc	tbnz x10,#0x3f,0x18dfb4ccc
18dfb4cc0	cmp x9,x1
18dfb4cc4	b.ls 0x18dfb4e90
18dfb4cc8	b 0x18dfb4e50
18dfb4ccc	ldur q1,[x21, #0x58]
18dfb4cd0	fcmle v3.2D,v1.2D,#0.0
18dfb4cd4	dup v4.2D,v3.D[0x1]
18dfb4cd8	orr v3.16B,v4.16B,v3.16B
18dfb4cdc	fmov x10,d3
18dfb4ce0	tbnz x10,#0x3f,0x18dfb4d1c
18dfb4ce4	ldur q3,[x21, #0x48]
18dfb4ce8	fadd v4.2D,v0.2D,v2.2D
18dfb4cec	fadd v1.2D,v3.2D,v1.2D
18dfb4cf0	fmaxnm v3.2D,v0.2D,v3.2D
18dfb4cf4	fminnm v1.2D,v4.2D,v1.2D
18dfb4cf8	fsub v1.2D,v1.2D,v3.2D
18dfb4cfc	fcmle v1.2D,v1.2D,#0.0
18dfb4d00	dup v3.2D,v1.D[0x1]
18dfb4d04	orr v1.16B,v3.16B,v1.16B
18dfb4d08	fmov x10,d1
18dfb4d0c	tbnz x10,#0x3f,0x18dfb4d1c
18dfb4d10	cmp x9,x1
18dfb4d14	b.ls 0x18dfb4e8c
18dfb4d18	b 0x18dfb4e50
18dfb4d1c	fcvtn v1.2S,v0.2D
18dfb4d20	fadd v0.2D,v2.2D,v0.2D
18dfb4d24	fcvtn v2.2S,v0.2D
18dfb4d28	ldr d3,[x21, #0x68]
18dfb4d2c	fmaxnm v0.2S,v3.2S,v1.2S
18dfb4d30	fminnm v0.2S,v0.2S,v2.2S
18dfb4d34	fsub v3.2S,v3.2S,v0.2S
18dfb4d38	fcmp s3,#0.0
18dfb4d3c	b.mi 0x18dfb4d70
18dfb4d40	dup s4,v3.S[0x1]
18dfb4d44	fcmp s4,#0.0
18dfb4d48	b.mi 0x18dfb4d70
18dfb4d4c	fmul v3.2S,v3.2S,v3.2S
18dfb4d50	faddp s3,v3.2S
18dfb4d54	ldr s4,[x21, #0x24]
18dfb4d58	cmp x9,x1
18dfb4d5c	b.hi 0x18dfb4d68
18dfb4d60	fcmp s3,s4
18dfb4d64	b.ls 0x18dfb4e4c
18dfb4d68	fcmp s3,s4
18dfb4d6c	b.ls 0x18dfb4e50
18dfb4d70	ldr d3,[x21, #0x70]
18dfb4d74	fmaxnm v0.2S,v3.2S,v1.2S
18dfb4d78	fminnm v0.2S,v0.2S,v2.2S
18dfb4d7c	fsub v3.2S,v3.2S,v0.2S
18dfb4d80	fcmp s3,#0.0
18dfb4d84	b.gt 0x18dfb4db8
18dfb4d88	dup s4,v3.S[0x1]
18dfb4d8c	fcmp s4,#0.0
18dfb4d90	b.mi 0x18dfb4db8
18dfb4d94	fmul v3.2S,v3.2S,v3.2S
18dfb4d98	faddp s3,v3.2S
18dfb4d9c	ldr s4,[x21, #0x24]
18dfb4da0	cmp x9,x1
18dfb4da4	b.hi 0x18dfb4db0
18dfb4da8	fcmp s3,s4
18dfb4dac	b.ls 0x18dfb4e4c
18dfb4db0	fcmp s3,s4
18dfb4db4	b.ls 0x18dfb4e50
18dfb4db8	ldr d3,[x21, #0x78]
18dfb4dbc	fmaxnm v0.2S,v3.2S,v1.2S
18dfb4dc0	fminnm v0.2S,v0.2S,v2.2S
18dfb4dc4	fsub v3.2S,v3.2S,v0.2S
18dfb4dc8	fcmp s3,#0.0
18dfb4dcc	b.mi 0x18dfb4e00
18dfb4dd0	dup s4,v3.S[0x1]
18dfb4dd4	fcmp s4,#0.0
18dfb4dd8	b.gt 0x18dfb4e00
18dfb4ddc	fmul v3.2S,v3.2S,v3.2S
18dfb4de0	faddp s3,v3.2S
18dfb4de4	ldr s4,[x21, #0x24]
18dfb4de8	cmp x9,x1
18dfb4dec	b.hi 0x18dfb4df8
18dfb4df0	fcmp s3,s4
18dfb4df4	b.ls 0x18dfb4e4c
18dfb4df8	fcmp s3,s4
18dfb4dfc	b.ls 0x18dfb4e50
18dfb4e00	mov w0,#0x0
18dfb4e04	ldr d3,[x21, #0x80]
18dfb4e08	fmaxnm v0.2S,v3.2S,v1.2S
18dfb4e0c	fminnm v0.2S,v0.2S,v2.2S
18dfb4e10	fsub v1.2S,v3.2S,v0.2S
18dfb4e14	fcmp s1,#0.0
18dfb4e18	b.gt 0x18dfb4ea4
18dfb4e1c	dup s2,v1.S[0x1]
18dfb4e20	fcmp s2,#0.0
18dfb4e24	b.gt 0x18dfb4ea4
18dfb4e28	fmul v1.2S,v1.2S,v1.2S
18dfb4e2c	faddp s1,v1.2S
18dfb4e30	ldr s2,[x21, #0x24]
18dfb4e34	fcmp s1,s2
18dfb4e38	cset w0,ls
18dfb4e3c	cmp x9,x1
18dfb4e40	b.hi 0x18dfb4e54
18dfb4e44	fcmp s1,s2
18dfb4e48	b.hi 0x18dfb4e54
18dfb4e4c	str d0,[x19]
18dfb4e50	mov w0,#0x1
18dfb4e54	cmp x9,x1
18dfb4e58	ccmp w0,#0x0,#0x4,hi
18dfb4e5c	b.eq 0x18dfb4ea4
18dfb4e60	lsl w8,w8,#0x1
18dfb4e64	add w23,w8,#0x2
18dfb4e68	mov x0,x22
18dfb4e6c	mov x2,x21
18dfb4e70	mov x3,x19
18dfb4e74	bl 0x18dfb4be8
18dfb4e78	cbz w0,0x18dfb4c2c
18dfb4e7c	mov w0,#0x1
18dfb4e80	b 0x18dfb4ea4
18dfb4e84	mov w0,#0x0
18dfb4e88	b 0x18dfb4ea4
18dfb4e8c	mov x20,x24
18dfb4e90	mov x0,sp
18dfb4e94	mov x1,x20
18dfb4e98	bl 0x18dfb5ebc
18dfb4e9c	mov w0,#0x1
18dfb4ea0	stp s0,s1,[x19]
18dfb4ea4	ldr x8,[sp, #0x28]
18dfb4ea8	adrp x9,0x1e01cb000
18dfb4eac	ldr x9,[x9, #0xd68]
18dfb4eb0	ldr x9,[x9]
18dfb4eb4	cmp x9,x8
18dfb4eb8	b.ne 0x18dfb4ed4
18dfb4ebc	ldp x29,x30,[sp, #0x60]
18dfb4ec0	ldp x20,x19,[sp, #0x50]
18dfb4ec4	ldp x22,x21,[sp, #0x40]
18dfb4ec8	ldp x24,x23,[sp, #0x30]
18dfb4ecc	add sp,sp,#0x70
18dfb4ed0	retab
18dfb4ed4	bl 0x1900f5ac0
