18df5a1dc	pacibsp
18df5a1e0	sub sp,sp,#0x20
18df5a1e4	stp x29,x30,[sp, #0x10]
18df5a1e8	add x29,sp,#0x10
18df5a1ec	adrp x8,0x1e01cb000
18df5a1f0	ldr x8,[x8, #0xd68]
18df5a1f4	ldr x8,[x8]
18df5a1f8	str x8,[sp, #0x8]
18df5a1fc	ldr x0,[x0, #0x10]
18df5a200	str w2,[sp, #0x4]
18df5a204	add x3,sp,#0x4
18df5a208	mov w1,#0xf9
18df5a20c	mov w2,#0xc
18df5a210	bl 0x18de2d048
18df5a214	ldr x8,[sp, #0x8]
18df5a218	adrp x9,0x1e01cb000
18df5a21c	ldr x9,[x9, #0xd68]
18df5a220	ldr x9,[x9]
18df5a224	cmp x9,x8
18df5a228	b.ne 0x18df5a238
18df5a22c	ldp x29,x30,[sp, #0x10]
18df5a230	add sp,sp,#0x20
18df5a234	retab
18df5a238	bl 0x1900f5ac0
