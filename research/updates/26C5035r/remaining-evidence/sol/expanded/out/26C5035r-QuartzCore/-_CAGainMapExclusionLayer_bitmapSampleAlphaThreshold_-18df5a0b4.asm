18df5a0b4	pacibsp
18df5a0b8	sub sp,sp,#0x20
18df5a0bc	stp x29,x30,[sp, #0x10]
18df5a0c0	add x29,sp,#0x10
18df5a0c4	adrp x8,0x1e01cb000
18df5a0c8	ldr x8,[x8, #0xd68]
18df5a0cc	ldr x8,[x8]
18df5a0d0	str x8,[sp, #0x8]
18df5a0d4	ldr x0,[x0, #0x10]
18df5a0d8	str xzr,[sp]
18df5a0dc	mov x3,sp
18df5a0e0	mov w1,#0x47
18df5a0e4	mov w2,#0x12
18df5a0e8	bl 0x18de2fe34
18df5a0ec	ldr d0,[sp]
18df5a0f0	ldr x8,[sp, #0x8]
18df5a0f4	adrp x9,0x1e01cb000
18df5a0f8	ldr x9,[x9, #0xd68]
18df5a0fc	ldr x9,[x9]
18df5a100	cmp x9,x8
18df5a104	b.ne 0x18df5a114
18df5a108	ldp x29,x30,[sp, #0x10]
18df5a10c	add sp,sp,#0x20
18df5a110	retab
18df5a114	bl 0x1900f5ac0
