1d2b078fc	pacibsp
1d2b07900	stp x20,x19,[sp, #-0x20]!
1d2b07904	stp x29,x30,[sp, #0x10]
1d2b07908	add x29,sp,#0x10
1d2b0790c	bl 0x1d2a9dd20
1d2b07910	bl 0x1d2b05774
1d2b07914	str d0,[x19]
1d2b07918	adrp x16,0x1d2b07000
1d2b0791c	add x16,x16,#0x93c
1d2b07920	mov x17,x19
1d2b07924	movk x17,#0xf45, LSL #48
1d2b07928	pacia x16,x17
1d2b0792c	bl 0x1d2a9dd14
1d2b07930	ldp x29,x30,[sp, #0x10]
1d2b07934	ldp x20,x19,[sp], #0x20
1d2b07938	retab
