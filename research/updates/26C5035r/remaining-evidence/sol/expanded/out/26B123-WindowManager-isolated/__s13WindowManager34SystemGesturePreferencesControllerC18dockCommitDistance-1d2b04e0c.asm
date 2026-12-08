1d2b04e0c	pacibsp
1d2b04e10	sub sp,sp,#0x60
1d2b04e14	stp x20,x19,[sp, #0x40]
1d2b04e18	stp x29,x30,[sp, #0x50]
1d2b04e1c	add x29,sp,#0x50
1d2b04e20	bl 0x1d811e240
1d2b04e24	cbz w0,0x1d2b04e7c
1d2b04e28	ldr x0,[x20, #0x10]
1d2b04e2c	cbz x0,0x1d2b04e50
1d2b04e30	bl 0x1d8042010
1d2b04e34	mov x29,x29
1d2b04e38	bl 0x1d81083b0
1d2b04e3c	cbz x0,0x1d2b04e58
1d2b04e40	bl 0x1d2b0f454
1d2b04e44	mov x0,x19
1d2b04e48	bl 0x1d810a760
1d2b04e4c	b 0x1d2b04e5c
1d2b04e50	bl 0x1d2b0f43c
1d2b04e54	b 0x1d2b04e74
1d2b04e58	bl 0x1d2a9dcd4
1d2b04e5c	bl 0x1d2b0f3fc
1d2b04e60	cbz x8,0x1d2b04e74
1d2b04e64	bl 0x1d2b0f39c
1d2b04e68	cbz w0,0x1d2b04e7c
1d2b04e6c	ldr d0,[sp]
1d2b04e70	b 0x1d2b04e80
1d2b04e74	add x0,sp,#0x20
1d2b04e78	bl 0x1d2a9ee64
1d2b04e7c	movi v0.2D,#0x0
1d2b04e80	ldp x29,x30,[sp, #0x50]
1d2b04e84	ldp x20,x19,[sp, #0x40]
1d2b04e88	add sp,sp,#0x60
1d2b04e8c	retab
