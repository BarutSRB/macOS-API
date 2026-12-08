1d30f73bc	mov x0,#0x7061
1d30f73c0	movk x0,#0x4570, LSL #16
1d30f73c4	movk x0,#0x7078, LSL #32
1d30f73c8	movk x0,#0x736f, LSL #48
1d30f73cc	ldrb w16,[x20]
1d30f73d0	mov x1,#0x4565
1d30f73d4	movk x1,#0x746e, LSL #16
1d30f73d8	movk x1,#0x7265, LSL #32
1d30f73dc	movk x1,#0xee00, LSL #48
1d30f73e0	cmp x16,#0x3
1d30f73e4	csel x16,x16,xzr,ls
1d30f73e8	adrp x17,0x1d30e2000
1d30f73ec	add x17,x17,#0xe2c
1d30f73f0	ldrsw x16,[x17, x16, LSL #0x2]
1d30f73f4	adr x17,0x1d30f73f4
1d30f73f8	add x16,x17,x16
1d30f73fc	br x16
1d30f7400	mov x1,#0x4565
1d30f7404	movk x1,#0x6978, LSL #16
1d30f7408	movk x1,#0x74, LSL #32
1d30f740c	movk x1,#0xed00, LSL #48
1d30f7410	ret
1d30f7414	adrp x8,0x1d3218000
1d30f7418	add x8,x8,#0xbd0
1d30f741c	sub x8,x8,#0x20
1d30f7420	orr x1,x8,#-0x8000000000000000
1d30f7424	mov x8,#0x12
1d30f7428	movk x8,#0xd000, LSL #48
1d30f742c	orr x0,x8,#0x1
1d30f7430	ret
1d30f7434	mov x0,#0x12
1d30f7438	movk x0,#0xd000, LSL #48
1d30f743c	adrp x8,0x1d3218000
1d30f7440	add x8,x8,#0xbb0
1d30f7444	sub x8,x8,#0x20
1d30f7448	orr x1,x8,#-0x8000000000000000
1d30f744c	ret
