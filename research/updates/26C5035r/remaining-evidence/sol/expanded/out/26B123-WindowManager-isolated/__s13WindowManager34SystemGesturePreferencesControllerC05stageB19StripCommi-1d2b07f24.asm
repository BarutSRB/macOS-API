1d2b07f24	pacibsp
1d2b07f28	stp x20,x19,[sp, #-0x20]!
1d2b07f2c	stp x29,x30,[sp, #0x10]
1d2b07f30	add x29,sp,#0x10
1d2b07f34	bl 0x1d2a9dd20
1d2b07f38	bl 0x1d2b05aa4
1d2b07f3c	str d0,[x19]
1d2b07f40	adrp x16,0x1d2b07000
1d2b07f44	add x16,x16,#0xf64
1d2b07f48	mov x17,x19
1d2b07f4c	movk x17,#0xf45, LSL #48
1d2b07f50	pacia x16,x17
1d2b07f54	bl 0x1d2a9dd14
1d2b07f58	ldp x29,x30,[sp, #0x10]
1d2b07f5c	ldp x20,x19,[sp], #0x20
1d2b07f60	retab
