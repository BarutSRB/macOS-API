18b272fb8	pacibsp
18b272fbc	stp x29,x30,[sp, #-0x10]!
18b272fc0	mov x29,sp
18b272fc4	adrp x0,0x18b82c000
18b272fc8	add x0,x0,#0x5f0
18b272fcc	adrp x2,0x18b82b000
18b272fd0	add x2,x2,#0x9e0
18b272fd4	mov w1,#0x1b
18b272fd8	mov w3,#0x2a
18b272fdc	mov w4,#0x0
18b272fe0	bl 0x190108070
18b272fe4	brk #0x1
