18df59694	pacibsp
18df59698	sub sp,sp,#0x20
18df5969c	stp x29,x30,[sp, #0x10]
18df596a0	add x29,sp,#0x10
18df596a4	adrp x8,0x1e01cb000
18df596a8	ldr x8,[x8, #0xd68]
18df596ac	ldr x8,[x8]
18df596b0	str x8,[sp, #0x8]
18df596b4	ldr x0,[x0, #0x10]
18df596b8	str xzr,[sp]
18df596bc	mov x3,sp
18df596c0	mov w1,#0x27e
18df596c4	mov w2,#0x3
18df596c8	bl 0x18de2fe34
18df596cc	ldr x0,[sp]
18df596d0	ldr x8,[sp, #0x8]
18df596d4	adrp x9,0x1e01cb000
18df596d8	ldr x9,[x9, #0xd68]
18df596dc	ldr x9,[x9]
18df596e0	cmp x9,x8
18df596e4	b.ne 0x18df596f4
18df596e8	ldp x29,x30,[sp, #0x10]
18df596ec	add sp,sp,#0x20
18df596f0	retab
18df596f4	bl 0x1900f5ac0
