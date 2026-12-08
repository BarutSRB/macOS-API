1d2b05e30	pacibsp
1d2b05e34	stp x20,x19,[sp, #-0x20]!
1d2b05e38	stp x29,x30,[sp, #0x10]
1d2b05e3c	add x29,sp,#0x10
1d2b05e40	bl 0x1d2a9dd20
1d2b05e44	bl 0x1d2b04474
1d2b05e48	str x0,[x19]
1d2b05e4c	adrp x16,0x1d2b05000
1d2b05e50	add x16,x16,#0xe70
1d2b05e54	mov x17,x19
1d2b05e58	movk x17,#0xf45, LSL #48
1d2b05e5c	pacia x16,x17
1d2b05e60	bl 0x1d2a9dd14
1d2b05e64	ldp x29,x30,[sp, #0x10]
1d2b05e68	ldp x20,x19,[sp], #0x20
1d2b05e6c	retab
