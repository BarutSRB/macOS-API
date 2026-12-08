18b4ee18c	pacibsp
18b4ee190	stp x20,x19,[sp, #-0x20]!
18b4ee194	stp x29,x30,[sp, #0x10]
18b4ee198	add x29,sp,#0x10
18b4ee19c	bl 0x190108f20
18b4ee1a0	mov x20,x0
18b4ee1a4	bl 0x18b4ed5c8
18b4ee1a8	mov x0,x20
18b4ee1ac	ldp x29,x30,[sp, #0x10]
18b4ee1b0	ldp x20,x19,[sp], #0x20
18b4ee1b4	autibsp
18b4ee1b8	eor x16,x30,x30, LSL #0x1
18b4ee1bc	tbz x16,#0x3e,0x18b4ee1c4
18b4ee1c0	brk #0xc471
18b4ee1c4	b 0x190108f10
