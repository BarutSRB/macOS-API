1d2b05b28	pacibsp
1d2b05b2c	sub sp,sp,#0x60
1d2b05b30	stp x20,x19,[sp, #0x40]
1d2b05b34	stp x29,x30,[sp, #0x50]
1d2b05b38	add x29,sp,#0x50
1d2b05b3c	bl 0x1d811e240
1d2b05b40	cbz w0,0x1d2b05b9c
1d2b05b44	ldr x0,[x20, #0x10]
1d2b05b48	cbz x0,0x1d2b05b6c
1d2b05b4c	bl 0x1d80427e0
1d2b05b50	mov x29,x29
1d2b05b54	bl 0x1d81083b0
1d2b05b58	cbz x0,0x1d2b05b74
1d2b05b5c	bl 0x1d2b0f454
1d2b05b60	mov x0,x19
1d2b05b64	bl 0x1d810a760
1d2b05b68	b 0x1d2b05b78
1d2b05b6c	bl 0x1d2b0f43c
1d2b05b70	b 0x1d2b05b90
1d2b05b74	bl 0x1d2a9dcd4
1d2b05b78	bl 0x1d2b0f3fc
1d2b05b7c	cbz x8,0x1d2b05b90
1d2b05b80	bl 0x1d2b0f40c
1d2b05b84	cbz w0,0x1d2b05b9c
1d2b05b88	ldrb w0,[sp]
1d2b05b8c	b 0x1d2b05b9c
1d2b05b90	add x0,sp,#0x20
1d2b05b94	bl 0x1d2a9ee64
1d2b05b98	mov w0,#0x0
1d2b05b9c	ldp x29,x30,[sp, #0x50]
1d2b05ba0	ldp x20,x19,[sp, #0x40]
1d2b05ba4	add sp,sp,#0x60
1d2b05ba8	retab
