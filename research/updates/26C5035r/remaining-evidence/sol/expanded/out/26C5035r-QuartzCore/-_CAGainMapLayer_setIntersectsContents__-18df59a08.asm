18df59a08	pacibsp
18df59a0c	sub sp,sp,#0x20
18df59a10	stp x29,x30,[sp, #0x10]
18df59a14	add x29,sp,#0x10
18df59a18	adrp x8,0x1e01cb000
18df59a1c	ldr x8,[x8, #0xd68]
18df59a20	ldr x8,[x8]
18df59a24	str x8,[sp, #0x8]
18df59a28	ldr x0,[x0, #0x10]
18df59a2c	strb w2,[sp, #0x7]
18df59a30	add x3,sp,#0x7
18df59a34	mov w1,#0x1e0
18df59a38	mov w2,#0x6
18df59a3c	bl 0x18de2d048
18df59a40	ldr x8,[sp, #0x8]
18df59a44	adrp x9,0x1e01cb000
18df59a48	ldr x9,[x9, #0xd68]
18df59a4c	ldr x9,[x9]
18df59a50	cmp x9,x8
18df59a54	b.ne 0x18df59a64
18df59a58	ldp x29,x30,[sp, #0x10]
18df59a5c	add sp,sp,#0x20
18df59a60	retab
18df59a64	bl 0x1900f5ac0
