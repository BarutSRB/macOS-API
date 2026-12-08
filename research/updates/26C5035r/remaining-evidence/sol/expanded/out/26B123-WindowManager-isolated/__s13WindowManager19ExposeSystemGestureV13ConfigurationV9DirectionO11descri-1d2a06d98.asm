1d2a06d98	mov x0,#0x7061
1d2a06d9c	movk x0,#0x4570, LSL #16
1d2a06da0	movk x0,#0x7078, LSL #32
1d2a06da4	movk x0,#0x736f, LSL #48
1d2a06da8	ldrb w16,[x20]
1d2a06dac	mov x1,#0x4565
1d2a06db0	movk x1,#0x746e, LSL #16
1d2a06db4	movk x1,#0x7265, LSL #32
1d2a06db8	movk x1,#0xee00, LSL #48
1d2a06dbc	cmp x16,#0x3
1d2a06dc0	csel x16,x16,xzr,ls
1d2a06dc4	adrp x17,0x1d29f2000
1d2a06dc8	add x17,x17,#0xecc
1d2a06dcc	ldrsw x16,[x17, x16, LSL #0x2]
1d2a06dd0	adr x17,0x1d2a06dd0
1d2a06dd4	add x16,x17,x16
1d2a06dd8	br x16
1d2a06ddc	mov x1,#0x4565
1d2a06de0	movk x1,#0x6978, LSL #16
1d2a06de4	movk x1,#0x74, LSL #32
1d2a06de8	movk x1,#0xed00, LSL #48
1d2a06dec	ret
1d2a06df0	adrp x8,0x1d2b2b000
1d2a06df4	add x8,x8,#0x960
1d2a06df8	sub x8,x8,#0x20
1d2a06dfc	orr x1,x8,#-0x8000000000000000
1d2a06e00	mov x8,#0x12
1d2a06e04	movk x8,#0xd000, LSL #48
1d2a06e08	orr x0,x8,#0x1
1d2a06e0c	ret
1d2a06e10	mov x0,#0x12
1d2a06e14	movk x0,#0xd000, LSL #48
1d2a06e18	adrp x8,0x1d2b2b000
1d2a06e1c	add x8,x8,#0x940
1d2a06e20	sub x8,x8,#0x20
1d2a06e24	orr x1,x8,#-0x8000000000000000
1d2a06e28	ret
