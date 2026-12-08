18e19e99c	pacibsp
18e19e9a0	stp x20,x19,[sp, #-0x20]!
18e19e9a4	stp x29,x30,[sp, #0x10]
18e19e9a8	add x29,sp,#0x10
18e19e9ac	mov x19,x0
18e19e9b0	adrp x8,0x1ed9f3000
18e19e9b4	ldr w9,[x8, #0x35c]
18e19e9b8	sub w9,w9,#0x1
18e19e9bc	str w9,[x8, #0x35c]
18e19e9c0	adrp x16,0x1e2cef000
18e19e9c4	add x16,x16,#0x98
18e19e9c8	add x16,x16,#0x10
18e19e9cc	mov x17,x0
18e19e9d0	movk x17,#0x660e, LSL #48
18e19e9d4	pacda x16,x17
18e19e9d8	str x16,[x0]
18e19e9dc	ldr w8,[x0, #0xc]
18e19e9e0	tbz w8,#0x1f,0x18e19e9ec
18e19e9e4	mov x0,x19
18e19e9e8	bl 0x18de9e844
18e19e9ec	adrp x8,0x1ed9f8000
18e19e9f0	ldr x8,[x8, #0x1a0]
18e19e9f4	cmn x8,#0x1
18e19e9f8	b.ne 0x18e19ea24
18e19e9fc	adrp x8,0x1ed9f8000
18e19ea00	ldr x0,[x8, #0x648]
18e19ea04	mov x1,x19
18e19ea08	ldp x29,x30,[sp, #0x10]
18e19ea0c	ldp x20,x19,[sp], #0x20
18e19ea10	autibsp
18e19ea14	eor x16,x30,x30, LSL #0x1
18e19ea18	tbz x16,#0x3e,0x18e19ea20
18e19ea1c	brk #0xc471
18e19ea20	b 0x190108b10
18e19ea24	adrp x0,0x1ed9f8000
18e19ea28	add x0,x0,#0x1a0
18e19ea2c	adrp x16,0x18de26000
18e19ea30	add x16,x16,#0x2bc
18e19ea34	paciza x16
18e19ea38	mov x2,x16
18e19ea3c	mov x1,#0x0
18e19ea40	bl 0x19010b900
18e19ea44	b 0x18e19e9fc
