1d2b0680c	pacibsp
1d2b06810	stp x20,x19,[sp, #-0x20]!
1d2b06814	stp x29,x30,[sp, #0x10]
1d2b06818	add x29,sp,#0x10
1d2b0681c	bl 0x1d2a9dd20
1d2b06820	bl 0x1d2b04950
1d2b06824	str d0,[x19]
1d2b06828	adrp x16,0x1d2b06000
1d2b0682c	add x16,x16,#0x84c
1d2b06830	mov x17,x19
1d2b06834	movk x17,#0xf45, LSL #48
1d2b06838	pacia x16,x17
1d2b0683c	bl 0x1d2a9dd14
1d2b06840	ldp x29,x30,[sp, #0x10]
1d2b06844	ldp x20,x19,[sp], #0x20
1d2b06848	retab
