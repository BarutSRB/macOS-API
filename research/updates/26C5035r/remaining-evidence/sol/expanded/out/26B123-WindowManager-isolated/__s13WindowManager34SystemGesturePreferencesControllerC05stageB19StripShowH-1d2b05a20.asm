1d2b05a20	pacibsp
1d2b05a24	sub sp,sp,#0x60
1d2b05a28	stp x20,x19,[sp, #0x40]
1d2b05a2c	stp x29,x30,[sp, #0x50]
1d2b05a30	add x29,sp,#0x50
1d2b05a34	bl 0x1d811e240
1d2b05a38	cbz w0,0x1d2b05a90
1d2b05a3c	ldr x0,[x20, #0x10]
1d2b05a40	cbz x0,0x1d2b05a64
1d2b05a44	bl 0x1d8042840
1d2b05a48	mov x29,x29
1d2b05a4c	bl 0x1d81083b0
1d2b05a50	cbz x0,0x1d2b05a6c
1d2b05a54	bl 0x1d2b0f454
1d2b05a58	mov x0,x19
1d2b05a5c	bl 0x1d810a760
1d2b05a60	b 0x1d2b05a70
1d2b05a64	bl 0x1d2b0f43c
1d2b05a68	b 0x1d2b05a88
1d2b05a6c	bl 0x1d2a9dcd4
1d2b05a70	bl 0x1d2b0f3fc
1d2b05a74	cbz x8,0x1d2b05a88
1d2b05a78	bl 0x1d2b0f39c
1d2b05a7c	cbz w0,0x1d2b05a90
1d2b05a80	ldr d0,[sp]
1d2b05a84	b 0x1d2b05a94
1d2b05a88	add x0,sp,#0x20
1d2b05a8c	bl 0x1d2a9ee64
1d2b05a90	fmov d0,0x4024000000000000
1d2b05a94	ldp x29,x30,[sp, #0x50]
1d2b05a98	ldp x20,x19,[sp, #0x40]
1d2b05a9c	add sp,sp,#0x60
1d2b05aa0	retab
