1d2b07d68	pacibsp
1d2b07d6c	stp x20,x19,[sp, #-0x20]!
1d2b07d70	stp x29,x30,[sp, #0x10]
1d2b07d74	add x29,sp,#0x10
1d2b07d78	ldr x19,[x20, #0x10]
1d2b07d7c	cbz x19,0x1d2b07dac
1d2b07d80	bl 0x1d8114860
1d2b07d84	bl 0x1d2a35460
1d2b07d88	bl 0x1d80435f0
1d2b07d8c	mov x0,x20
1d2b07d90	ldp x29,x30,[sp, #0x10]
1d2b07d94	ldp x20,x19,[sp], #0x20
1d2b07d98	autibsp
1d2b07d9c	eor x16,x30,x30, LSL #0x1
1d2b07da0	tbz x16,#0x3e,0x1d2b07da8
1d2b07da4	brk #0xc471
1d2b07da8	b 0x1d8108370
1d2b07dac	ldp x29,x30,[sp, #0x10]
1d2b07db0	ldp x20,x19,[sp], #0x20
1d2b07db4	retab
