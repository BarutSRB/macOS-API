18b272d84	pacibsp
18b272d88	stp x20,x19,[sp, #-0x20]!
18b272d8c	stp x29,x30,[sp, #0x10]
18b272d90	add x29,sp,#0x10
18b272d94	bl 0x190108fc0
18b272d98	mov x20,x0
18b272d9c	bl 0x18b2726b0
18b272da0	mov x0,x20
18b272da4	ldp x29,x30,[sp, #0x10]
18b272da8	ldp x20,x19,[sp], #0x20
18b272dac	autibsp
18b272db0	eor x16,x30,x30, LSL #0x1
18b272db4	tbz x16,#0x3e,0x18b272dbc
18b272db8	brk #0xc471
18b272dbc	b 0x190108fb0
