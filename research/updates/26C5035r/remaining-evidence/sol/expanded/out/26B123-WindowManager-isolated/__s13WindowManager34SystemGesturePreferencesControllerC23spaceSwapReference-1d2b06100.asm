1d2b06100	pacibsp
1d2b06104	stp x20,x19,[sp, #-0x20]!
1d2b06108	stp x29,x30,[sp, #0x10]
1d2b0610c	add x29,sp,#0x10
1d2b06110	bl 0x1d2a9dd20
1d2b06114	bl 0x1d2b0588c
1d2b06118	str d0,[x19]
1d2b0611c	adrp x16,0x1d2b06000
1d2b06120	add x16,x16,#0x140
1d2b06124	mov x17,x19
1d2b06128	movk x17,#0xf45, LSL #48
1d2b0612c	pacia x16,x17
1d2b06130	bl 0x1d2a9dd14
1d2b06134	ldp x29,x30,[sp, #0x10]
1d2b06138	ldp x20,x19,[sp], #0x20
1d2b0613c	retab
