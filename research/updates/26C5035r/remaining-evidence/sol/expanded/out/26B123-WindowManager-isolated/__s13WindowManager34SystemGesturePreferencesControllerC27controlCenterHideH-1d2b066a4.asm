1d2b066a4	pacibsp
1d2b066a8	stp x20,x19,[sp, #-0x20]!
1d2b066ac	stp x29,x30,[sp, #0x10]
1d2b066b0	add x29,sp,#0x10
1d2b066b4	bl 0x1d2a9dd20
1d2b066b8	bl 0x1d2b04b60
1d2b066bc	str d0,[x19]
1d2b066c0	adrp x16,0x1d2b06000
1d2b066c4	add x16,x16,#0x6e4
1d2b066c8	mov x17,x19
1d2b066cc	movk x17,#0xf45, LSL #48
1d2b066d0	pacia x16,x17
1d2b066d4	bl 0x1d2a9dd14
1d2b066d8	ldp x29,x30,[sp, #0x10]
1d2b066dc	ldp x20,x19,[sp], #0x20
1d2b066e0	retab
