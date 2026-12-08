18df5981c	pacibsp
18df59820	sub sp,sp,#0x20
18df59824	stp x29,x30,[sp, #0x10]
18df59828	add x29,sp,#0x10
18df5982c	adrp x8,0x1e01cb000
18df59830	ldr x8,[x8, #0xd68]
18df59834	ldr x8,[x8]
18df59838	str x8,[sp, #0x8]
18df5983c	ldr x0,[x0, #0x10]
18df59840	str wzr,[sp, #0x4]
18df59844	add x3,sp,#0x4
18df59848	mov w1,#0x285
18df5984c	mov w2,#0x11
18df59850	bl 0x18de2fe34
18df59854	ldr s0,[sp, #0x4]
18df59858	ldr x8,[sp, #0x8]
18df5985c	adrp x9,0x1e01cb000
18df59860	ldr x9,[x9, #0xd68]
18df59864	ldr x9,[x9]
18df59868	cmp x9,x8
18df5986c	b.ne 0x18df5987c
18df59870	ldp x29,x30,[sp, #0x10]
18df59874	add sp,sp,#0x20
18df59878	retab
18df5987c	bl 0x1900f5ac0
