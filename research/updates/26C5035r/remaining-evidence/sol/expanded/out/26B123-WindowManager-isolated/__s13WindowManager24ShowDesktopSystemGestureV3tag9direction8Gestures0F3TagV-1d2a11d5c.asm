1d2a11d5c	pacibsp
1d2a11d60	sub sp,sp,#0x50
1d2a11d64	stp x24,x23,[sp, #0x10]
1d2a11d68	stp x22,x21,[sp, #0x20]
1d2a11d6c	stp x20,x19,[sp, #0x30]
1d2a11d70	stp x29,x30,[sp, #0x40]
1d2a11d74	add x29,sp,#0x40
1d2a11d78	adrp x8,0x1d2b2b000
1d2a11d7c	add x8,x8,#0xaf0
1d2a11d80	sub x8,x8,#0x20
1d2a11d84	ldrb w20,[x0]
1d2a11d88	orr x1,x8,#-0x8000000000000000
1d2a11d8c	mov x0,#0x30
1d2a11d90	movk x0,#0xd000, LSL #48
1d2a11d94	bl 0x1d811d970
1d2a11d98	mov x21,x0
1d2a11d9c	mov x19,x1
1d2a11da0	mov x8,#-0x2000000000000000
1d2a11da4	stp xzr,x8,[sp]
1d2a11da8	cmp w20,#0x1
1d2a11dac	mov w8,#0x7865
1d2a11db0	movk w8,#0x7469, LSL #16
1d2a11db4	mov x9,#0x6e65
1d2a11db8	movk x9,#0x6574, LSL #16
1d2a11dbc	movk x9,#0x72, LSL #32
1d2a11dc0	csel x0,x8,x9,eq
1d2a11dc4	mov x8,#-0x1b00000000000000
1d2a11dc8	mov x9,#-0x1c00000000000000
1d2a11dcc	csel x22,x9,x8,eq
1d2a11dd0	mov x20,sp
1d2a11dd4	mov x1,x22
1d2a11dd8	bl 0x1d8109450
1d2a11ddc	mov x0,x22
1d2a11de0	bl 0x1d810a350
1d2a11de4	ldp x22,x23,[sp]
1d2a11de8	stp x21,x19,[sp]
1d2a11dec	mov x0,x19
1d2a11df0	bl 0x1d810a370
1d2a11df4	mov x20,sp
1d2a11df8	mov w0,#0x2e
1d2a11dfc	mov x1,#-0x1f00000000000000
1d2a11e00	bl 0x1d8109450
1d2a11e04	mov x20,sp
1d2a11e08	mov x0,x22
1d2a11e0c	mov x1,x23
1d2a11e10	bl 0x1d8109450
1d2a11e14	ldp x0,x1,[sp]
1d2a11e18	bl 0x1d811d970
1d2a11e1c	mov x20,x0
1d2a11e20	mov x21,x1
1d2a11e24	mov x0,x19
1d2a11e28	bl 0x1d810a350
1d2a11e2c	mov x0,x23
1d2a11e30	bl 0x1d810a350
1d2a11e34	mov x0,x20
1d2a11e38	mov x1,x21
1d2a11e3c	ldp x29,x30,[sp, #0x40]
1d2a11e40	ldp x20,x19,[sp, #0x30]
1d2a11e44	ldp x22,x21,[sp, #0x20]
1d2a11e48	ldp x24,x23,[sp, #0x10]
1d2a11e4c	add sp,sp,#0x50
1d2a11e50	retab
