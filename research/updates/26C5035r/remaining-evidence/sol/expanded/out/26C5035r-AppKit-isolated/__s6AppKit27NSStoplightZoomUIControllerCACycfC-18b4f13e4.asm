18b4f13e4	pacibsp
18b4f13e8	stp x29,x30,[sp, #-0x10]!
18b4f13ec	mov x29,sp
18b4f13f0	mov x0,x20
18b4f13f4	bl 0x190108cd0
18b4f13f8	ldp x29,x30,[sp], #0x10
18b4f13fc	autibsp
18b4f1400	eor x16,x30,x30, LSL #0x1
18b4f1404	tbz x16,#0x3e,0x18b4f140c
18b4f1408	brk #0xc471
18b4f140c	b 0x190058a40
