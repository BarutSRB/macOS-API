1d2b05cc0	pacibsp
1d2b05cc4	sub sp,sp,#0x60
1d2b05cc8	stp x20,x19,[sp, #0x40]
1d2b05ccc	stp x29,x30,[sp, #0x50]
1d2b05cd0	add x29,sp,#0x50
1d2b05cd4	bl 0x1d811e240
1d2b05cd8	cbz w0,0x1d2b05d34
1d2b05cdc	ldr x0,[x20, #0x10]
1d2b05ce0	cbz x0,0x1d2b05d04
1d2b05ce4	bl 0x1d8042820
1d2b05ce8	mov x29,x29
1d2b05cec	bl 0x1d81083b0
1d2b05cf0	cbz x0,0x1d2b05d0c
1d2b05cf4	bl 0x1d2b0f454
1d2b05cf8	mov x0,x19
1d2b05cfc	bl 0x1d810a760
1d2b05d00	b 0x1d2b05d10
1d2b05d04	bl 0x1d2b0f43c
1d2b05d08	b 0x1d2b05d2c
1d2b05d0c	bl 0x1d2a9dcd4
1d2b05d10	bl 0x1d2b0f3fc
1d2b05d14	cbz x8,0x1d2b05d2c
1d2b05d18	bl 0x1d2b0f39c
1d2b05d1c	tbz w0,#0x0,0x1d2b05d34
1d2b05d20	bl 0x1d2b0f48c
1d2b05d24	b.le 0x1d2b05d34
1d2b05d28	b 0x1d2b05d38
1d2b05d2c	add x0,sp,#0x20
1d2b05d30	bl 0x1d2a9ee64
1d2b05d34	fmov d0,0x3ff0000000000000
1d2b05d38	ldp x29,x30,[sp, #0x50]
1d2b05d3c	ldp x20,x19,[sp, #0x40]
1d2b05d40	add sp,sp,#0x60
1d2b05d44	retab
