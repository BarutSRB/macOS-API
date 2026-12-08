1d2b05d88	adrp x8,0x1ed184000
1d2b05d8c	ldr x8,[x8, #0xee8]
1d2b05d90	cmn x8,#0x1
1d2b05d94	b.eq 0x1d2b05dc8
1d2b05d98	pacibsp
1d2b05d9c	stp x29,x30,[sp, #-0x10]!
1d2b05da0	mov x29,sp
1d2b05da4	adrp x0,0x1ed184000
1d2b05da8	add x0,x0,#0xee8
1d2b05dac	adrp x16,0x1d2b05000
1d2b05db0	add x16,x16,#0xd48
1d2b05db4	paciza x16
1d2b05db8	mov x1,x16
1d2b05dbc	bl 0x1d810a670
1d2b05dc0	ldp x29,x30,[sp], #0x10
1d2b05dc4	autibsp
1d2b05dc8	adrp x8,0x1ed184000
1d2b05dcc	ldr x0,[x8, #0xef0]
1d2b05dd0	eor x16,x30,x30, LSL #0x1
1d2b05dd4	tbz x16,#0x3e,0x1d2b05ddc
1d2b05dd8	brk #0xc471
1d2b05ddc	b 0x1d810a6a0
