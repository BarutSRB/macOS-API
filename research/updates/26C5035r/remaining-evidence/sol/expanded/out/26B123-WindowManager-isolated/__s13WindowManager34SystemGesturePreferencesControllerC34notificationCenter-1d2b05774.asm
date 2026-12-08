1d2b05774	pacibsp
1d2b05778	sub sp,sp,#0x70
1d2b0577c	stp x22,x21,[sp, #0x40]
1d2b05780	stp x20,x19,[sp, #0x50]
1d2b05784	stp x29,x30,[sp, #0x60]
1d2b05788	add x29,sp,#0x60
1d2b0578c	bl 0x1d811e240
1d2b05790	adrp x21,0x1d2b2b000
1d2b05794	cbz w0,0x1d2b057ec
1d2b05798	ldr x0,[x20, #0x10]
1d2b0579c	cbz x0,0x1d2b057c0
1d2b057a0	bl 0x1d8042610
1d2b057a4	mov x29,x29
1d2b057a8	bl 0x1d81083b0
1d2b057ac	cbz x0,0x1d2b057c8
1d2b057b0	bl 0x1d2b0f454
1d2b057b4	mov x0,x19
1d2b057b8	bl 0x1d810a760
1d2b057bc	b 0x1d2b057cc
1d2b057c0	bl 0x1d2b0f43c
1d2b057c4	b 0x1d2b057e4
1d2b057c8	bl 0x1d2a9dcd4
1d2b057cc	bl 0x1d2b0f3fc
1d2b057d0	cbz x8,0x1d2b057e4
1d2b057d4	bl 0x1d2b0f39c
1d2b057d8	cbz w0,0x1d2b057ec
1d2b057dc	ldr d0,[sp]
1d2b057e0	b 0x1d2b057f0
1d2b057e4	add x0,sp,#0x20
1d2b057e8	bl 0x1d2a9ee64
1d2b057ec	ldr d0,[x21, #0x3f0]
1d2b057f0	ldp x29,x30,[sp, #0x60]
1d2b057f4	ldp x20,x19,[sp, #0x50]
1d2b057f8	ldp x22,x21,[sp, #0x40]
1d2b057fc	add sp,sp,#0x70
1d2b05800	retab
