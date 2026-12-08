1d2b04d88	pacibsp
1d2b04d8c	sub sp,sp,#0x60
1d2b04d90	stp x20,x19,[sp, #0x40]
1d2b04d94	stp x29,x30,[sp, #0x50]
1d2b04d98	add x29,sp,#0x50
1d2b04d9c	bl 0x1d811e240
1d2b04da0	cbz w0,0x1d2b04df8
1d2b04da4	ldr x0,[x20, #0x10]
1d2b04da8	cbz x0,0x1d2b04dcc
1d2b04dac	bl 0x1d8042050
1d2b04db0	mov x29,x29
1d2b04db4	bl 0x1d81083b0
1d2b04db8	cbz x0,0x1d2b04dd4
1d2b04dbc	bl 0x1d2b0f454
1d2b04dc0	mov x0,x19
1d2b04dc4	bl 0x1d810a760
1d2b04dc8	b 0x1d2b04dd8
1d2b04dcc	bl 0x1d2b0f43c
1d2b04dd0	b 0x1d2b04df0
1d2b04dd4	bl 0x1d2a9dcd4
1d2b04dd8	bl 0x1d2b0f3fc
1d2b04ddc	cbz x8,0x1d2b04df0
1d2b04de0	bl 0x1d2b0f39c
1d2b04de4	cbz w0,0x1d2b04df8
1d2b04de8	ldr d0,[sp]
1d2b04dec	b 0x1d2b04dfc
1d2b04df0	add x0,sp,#0x20
1d2b04df4	bl 0x1d2a9ee64
1d2b04df8	fmov d0,0x4024000000000000
1d2b04dfc	ldp x29,x30,[sp, #0x50]
1d2b04e00	ldp x20,x19,[sp, #0x40]
1d2b04e04	add sp,sp,#0x60
1d2b04e08	retab
