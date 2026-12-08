187fadaf8	pacibsp
187fadafc	stp x20,x19,[sp, #-0x20]!
187fadb00	stp x29,x30,[sp, #0x10]
187fadb04	add x29,sp,#0x10
187fadb08	mov x19,x0
187fadb0c	ldr x0,[x0, #0x20]
187fadb10	bl 0x188064630
187fadb14	bl 0x18806e980
187fadb18	mov x20,x0
187fadb1c	ldr x2,[x19, #0x28]
187fadb20	bl 0x188064ca0
187fadb24	mov x0,x20
187fadb28	ldp x29,x30,[sp, #0x10]
187fadb2c	ldp x20,x19,[sp], #0x20
187fadb30	autibsp
187fadb34	eor x16,x30,x30, LSL #0x1
187fadb38	tbz x16,#0x3e,0x187fadb40
187fadb3c	brk #0xc471
187fadb40	b 0x18806ead0
