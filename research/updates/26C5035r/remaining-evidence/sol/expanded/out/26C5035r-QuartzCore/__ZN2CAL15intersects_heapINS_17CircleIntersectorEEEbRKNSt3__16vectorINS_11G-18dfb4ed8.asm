18dfb4ed8	pacibsp
18dfb4edc	stp x22,x21,[sp, #-0x30]!
18dfb4ee0	stp x20,x19,[sp, #0x10]
18dfb4ee4	stp x29,x30,[sp, #0x20]
18dfb4ee8	add x29,sp,#0x20
18dfb4eec	mov x19,x3
18dfb4ef0	mov x20,x2
18dfb4ef4	mov x22,x1
18dfb4ef8	mov x21,x0
18dfb4efc	ldp x10,x8,[x21]
18dfb4f00	sub x8,x8,x10
18dfb4f04	asr x8,x8,#0x3
18dfb4f08	cmp x8,w22, UXTW 
18dfb4f0c	b.ls 0x18dfb4fb8
18dfb4f10	mov w9,w22
18dfb4f14	mov w1,#0x1
18dfb4f18	bfm w1,w9,#0x1f,#0x1e
18dfb4f1c	add x11,x10,x9, LSL #0x3
18dfb4f20	ldrh w10,[x11]
18dfb4f24	ucvtf s0,w10
18dfb4f28	ldrh w12,[x11, #0x2]
18dfb4f2c	ucvtf s1,w12
18dfb4f30	mov v0.S[0x1],v1.S[0x0]
18dfb4f34	ldrh w13,[x11, #0x4]
18dfb4f38	add w10,w13,w10
18dfb4f3c	ucvtf s1,w10
18dfb4f40	ldrh w10,[x11, #0x6]
18dfb4f44	add w10,w10,w12
18dfb4f48	ucvtf s2,w10
18dfb4f4c	mov v1.S[0x1],v2.S[0x0]
18dfb4f50	ldr d2,[x20, #0x28]
18dfb4f54	fmaxnm v0.2S,v2.2S,v0.2S
18dfb4f58	fminnm v0.2S,v0.2S,v1.2S
18dfb4f5c	fsub v1.2S,v2.2S,v0.2S
18dfb4f60	fmul v1.2S,v1.2S,v1.2S
18dfb4f64	faddp s1,v1.2S
18dfb4f68	ldr s2,[x20, #0x24]
18dfb4f6c	fcmp s1,s2
18dfb4f70	cset w0,ls
18dfb4f74	cmp x8,x1
18dfb4f78	b.hi 0x18dfb4f88
18dfb4f7c	fcmp s1,s2
18dfb4f80	b.hi 0x18dfb4f88
18dfb4f84	str d0,[x19]
18dfb4f88	fcmp s1,s2
18dfb4f8c	ccmp x8,x1,#0x0,ls
18dfb4f90	b.ls 0x18dfb4fbc
18dfb4f94	lsl w8,w9,#0x1
18dfb4f98	add w22,w8,#0x2
18dfb4f9c	mov x0,x21
18dfb4fa0	mov x2,x20
18dfb4fa4	mov x3,x19
18dfb4fa8	bl 0x18dfb4ed8
18dfb4fac	cbz w0,0x18dfb4efc
18dfb4fb0	mov w0,#0x1
18dfb4fb4	b 0x18dfb4fbc
18dfb4fb8	mov w0,#0x0
18dfb4fbc	ldp x29,x30,[sp, #0x20]
18dfb4fc0	ldp x20,x19,[sp, #0x10]
18dfb4fc4	ldp x22,x21,[sp], #0x30
18dfb4fc8	retab
