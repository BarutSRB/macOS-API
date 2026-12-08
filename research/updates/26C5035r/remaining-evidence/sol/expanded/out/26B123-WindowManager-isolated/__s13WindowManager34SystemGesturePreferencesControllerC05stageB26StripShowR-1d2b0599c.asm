1d2b0599c	pacibsp
1d2b059a0	sub sp,sp,#0x60
1d2b059a4	stp x20,x19,[sp, #0x40]
1d2b059a8	stp x29,x30,[sp, #0x50]
1d2b059ac	add x29,sp,#0x50
1d2b059b0	bl 0x1d811e240
1d2b059b4	cbz w0,0x1d2b05a0c
1d2b059b8	ldr x0,[x20, #0x10]
1d2b059bc	cbz x0,0x1d2b059e0
1d2b059c0	bl 0x1d8042850
1d2b059c4	mov x29,x29
1d2b059c8	bl 0x1d81083b0
1d2b059cc	cbz x0,0x1d2b059e8
1d2b059d0	bl 0x1d2b0f454
1d2b059d4	mov x0,x19
1d2b059d8	bl 0x1d810a760
1d2b059dc	b 0x1d2b059ec
1d2b059e0	bl 0x1d2b0f43c
1d2b059e4	b 0x1d2b05a04
1d2b059e8	bl 0x1d2a9dcd4
1d2b059ec	bl 0x1d2b0f3fc
1d2b059f0	cbz x8,0x1d2b05a04
1d2b059f4	bl 0x1d2b0f3cc
1d2b059f8	cbz w0,0x1d2b05a0c
1d2b059fc	ldr d0,[sp]
1d2b05a00	b 0x1d2b05a10
1d2b05a04	add x0,sp,#0x20
1d2b05a08	bl 0x1d2a9ee64
1d2b05a0c	bl 0x1d2b0f498
1d2b05a10	ldp x29,x30,[sp, #0x50]
1d2b05a14	ldp x20,x19,[sp, #0x40]
1d2b05a18	add sp,sp,#0x60
1d2b05a1c	retab
