18df596f8	pacibsp
18df596fc	sub sp,sp,#0x20
18df59700	stp x29,x30,[sp, #0x10]
18df59704	add x29,sp,#0x10
18df59708	adrp x8,0x1e01cb000
18df5970c	ldr x8,[x8, #0xd68]
18df59710	ldr x8,[x8]
18df59714	str x8,[sp, #0x8]
18df59718	ldr x0,[x0, #0x10]
18df5971c	str x2,[sp]
18df59720	mov x3,sp
18df59724	mov w1,#0x27e
18df59728	mov w2,#0x3
18df5972c	bl 0x18de2d048
18df59730	ldr x8,[sp, #0x8]
18df59734	adrp x9,0x1e01cb000
18df59738	ldr x9,[x9, #0xd68]
18df5973c	ldr x9,[x9]
18df59740	cmp x9,x8
18df59744	b.ne 0x18df59754
18df59748	ldp x29,x30,[sp, #0x10]
18df5974c	add sp,sp,#0x20
18df59750	retab
18df59754	bl 0x1900f5ac0
