1d2b07a14	pacibsp
1d2b07a18	stp x20,x19,[sp, #-0x20]!
1d2b07a1c	stp x29,x30,[sp, #0x10]
1d2b07a20	add x29,sp,#0x10
1d2b07a24	ldr x19,[x20, #0x10]
1d2b07a28	cbz x19,0x1d2b07a58
1d2b07a2c	bl 0x1d81124a0
1d2b07a30	bl 0x1d2a35460
1d2b07a34	bl 0x1d8043580
1d2b07a38	mov x0,x20
1d2b07a3c	ldp x29,x30,[sp, #0x10]
1d2b07a40	ldp x20,x19,[sp], #0x20
1d2b07a44	autibsp
1d2b07a48	eor x16,x30,x30, LSL #0x1
1d2b07a4c	tbz x16,#0x3e,0x1d2b07a54
1d2b07a50	brk #0xc471
1d2b07a54	b 0x1d8108370
1d2b07a58	ldp x29,x30,[sp, #0x10]
1d2b07a5c	ldp x20,x19,[sp], #0x20
1d2b07a60	retab
