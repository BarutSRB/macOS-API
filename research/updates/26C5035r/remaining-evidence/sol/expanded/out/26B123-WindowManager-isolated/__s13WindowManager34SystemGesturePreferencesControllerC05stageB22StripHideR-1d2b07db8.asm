1d2b07db8	pacibsp
1d2b07dbc	stp x20,x19,[sp, #-0x20]!
1d2b07dc0	stp x29,x30,[sp, #0x10]
1d2b07dc4	add x29,sp,#0x10
1d2b07dc8	bl 0x1d2a9dd20
1d2b07dcc	bl 0x1d2b07ce4
1d2b07dd0	str d0,[x19]
1d2b07dd4	adrp x16,0x1d2b07000
1d2b07dd8	add x16,x16,#0xdf8
1d2b07ddc	mov x17,x19
1d2b07de0	movk x17,#0xf45, LSL #48
1d2b07de4	pacia x16,x17
1d2b07de8	bl 0x1d2a9dd14
1d2b07dec	ldp x29,x30,[sp, #0x10]
1d2b07df0	ldp x20,x19,[sp], #0x20
1d2b07df4	retab
