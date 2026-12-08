1d2b07b18	pacibsp
1d2b07b1c	stp x20,x19,[sp, #-0x20]!
1d2b07b20	stp x29,x30,[sp, #0x10]
1d2b07b24	add x29,sp,#0x10
1d2b07b28	bl 0x1d2a9dd20
1d2b07b2c	bl 0x1d2b05bac
1d2b07b30	str d0,[x19]
1d2b07b34	adrp x16,0x1d2b07000
1d2b07b38	add x16,x16,#0xb58
1d2b07b3c	mov x17,x19
1d2b07b40	movk x17,#0xf45, LSL #48
1d2b07b44	pacia x16,x17
1d2b07b48	bl 0x1d2a9dd14
1d2b07b4c	ldp x29,x30,[sp, #0x10]
1d2b07b50	ldp x20,x19,[sp], #0x20
1d2b07b54	retab
