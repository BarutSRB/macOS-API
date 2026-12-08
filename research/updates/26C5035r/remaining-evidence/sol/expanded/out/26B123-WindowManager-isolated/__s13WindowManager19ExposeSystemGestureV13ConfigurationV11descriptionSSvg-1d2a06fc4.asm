1d2a06fc4	pacibsp
1d2a06fc8	sub sp,sp,#0x40
1d2a06fcc	stp x22,x21,[sp, #0x10]
1d2a06fd0	stp x20,x19,[sp, #0x20]
1d2a06fd4	stp x29,x30,[sp, #0x30]
1d2a06fd8	add x29,sp,#0x30
1d2a06fdc	mov x19,x20
1d2a06fe0	bl 0x1d2a098b0
1d2a06fe4	mov w0,#0x4f
1d2a06fe8	bl 0x1d81099a0
1d2a06fec	ldp x8,x9,[sp]
1d2a06ff0	stp x8,x9,[sp]
1d2a06ff4	mov x0,#0x7665
1d2a06ff8	movk x0,#0x6e65, LSL #16
1d2a06ffc	movk x0,#0x5374, LSL #32
1d2a07000	movk x0,#0x756f, LSL #48
1d2a07004	mov x1,#0x6372
1d2a07008	movk x1,#0x3a65, LSL #16
1d2a0700c	movk x1,#0x20, LSL #32
1d2a07010	movk x1,#0xed00, LSL #48
1d2a07014	mov x20,sp
1d2a07018	bl 0x1d8109450
1d2a0701c	mov x0,#0x7274
1d2a07020	movk x0,#0x6361, LSL #16
1d2a07024	movk x0,#0x706b, LSL #32
1d2a07028	movk x0,#0x6461, LSL #48
1d2a0702c	mov x20,sp
1d2a07030	mov x1,#-0x1800000000000000
1d2a07034	bl 0x1d8109450
1d2a07038	mov x0,#0x202c
1d2a0703c	movk x0,#0x6964, LSL #16
1d2a07040	movk x0,#0x6572, LSL #32
1d2a07044	movk x0,#0x7463, LSL #48
1d2a07048	mov x1,#0x6f69
1d2a0704c	movk x1,#0x3a6e, LSL #16
1d2a07050	movk x1,#0x20, LSL #32
1d2a07054	movk x1,#0xed00, LSL #48
1d2a07058	mov x20,sp
1d2a0705c	bl 0x1d8109450
1d2a07060	ldrb w0,[x19]
1d2a07064	mov x20,sp
1d2a07068	bl 0x1d2a06a78
1d2a0706c	adrp x8,0x1d2b2b000
1d2a07070	add x8,x8,#0x800
1d2a07074	sub x8,x8,#0x20
1d2a07078	mov x22,#0x15
1d2a0707c	movk x22,#0xd000, LSL #48
1d2a07080	orr x1,x8,#-0x8000000000000000
1d2a07084	mov x20,sp
1d2a07088	mov x0,#0x15
1d2a0708c	movk x0,#0xd000, LSL #48
1d2a07090	bl 0x1d8109450
1d2a07094	ldr x0,[x19, #0x8]
1d2a07098	ldrb w1,[x19, #0x10]
1d2a0709c	bl 0x1d29f97f0
1d2a070a0	mov x21,x1
1d2a070a4	mov x20,sp
1d2a070a8	bl 0x1d8109450
1d2a070ac	mov x0,x21
1d2a070b0	bl 0x1d810a350
1d2a070b4	adrp x8,0x1d2b2b000
1d2a070b8	add x8,x8,#0x820
1d2a070bc	sub x8,x8,#0x20
1d2a070c0	add x0,x22,#0x3
1d2a070c4	orr x1,x8,#-0x8000000000000000
1d2a070c8	mov x20,sp
1d2a070cc	bl 0x1d8109450
1d2a070d0	ldp x0,x1,[x19, #0x18]
1d2a070d4	ldrb w2,[x19, #0x28]
1d2a070d8	bl 0x1d29f9794
1d2a070dc	mov x19,x1
1d2a070e0	mov x20,sp
1d2a070e4	bl 0x1d8109450
1d2a070e8	mov x0,x19
1d2a070ec	bl 0x1d810a350
1d2a070f0	ldp x0,x1,[sp]
1d2a070f4	ldp x29,x30,[sp, #0x30]
1d2a070f8	ldp x20,x19,[sp, #0x20]
1d2a070fc	ldp x22,x21,[sp, #0x10]
1d2a07100	add sp,sp,#0x40
1d2a07104	retab
