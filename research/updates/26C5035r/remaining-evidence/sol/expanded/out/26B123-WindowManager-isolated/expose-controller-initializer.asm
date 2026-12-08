1d2b11f04	pacibsp
1d2b11f08	stp x29,x30,[sp, #-0x10]!
1d2b11f0c	mov x29,sp
1d2b11f10	adrp x0,0x1d2b2b000
1d2b11f14	add x0,x0,#0xec0
1d2b11f18	adrp x2,0x1d2b2b000
1d2b11f1c	add x2,x2,#0xf72
1d2b11f20	mov w1,#0x36
1d2b11f24	mov w3,#0x6
1d2b11f28	mov w4,#0x0
1d2b11f2c	bl 0x1d810a0e0
1d2b11f30	brk #0x1
