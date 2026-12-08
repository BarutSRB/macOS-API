1d2b06a2c	pacibsp
1d2b06a30	stp x20,x19,[sp, #-0x20]!
1d2b06a34	stp x29,x30,[sp, #0x10]
1d2b06a38	add x29,sp,#0x10
1d2b06a3c	bl 0x1d2a9dd20
1d2b06a40	bl 0x1d2b04be4
1d2b06a44	str d0,[x19]
1d2b06a48	adrp x16,0x1d2b06000
1d2b06a4c	add x16,x16,#0xa6c
1d2b06a50	mov x17,x19
1d2b06a54	movk x17,#0xf45, LSL #48
1d2b06a58	pacia x16,x17
1d2b06a5c	bl 0x1d2a9dd14
1d2b06a60	ldp x29,x30,[sp, #0x10]
1d2b06a64	ldp x20,x19,[sp], #0x20
1d2b06a68	retab
