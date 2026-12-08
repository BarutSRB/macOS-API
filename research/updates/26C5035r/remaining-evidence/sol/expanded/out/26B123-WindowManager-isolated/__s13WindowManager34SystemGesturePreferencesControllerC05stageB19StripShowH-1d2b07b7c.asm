1d2b07b7c	pacibsp
1d2b07b80	stp x20,x19,[sp, #-0x20]!
1d2b07b84	stp x29,x30,[sp, #0x10]
1d2b07b88	add x29,sp,#0x10
1d2b07b8c	ldr x19,[x20, #0x10]
1d2b07b90	cbz x19,0x1d2b07bc0
1d2b07b94	bl 0x1d81124a0
1d2b07b98	bl 0x1d2a35460
1d2b07b9c	bl 0x1d8043630
1d2b07ba0	mov x0,x20
1d2b07ba4	ldp x29,x30,[sp, #0x10]
1d2b07ba8	ldp x20,x19,[sp], #0x20
1d2b07bac	autibsp
1d2b07bb0	eor x16,x30,x30, LSL #0x1
1d2b07bb4	tbz x16,#0x3e,0x1d2b07bbc
1d2b07bb8	brk #0xc471
1d2b07bbc	b 0x1d8108370
1d2b07bc0	ldp x29,x30,[sp, #0x10]
1d2b07bc4	ldp x20,x19,[sp], #0x20
1d2b07bc8	retab
