1d2b07c80	pacibsp
1d2b07c84	stp x20,x19,[sp, #-0x20]!
1d2b07c88	stp x29,x30,[sp, #0x10]
1d2b07c8c	add x29,sp,#0x10
1d2b07c90	bl 0x1d2a9dd20
1d2b07c94	bl 0x1d2b0599c
1d2b07c98	str d0,[x19]
1d2b07c9c	adrp x16,0x1d2b07000
1d2b07ca0	add x16,x16,#0xcc0
1d2b07ca4	mov x17,x19
1d2b07ca8	movk x17,#0xf45, LSL #48
1d2b07cac	pacia x16,x17
1d2b07cb0	bl 0x1d2a9dd14
1d2b07cb4	ldp x29,x30,[sp, #0x10]
1d2b07cb8	ldp x20,x19,[sp], #0x20
1d2b07cbc	retab
