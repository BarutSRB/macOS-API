1d2b04be4	pacibsp
1d2b04be8	sub sp,sp,#0x70
1d2b04bec	stp x22,x21,[sp, #0x40]
1d2b04bf0	stp x20,x19,[sp, #0x50]
1d2b04bf4	stp x29,x30,[sp, #0x60]
1d2b04bf8	add x29,sp,#0x60
1d2b04bfc	bl 0x1d811e240
1d2b04c00	adrp x21,0x1d2b2b000
1d2b04c04	cbz w0,0x1d2b04c5c
1d2b04c08	ldr x0,[x20, #0x10]
1d2b04c0c	cbz x0,0x1d2b04c30
1d2b04c10	bl 0x1d8041fa0
1d2b04c14	mov x29,x29
1d2b04c18	bl 0x1d81083b0
1d2b04c1c	cbz x0,0x1d2b04c38
1d2b04c20	bl 0x1d2b0f454
1d2b04c24	mov x0,x19
1d2b04c28	bl 0x1d810a760
1d2b04c2c	b 0x1d2b04c3c
1d2b04c30	bl 0x1d2b0f43c
1d2b04c34	b 0x1d2b04c54
1d2b04c38	bl 0x1d2a9dcd4
1d2b04c3c	bl 0x1d2b0f3fc
1d2b04c40	cbz x8,0x1d2b04c54
1d2b04c44	bl 0x1d2b0f39c
1d2b04c48	cbz w0,0x1d2b04c5c
1d2b04c4c	ldr d0,[sp]
1d2b04c50	b 0x1d2b04c60
1d2b04c54	add x0,sp,#0x20
1d2b04c58	bl 0x1d2a9ee64
1d2b04c5c	ldr d0,[x21, #0x3f0]
1d2b04c60	ldp x29,x30,[sp, #0x60]
1d2b04c64	ldp x20,x19,[sp, #0x50]
1d2b04c68	ldp x22,x21,[sp, #0x40]
1d2b04c6c	add sp,sp,#0x70
1d2b04c70	retab
