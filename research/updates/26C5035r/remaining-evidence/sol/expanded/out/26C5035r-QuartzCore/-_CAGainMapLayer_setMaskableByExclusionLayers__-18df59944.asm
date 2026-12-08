18df59944	pacibsp
18df59948	sub sp,sp,#0x20
18df5994c	stp x29,x30,[sp, #0x10]
18df59950	add x29,sp,#0x10
18df59954	adrp x8,0x1e01cb000
18df59958	ldr x8,[x8, #0xd68]
18df5995c	ldr x8,[x8]
18df59960	str x8,[sp, #0x8]
18df59964	ldr x0,[x0, #0x10]
18df59968	strb w2,[sp, #0x7]
18df5996c	add x3,sp,#0x7
18df59970	mov w1,#0x21b
18df59974	mov w2,#0x6
18df59978	bl 0x18de2d048
18df5997c	ldr x8,[sp, #0x8]
18df59980	adrp x9,0x1e01cb000
18df59984	ldr x9,[x9, #0xd68]
18df59988	ldr x9,[x9]
18df5998c	cmp x9,x8
18df59990	b.ne 0x18df599a0
18df59994	ldp x29,x30,[sp, #0x10]
18df59998	add sp,sp,#0x20
18df5999c	retab
18df599a0	bl 0x1900f5ac0
