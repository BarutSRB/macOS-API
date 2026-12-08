1d2b07a64	pacibsp
1d2b07a68	stp x20,x19,[sp, #-0x20]!
1d2b07a6c	stp x29,x30,[sp, #0x10]
1d2b07a70	add x29,sp,#0x10
1d2b07a74	bl 0x1d2a9dd20
1d2b07a78	bl 0x1d2b05914
1d2b07a7c	str d0,[x19]
1d2b07a80	adrp x16,0x1d2b07000
1d2b07a84	add x16,x16,#0xaa4
1d2b07a88	mov x17,x19
1d2b07a8c	movk x17,#0xf45, LSL #48
1d2b07a90	pacia x16,x17
1d2b07a94	bl 0x1d2a9dd14
1d2b07a98	ldp x29,x30,[sp, #0x10]
1d2b07a9c	ldp x20,x19,[sp], #0x20
1d2b07aa0	retab
