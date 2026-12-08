18b22ab0c	pacibsp
18b22ab10	stp x20,x19,[sp, #-0x20]!
18b22ab14	stp x29,x30,[sp, #0x10]
18b22ab18	add x29,sp,#0x10
18b22ab1c	mov x19,x0
18b22ab20	adrp x8,0x1eb505000
18b22ab24	add x8,x8,#0xa80
18b22ab28	ldr x8,[x8]
18b22ab2c	add x9,x0,x8
18b22ab30	ldp x0,x1,[x9]
18b22ab34	bl 0x18a7384e0
18b22ab38	adrp x8,0x1eb505000
18b22ab3c	add x8,x8,#0xa88
18b22ab40	ldr x8,[x8]
18b22ab44	add x9,x19,x8
18b22ab48	ldp x0,x1,[x9]
18b22ab4c	bl 0x18a7384e0
18b22ab50	adrp x8,0x1eb505000
18b22ab54	ldr x8,[x8, #0xa90]
18b22ab58	add x0,x19,x8
18b22ab5c	bl 0x190109d70
18b22ab60	adrp x8,0x1eb505000
18b22ab64	ldr x8,[x8, #0xa98]
18b22ab68	add x9,x19,x8
18b22ab6c	ldr x0,[x9, #0x8]
18b22ab70	bl 0x190109ba0
18b22ab74	adrp x8,0x1eb505000
18b22ab78	ldr x8,[x8, #0xaa0]
18b22ab7c	ldr x0,[x19, x8#0x0]
18b22ab80	bl 0x190108fb0
18b22ab84	adrp x8,0x1eb505000
18b22ab88	ldr x8,[x8, #0xaa8]
18b22ab8c	ldr x0,[x19, x8#0x0]
18b22ab90	bl 0x190108fb0
18b22ab94	adrp x8,0x1eb505000
18b22ab98	ldr x8,[x8, #0xab0]
18b22ab9c	ldr x0,[x19, x8#0x0]
18b22aba0	ldp x29,x30,[sp, #0x10]
18b22aba4	ldp x20,x19,[sp], #0x20
18b22aba8	autibsp
18b22abac	eor x16,x30,x30, LSL #0x1
18b22abb0	tbz x16,#0x3e,0x18b22abb8
18b22abb4	brk #0xc471
18b22abb8	b 0x190108fb0
