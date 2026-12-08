1d2b06cac	pacibsp
1d2b06cb0	stp x20,x19,[sp, #-0x20]!
1d2b06cb4	stp x29,x30,[sp, #0x10]
1d2b06cb8	add x29,sp,#0x10
1d2b06cbc	ldr x19,[x20, #0x10]
1d2b06cc0	cbz x19,0x1d2b06cf0
1d2b06cc4	bl 0x1d8114860
1d2b06cc8	bl 0x1d2a35460
1d2b06ccc	bl 0x1d8042d40
1d2b06cd0	mov x0,x20
1d2b06cd4	ldp x29,x30,[sp, #0x10]
1d2b06cd8	ldp x20,x19,[sp], #0x20
1d2b06cdc	autibsp
1d2b06ce0	eor x16,x30,x30, LSL #0x1
1d2b06ce4	tbz x16,#0x3e,0x1d2b06cec
1d2b06ce8	brk #0xc471
1d2b06cec	b 0x1d8108370
1d2b06cf0	ldp x29,x30,[sp, #0x10]
1d2b06cf4	ldp x20,x19,[sp], #0x20
1d2b06cf8	retab
