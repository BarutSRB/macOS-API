18e19df20	ldrb w8,[x0, #0x10]
18e19df24	cmp w8,#0x1
18e19df28	b.eq 0x18e19df3c
18e19df2c	cmp w8,#0x3
18e19df30	b.ne 0x18e19df4c
18e19df34	mov w8,#0x1
18e19df38	b 0x18e19df80
18e19df3c	adrp x8,0x1ed9f8000
18e19df40	ldrb w8,[x8, #0x598]
18e19df44	tbnz w8,#0x0,0x18e19df34
18e19df48	b 0x18e19df64
18e19df4c	mov w8,#0x1
18e19df50	ldrb w9,[x0, #0xd]
18e19df54	tbnz w9,#0x1,0x18e19df80
18e19df58	adrp x9,0x1ed9f8000
18e19df5c	ldrb w9,[x9, #0x598]
18e19df60	tbnz w9,#0x0,0x18e19df80
18e19df64	adrp x8,0x1eb690000
18e19df68	ldr x8,[x8, #0x9b8]
18e19df6c	cmn x8,#0x1
18e19df70	b.ne 0x18e19df88
18e19df74	adrp x8,0x1eb690000
18e19df78	ldrb w8,[x8, #0x9c0]
18e19df7c	eor w8,w8,#0x1
18e19df80	and w0,w8,#0x1
18e19df84	ret
18e19df88	pacibsp
18e19df8c	stp x29,x30,[sp, #-0x10]!
18e19df90	mov x29,sp
18e19df94	adrp x0,0x1eb690000
18e19df98	add x0,x0,#0x9b8
18e19df9c	adrp x1,0x1e2cf7000
18e19dfa0	add x1,x1,#0x1e8
18e19dfa4	bl 0x190108470
18e19dfa8	ldp x29,x30,[sp], #0x10
18e19dfac	autibsp
18e19dfb0	b 0x18e19df74
