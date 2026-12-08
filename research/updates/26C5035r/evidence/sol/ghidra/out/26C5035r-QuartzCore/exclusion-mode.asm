18df5a054	pacibsp
18df5a058	sub sp,sp,#0x20
18df5a05c	stp x29,x30,[sp, #0x10]
18df5a060	add x29,sp,#0x10
18df5a064	adrp x8,0x1e01cb000
18df5a068	ldr x8,[x8, #0xd68]
18df5a06c	ldr x8,[x8]
18df5a070	str x8,[sp, #0x8]
18df5a074	ldr x0,[x0, #0x10]
18df5a078	str x2,[sp]
18df5a07c	mov x3,sp
18df5a080	mov w1,#0xfa
18df5a084	mov w2,#0x3
18df5a088	bl 0x18de2d048
18df5a08c	ldr x8,[sp, #0x8]
18df5a090	adrp x9,0x1e01cb000
18df5a094	ldr x9,[x9, #0xd68]
18df5a098	ldr x9,[x9]
18df5a09c	cmp x9,x8
18df5a0a0	b.ne 0x18df5a0b0
18df5a0a4	ldp x29,x30,[sp, #0x10]
18df5a0a8	add sp,sp,#0x20
18df5a0ac	retab
18df5a0b0	bl 0x1900f5ac0
