18df59acc	pacibsp
18df59ad0	sub sp,sp,#0x20
18df59ad4	stp x29,x30,[sp, #0x10]
18df59ad8	add x29,sp,#0x10
18df59adc	adrp x8,0x1e01cb000
18df59ae0	ldr x8,[x8, #0xd68]
18df59ae4	ldr x8,[x8]
18df59ae8	str x8,[sp, #0x8]
18df59aec	ldr x0,[x0, #0x10]
18df59af0	strb w2,[sp, #0x7]
18df59af4	add x3,sp,#0x7
18df59af8	mov w1,#0x24f
18df59afc	mov w2,#0x6
18df59b00	bl 0x18de2d048
18df59b04	ldr x8,[sp, #0x8]
18df59b08	adrp x9,0x1e01cb000
18df59b0c	ldr x9,[x9, #0xd68]
18df59b10	ldr x9,[x9]
18df59b14	cmp x9,x8
18df59b18	b.ne 0x18df59b28
18df59b1c	ldp x29,x30,[sp, #0x10]
18df59b20	add sp,sp,#0x20
18df59b24	retab
18df59b28	bl 0x1900f5ac0
