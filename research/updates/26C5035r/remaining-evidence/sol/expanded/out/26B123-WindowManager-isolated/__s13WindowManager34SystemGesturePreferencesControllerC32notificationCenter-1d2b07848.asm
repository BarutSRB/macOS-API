1d2b07848	pacibsp
1d2b0784c	stp x20,x19,[sp, #-0x20]!
1d2b07850	stp x29,x30,[sp, #0x10]
1d2b07854	add x29,sp,#0x10
1d2b07858	bl 0x1d2a9dd20
1d2b0785c	bl 0x1d2b05668
1d2b07860	str d0,[x19]
1d2b07864	adrp x16,0x1d2b07000
1d2b07868	add x16,x16,#0x888
1d2b0786c	mov x17,x19
1d2b07870	movk x17,#0xf45, LSL #48
1d2b07874	pacia x16,x17
1d2b07878	bl 0x1d2a9dd14
1d2b0787c	ldp x29,x30,[sp, #0x10]
1d2b07880	ldp x20,x19,[sp], #0x20
1d2b07884	retab
