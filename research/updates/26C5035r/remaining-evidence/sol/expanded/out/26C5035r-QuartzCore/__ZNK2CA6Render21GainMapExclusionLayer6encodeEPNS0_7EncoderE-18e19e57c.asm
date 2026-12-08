18e19e57c	pacibsp
18e19e580	stp x22,x21,[sp, #-0x30]!
18e19e584	stp x20,x19,[sp, #0x10]
18e19e588	stp x29,x30,[sp, #0x20]
18e19e58c	add x29,sp,#0x20
18e19e590	mov x19,x1
18e19e594	mov x20,x0
18e19e598	bl 0x18de57530
18e19e59c	ldrb w21,[x20, #0x10]
18e19e5a0	ldp x8,x9,[x19, #0x20]
18e19e5a4	add x10,x8,#0x1
18e19e5a8	cmp x10,x9
18e19e5ac	b.ls 0x18e19e5c0
18e19e5b0	mov x0,x19
18e19e5b4	mov w1,#0x1
18e19e5b8	bl 0x18de5ced0
18e19e5bc	ldr x8,[x19, #0x20]
18e19e5c0	add x9,x8,#0x1
18e19e5c4	str x9,[x19, #0x20]
18e19e5c8	strb w21,[x8]
18e19e5cc	ldr w21,[x20, #0x14]
18e19e5d0	ldp x8,x9,[x19, #0x20]
18e19e5d4	add x10,x8,#0x4
18e19e5d8	cmp x10,x9
18e19e5dc	b.ls 0x18e19e5f0
18e19e5e0	mov x0,x19
18e19e5e4	mov w1,#0x4
18e19e5e8	bl 0x18de5ced0
18e19e5ec	ldr x8,[x19, #0x20]
18e19e5f0	str w21,[x8]
18e19e5f4	ldp x9,x10,[x19, #0x20]
18e19e5f8	add x8,x9,#0x4
18e19e5fc	str x8,[x19, #0x20]
18e19e600	ldr w20,[x20, #0x18]
18e19e604	add x9,x9,#0x8
18e19e608	cmp x9,x10
18e19e60c	b.ls 0x18e19e620
18e19e610	mov x0,x19
18e19e614	mov w1,#0x4
18e19e618	bl 0x18de5ced0
18e19e61c	ldr x8,[x19, #0x20]
18e19e620	str w20,[x8]
18e19e624	ldr x8,[x19, #0x20]
18e19e628	add x8,x8,#0x4
18e19e62c	str x8,[x19, #0x20]
18e19e630	mov x0,x19
18e19e634	ldp x29,x30,[sp, #0x20]
18e19e638	ldp x20,x19,[sp, #0x10]
18e19e63c	ldp x22,x21,[sp], #0x30
18e19e640	autibsp
18e19e644	eor x16,x30,x30, LSL #0x1
18e19e648	tbz x16,#0x3e,0x18e19e650
18e19e64c	brk #0xc471
18e19e650	b 0x18e14181c
