18b2733d8	pacibsp
18b2733dc	stp x20,x19,[sp, #-0x20]!
18b2733e0	stp x29,x30,[sp, #0x10]
18b2733e4	add x29,sp,#0x10
18b2733e8	mov x19,x0
18b2733ec	mov x0,#0x0
18b2733f0	mov x17,#0x3029
18b2733f4	blraa x1,x17
18b2733f8	mov x1,x0
18b2733fc	mov x8,x0
18b273400	ldr x16,[x8, #-0x8]!
18b273404	mov x17,x8
18b273408	movk x17,#0x2e3f, LSL #48
18b27340c	autda x16,x17
18b273410	ldr x8,[x16, #0x8]!
18b273414	mov x0,x19
18b273418	movk x16,#0x4f8, LSL #48
18b27341c	blraa x8,x16
18b273420	mov x0,x19
18b273424	ldp x29,x30,[sp, #0x10]
18b273428	ldp x20,x19,[sp], #0x20
18b27342c	retab
