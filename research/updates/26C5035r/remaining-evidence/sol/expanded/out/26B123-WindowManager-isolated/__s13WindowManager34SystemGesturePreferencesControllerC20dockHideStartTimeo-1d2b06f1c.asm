1d2b06f1c	pacibsp
1d2b06f20	stp x20,x19,[sp, #-0x20]!
1d2b06f24	stp x29,x30,[sp, #0x10]
1d2b06f28	add x29,sp,#0x10
1d2b06f2c	bl 0x1d2a9dd20
1d2b06f30	bl 0x1d2b04f98
1d2b06f34	str d0,[x19]
1d2b06f38	adrp x16,0x1d2b06000
1d2b06f3c	add x16,x16,#0xf5c
1d2b06f40	mov x17,x19
1d2b06f44	movk x17,#0xf45, LSL #48
1d2b06f48	pacia x16,x17
1d2b06f4c	bl 0x1d2a9dd14
1d2b06f50	ldp x29,x30,[sp, #0x10]
1d2b06f54	ldp x20,x19,[sp], #0x20
1d2b06f58	retab
