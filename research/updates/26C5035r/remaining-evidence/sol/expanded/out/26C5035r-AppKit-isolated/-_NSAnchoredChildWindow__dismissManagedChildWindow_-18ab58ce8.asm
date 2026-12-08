18ab58ce8	pacibsp
18ab58cec	stp x24,x23,[sp, #-0x40]!
18ab58cf0	stp x22,x21,[sp, #0x10]
18ab58cf4	stp x20,x19,[sp, #0x20]
18ab58cf8	stp x29,x30,[sp, #0x30]
18ab58cfc	add x29,sp,#0x30
18ab58d00	adrp x8,0x1ed98b000
18ab58d04	ldrsw x23,[x8, #0x32c]
18ab58d08	add x8,x0,x23
18ab58d0c	ldr x8,[x8]
18ab58d10	cbz x8,0x18ab58e38
18ab58d14	mov x20,x0
18ab58d18	bl 0x190068430
18ab58d1c	bl 0x190108d50
18ab58d20	mov x19,x0
18ab58d24	ldr x0,[x20, x23#0x0]
18ab58d28	bl 0x19004ea80
18ab58d2c	bl 0x18a4334b8
18ab58d30	bl 0x190108d50
18ab58d34	mov x21,x0
18ab58d38	adrp x8,0x1e06fc000
18ab58d3c	ldr x3,[x8, #0x140]
18ab58d40	ldr x4,[x20, x23#0x0]
18ab58d44	mov x2,x20
18ab58d48	bl 0x19006dc80
18ab58d4c	mov x0,x21
18ab58d50	bl 0x190108f10
18ab58d54	adrp x3,0x1e2846000
18ab58d58	add x3,x3,#0x360
18ab58d5c	mov x0,x19
18ab58d60	mov x2,x20
18ab58d64	mov x4,#0x0
18ab58d68	bl 0x19006dc60
18ab58d6c	adrp x8,0x1e0171000
18ab58d70	ldr x0,[x8, #0xcf0]
18ab58d74	bl 0x19004d010
18ab58d78	bl 0x190108d50
18ab58d7c	mov x21,x0
18ab58d80	adrp x8,0x1eb4b3000
18ab58d84	add x8,x8,#0x2b8
18ab58d88	ldr x3,[x8]
18ab58d8c	mov x2,x20
18ab58d90	mov x4,x19
18ab58d94	bl 0x19006dc80
18ab58d98	mov x0,x21
18ab58d9c	bl 0x190108f10
18ab58da0	adrp x8,0x1e0770000
18ab58da4	ldr x0,[x8, #0x340]
18ab58da8	bl 0x190108eb0
18ab58dac	mov x1,x0
18ab58db0	mov x0,x19
18ab58db4	bl 0x190108ec0
18ab58db8	tbz w0,#0x0,0x18ab58dec
18ab58dbc	mov x0,x19
18ab58dc0	bl 0x19003da80
18ab58dc4	bl 0x190108d50
18ab58dc8	mov x21,x0
18ab58dcc	bl 0x190089ba0
18ab58dd0	bl 0x190108d50
18ab58dd4	mov x22,x0
18ab58dd8	bl 0x1900123b0
18ab58ddc	mov x0,x22
18ab58de0	bl 0x190108f10
18ab58de4	mov x0,x21
18ab58de8	bl 0x190108f10
18ab58dec	ldr x0,[x20, x23#0x0]
18ab58df0	str xzr,[x20, x23#0x0]
18ab58df4	bl 0x190108f10
18ab58df8	mov x0,x19
18ab58dfc	mov x2,x20
18ab58e00	bl 0x19006d540
18ab58e04	mov x0,x20
18ab58e08	mov x2,#0x0
18ab58e0c	bl 0x190067360
18ab58e10	mov x0,x19
18ab58e14	ldp x29,x30,[sp, #0x30]
18ab58e18	ldp x20,x19,[sp, #0x20]
18ab58e1c	ldp x22,x21,[sp, #0x10]
18ab58e20	ldp x24,x23,[sp], #0x40
18ab58e24	autibsp
18ab58e28	eor x16,x30,x30, LSL #0x1
18ab58e2c	tbz x16,#0x3e,0x18ab58e34
18ab58e30	brk #0xc471
18ab58e34	b 0x190108f10
18ab58e38	ldp x29,x30,[sp, #0x30]
18ab58e3c	ldp x20,x19,[sp, #0x20]
18ab58e40	ldp x22,x21,[sp, #0x10]
18ab58e44	ldp x24,x23,[sp], #0x40
18ab58e48	retab
18ab58e4c	mov x20,x0
18ab58e50	mov x0,x22
18ab58e54	bl 0x190108f10
18ab58e58	b 0x18ab58e6c
18ab58e5c	b 0x18ab58e68
18ab58e60	b 0x18ab58e68
18ab58e64	b 0x18ab58e78
18ab58e68	mov x20,x0
18ab58e6c	mov x0,x21
18ab58e70	bl 0x190108f10
18ab58e74	b 0x18ab58e7c
18ab58e78	mov x20,x0
18ab58e7c	mov x0,x19
18ab58e80	bl 0x190108f10
18ab58e84	mov x0,x20
18ab58e88	bl 0x1900f44e0
