187fafcf0	pacibsp
187fafcf4	stp x20,x19,[sp, #-0x20]!
187fafcf8	stp x29,x30,[sp, #0x10]
187fafcfc	add x29,sp,#0x10
187fafd00	bl 0x1880026d0
187fafd04	bl 0x18806e980
187fafd08	mov x19,x0
187fafd0c	bl 0x18801b460
187fafd10	bl 0x18806e980
187fafd14	mov x20,x0
187fafd18	mov x0,x19
187fafd1c	bl 0x18806ead0
187fafd20	mov x0,x20
187fafd24	ldp x29,x30,[sp, #0x10]
187fafd28	ldp x20,x19,[sp], #0x20
187fafd2c	autibsp
187fafd30	eor x16,x30,x30, LSL #0x1
187fafd34	tbz x16,#0x3e,0x187fafd3c
187fafd38	brk #0xc471
187fafd3c	b 0x18806e970
