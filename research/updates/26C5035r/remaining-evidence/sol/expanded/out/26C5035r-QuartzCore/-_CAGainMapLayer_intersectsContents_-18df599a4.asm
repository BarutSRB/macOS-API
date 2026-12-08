18df599a4	pacibsp
18df599a8	sub sp,sp,#0x20
18df599ac	stp x29,x30,[sp, #0x10]
18df599b0	add x29,sp,#0x10
18df599b4	adrp x8,0x1e01cb000
18df599b8	ldr x8,[x8, #0xd68]
18df599bc	ldr x8,[x8]
18df599c0	str x8,[sp, #0x8]
18df599c4	ldr x0,[x0, #0x10]
18df599c8	strb wzr,[sp, #0x7]
18df599cc	add x3,sp,#0x7
18df599d0	mov w1,#0x1e0
18df599d4	mov w2,#0x6
18df599d8	bl 0x18de2fe34
18df599dc	ldrb w0,[sp, #0x7]
18df599e0	ldr x8,[sp, #0x8]
18df599e4	adrp x9,0x1e01cb000
18df599e8	ldr x9,[x9, #0xd68]
18df599ec	ldr x9,[x9]
18df599f0	cmp x9,x8
18df599f4	b.ne 0x18df59a04
18df599f8	ldp x29,x30,[sp, #0x10]
18df599fc	add sp,sp,#0x20
18df59a00	retab
18df59a04	bl 0x1900f5ac0
