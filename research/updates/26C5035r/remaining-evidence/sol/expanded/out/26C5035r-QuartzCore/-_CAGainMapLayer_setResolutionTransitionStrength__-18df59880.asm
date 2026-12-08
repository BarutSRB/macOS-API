18df59880	pacibsp
18df59884	sub sp,sp,#0x20
18df59888	stp x29,x30,[sp, #0x10]
18df5988c	add x29,sp,#0x10
18df59890	adrp x8,0x1e01cb000
18df59894	ldr x8,[x8, #0xd68]
18df59898	ldr x8,[x8]
18df5989c	str x8,[sp, #0x8]
18df598a0	ldr x0,[x0, #0x10]
18df598a4	str s0,[sp, #0x4]
18df598a8	add x3,sp,#0x4
18df598ac	mov w1,#0x285
18df598b0	mov w2,#0x11
18df598b4	bl 0x18de2d048
18df598b8	ldr x8,[sp, #0x8]
18df598bc	adrp x9,0x1e01cb000
18df598c0	ldr x9,[x9, #0xd68]
18df598c4	ldr x9,[x9]
18df598c8	cmp x9,x8
18df598cc	b.ne 0x18df598dc
18df598d0	ldp x29,x30,[sp, #0x10]
18df598d4	add sp,sp,#0x20
18df598d8	retab
18df598dc	bl 0x1900f5ac0
