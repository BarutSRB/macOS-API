1d2a1193c	pacibsp
1d2a11940	sub sp,sp,#0x40
1d2a11944	stp x22,x21,[sp, #0x10]
1d2a11948	stp x20,x19,[sp, #0x20]
1d2a1194c	stp x29,x30,[sp, #0x30]
1d2a11950	add x29,sp,#0x30
1d2a11954	mov x19,x20
1d2a11958	mov x8,#-0x2000000000000000
1d2a1195c	stp xzr,x8,[sp]
1d2a11960	mov x20,sp
1d2a11964	mov w0,#0x38
1d2a11968	bl 0x1d81099a0
1d2a1196c	ldp x8,x9,[sp]
1d2a11970	stp x8,x9,[sp]
1d2a11974	mov x0,#0x7665
1d2a11978	movk x0,#0x6e65, LSL #16
1d2a1197c	movk x0,#0x5374, LSL #32
1d2a11980	movk x0,#0x756f, LSL #48
1d2a11984	mov x1,#0x6372
1d2a11988	movk x1,#0x3a65, LSL #16
1d2a1198c	movk x1,#0x20, LSL #32
1d2a11990	movk x1,#0xed00, LSL #48
1d2a11994	mov x20,sp
1d2a11998	bl 0x1d8109450
1d2a1199c	mov x0,#0x7274
1d2a119a0	movk x0,#0x6361, LSL #16
1d2a119a4	movk x0,#0x706b, LSL #32
1d2a119a8	movk x0,#0x6461, LSL #48
1d2a119ac	mov x20,sp
1d2a119b0	mov x1,#-0x1800000000000000
1d2a119b4	bl 0x1d8109450
1d2a119b8	mov x0,#0x202c
1d2a119bc	movk x0,#0x6964, LSL #16
1d2a119c0	movk x0,#0x6572, LSL #32
1d2a119c4	movk x0,#0x7463, LSL #48
1d2a119c8	mov x1,#0x6f69
1d2a119cc	movk x1,#0x3a6e, LSL #16
1d2a119d0	movk x1,#0x20, LSL #32
1d2a119d4	movk x1,#0xed00, LSL #48
1d2a119d8	mov x20,sp
1d2a119dc	bl 0x1d8109450
1d2a119e0	ldrb w8,[x19]
1d2a119e4	cmp w8,#0x1
1d2a119e8	mov w8,#0x7865
1d2a119ec	movk w8,#0x7469, LSL #16
1d2a119f0	mov x9,#0x6e65
1d2a119f4	movk x9,#0x6574, LSL #16
1d2a119f8	movk x9,#0x72, LSL #32
1d2a119fc	csel x0,x8,x9,eq
1d2a11a00	mov x8,#-0x1b00000000000000
1d2a11a04	mov x9,#-0x1c00000000000000
1d2a11a08	csel x21,x9,x8,eq
1d2a11a0c	mov x20,sp
1d2a11a10	mov x1,x21
1d2a11a14	bl 0x1d8109450
1d2a11a18	mov x0,x21
1d2a11a1c	bl 0x1d810a350
1d2a11a20	adrp x8,0x1d2b2b000
1d2a11a24	add x8,x8,#0x820
1d2a11a28	sub x8,x8,#0x20
1d2a11a2c	orr x1,x8,#-0x8000000000000000
1d2a11a30	mov x20,sp
1d2a11a34	mov x0,#0x18
1d2a11a38	movk x0,#0xd000, LSL #48
1d2a11a3c	bl 0x1d8109450
1d2a11a40	ldp x0,x1,[x19, #0x8]
1d2a11a44	ldrb w2,[x19, #0x18]
1d2a11a48	bl 0x1d29f9794
1d2a11a4c	mov x19,x1
1d2a11a50	mov x20,sp
1d2a11a54	bl 0x1d8109450
1d2a11a58	mov x0,x19
1d2a11a5c	bl 0x1d810a350
1d2a11a60	ldp x0,x1,[sp]
1d2a11a64	ldp x29,x30,[sp, #0x30]
1d2a11a68	ldp x20,x19,[sp, #0x20]
1d2a11a6c	ldp x22,x21,[sp, #0x10]
1d2a11a70	add sp,sp,#0x40
1d2a11a74	retab
