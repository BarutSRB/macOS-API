18df5a118	pacibsp
18df5a11c	sub sp,sp,#0x20
18df5a120	stp x29,x30,[sp, #0x10]
18df5a124	add x29,sp,#0x10
18df5a128	adrp x8,0x1e01cb000
18df5a12c	ldr x8,[x8, #0xd68]
18df5a130	ldr x8,[x8]
18df5a134	str x8,[sp, #0x8]
18df5a138	ldr x0,[x0, #0x10]
18df5a13c	str d0,[sp]
18df5a140	mov x3,sp
18df5a144	mov w1,#0x47
18df5a148	mov w2,#0x12
18df5a14c	bl 0x18de2d048
18df5a150	ldr x8,[sp, #0x8]
18df5a154	adrp x9,0x1e01cb000
18df5a158	ldr x9,[x9, #0xd68]
18df5a15c	ldr x9,[x9]
18df5a160	cmp x9,x8
18df5a164	b.ne 0x18df5a174
18df5a168	ldp x29,x30,[sp, #0x10]
18df5a16c	add sp,sp,#0x20
18df5a170	retab
18df5a174	bl 0x1900f5ac0
