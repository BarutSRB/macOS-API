1d2b05c30	pacibsp
1d2b05c34	sub sp,sp,#0x70
1d2b05c38	stp x22,x21,[sp, #0x40]
1d2b05c3c	stp x20,x19,[sp, #0x50]
1d2b05c40	stp x29,x30,[sp, #0x60]
1d2b05c44	add x29,sp,#0x60
1d2b05c48	bl 0x1d811e240
1d2b05c4c	adrp x21,0x1d2b2b000
1d2b05c50	cbz w0,0x1d2b05ca8
1d2b05c54	ldr x0,[x20, #0x10]
1d2b05c58	cbz x0,0x1d2b05c7c
1d2b05c5c	bl 0x1d8042810
1d2b05c60	mov x29,x29
1d2b05c64	bl 0x1d81083b0
1d2b05c68	cbz x0,0x1d2b05c84
1d2b05c6c	bl 0x1d2b0f454
1d2b05c70	mov x0,x19
1d2b05c74	bl 0x1d810a760
1d2b05c78	b 0x1d2b05c88
1d2b05c7c	bl 0x1d2b0f43c
1d2b05c80	b 0x1d2b05ca0
1d2b05c84	bl 0x1d2a9dcd4
1d2b05c88	bl 0x1d2b0f3fc
1d2b05c8c	cbz x8,0x1d2b05ca0
1d2b05c90	bl 0x1d2b0f39c
1d2b05c94	cbz w0,0x1d2b05ca8
1d2b05c98	ldr d0,[sp]
1d2b05c9c	b 0x1d2b05cac
1d2b05ca0	add x0,sp,#0x20
1d2b05ca4	bl 0x1d2a9ee64
1d2b05ca8	ldr d0,[x21, #0x3f0]
1d2b05cac	ldp x29,x30,[sp, #0x60]
1d2b05cb0	ldp x20,x19,[sp, #0x50]
1d2b05cb4	ldp x22,x21,[sp, #0x40]
1d2b05cb8	add sp,sp,#0x70
1d2b05cbc	retab
