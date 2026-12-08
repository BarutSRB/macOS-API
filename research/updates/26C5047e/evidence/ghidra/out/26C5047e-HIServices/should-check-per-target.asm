192a0fda0	cbz w0,0x192a0fdd0
192a0fda4	pacibsp
192a0fda8	stp x29,x30,[sp, #-0x10]!
192a0fdac	mov x29,sp
192a0fdb0	mov x8,x1
192a0fdb4	ldr x9,[x8, #0x10]!
192a0fdb8	mov x0,x1
192a0fdbc	blraa x9,x8
192a0fdc0	cmp w0,#0x0
192a0fdc4	cset w0,eq
192a0fdc8	ldp x29,x30,[sp], #0x10
192a0fdcc	autibsp
192a0fdd0	ret
