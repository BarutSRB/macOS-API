1d2b06f80	pacibsp
1d2b06f84	stp x20,x19,[sp, #-0x20]!
1d2b06f88	stp x29,x30,[sp, #0x10]
1d2b06f8c	add x29,sp,#0x10
1d2b06f90	ldr x19,[x20, #0x10]
1d2b06f94	cbz x19,0x1d2b06fc4
1d2b06f98	bl 0x1d81124a0
1d2b06f9c	bl 0x1d2a35460
1d2b06fa0	bl 0x1d8042f90
1d2b06fa4	mov x0,x20
1d2b06fa8	ldp x29,x30,[sp, #0x10]
1d2b06fac	ldp x20,x19,[sp], #0x20
1d2b06fb0	autibsp
1d2b06fb4	eor x16,x30,x30, LSL #0x1
1d2b06fb8	tbz x16,#0x3e,0x1d2b06fc0
1d2b06fbc	brk #0xc471
1d2b06fc0	b 0x1d8108370
1d2b06fc4	ldp x29,x30,[sp, #0x10]
1d2b06fc8	ldp x20,x19,[sp], #0x20
1d2b06fcc	retab
