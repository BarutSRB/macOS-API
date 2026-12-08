1d2b060b0	pacibsp
1d2b060b4	stp x20,x19,[sp, #-0x20]!
1d2b060b8	stp x29,x30,[sp, #0x10]
1d2b060bc	add x29,sp,#0x10
1d2b060c0	ldr x19,[x20, #0x10]
1d2b060c4	cbz x19,0x1d2b060f4
1d2b060c8	bl 0x1d81124a0
1d2b060cc	bl 0x1d2a35460
1d2b060d0	bl 0x1d8043540
1d2b060d4	mov x0,x20
1d2b060d8	ldp x29,x30,[sp, #0x10]
1d2b060dc	ldp x20,x19,[sp], #0x20
1d2b060e0	autibsp
1d2b060e4	eor x16,x30,x30, LSL #0x1
1d2b060e8	tbz x16,#0x3e,0x1d2b060f0
1d2b060ec	brk #0xc471
1d2b060f0	b 0x1d8108370
1d2b060f4	ldp x29,x30,[sp, #0x10]
1d2b060f8	ldp x20,x19,[sp], #0x20
1d2b060fc	retab
