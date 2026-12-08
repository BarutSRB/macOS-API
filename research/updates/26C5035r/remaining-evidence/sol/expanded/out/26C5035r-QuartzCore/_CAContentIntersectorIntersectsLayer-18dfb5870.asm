18dfb5870	pacibsp
18dfb5874	sub sp,sp,#0xe0
18dfb5878	stp x20,x19,[sp, #0xc0]
18dfb587c	stp x29,x30,[sp, #0xd0]
18dfb5880	add x29,sp,#0xd0
18dfb5884	adrp x8,0x1e01cb000
18dfb5888	ldr x8,[x8, #0xd68]
18dfb588c	ldr x8,[x8]
18dfb5890	stur x8,[x29, #-0x18]
18dfb5894	cbz x0,0x18dfb5a68
18dfb5898	str xzr,[sp, #0x28]
18dfb589c	stp d0,d1,[sp]
18dfb58a0	stp d2,d3,[sp, #0x10]
18dfb58a4	fcmp d2,d3
18dfb58a8	fcsel d5,d2,d3,mi
18dfb58ac	fcmp d5,#0.0
18dfb58b0	b.gt 0x18dfb58bc
18dfb58b4	mov w0,#0x0
18dfb58b8	b 0x18dfb5a68
18dfb58bc	mov x19,x1
18dfb58c0	fadd s5,s4,s4
18dfb58c4	fcvt d5,s5
18dfb58c8	fabd d7,d3,d5
18dfb58cc	fcmp d2,d5
18dfb58d0	adrp x8,0x18e25d000
18dfb58d4	b.le 0x18dfb5948
18dfb58d8	ldr d6,[x8, #0xaf8]
18dfb58dc	fcmp d7,d6
18dfb58e0	b.hi 0x18dfb5948
18dfb58e4	ldp q5,q0,[sp]
18dfb58e8	ldr q6,[sp]
18dfb58ec	stp q5,q0,[sp, #0x30]
18dfb58f0	fmul s0,s4,s4
18dfb58f4	stp s4,s0,[sp, #0x50]
18dfb58f8	fcvt d0,s4
18dfb58fc	fmov d4,-0x4000000000000000
18dfb5900	fmadd d2,d0,d4,d2
18dfb5904	stp d2,d3,[sp, #0x68]
18dfb5908	dup v0.2D,v0.D[0x0]
18dfb590c	fadd v0.2D,v6.2D,v0.2D
18dfb5910	stp d0,d1,[sp, #0x58]
18dfb5914	fcvtn v0.2S,v0.2D
18dfb5918	str d0,[sp, #0x78]
18dfb591c	fcvt d1,s0
18dfb5920	fadd d1,d2,d1
18dfb5924	fcvt s1,d1
18dfb5928	mov v0.S[0x0],v1.S[0x0]
18dfb592c	str d0,[sp, #0x80]
18dfb5930	add x2,sp,#0x30
18dfb5934	add x3,sp,#0x28
18dfb5938	mov w1,#0x0
18dfb593c	bl 0x18dfb49fc
18dfb5940	cbnz x19,0x18dfb5a54
18dfb5944	b 0x18dfb5a68
18dfb5948	fcvt d6,s4
18dfb594c	fadd d16,d6,d6
18dfb5950	fcmp d2,d16
18dfb5954	fccmp d3,d16,#0x4,ge
18dfb5958	b.gt 0x18dfb59b0
18dfb595c	fabd d1,d2,d5
18dfb5960	ldr d0,[x8, #0xaf8]
18dfb5964	fcmp d1,d0
18dfb5968	b.hi 0x18dfb5a38
18dfb596c	fcmp d7,d0
18dfb5970	b.hi 0x18dfb5a38
18dfb5974	ldp q1,q0,[sp]
18dfb5978	ldr q2,[sp]
18dfb597c	stp q1,q0,[sp, #0x30]
18dfb5980	fmul s0,s4,s4
18dfb5984	stp s4,s0,[sp, #0x50]
18dfb5988	dup v0.2D,v6.D[0x0]
18dfb598c	fadd v0.2D,v2.2D,v0.2D
18dfb5990	fcvtn v0.2S,v0.2D
18dfb5994	str d0,[sp, #0x58]
18dfb5998	add x2,sp,#0x30
18dfb599c	add x3,sp,#0x28
18dfb59a0	mov w1,#0x0
18dfb59a4	bl 0x18dfb4ed8
18dfb59a8	cbnz x19,0x18dfb5a54
18dfb59ac	b 0x18dfb5a68
18dfb59b0	ldp q7,q16,[sp]
18dfb59b4	stp q7,q16,[sp, #0x30]
18dfb59b8	fmul s7,s4,s4
18dfb59bc	stp s4,s7,[sp, #0x50]
18dfb59c0	fadd d4,d0,d6
18dfb59c4	fcvt s7,d4
18dfb59c8	fadd d16,d1,d6
18dfb59cc	fcvt s17,d16
18dfb59d0	mov v18.16B,v7.16B
18dfb59d4	mov v18.S[0x1],v17.S[0x0]
18dfb59d8	fsub d19,d0,d6
18dfb59dc	fadd d19,d19,d2
18dfb59e0	fcvt s19,d19
18dfb59e4	mov v20.16B,v19.16B
18dfb59e8	mov v20.S[0x1],v17.S[0x0]
18dfb59ec	fsub d17,d3,d5
18dfb59f0	stp d18,d20,[sp, #0x98]
18dfb59f4	fsub d6,d1,d6
18dfb59f8	fadd d6,d6,d3
18dfb59fc	fcvt s6,d6
18dfb5a00	mov v7.S[0x1],v6.S[0x0]
18dfb5a04	mov v19.S[0x1],v6.S[0x0]
18dfb5a08	stp d7,d19,[sp, #0xa8]
18dfb5a0c	fsub d5,d2,d5
18dfb5a10	stp d4,d1,[sp, #0x58]
18dfb5a14	stp d5,d3,[sp, #0x68]
18dfb5a18	stp d0,d16,[sp, #0x78]
18dfb5a1c	stp d2,d17,[sp, #0x88]
18dfb5a20	add x2,sp,#0x30
18dfb5a24	add x3,sp,#0x28
18dfb5a28	mov w1,#0x0
18dfb5a2c	bl 0x18dfb4be8
18dfb5a30	cbnz x19,0x18dfb5a54
18dfb5a34	b 0x18dfb5a68
18dfb5a38	mov x8,sp
18dfb5a3c	str x8,[sp, #0x30]
18dfb5a40	add x2,sp,#0x30
18dfb5a44	add x3,sp,#0x28
18dfb5a48	mov w1,#0x0
18dfb5a4c	bl 0x18dfb4fcc
18dfb5a50	cbz x19,0x18dfb5a68
18dfb5a54	cbz w0,0x18dfb5a68
18dfb5a58	ldr d0,[sp, #0x28]
18dfb5a5c	fcvtl v0.2D,v0.2S
18dfb5a60	str q0,[x19]
18dfb5a64	mov w0,#0x1
18dfb5a68	ldur x8,[x29, #-0x18]
18dfb5a6c	adrp x9,0x1e01cb000
18dfb5a70	ldr x9,[x9, #0xd68]
18dfb5a74	ldr x9,[x9]
18dfb5a78	cmp x9,x8
18dfb5a7c	b.ne 0x18dfb5a90
18dfb5a80	ldp x29,x30,[sp, #0xd0]
18dfb5a84	ldp x20,x19,[sp, #0xc0]
18dfb5a88	add sp,sp,#0xe0
18dfb5a8c	retab
18dfb5a90	bl 0x1900f5ac0
