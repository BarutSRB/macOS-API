18df598e0	pacibsp
18df598e4	sub sp,sp,#0x20
18df598e8	stp x29,x30,[sp, #0x10]
18df598ec	add x29,sp,#0x10
18df598f0	adrp x8,0x1e01cb000
18df598f4	ldr x8,[x8, #0xd68]
18df598f8	ldr x8,[x8]
18df598fc	str x8,[sp, #0x8]
18df59900	ldr x0,[x0, #0x10]
18df59904	strb wzr,[sp, #0x7]
18df59908	add x3,sp,#0x7
18df5990c	mov w1,#0x21b
18df59910	mov w2,#0x6
18df59914	bl 0x18de2fe34
18df59918	ldrb w0,[sp, #0x7]
18df5991c	ldr x8,[sp, #0x8]
18df59920	adrp x9,0x1e01cb000
18df59924	ldr x9,[x9, #0xd68]
18df59928	ldr x9,[x9]
18df5992c	cmp x9,x8
18df59930	b.ne 0x18df59940
18df59934	ldp x29,x30,[sp, #0x10]
18df59938	add sp,sp,#0x20
18df5993c	retab
18df59940	bl 0x1900f5ac0
