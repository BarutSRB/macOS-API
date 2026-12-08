1d2b05bac	pacibsp
1d2b05bb0	sub sp,sp,#0x60
1d2b05bb4	stp x20,x19,[sp, #0x40]
1d2b05bb8	stp x29,x30,[sp, #0x50]
1d2b05bbc	add x29,sp,#0x50
1d2b05bc0	bl 0x1d811e240
1d2b05bc4	cbz w0,0x1d2b05c1c
1d2b05bc8	ldr x0,[x20, #0x10]
1d2b05bcc	cbz x0,0x1d2b05bf0
1d2b05bd0	bl 0x1d80427f0
1d2b05bd4	mov x29,x29
1d2b05bd8	bl 0x1d81083b0
1d2b05bdc	cbz x0,0x1d2b05bf8
1d2b05be0	bl 0x1d2b0f454
1d2b05be4	mov x0,x19
1d2b05be8	bl 0x1d810a760
1d2b05bec	b 0x1d2b05bfc
1d2b05bf0	bl 0x1d2b0f43c
1d2b05bf4	b 0x1d2b05c14
1d2b05bf8	bl 0x1d2a9dcd4
1d2b05bfc	bl 0x1d2b0f3fc
1d2b05c00	cbz x8,0x1d2b05c14
1d2b05c04	bl 0x1d2b0f39c
1d2b05c08	cbz w0,0x1d2b05c1c
1d2b05c0c	ldr d0,[sp]
1d2b05c10	b 0x1d2b05c20
1d2b05c14	add x0,sp,#0x20
1d2b05c18	bl 0x1d2a9ee64
1d2b05c1c	fmov d0,0x4014000000000000
1d2b05c20	ldp x29,x30,[sp, #0x50]
1d2b05c24	ldp x20,x19,[sp, #0x40]
1d2b05c28	add sp,sp,#0x60
1d2b05c2c	retab
