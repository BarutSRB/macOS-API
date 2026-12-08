1d2b04b60	pacibsp
1d2b04b64	sub sp,sp,#0x60
1d2b04b68	stp x20,x19,[sp, #0x40]
1d2b04b6c	stp x29,x30,[sp, #0x50]
1d2b04b70	add x29,sp,#0x50
1d2b04b74	bl 0x1d811e240
1d2b04b78	cbz w0,0x1d2b04bd0
1d2b04b7c	ldr x0,[x20, #0x10]
1d2b04b80	cbz x0,0x1d2b04ba4
1d2b04b84	bl 0x1d8041f90
1d2b04b88	mov x29,x29
1d2b04b8c	bl 0x1d81083b0
1d2b04b90	cbz x0,0x1d2b04bac
1d2b04b94	bl 0x1d2b0f454
1d2b04b98	mov x0,x19
1d2b04b9c	bl 0x1d810a760
1d2b04ba0	b 0x1d2b04bb0
1d2b04ba4	bl 0x1d2b0f43c
1d2b04ba8	b 0x1d2b04bc8
1d2b04bac	bl 0x1d2a9dcd4
1d2b04bb0	bl 0x1d2b0f3fc
1d2b04bb4	cbz x8,0x1d2b04bc8
1d2b04bb8	bl 0x1d2b0f39c
1d2b04bbc	cbz w0,0x1d2b04bd0
1d2b04bc0	ldr d0,[sp]
1d2b04bc4	b 0x1d2b04bd4
1d2b04bc8	add x0,sp,#0x20
1d2b04bcc	bl 0x1d2a9ee64
1d2b04bd0	fmov d0,0x4014000000000000
1d2b04bd4	ldp x29,x30,[sp, #0x50]
1d2b04bd8	ldp x20,x19,[sp, #0x40]
1d2b04bdc	add sp,sp,#0x60
1d2b04be0	retab
