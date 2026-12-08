1d2b05f48	pacibsp
1d2b05f4c	stp x20,x19,[sp, #-0x20]!
1d2b05f50	stp x29,x30,[sp, #0x10]
1d2b05f54	add x29,sp,#0x10
1d2b05f58	ldr x19,[x20, #0x10]
1d2b05f5c	cbz x19,0x1d2b05f8c
1d2b05f60	bl 0x1d81124a0
1d2b05f64	bl 0x1d2a35460
1d2b05f68	bl 0x1d8043370
1d2b05f6c	mov x0,x20
1d2b05f70	ldp x29,x30,[sp, #0x10]
1d2b05f74	ldp x20,x19,[sp], #0x20
1d2b05f78	autibsp
1d2b05f7c	eor x16,x30,x30, LSL #0x1
1d2b05f80	tbz x16,#0x3e,0x1d2b05f88
1d2b05f84	brk #0xc471
1d2b05f88	b 0x1d8108370
1d2b05f8c	ldp x29,x30,[sp, #0x10]
1d2b05f90	ldp x20,x19,[sp], #0x20
1d2b05f94	retab
