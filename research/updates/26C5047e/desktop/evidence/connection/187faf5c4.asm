187faf5c4	pacibsp
187faf5c8	stp x20,x19,[sp, #-0x20]!
187faf5cc	stp x29,x30,[sp, #0x10]
187faf5d0	add x29,sp,#0x10
187faf5d4	mov x19,x0
187faf5d8	bl 0x187fb229c
187faf5dc	bl 0x18806e980
187faf5e0	mov x20,x0
187faf5e4	mov w1,#0x10
187faf5e8	bl 0x1880770b0
187faf5ec	cbnz w0,0x187faf610
187faf5f0	mov x0,x20
187faf5f4	bl 0x18806ead0
187faf5f8	ldr x0,[x19, #0x20]
187faf5fc	mov x2,#0x0
187faf600	bl 0x1880645d0
187faf604	ldp x29,x30,[sp, #0x10]
187faf608	ldp x20,x19,[sp], #0x20
187faf60c	retab
187faf610	mov x0,x20
187faf614	bl 0x187fc004c
187faf618	b 0x187faf5f0
