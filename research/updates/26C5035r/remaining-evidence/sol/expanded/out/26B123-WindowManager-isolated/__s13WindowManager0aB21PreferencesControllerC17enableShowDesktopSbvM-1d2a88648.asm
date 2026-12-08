1d2a88648	pacibsp
1d2a8864c	stp x20,x19,[sp, #-0x20]!
1d2a88650	stp x29,x30,[sp, #0x10]
1d2a88654	add x29,sp,#0x10
1d2a88658	mov x19,x0
1d2a8865c	bl 0x1d2a78594
1d2a88660	bl 0x1d2a2dfd8
1d2a88664	adrp x16,0x1d29f9000
1d2a88668	add x16,x16,#0x5a4
1d2a8866c	mov x17,x19
1d2a88670	movk x17,#0xf45, LSL #48
1d2a88674	pacia x16,x17
1d2a88678	bl 0x1d2a9dd14
1d2a8867c	ldp x29,x30,[sp, #0x10]
1d2a88680	ldp x20,x19,[sp], #0x20
1d2a88684	retab
