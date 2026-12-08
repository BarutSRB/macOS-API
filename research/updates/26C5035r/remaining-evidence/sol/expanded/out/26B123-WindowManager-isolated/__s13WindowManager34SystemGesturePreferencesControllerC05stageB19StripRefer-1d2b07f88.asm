1d2b07f88	pacibsp
1d2b07f8c	stp x20,x19,[sp, #-0x20]!
1d2b07f90	stp x29,x30,[sp, #0x10]
1d2b07f94	add x29,sp,#0x10
1d2b07f98	ldr x19,[x20, #0x10]
1d2b07f9c	cbz x19,0x1d2b07fcc
1d2b07fa0	bl 0x1d81124a0
1d2b07fa4	bl 0x1d2a35460
1d2b07fa8	bl 0x1d8043610
1d2b07fac	mov x0,x20
1d2b07fb0	ldp x29,x30,[sp, #0x10]
1d2b07fb4	ldp x20,x19,[sp], #0x20
1d2b07fb8	autibsp
1d2b07fbc	eor x16,x30,x30, LSL #0x1
1d2b07fc0	tbz x16,#0x3e,0x1d2b07fc8
1d2b07fc4	brk #0xc471
1d2b07fc8	b 0x1d8108370
1d2b07fcc	ldp x29,x30,[sp, #0x10]
1d2b07fd0	ldp x20,x19,[sp], #0x20
1d2b07fd4	retab
