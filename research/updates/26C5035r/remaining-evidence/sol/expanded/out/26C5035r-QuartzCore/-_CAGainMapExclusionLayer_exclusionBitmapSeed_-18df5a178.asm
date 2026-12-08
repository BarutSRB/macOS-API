18df5a178	pacibsp
18df5a17c	sub sp,sp,#0x20
18df5a180	stp x29,x30,[sp, #0x10]
18df5a184	add x29,sp,#0x10
18df5a188	adrp x8,0x1e01cb000
18df5a18c	ldr x8,[x8, #0xd68]
18df5a190	ldr x8,[x8]
18df5a194	str x8,[sp, #0x8]
18df5a198	ldr x0,[x0, #0x10]
18df5a19c	str wzr,[sp, #0x4]
18df5a1a0	add x3,sp,#0x4
18df5a1a4	mov w1,#0xf9
18df5a1a8	mov w2,#0xc
18df5a1ac	bl 0x18de2fe34
18df5a1b0	ldr w0,[sp, #0x4]
18df5a1b4	ldr x8,[sp, #0x8]
18df5a1b8	adrp x9,0x1e01cb000
18df5a1bc	ldr x9,[x9, #0xd68]
18df5a1c0	ldr x9,[x9]
18df5a1c4	cmp x9,x8
18df5a1c8	b.ne 0x18df5a1d8
18df5a1cc	ldp x29,x30,[sp, #0x10]
18df5a1d0	add sp,sp,#0x20
18df5a1d4	retab
18df5a1d8	bl 0x1900f5ac0
