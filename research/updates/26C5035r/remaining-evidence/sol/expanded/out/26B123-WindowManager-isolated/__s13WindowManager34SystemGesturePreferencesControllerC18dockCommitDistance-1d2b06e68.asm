1d2b06e68	pacibsp
1d2b06e6c	stp x20,x19,[sp, #-0x20]!
1d2b06e70	stp x29,x30,[sp, #0x10]
1d2b06e74	add x29,sp,#0x10
1d2b06e78	bl 0x1d2a9dd20
1d2b06e7c	bl 0x1d2b04e0c
1d2b06e80	str d0,[x19]
1d2b06e84	adrp x16,0x1d2b06000
1d2b06e88	add x16,x16,#0xea8
1d2b06e8c	mov x17,x19
1d2b06e90	movk x17,#0xf45, LSL #48
1d2b06e94	pacia x16,x17
1d2b06e98	bl 0x1d2a9dd14
1d2b06e9c	ldp x29,x30,[sp, #0x10]
1d2b06ea0	ldp x20,x19,[sp], #0x20
1d2b06ea4	retab
