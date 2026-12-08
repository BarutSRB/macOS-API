1d2b07ce4	pacibsp
1d2b07ce8	sub sp,sp,#0x60
1d2b07cec	stp x20,x19,[sp, #0x40]
1d2b07cf0	stp x29,x30,[sp, #0x50]
1d2b07cf4	add x29,sp,#0x50
1d2b07cf8	bl 0x1d811e240
1d2b07cfc	cbz w0,0x1d2b07d54
1d2b07d00	ldr x0,[x20, #0x10]
1d2b07d04	cbz x0,0x1d2b07d28
1d2b07d08	bl 0x1d8042800
1d2b07d0c	mov x29,x29
1d2b07d10	bl 0x1d81083b0
1d2b07d14	cbz x0,0x1d2b07d30
1d2b07d18	bl 0x1d2b0f454
1d2b07d1c	mov x0,x19
1d2b07d20	bl 0x1d810a760
1d2b07d24	b 0x1d2b07d34
1d2b07d28	bl 0x1d2b0f43c
1d2b07d2c	b 0x1d2b07d4c
1d2b07d30	bl 0x1d2a9dcd4
1d2b07d34	bl 0x1d2b0f3fc
1d2b07d38	cbz x8,0x1d2b07d4c
1d2b07d3c	bl 0x1d2b0f3cc
1d2b07d40	cbz w0,0x1d2b07d54
1d2b07d44	ldr d0,[sp]
1d2b07d48	b 0x1d2b07d58
1d2b07d4c	add x0,sp,#0x20
1d2b07d50	bl 0x1d2a9ee64
1d2b07d54	fmov d0,0x403e000000000000
1d2b07d58	ldp x29,x30,[sp, #0x50]
1d2b07d5c	ldp x20,x19,[sp, #0x40]
1d2b07d60	add sp,sp,#0x60
1d2b07d64	retab
