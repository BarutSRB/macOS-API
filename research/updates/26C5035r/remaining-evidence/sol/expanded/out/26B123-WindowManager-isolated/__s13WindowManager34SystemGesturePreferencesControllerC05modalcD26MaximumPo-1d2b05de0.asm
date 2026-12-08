1d2b05de0	pacibsp
1d2b05de4	stp x20,x19,[sp, #-0x20]!
1d2b05de8	stp x29,x30,[sp, #0x10]
1d2b05dec	add x29,sp,#0x10
1d2b05df0	ldr x19,[x20, #0x10]
1d2b05df4	cbz x19,0x1d2b05e24
1d2b05df8	bl 0x1d8109640
1d2b05dfc	bl 0x1d2a35460
1d2b05e00	bl 0x1d8043350
1d2b05e04	mov x0,x20
1d2b05e08	ldp x29,x30,[sp, #0x10]
1d2b05e0c	ldp x20,x19,[sp], #0x20
1d2b05e10	autibsp
1d2b05e14	eor x16,x30,x30, LSL #0x1
1d2b05e18	tbz x16,#0x3e,0x1d2b05e20
1d2b05e1c	brk #0xc471
1d2b05e20	b 0x1d8108370
1d2b05e24	ldp x29,x30,[sp, #0x10]
1d2b05e28	ldp x20,x19,[sp], #0x20
1d2b05e2c	retab
