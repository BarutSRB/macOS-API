1d2b05f98	pacibsp
1d2b05f9c	stp x20,x19,[sp, #-0x20]!
1d2b05fa0	stp x29,x30,[sp, #0x10]
1d2b05fa4	add x29,sp,#0x10
1d2b05fa8	bl 0x1d2a9dd20
1d2b05fac	bl 0x1d2b04518
1d2b05fb0	str d0,[x19]
1d2b05fb4	adrp x16,0x1d2b05000
1d2b05fb8	add x16,x16,#0xfd8
1d2b05fbc	mov x17,x19
1d2b05fc0	movk x17,#0xf45, LSL #48
1d2b05fc4	pacia x16,x17
1d2b05fc8	bl 0x1d2a9dd14
1d2b05fcc	ldp x29,x30,[sp, #0x10]
1d2b05fd0	ldp x20,x19,[sp], #0x20
1d2b05fd4	retab
