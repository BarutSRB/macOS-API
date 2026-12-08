1d2b04c74	pacibsp
1d2b04c78	sub sp,sp,#0x70
1d2b04c7c	stp x22,x21,[sp, #0x40]
1d2b04c80	stp x20,x19,[sp, #0x50]
1d2b04c84	stp x29,x30,[sp, #0x60]
1d2b04c88	add x29,sp,#0x60
1d2b04c8c	bl 0x1d811e240
1d2b04c90	adrp x21,0x1d2b2b000
1d2b04c94	cbz w0,0x1d2b04cec
1d2b04c98	ldr x0,[x20, #0x10]
1d2b04c9c	cbz x0,0x1d2b04cc0
1d2b04ca0	bl 0x1d8042000
1d2b04ca4	mov x29,x29
1d2b04ca8	bl 0x1d81083b0
1d2b04cac	cbz x0,0x1d2b04cc8
1d2b04cb0	bl 0x1d2b0f454
1d2b04cb4	mov x0,x19
1d2b04cb8	bl 0x1d810a760
1d2b04cbc	b 0x1d2b04ccc
1d2b04cc0	bl 0x1d2b0f43c
1d2b04cc4	b 0x1d2b04ce4
1d2b04cc8	bl 0x1d2a9dcd4
1d2b04ccc	bl 0x1d2b0f3fc
1d2b04cd0	cbz x8,0x1d2b04ce4
1d2b04cd4	bl 0x1d2b0f3cc
1d2b04cd8	cbz w0,0x1d2b04cec
1d2b04cdc	ldr d0,[sp]
1d2b04ce0	b 0x1d2b04cf0
1d2b04ce4	add x0,sp,#0x20
1d2b04ce8	bl 0x1d2a9ee64
1d2b04cec	ldr d0,[x21, #0x3f8]
1d2b04cf0	ldp x29,x30,[sp, #0x60]
1d2b04cf4	ldp x20,x19,[sp, #0x50]
1d2b04cf8	ldp x22,x21,[sp, #0x40]
1d2b04cfc	add sp,sp,#0x70
1d2b04d00	retab
