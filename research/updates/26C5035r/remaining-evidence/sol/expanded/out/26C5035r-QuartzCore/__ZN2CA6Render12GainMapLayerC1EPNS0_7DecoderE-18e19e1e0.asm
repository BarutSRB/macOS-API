18e19e1e0	pacibsp
18e19e1e4	sub sp,sp,#0x40
18e19e1e8	stp x20,x19,[sp, #0x20]
18e19e1ec	stp x29,x30,[sp, #0x30]
18e19e1f0	add x29,sp,#0x30
18e19e1f4	mov x20,x1
18e19e1f8	mov x19,x0
18e19e1fc	bl 0x18dfd1758
18e19e200	mov w8,#0x14
18e19e204	strb w8,[x0, #0xc]
18e19e208	adrp x8,0x1ed9f3000
18e19e20c	ldr w9,[x8, #0x358]
18e19e210	add w9,w9,#0x1
18e19e214	str w9,[x8, #0x358]
18e19e218	adrp x16,0x1e2cf9000
18e19e21c	add x16,x16,#0x6b8
18e19e220	add x16,x16,#0x10
18e19e224	mov x17,x0
18e19e228	movk x17,#0x660e, LSL #48
18e19e22c	pacda x16,x17
18e19e230	str x16,[x0]
18e19e234	mov x0,x20
18e19e238	bl 0x18e1429b8
18e19e23c	cmp w0,#0x4
18e19e240	b.cc 0x18e19e26c
18e19e244	mov w8,#0x4
18e19e248	stp x0,x8,[sp, #0x8]
18e19e24c	adrp x8,0x18e289000
18e19e250	add x8,x8,#0x750
18e19e254	str x8,[sp]
18e19e258	adrp x1,0x18e289000
18e19e25c	add x1,x1,#0x730
18e19e260	mov x0,x20
18e19e264	bl 0x18e142700
18e19e268	mov w0,#0x0
18e19e26c	strb w0,[x19, #0x10]
18e19e270	mov x0,x20
18e19e274	bl 0x18e1423ac
18e19e278	str w0,[x19, #0x14]
18e19e27c	adrp x1,0x18e287000
18e19e280	add x1,x1,#0xef4
18e19e284	mov x0,x20
18e19e288	mov w2,#0xc2
18e19e28c	bl 0x18e142c2c
18e19e290	mov x0,x19
18e19e294	ldp x29,x30,[sp, #0x30]
18e19e298	ldp x20,x19,[sp, #0x20]
18e19e29c	add sp,sp,#0x40
18e19e2a0	retab
