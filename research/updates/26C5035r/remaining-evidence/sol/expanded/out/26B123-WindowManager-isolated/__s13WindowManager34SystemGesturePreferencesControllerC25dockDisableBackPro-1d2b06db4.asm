1d2b06db4	pacibsp
1d2b06db8	stp x20,x19,[sp, #-0x20]!
1d2b06dbc	stp x29,x30,[sp, #0x10]
1d2b06dc0	add x29,sp,#0x10
1d2b06dc4	bl 0x1d2a9dd70
1d2b06dc8	bl 0x1d2b04e90
1d2b06dcc	bl 0x1d2a2df94
1d2b06dd0	adrp x16,0x1d2b06000
1d2b06dd4	add x16,x16,#0xdf4
1d2b06dd8	mov x17,x19
1d2b06ddc	movk x17,#0xf45, LSL #48
1d2b06de0	pacia x16,x17
1d2b06de4	mov x0,x16
1d2b06de8	ldp x29,x30,[sp, #0x10]
1d2b06dec	ldp x20,x19,[sp], #0x20
1d2b06df0	retab
