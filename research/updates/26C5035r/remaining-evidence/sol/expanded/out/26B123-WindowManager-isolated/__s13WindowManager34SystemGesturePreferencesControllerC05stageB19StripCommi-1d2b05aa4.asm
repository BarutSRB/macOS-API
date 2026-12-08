1d2b05aa4	pacibsp
1d2b05aa8	sub sp,sp,#0x60
1d2b05aac	stp x20,x19,[sp, #0x40]
1d2b05ab0	stp x29,x30,[sp, #0x50]
1d2b05ab4	add x29,sp,#0x50
1d2b05ab8	bl 0x1d811e240
1d2b05abc	cbz w0,0x1d2b05b14
1d2b05ac0	ldr x0,[x20, #0x10]
1d2b05ac4	cbz x0,0x1d2b05ae8
1d2b05ac8	bl 0x1d80427d0
1d2b05acc	mov x29,x29
1d2b05ad0	bl 0x1d81083b0
1d2b05ad4	cbz x0,0x1d2b05af0
1d2b05ad8	bl 0x1d2b0f454
1d2b05adc	mov x0,x19
1d2b05ae0	bl 0x1d810a760
1d2b05ae4	b 0x1d2b05af4
1d2b05ae8	bl 0x1d2b0f43c
1d2b05aec	b 0x1d2b05b0c
1d2b05af0	bl 0x1d2a9dcd4
1d2b05af4	bl 0x1d2b0f3fc
1d2b05af8	cbz x8,0x1d2b05b0c
1d2b05afc	bl 0x1d2b0f39c
1d2b05b00	cbz w0,0x1d2b05b14
1d2b05b04	ldr d0,[sp]
1d2b05b08	b 0x1d2b05b18
1d2b05b0c	add x0,sp,#0x20
1d2b05b10	bl 0x1d2a9ee64
1d2b05b14	movi v0.2D,#0x0
1d2b05b18	ldp x29,x30,[sp, #0x50]
1d2b05b1c	ldp x20,x19,[sp, #0x40]
1d2b05b20	add sp,sp,#0x60
1d2b05b24	retab
