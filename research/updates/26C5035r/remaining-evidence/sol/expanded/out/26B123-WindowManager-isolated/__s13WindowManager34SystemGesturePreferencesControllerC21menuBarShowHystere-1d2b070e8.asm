1d2b070e8	pacibsp
1d2b070ec	stp x20,x19,[sp, #-0x20]!
1d2b070f0	stp x29,x30,[sp, #0x10]
1d2b070f4	add x29,sp,#0x10
1d2b070f8	ldr x19,[x20, #0x10]
1d2b070fc	cbz x19,0x1d2b0712c
1d2b07100	bl 0x1d81124a0
1d2b07104	bl 0x1d2a35460
1d2b07108	bl 0x1d80432b0
1d2b0710c	mov x0,x20
1d2b07110	ldp x29,x30,[sp, #0x10]
1d2b07114	ldp x20,x19,[sp], #0x20
1d2b07118	autibsp
1d2b0711c	eor x16,x30,x30, LSL #0x1
1d2b07120	tbz x16,#0x3e,0x1d2b07128
1d2b07124	brk #0xc471
1d2b07128	b 0x1d8108370
1d2b0712c	ldp x29,x30,[sp, #0x10]
1d2b07130	ldp x20,x19,[sp], #0x20
1d2b07134	retab
