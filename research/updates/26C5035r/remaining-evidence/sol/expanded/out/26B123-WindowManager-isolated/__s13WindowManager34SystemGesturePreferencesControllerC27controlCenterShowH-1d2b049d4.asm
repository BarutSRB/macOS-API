1d2b049d4	pacibsp
1d2b049d8	sub sp,sp,#0x60
1d2b049dc	stp x20,x19,[sp, #0x40]
1d2b049e0	stp x29,x30,[sp, #0x50]
1d2b049e4	add x29,sp,#0x50
1d2b049e8	bl 0x1d811e240
1d2b049ec	cbz w0,0x1d2b04a44
1d2b049f0	ldr x0,[x20, #0x10]
1d2b049f4	cbz x0,0x1d2b04a18
1d2b049f8	bl 0x1d8041fb0
1d2b049fc	mov x29,x29
1d2b04a00	bl 0x1d81083b0
1d2b04a04	cbz x0,0x1d2b04a20
1d2b04a08	bl 0x1d2b0f454
1d2b04a0c	mov x0,x19
1d2b04a10	bl 0x1d810a760
1d2b04a14	b 0x1d2b04a24
1d2b04a18	bl 0x1d2b0f43c
1d2b04a1c	b 0x1d2b04a3c
1d2b04a20	bl 0x1d2a9dcd4
1d2b04a24	bl 0x1d2b0f3fc
1d2b04a28	cbz x8,0x1d2b04a3c
1d2b04a2c	bl 0x1d2b0f39c
1d2b04a30	cbz w0,0x1d2b04a44
1d2b04a34	ldr d0,[sp]
1d2b04a38	b 0x1d2b04a48
1d2b04a3c	add x0,sp,#0x20
1d2b04a40	bl 0x1d2a9ee64
1d2b04a44	fmov d0,0x4024000000000000
1d2b04a48	ldp x29,x30,[sp, #0x50]
1d2b04a4c	ldp x20,x19,[sp, #0x40]
1d2b04a50	add sp,sp,#0x60
1d2b04a54	retab
