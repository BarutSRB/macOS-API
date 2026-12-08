182b0a9e4	pacibsp
182b0a9e8	stp x29,x30,[sp, #-0x10]!
182b0a9ec	mov x29,sp
182b0a9f0	adrp x0,0x182c89000
182b0a9f4	add x0,x0,#0x679
182b0a9f8	adrp x1,0x182c89000
182b0a9fc	add x1,x1,#0x681
182b0aa00	bl 0x188075f30
182b0aa04	tbz w0,#0x0,0x182b0aa10
182b0aa08	mov w0,#0x1
182b0aa0c	b 0x182b0aa24
182b0aa10	adrp x0,0x182c89000
182b0aa14	add x0,x0,#0x679
182b0aa18	adrp x1,0x182c89000
182b0aa1c	add x1,x1,#0x68c
182b0aa20	bl 0x188075f30
182b0aa24	adrp x8,0x1eb129000
182b0aa28	ldrb w8,[x8, #0xaa9]
182b0aa2c	cmp w0,w8
182b0aa30	cset w0,ne
182b0aa34	ldp x29,x30,[sp], #0x10
182b0aa38	retab
