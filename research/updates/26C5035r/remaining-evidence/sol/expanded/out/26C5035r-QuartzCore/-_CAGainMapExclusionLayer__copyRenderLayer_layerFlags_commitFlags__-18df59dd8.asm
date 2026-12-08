18df59dd8	pacibsp
18df59ddc	sub sp,sp,#0x50
18df59de0	stp x22,x21,[sp, #0x20]
18df59de4	stp x20,x19,[sp, #0x30]
18df59de8	stp x29,x30,[sp, #0x40]
18df59dec	add x29,sp,#0x40
18df59df0	mov x21,x4
18df59df4	mov x20,x0
18df59df8	adrp x8,0x1e01cb000
18df59dfc	ldr x8,[x8, #0xd68]
18df59e00	ldr x8,[x8]
18df59e04	str x8,[sp, #0x18]
18df59e08	adrp x8,0x1e0824000
18df59e0c	ldr x8,[x8, #0x150]
18df59e10	stp x0,x8,[sp, #0x8]
18df59e14	adrp x8,0x1f4950000
18df59e18	add x1,x8,#0x745
18df59e1c	add x0,sp,#0x8
18df59e20	bl 0x190108ea0
18df59e24	mov x19,x0
18df59e28	cbz x0,0x18df59f48
18df59e2c	ldrb w8,[x21, #0x2]
18df59e30	tbz w8,#0x0,0x18df59f48
18df59e34	adrp x8,0x1ed9f8000
18df59e38	ldr x8,[x8, #0x1a0]
18df59e3c	cmn x8,#0x1
18df59e40	b.ne 0x18df59f78
18df59e44	adrp x8,0x1ed9f8000
18df59e48	ldr x0,[x8, #0x648]
18df59e4c	mov w22,#0x1
18df59e50	mov w1,#0x1
18df59e54	mov w2,#0x20
18df59e58	mov w3,#0x3011
18df59e5c	movk w3,#0xdeec, LSL #16
18df59e60	bl 0x19011ab10
18df59e64	mov x21,x0
18df59e68	cbz x0,0x18df59ea8
18df59e6c	stp xzr,xzr,[x21, #0x10]
18df59e70	str w22,[x21, #0x8]
18df59e74	mov w8,#0x15
18df59e78	str w8,[x21, #0xc]
18df59e7c	adrp x8,0x1ed9f3000
18df59e80	ldr w9,[x8, #0x35c]
18df59e84	add w9,w9,#0x1
18df59e88	str w9,[x8, #0x35c]
18df59e8c	adrp x16,0x1e2cf9000
18df59e90	add x16,x16,#0x7c8
18df59e94	add x16,x16,#0x10
18df59e98	mov x17,x21
18df59e9c	movk x17,#0x660e, LSL #48
18df59ea0	pacda x16,x17
18df59ea4	str x16,[x21]
18df59ea8	mov x0,x20
18df59eac	bl 0x1900be3b0
18df59eb0	mov x22,x0
18df59eb4	adrp x2,0x1e2d08000
18df59eb8	add x2,x2,#0x860
18df59ebc	bl 0x19005ece0
18df59ec0	tbz w0,#0x0,0x18df59ecc
18df59ec4	mov w8,#0x1
18df59ec8	b 0x18df59ee8
18df59ecc	adrp x2,0x1e2d08000
18df59ed0	add x2,x2,#0x880
18df59ed4	mov x0,x22
18df59ed8	bl 0x19005ece0
18df59edc	mov w8,#0x2
18df59ee0	cmp w0,#0x0
18df59ee4	csel w8,w8,wzr,ne
18df59ee8	strb w8,[x21, #0x10]
18df59eec	mov x0,x20
18df59ef0	bl 0x1900bd930
18df59ef4	fcvt s0,d0
18df59ef8	str s0,[x21, #0x14]
18df59efc	mov x0,x20
18df59f00	bl 0x1900be3a0
18df59f04	str w0,[x21, #0x18]
18df59f08	mov x0,x19
18df59f0c	mov x1,x21
18df59f10	bl 0x18de59a88
18df59f14	add x8,x21,#0x8
18df59f18	mov w9,#0xffffffff
18df59f1c	ldaddal w9,w8,[x8]
18df59f20	cmp w8,#0x1
18df59f24	b.ne 0x18df59f48
18df59f28	ldr x16,[x21]
18df59f2c	mov x17,x21
18df59f30	movk x17,#0x660e, LSL #48
18df59f34	autda x16,x17
18df59f38	ldr x8,[x16, #0x10]!
18df59f3c	mov x0,x21
18df59f40	movk x16,#0xb986, LSL #48
18df59f44	blraa x8,x16
18df59f48	ldr x8,[sp, #0x18]
18df59f4c	adrp x9,0x1e01cb000
18df59f50	ldr x9,[x9, #0xd68]
18df59f54	ldr x9,[x9]
18df59f58	cmp x9,x8
18df59f5c	b.ne 0x18df59f9c
18df59f60	mov x0,x19
18df59f64	ldp x29,x30,[sp, #0x40]
18df59f68	ldp x20,x19,[sp, #0x30]
18df59f6c	ldp x22,x21,[sp, #0x20]
18df59f70	add sp,sp,#0x50
18df59f74	retab
18df59f78	adrp x0,0x1ed9f8000
18df59f7c	add x0,x0,#0x1a0
18df59f80	adrp x16,0x18de26000
18df59f84	add x16,x16,#0x2bc
18df59f88	paciza x16
18df59f8c	mov x2,x16
18df59f90	mov x1,#0x0
18df59f94	bl 0x19010b900
18df59f98	b 0x18df59e44
18df59f9c	bl 0x1900f5ac0
18df59fa0	b 0x18df59fac
18df59fa4	mov x19,x0
18df59fa8	b 0x18df59fe8
18df59fac	mov x19,x0
18df59fb0	cbz x21,0x18df59fe8
18df59fb4	add x8,x21,#0x8
18df59fb8	mov w9,#0xffffffff
18df59fbc	ldaddal w9,w8,[x8]
18df59fc0	cmp w8,#0x1
18df59fc4	b.ne 0x18df59fe8
18df59fc8	ldr x16,[x21]
18df59fcc	mov x17,x21
18df59fd0	movk x17,#0x660e, LSL #48
18df59fd4	autda x16,x17
18df59fd8	ldr x8,[x16, #0x10]!
18df59fdc	mov x0,x21
18df59fe0	movk x16,#0xb986, LSL #48
18df59fe4	blraa x8,x16
18df59fe8	mov x0,x19
18df59fec	bl 0x1900f44e0
