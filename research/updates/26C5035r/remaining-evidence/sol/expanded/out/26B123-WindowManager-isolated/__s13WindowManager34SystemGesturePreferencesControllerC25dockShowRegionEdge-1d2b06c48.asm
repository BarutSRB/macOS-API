1d2b06c48	pacibsp
1d2b06c4c	stp x20,x19,[sp, #-0x20]!
1d2b06c50	stp x29,x30,[sp, #0x10]
1d2b06c54	add x29,sp,#0x10
1d2b06c58	bl 0x1d2a9dd20
1d2b06c5c	bl 0x1d2b04d04
1d2b06c60	str d0,[x19]
1d2b06c64	adrp x16,0x1d2b06000
1d2b06c68	add x16,x16,#0xc88
1d2b06c6c	mov x17,x19
1d2b06c70	movk x17,#0xf45, LSL #48
1d2b06c74	pacia x16,x17
1d2b06c78	bl 0x1d2a9dd14
1d2b06c7c	ldp x29,x30,[sp, #0x10]
1d2b06c80	ldp x20,x19,[sp], #0x20
1d2b06c84	retab
