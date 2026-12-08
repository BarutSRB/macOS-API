1d2b07794	pacibsp
1d2b07798	stp x20,x19,[sp, #-0x20]!
1d2b0779c	stp x29,x30,[sp, #0x10]
1d2b077a0	add x29,sp,#0x10
1d2b077a4	bl 0x1d2a9dd20
1d2b077a8	bl 0x1d2b05560
1d2b077ac	str d0,[x19]
1d2b077b0	adrp x16,0x1d2b07000
1d2b077b4	add x16,x16,#0x7d4
1d2b077b8	mov x17,x19
1d2b077bc	movk x17,#0xf45, LSL #48
1d2b077c0	pacia x16,x17
1d2b077c4	bl 0x1d2a9dd14
1d2b077c8	ldp x29,x30,[sp, #0x10]
1d2b077cc	ldp x20,x19,[sp], #0x20
1d2b077d0	retab
