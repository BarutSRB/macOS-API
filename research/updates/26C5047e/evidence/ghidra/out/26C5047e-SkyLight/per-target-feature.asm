1826ed258	adrp x8,0x1eb1e6000
1826ed25c	add x8,x8,#0xfaa
1826ed260	ldarb w8,[x8]
1826ed264	cbz w8,0x1826ed274
1826ed268	cmp w8,#0x2
1826ed26c	cset w0,ne
1826ed270	ret
1826ed274	pacibsp
1826ed278	stp x29,x30,[sp, #-0x10]!
1826ed27c	mov x29,sp
1826ed280	adrp x0,0x1e2269000
1826ed284	add x0,x0,#0x7d8
1826ed288	adrp x3,0x1eb1e6000
1826ed28c	add x3,x3,#0xfaa
1826ed290	adrp x16,0x1826ed000
1826ed294	add x16,x16,#0x2c0
1826ed298	paciza x16
1826ed29c	mov x4,x16
1826ed2a0	mov w1,#0x1
1826ed2a4	mov w2,#0x0
1826ed2a8	bl 0x1826ecc70
1826ed2ac	cmp w0,#0x0
1826ed2b0	cset w0,ne
1826ed2b4	ldp x29,x30,[sp], #0x10
1826ed2b8	autibsp
1826ed2bc	ret
