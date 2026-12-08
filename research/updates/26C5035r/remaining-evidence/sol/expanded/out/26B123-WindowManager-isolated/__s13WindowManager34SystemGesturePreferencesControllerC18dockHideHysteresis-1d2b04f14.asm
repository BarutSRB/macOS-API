1d2b04f14	pacibsp
1d2b04f18	sub sp,sp,#0x60
1d2b04f1c	stp x20,x19,[sp, #0x40]
1d2b04f20	stp x29,x30,[sp, #0x50]
1d2b04f24	add x29,sp,#0x50
1d2b04f28	bl 0x1d811e240
1d2b04f2c	cbz w0,0x1d2b04f84
1d2b04f30	ldr x0,[x20, #0x10]
1d2b04f34	cbz x0,0x1d2b04f58
1d2b04f38	bl 0x1d8042030
1d2b04f3c	mov x29,x29
1d2b04f40	bl 0x1d81083b0
1d2b04f44	cbz x0,0x1d2b04f60
1d2b04f48	bl 0x1d2b0f454
1d2b04f4c	mov x0,x19
1d2b04f50	bl 0x1d810a760
1d2b04f54	b 0x1d2b04f64
1d2b04f58	bl 0x1d2b0f43c
1d2b04f5c	b 0x1d2b04f7c
1d2b04f60	bl 0x1d2a9dcd4
1d2b04f64	bl 0x1d2b0f3fc
1d2b04f68	cbz x8,0x1d2b04f7c
1d2b04f6c	bl 0x1d2b0f39c
1d2b04f70	cbz w0,0x1d2b04f84
1d2b04f74	ldr d0,[sp]
1d2b04f78	b 0x1d2b04f88
1d2b04f7c	add x0,sp,#0x20
1d2b04f80	bl 0x1d2a9ee64
1d2b04f84	fmov d0,0x4014000000000000
1d2b04f88	ldp x29,x30,[sp, #0x50]
1d2b04f8c	ldp x20,x19,[sp, #0x40]
1d2b04f90	add sp,sp,#0x60
1d2b04f94	retab
