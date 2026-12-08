1d2b06870	pacibsp
1d2b06874	stp x20,x19,[sp, #-0x20]!
1d2b06878	stp x29,x30,[sp, #0x10]
1d2b0687c	add x29,sp,#0x10
1d2b06880	ldr x19,[x20, #0x10]
1d2b06884	cbz x19,0x1d2b068b8
1d2b06888	and w0,w0,#0x1
1d2b0688c	bl 0x1d8112330
1d2b06890	bl 0x1d2a35460
1d2b06894	bl 0x1d8042cc0
1d2b06898	mov x0,x20
1d2b0689c	ldp x29,x30,[sp, #0x10]
1d2b068a0	ldp x20,x19,[sp], #0x20
1d2b068a4	autibsp
1d2b068a8	eor x16,x30,x30, LSL #0x1
1d2b068ac	tbz x16,#0x3e,0x1d2b068b4
1d2b068b0	brk #0xc471
1d2b068b4	b 0x1d8108370
1d2b068b8	ldp x29,x30,[sp, #0x10]
1d2b068bc	ldp x20,x19,[sp], #0x20
1d2b068c0	retab
