1d2b07c30	pacibsp
1d2b07c34	stp x20,x19,[sp, #-0x20]!
1d2b07c38	stp x29,x30,[sp, #0x10]
1d2b07c3c	add x29,sp,#0x10
1d2b07c40	ldr x19,[x20, #0x10]
1d2b07c44	cbz x19,0x1d2b07c74
1d2b07c48	bl 0x1d8114860
1d2b07c4c	bl 0x1d2a35460
1d2b07c50	bl 0x1d8043640
1d2b07c54	mov x0,x20
1d2b07c58	ldp x29,x30,[sp, #0x10]
1d2b07c5c	ldp x20,x19,[sp], #0x20
1d2b07c60	autibsp
1d2b07c64	eor x16,x30,x30, LSL #0x1
1d2b07c68	tbz x16,#0x3e,0x1d2b07c70
1d2b07c6c	brk #0xc471
1d2b07c70	b 0x1d8108370
1d2b07c74	ldp x29,x30,[sp, #0x10]
1d2b07c78	ldp x20,x19,[sp], #0x20
1d2b07c7c	retab
