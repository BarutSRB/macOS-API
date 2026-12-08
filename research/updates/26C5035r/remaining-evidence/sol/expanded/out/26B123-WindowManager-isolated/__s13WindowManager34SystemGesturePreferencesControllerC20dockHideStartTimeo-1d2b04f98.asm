1d2b04f98	pacibsp
1d2b04f9c	sub sp,sp,#0x70
1d2b04fa0	stp x22,x21,[sp, #0x40]
1d2b04fa4	stp x20,x19,[sp, #0x50]
1d2b04fa8	stp x29,x30,[sp, #0x60]
1d2b04fac	add x29,sp,#0x60
1d2b04fb0	bl 0x1d811e240
1d2b04fb4	adrp x21,0x1d2b2b000
1d2b04fb8	cbz w0,0x1d2b05010
1d2b04fbc	ldr x0,[x20, #0x10]
1d2b04fc0	cbz x0,0x1d2b04fe4
1d2b04fc4	bl 0x1d8042040
1d2b04fc8	mov x29,x29
1d2b04fcc	bl 0x1d81083b0
1d2b04fd0	cbz x0,0x1d2b04fec
1d2b04fd4	bl 0x1d2b0f454
1d2b04fd8	mov x0,x19
1d2b04fdc	bl 0x1d810a760
1d2b04fe0	b 0x1d2b04ff0
1d2b04fe4	bl 0x1d2b0f43c
1d2b04fe8	b 0x1d2b05008
1d2b04fec	bl 0x1d2a9dcd4
1d2b04ff0	bl 0x1d2b0f3fc
1d2b04ff4	cbz x8,0x1d2b05008
1d2b04ff8	bl 0x1d2b0f39c
1d2b04ffc	cbz w0,0x1d2b05010
1d2b05000	ldr d0,[sp]
1d2b05004	b 0x1d2b05014
1d2b05008	add x0,sp,#0x20
1d2b0500c	bl 0x1d2a9ee64
1d2b05010	ldr d0,[x21, #0x3f0]
1d2b05014	ldp x29,x30,[sp, #0x60]
1d2b05018	ldp x20,x19,[sp, #0x50]
1d2b0501c	ldp x22,x21,[sp, #0x40]
1d2b05020	add sp,sp,#0x70
1d2b05024	retab
