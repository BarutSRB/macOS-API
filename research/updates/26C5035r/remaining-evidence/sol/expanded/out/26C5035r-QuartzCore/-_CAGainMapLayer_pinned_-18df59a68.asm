18df59a68	pacibsp
18df59a6c	sub sp,sp,#0x20
18df59a70	stp x29,x30,[sp, #0x10]
18df59a74	add x29,sp,#0x10
18df59a78	adrp x8,0x1e01cb000
18df59a7c	ldr x8,[x8, #0xd68]
18df59a80	ldr x8,[x8]
18df59a84	str x8,[sp, #0x8]
18df59a88	ldr x0,[x0, #0x10]
18df59a8c	strb wzr,[sp, #0x7]
18df59a90	add x3,sp,#0x7
18df59a94	mov w1,#0x24f
18df59a98	mov w2,#0x6
18df59a9c	bl 0x18de2fe34
18df59aa0	ldrb w0,[sp, #0x7]
18df59aa4	ldr x8,[sp, #0x8]
18df59aa8	adrp x9,0x1e01cb000
18df59aac	ldr x9,[x9, #0xd68]
18df59ab0	ldr x9,[x9]
18df59ab4	cmp x9,x8
18df59ab8	b.ne 0x18df59ac8
18df59abc	ldp x29,x30,[sp, #0x10]
18df59ac0	add sp,sp,#0x20
18df59ac4	retab
18df59ac8	bl 0x1900f5ac0
