182b2fea8	pacibsp
182b2feac	stp x29,x30,[sp, #-0x10]!
182b2feb0	mov x29,sp
182b2feb4	adrp x0,0x182cb3000
182b2feb8	add x0,x0,#0xfcc
182b2febc	adrp x1,0x182cb3000
182b2fec0	add x1,x1,#0xfd4
182b2fec4	bl 0x188075f30
182b2fec8	tbz w0,#0x0,0x182b2fed4
182b2fecc	mov w0,#0x1
182b2fed0	b 0x182b2fee8
182b2fed4	adrp x0,0x182cb3000
182b2fed8	add x0,x0,#0xfcc
182b2fedc	adrp x1,0x182cb3000
182b2fee0	add x1,x1,#0xfdf
182b2fee4	bl 0x188075f30
182b2fee8	adrp x8,0x1eb1b9000
182b2feec	ldrb w8,[x8, #0xf59]
182b2fef0	cmp w0,w8
182b2fef4	cset w0,ne
182b2fef8	ldp x29,x30,[sp], #0x10
182b2fefc	retab
