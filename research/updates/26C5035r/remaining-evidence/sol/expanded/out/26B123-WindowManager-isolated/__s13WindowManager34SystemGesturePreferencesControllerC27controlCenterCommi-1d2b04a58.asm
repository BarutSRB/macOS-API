1d2b04a58	pacibsp
1d2b04a5c	sub sp,sp,#0x60
1d2b04a60	stp x20,x19,[sp, #0x40]
1d2b04a64	stp x29,x30,[sp, #0x50]
1d2b04a68	add x29,sp,#0x50
1d2b04a6c	bl 0x1d811e240
1d2b04a70	cbz w0,0x1d2b04ac8
1d2b04a74	ldr x0,[x20, #0x10]
1d2b04a78	cbz x0,0x1d2b04a9c
1d2b04a7c	bl 0x1d8041f70
1d2b04a80	mov x29,x29
1d2b04a84	bl 0x1d81083b0
1d2b04a88	cbz x0,0x1d2b04aa4
1d2b04a8c	bl 0x1d2b0f454
1d2b04a90	mov x0,x19
1d2b04a94	bl 0x1d810a760
1d2b04a98	b 0x1d2b04aa8
1d2b04a9c	bl 0x1d2b0f43c
1d2b04aa0	b 0x1d2b04ac0
1d2b04aa4	bl 0x1d2a9dcd4
1d2b04aa8	bl 0x1d2b0f3fc
1d2b04aac	cbz x8,0x1d2b04ac0
1d2b04ab0	bl 0x1d2b0f39c
1d2b04ab4	cbz w0,0x1d2b04ac8
1d2b04ab8	ldr d0,[sp]
1d2b04abc	b 0x1d2b04acc
1d2b04ac0	add x0,sp,#0x20
1d2b04ac4	bl 0x1d2a9ee64
1d2b04ac8	movi v0.2D,#0x0
1d2b04acc	ldp x29,x30,[sp, #0x50]
1d2b04ad0	ldp x20,x19,[sp, #0x40]
1d2b04ad4	add sp,sp,#0x60
1d2b04ad8	retab
