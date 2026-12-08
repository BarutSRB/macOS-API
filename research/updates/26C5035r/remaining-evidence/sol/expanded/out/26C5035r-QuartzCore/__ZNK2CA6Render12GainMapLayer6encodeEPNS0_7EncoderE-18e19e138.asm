18e19e138	pacibsp
18e19e13c	stp x22,x21,[sp, #-0x30]!
18e19e140	stp x20,x19,[sp, #0x10]
18e19e144	stp x29,x30,[sp, #0x20]
18e19e148	add x29,sp,#0x20
18e19e14c	mov x19,x1
18e19e150	mov x20,x0
18e19e154	bl 0x18de57530
18e19e158	ldrb w21,[x20, #0x10]
18e19e15c	ldp x8,x9,[x19, #0x20]
18e19e160	add x10,x8,#0x1
18e19e164	cmp x10,x9
18e19e168	b.ls 0x18e19e17c
18e19e16c	mov x0,x19
18e19e170	mov w1,#0x1
18e19e174	bl 0x18de5ced0
18e19e178	ldr x8,[x19, #0x20]
18e19e17c	add x9,x8,#0x1
18e19e180	str x9,[x19, #0x20]
18e19e184	strb w21,[x8]
18e19e188	ldr w20,[x20, #0x14]
18e19e18c	ldp x8,x9,[x19, #0x20]
18e19e190	add x10,x8,#0x4
18e19e194	cmp x10,x9
18e19e198	b.ls 0x18e19e1ac
18e19e19c	mov x0,x19
18e19e1a0	mov w1,#0x4
18e19e1a4	bl 0x18de5ced0
18e19e1a8	ldr x8,[x19, #0x20]
18e19e1ac	str w20,[x8]
18e19e1b0	ldr x8,[x19, #0x20]
18e19e1b4	add x8,x8,#0x4
18e19e1b8	str x8,[x19, #0x20]
18e19e1bc	mov x0,x19
18e19e1c0	ldp x29,x30,[sp, #0x20]
18e19e1c4	ldp x20,x19,[sp, #0x10]
18e19e1c8	ldp x22,x21,[sp], #0x30
18e19e1cc	autibsp
18e19e1d0	eor x16,x30,x30, LSL #0x1
18e19e1d4	tbz x16,#0x3e,0x18e19e1dc
18e19e1d8	brk #0xc471
18e19e1dc	b 0x18e14181c
