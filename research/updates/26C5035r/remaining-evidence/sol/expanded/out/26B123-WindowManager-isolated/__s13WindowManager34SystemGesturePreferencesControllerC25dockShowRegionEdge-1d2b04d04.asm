1d2b04d04	pacibsp
1d2b04d08	sub sp,sp,#0x60
1d2b04d0c	stp x20,x19,[sp, #0x40]
1d2b04d10	stp x29,x30,[sp, #0x50]
1d2b04d14	add x29,sp,#0x50
1d2b04d18	bl 0x1d811e240
1d2b04d1c	cbz w0,0x1d2b04d74
1d2b04d20	ldr x0,[x20, #0x10]
1d2b04d24	cbz x0,0x1d2b04d48
1d2b04d28	bl 0x1d8042060
1d2b04d2c	mov x29,x29
1d2b04d30	bl 0x1d81083b0
1d2b04d34	cbz x0,0x1d2b04d50
1d2b04d38	bl 0x1d2b0f454
1d2b04d3c	mov x0,x19
1d2b04d40	bl 0x1d810a760
1d2b04d44	b 0x1d2b04d54
1d2b04d48	bl 0x1d2b0f43c
1d2b04d4c	b 0x1d2b04d6c
1d2b04d50	bl 0x1d2a9dcd4
1d2b04d54	bl 0x1d2b0f3fc
1d2b04d58	cbz x8,0x1d2b04d6c
1d2b04d5c	bl 0x1d2b0f3cc
1d2b04d60	cbz w0,0x1d2b04d74
1d2b04d64	ldr d0,[sp]
1d2b04d68	b 0x1d2b04d78
1d2b04d6c	add x0,sp,#0x20
1d2b04d70	bl 0x1d2a9ee64
1d2b04d74	bl 0x1d2b0f498
1d2b04d78	ldp x29,x30,[sp, #0x50]
1d2b04d7c	ldp x20,x19,[sp, #0x40]
1d2b04d80	add sp,sp,#0x60
1d2b04d84	retab
