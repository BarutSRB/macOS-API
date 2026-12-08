1d2b04adc	pacibsp
1d2b04ae0	sub sp,sp,#0x60
1d2b04ae4	stp x20,x19,[sp, #0x40]
1d2b04ae8	stp x29,x30,[sp, #0x50]
1d2b04aec	add x29,sp,#0x50
1d2b04af0	bl 0x1d811e240
1d2b04af4	cbz w0,0x1d2b04b50
1d2b04af8	ldr x0,[x20, #0x10]
1d2b04afc	cbz x0,0x1d2b04b20
1d2b04b00	bl 0x1d8041f80
1d2b04b04	mov x29,x29
1d2b04b08	bl 0x1d81083b0
1d2b04b0c	cbz x0,0x1d2b04b28
1d2b04b10	bl 0x1d2b0f454
1d2b04b14	mov x0,x19
1d2b04b18	bl 0x1d810a760
1d2b04b1c	b 0x1d2b04b2c
1d2b04b20	bl 0x1d2b0f43c
1d2b04b24	b 0x1d2b04b44
1d2b04b28	bl 0x1d2a9dcd4
1d2b04b2c	bl 0x1d2b0f3fc
1d2b04b30	cbz x8,0x1d2b04b44
1d2b04b34	bl 0x1d2b0f40c
1d2b04b38	cbz w0,0x1d2b04b50
1d2b04b3c	ldrb w0,[sp]
1d2b04b40	b 0x1d2b04b50
1d2b04b44	add x0,sp,#0x20
1d2b04b48	bl 0x1d2a9ee64
1d2b04b4c	mov w0,#0x0
1d2b04b50	ldp x29,x30,[sp, #0x50]
1d2b04b54	ldp x20,x19,[sp, #0x40]
1d2b04b58	add sp,sp,#0x60
1d2b04b5c	retab
