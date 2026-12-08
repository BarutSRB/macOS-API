1826e8c3c	pacibsp
1826e8c40	stp x20,x19,[sp, #-0x20]!
1826e8c44	stp x29,x30,[sp, #0x10]
1826e8c48	add x29,sp,#0x10
1826e8c4c	ldr x19,[x0]
1826e8c50	str x1,[x0]
1826e8c54	cbz x19,0x1826e8c80
1826e8c58	mov x0,x19
1826e8c5c	bl 0x1826e1960
1826e8c60	mov x0,x19
1826e8c64	ldp x29,x30,[sp, #0x10]
1826e8c68	ldp x20,x19,[sp], #0x20
1826e8c6c	autibsp
1826e8c70	eor x16,x30,x30, LSL #0x1
1826e8c74	tbz x16,#0x3e,0x1826e8c7c
1826e8c78	brk #0xc471
1826e8c7c	b 0x188080890
1826e8c80	ldp x29,x30,[sp, #0x10]
1826e8c84	ldp x20,x19,[sp], #0x20
1826e8c88	retab
