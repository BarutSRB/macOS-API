18b4f0d74	pacibsp
18b4f0d78	stp x22,x21,[sp, #-0x30]!
18b4f0d7c	stp x20,x19,[sp, #0x10]
18b4f0d80	stp x29,x30,[sp, #0x20]
18b4f0d84	add x29,sp,#0x20
18b4f0d88	mov x19,x2
18b4f0d8c	mov x0,#0x0
18b4f0d90	bl 0x1900f6710
18b4f0d94	mov x20,x0
18b4f0d98	mov x9,x0
18b4f0d9c	ldr x8,[x9, #-0x8]!
18b4f0da0	mov x16,x8
18b4f0da4	mov x17,x9
18b4f0da8	movk x17,#0x2e3f, LSL #48
18b4f0dac	autda x16,x17
18b4f0db0	mov x17,x16
18b4f0db4	xpacd x17
18b4f0db8	cmp x16,x17
18b4f0dbc	b.eq 0x18b4f0dc4
18b4f0dc0	brk #0xc472
18b4f0dc4	mov x21,x16
18b4f0dc8	mov x16,x8
18b4f0dcc	mov x17,x9
18b4f0dd0	movk x17,#0x2e3f, LSL #48
18b4f0dd4	autda x16,x17
18b4f0dd8	ldr x8,[x16, #0x40]
18b4f0ddc	mov x9,x8
18b4f0de0	adrp x17,0x1e2111000
18b4f0de4	add x17,x17,#0x118
18b4f0de8	ldr x16,[x17]
18b4f0dec	blraa x16,x17
18b4f0df0	mov x9,sp
18b4f0df4	add x8,x8,#0xf
18b4f0df8	and x8,x8,#-0x10
18b4f0dfc	sub x22,x9,x8
18b4f0e00	mov sp,x22
18b4f0e04	mov x8,x22
18b4f0e08	mov x0,x19
18b4f0e0c	bl 0x1900f66d0
18b4f0e10	ldr x8,[x21, #0x8]!
18b4f0e14	mov x0,x22
18b4f0e18	mov x1,x20
18b4f0e1c	mov x17,x21
18b4f0e20	movk x17,#0x4f8, LSL #48
18b4f0e24	blraa x8,x17
18b4f0e28	sub sp,x29,#0x20
18b4f0e2c	ldp x29,x30,[sp, #0x20]
18b4f0e30	ldp x20,x19,[sp, #0x10]
18b4f0e34	ldp x22,x21,[sp], #0x30
18b4f0e38	retab
