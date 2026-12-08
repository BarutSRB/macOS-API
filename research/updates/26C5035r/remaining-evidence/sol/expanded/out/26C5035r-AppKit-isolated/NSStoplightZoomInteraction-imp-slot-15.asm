18b52b7ac	pacibsp
18b52b7b0	stp x20,x19,[sp, #-0x20]!
18b52b7b4	stp x29,x30,[sp, #0x10]
18b52b7b8	add x29,sp,#0x10
18b52b7bc	adrp x8,0x1eb4c9000
18b52b7c0	ldr x8,[x8, #0x7c8]
18b52b7c4	ldr x19,[x0, x8#0x0]
18b52b7c8	str x2,[x0, x8#0x0]
18b52b7cc	mov x0,x2
18b52b7d0	bl 0x190108f20
18b52b7d4	mov x0,x19
18b52b7d8	ldp x29,x30,[sp, #0x10]
18b52b7dc	ldp x20,x19,[sp], #0x20
18b52b7e0	autibsp
18b52b7e4	eor x16,x30,x30, LSL #0x1
18b52b7e8	tbz x16,#0x3e,0x18b52b7f0
18b52b7ec	brk #0xc471
18b52b7f0	b 0x190108f10
