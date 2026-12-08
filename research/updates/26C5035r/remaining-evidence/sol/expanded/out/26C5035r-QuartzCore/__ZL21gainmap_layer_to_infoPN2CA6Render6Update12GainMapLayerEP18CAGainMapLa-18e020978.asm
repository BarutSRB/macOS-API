18e020978	pacibsp
18e02097c	sub sp,sp,#0x60
18e020980	stp x22,x21,[sp, #0x30]
18e020984	stp x20,x19,[sp, #0x40]
18e020988	stp x29,x30,[sp, #0x50]
18e02098c	add x29,sp,#0x50
18e020990	adrp x8,0x1e01cb000
18e020994	ldr x8,[x8, #0xd68]
18e020998	ldr x8,[x8]
18e02099c	str x8,[sp, #0x28]
18e0209a0	cbz x1,0x18e020a0c
18e0209a4	mov x19,x1
18e0209a8	mov x20,x0
18e0209ac	mov w8,#0x101
18e0209b0	strh w8,[x1]
18e0209b4	ldr x21,[x0, #0x8]
18e0209b8	ldur q0,[x21, #0x48]
18e0209bc	ldur q1,[x21, #0x58]
18e0209c0	stp q0,q1,[sp]
18e0209c4	add x0,x0,#0x10
18e0209c8	mov x1,sp
18e0209cc	bl 0x18de6cad4
18e0209d0	ldp q0,q1,[sp]
18e0209d4	stp q0,q1,[x19, #0x10]
18e0209d8	ldrb w8,[x20, #0xab]
18e0209dc	strb w8,[x19, #0x2]
18e0209e0	adrp x8,0x18e25e000
18e0209e4	ldr d0,[x8, #0x260]
18e0209e8	stur d0,[x19, #0x4]
18e0209ec	ldr x8,[x21, #0x88]
18e0209f0	movi v0.2D,#0x0
18e0209f4	cbz x8,0x18e020a08
18e0209f8	ldr s1,[x8, #0x100]
18e0209fc	fcmp s1,s1
18e020a00	b.vs 0x18e020a38
18e020a04	mov v0.16B,v1.16B
18e020a08	str s0,[x19, #0xc]
18e020a0c	ldr x8,[sp, #0x28]
18e020a10	adrp x9,0x1e01cb000
18e020a14	ldr x9,[x9, #0xd68]
18e020a18	ldr x9,[x9]
18e020a1c	cmp x9,x8
18e020a20	b.ne 0x18e020a64
18e020a24	ldp x29,x30,[sp, #0x50]
18e020a28	ldp x20,x19,[sp, #0x40]
18e020a2c	ldp x22,x21,[sp, #0x30]
18e020a30	add sp,sp,#0x60
18e020a34	retab
18e020a38	fmov w8,s1
18e020a3c	mov w9,#0x7fe00000
18e020a40	cmp w8,w9
18e020a44	b.ne 0x18e020a08
18e020a48	ldp d0,d1,[x21, #0x58]
18e020a4c	fcmp d0,d1
18e020a50	fcsel d0,d0,d1,mi
18e020a54	fmov d1,0x3fe0000000000000
18e020a58	fmul d0,d0,d1
18e020a5c	fcvt s0,d0
18e020a60	b 0x18e020a08
18e020a64	bl 0x1900f5ac0
