18df59758	pacibsp
18df5975c	sub sp,sp,#0x20
18df59760	stp x29,x30,[sp, #0x10]
18df59764	add x29,sp,#0x10
18df59768	adrp x8,0x1e01cb000
18df5976c	ldr x8,[x8, #0xd68]
18df59770	ldr x8,[x8]
18df59774	str x8,[sp, #0x8]
18df59778	ldr x0,[x0, #0x10]
18df5977c	strb wzr,[sp, #0x7]
18df59780	add x3,sp,#0x7
18df59784	mov w1,#0xce
18df59788	mov w2,#0x6
18df5978c	bl 0x18de2fe34
18df59790	ldrb w0,[sp, #0x7]
18df59794	ldr x8,[sp, #0x8]
18df59798	adrp x9,0x1e01cb000
18df5979c	ldr x9,[x9, #0xd68]
18df597a0	ldr x9,[x9]
18df597a4	cmp x9,x8
18df597a8	b.ne 0x18df597b8
18df597ac	ldp x29,x30,[sp, #0x10]
18df597b0	add sp,sp,#0x20
18df597b4	retab
18df597b8	bl 0x1900f5ac0
