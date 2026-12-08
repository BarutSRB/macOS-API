18b52c1b4	pacibsp
18b52c1b8	stp x20,x19,[sp, #-0x20]!
18b52c1bc	stp x29,x30,[sp, #0x10]
18b52c1c0	add x29,sp,#0x10
18b52c1c4	cbz x1,0x18b52c20c
18b52c1c8	mov x19,x1
18b52c1cc	mov x0,x20
18b52c1d0	bl 0x190062d00
18b52c1d4	mov x29,x29
18b52c1d8	bl 0x190108f50
18b52c1dc	mov x20,x0
18b52c1e0	mov x0,x19
18b52c1e4	mov x2,x20
18b52c1e8	bl 0x190040720
18b52c1ec	mov x0,x20
18b52c1f0	ldp x29,x30,[sp, #0x10]
18b52c1f4	ldp x20,x19,[sp], #0x20
18b52c1f8	autibsp
18b52c1fc	eor x16,x30,x30, LSL #0x1
18b52c200	tbz x16,#0x3e,0x18b52c208
18b52c204	brk #0xc471
18b52c208	b 0x190108f10
18b52c20c	ldp x29,x30,[sp, #0x10]
18b52c210	ldp x20,x19,[sp], #0x20
18b52c214	retab
