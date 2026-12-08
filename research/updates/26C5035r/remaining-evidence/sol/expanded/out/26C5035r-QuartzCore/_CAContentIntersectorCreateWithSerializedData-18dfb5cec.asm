18dfb5cec	pacibsp
18dfb5cf0	sub sp,sp,#0x50
18dfb5cf4	stp x24,x23,[sp, #0x10]
18dfb5cf8	stp x22,x21,[sp, #0x20]
18dfb5cfc	stp x20,x19,[sp, #0x30]
18dfb5d00	stp x29,x30,[sp, #0x40]
18dfb5d04	add x29,sp,#0x40
18dfb5d08	cbz x0,0x18dfb5dec
18dfb5d0c	mov x21,x0
18dfb5d10	mov x20,#0x23a9
18dfb5d14	movk x20,#0x9600, LSL #16
18dfb5d18	movk x20,#0xc40, LSL #32
18dfb5d1c	movk x20,#0x2, LSL #48
18dfb5d20	mov w0,#0x18
18dfb5d24	mov x1,x20
18dfb5d28	bl 0x19011a840
18dfb5d2c	mov x19,x0
18dfb5d30	stp xzr,xzr,[x0, #0x8]
18dfb5d34	str xzr,[x0]
18dfb5d38	mov x0,x21
18dfb5d3c	bl 0x1900f4190
18dfb5d40	cmp x0,#0xd
18dfb5d44	b.lt 0x18dfb5de0
18dfb5d48	mov x22,x0
18dfb5d4c	mov x0,x21
18dfb5d50	bl 0x1900f4170
18dfb5d54	cbz x0,0x18dfb5de0
18dfb5d58	mov x21,x0
18dfb5d5c	ldr w8,[x0]
18dfb5d60	mov w9,#0x5452
18dfb5d64	movk w9,#0x494e, LSL #16
18dfb5d68	cmp w8,w9
18dfb5d6c	b.ne 0x18dfb5de0
18dfb5d70	ldrh w8,[x21, #0x4]
18dfb5d74	cmp w8,#0x1
18dfb5d78	b.ne 0x18dfb5de0
18dfb5d7c	ldrh w8,[x21, #0x6]
18dfb5d80	cmp w8,#0x8
18dfb5d84	b.ne 0x18dfb5de0
18dfb5d88	ldr w0,[x21, #0x8]
18dfb5d8c	lsl x23,x0,#0x3
18dfb5d90	add x8,x23,#0xc
18dfb5d94	cmp x22,x8
18dfb5d98	b.ne 0x18dfb5de0
18dfb5d9c	bl 0x18df18280
18dfb5da0	mov x20,x0
18dfb5da4	add x22,x0,x1, LSL #0x3
18dfb5da8	add x24,x0,x23
18dfb5dac	mov x1,x23
18dfb5db0	bl 0x1900f5c30
18dfb5db4	fmov d0,x20
18dfb5db8	mov v0.D[0x1],x24
18dfb5dbc	str q0,[sp]
18dfb5dc0	add x1,x21,#0xc
18dfb5dc4	mov x0,x20
18dfb5dc8	mov x2,x23
18dfb5dcc	bl 0x1900f5ff0
18dfb5dd0	ldr q0,[sp]
18dfb5dd4	str q0,[x19]
18dfb5dd8	str x22,[x19, #0x10]
18dfb5ddc	b 0x18dfb5df0
18dfb5de0	mov x0,x19
18dfb5de4	mov x1,x20
18dfb5de8	bl 0x19011a820
18dfb5dec	mov x19,#0x0
18dfb5df0	mov x0,x19
18dfb5df4	ldp x29,x30,[sp, #0x40]
18dfb5df8	ldp x20,x19,[sp, #0x30]
18dfb5dfc	ldp x22,x21,[sp, #0x20]
18dfb5e00	ldp x24,x23,[sp, #0x10]
18dfb5e04	add sp,sp,#0x50
18dfb5e08	retab
