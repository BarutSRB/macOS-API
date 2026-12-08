18df59d44	pacibsp
18df59d48	sub sp,sp,#0x30
18df59d4c	stp x29,x30,[sp, #0x20]
18df59d50	add x29,sp,#0x20
18df59d54	mov x8,#0x0
18df59d58	adrp x9,0x1e01cb000
18df59d5c	ldr x9,[x9, #0xd68]
18df59d60	ldr x9,[x9]
18df59d64	stur x9,[x29, #-0x8]
18df59d68	mov w9,#0x3
18df59d6c	adrp x10,0x18e24a000
18df59d70	add x10,x10,#0x8a2
18df59d74	ldrh w11,[x10, x8, LSL #0x1]
18df59d78	cmp w2,w11
18df59d7c	b.eq 0x18df59dac
18df59d80	add x8,x8,#0x1
18df59d84	subs x9,x9,#0x1
18df59d88	b.ne 0x18df59d74
18df59d8c	adrp x8,0x1e0824000
18df59d90	ldr x8,[x8, #0x150]
18df59d94	stp x0,x8,[sp, #0x8]
18df59d98	adrp x8,0x1f495e000
18df59d9c	add x1,x8,#0xc30
18df59da0	add x0,sp,#0x8
18df59da4	bl 0x190108ea0
18df59da8	b 0x18df59db0
18df59dac	mov w0,#0x1
18df59db0	ldur x8,[x29, #-0x8]
18df59db4	adrp x9,0x1e01cb000
18df59db8	ldr x9,[x9, #0xd68]
18df59dbc	ldr x9,[x9]
18df59dc0	cmp x9,x8
18df59dc4	b.ne 0x18df59dd4
18df59dc8	ldp x29,x30,[sp, #0x20]
18df59dcc	add sp,sp,#0x30
18df59dd0	retab
18df59dd4	bl 0x1900f5ac0
