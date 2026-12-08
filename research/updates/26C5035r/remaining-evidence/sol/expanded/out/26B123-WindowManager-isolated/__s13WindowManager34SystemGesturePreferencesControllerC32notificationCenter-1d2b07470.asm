1d2b07470	pacibsp
1d2b07474	stp x20,x19,[sp, #-0x20]!
1d2b07478	stp x29,x30,[sp, #0x10]
1d2b0747c	add x29,sp,#0x10
1d2b07480	ldr x19,[x20, #0x10]
1d2b07484	cbz x19,0x1d2b074b4
1d2b07488	bl 0x1d81124a0
1d2b0748c	bl 0x1d2a35460
1d2b07490	bl 0x1d80433a0
1d2b07494	mov x0,x20
1d2b07498	ldp x29,x30,[sp, #0x10]
1d2b0749c	ldp x20,x19,[sp], #0x20
1d2b074a0	autibsp
1d2b074a4	eor x16,x30,x30, LSL #0x1
1d2b074a8	tbz x16,#0x3e,0x1d2b074b0
1d2b074ac	brk #0xc471
1d2b074b0	b 0x1d8108370
1d2b074b4	ldp x29,x30,[sp, #0x10]
1d2b074b8	ldp x20,x19,[sp], #0x20
1d2b074bc	retab
