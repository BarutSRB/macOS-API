18b52b194	pacibsp
18b52b198	stp x22,x21,[sp, #-0x30]!
18b52b19c	stp x20,x19,[sp, #0x10]
18b52b1a0	stp x29,x30,[sp, #0x20]
18b52b1a4	add x29,sp,#0x20
18b52b1a8	mov x20,x2
18b52b1ac	bl 0x190108f20
18b52b1b0	mov x19,x0
18b52b1b4	bl 0x1900347f0
18b52b1b8	mov x29,x29
18b52b1bc	bl 0x190108f50
18b52b1c0	cbz x0,0x18b52b1dc
18b52b1c4	mov x21,x0
18b52b1c8	mov x0,x20
18b52b1cc	mov x20,x21
18b52b1d0	bl 0x18b4ebc0c
18b52b1d4	mov x0,x21
18b52b1d8	bl 0x190108f10
18b52b1dc	mov x0,x19
18b52b1e0	ldp x29,x30,[sp, #0x20]
18b52b1e4	ldp x20,x19,[sp, #0x10]
18b52b1e8	ldp x22,x21,[sp], #0x30
18b52b1ec	autibsp
18b52b1f0	eor x16,x30,x30, LSL #0x1
18b52b1f4	tbz x16,#0x3e,0x18b52b1fc
18b52b1f8	brk #0xc471
18b52b1fc	b 0x190108f10
