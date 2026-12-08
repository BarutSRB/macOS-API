1d2b04e90	pacibsp
1d2b04e94	sub sp,sp,#0x60
1d2b04e98	stp x20,x19,[sp, #0x40]
1d2b04e9c	stp x29,x30,[sp, #0x50]
1d2b04ea0	add x29,sp,#0x50
1d2b04ea4	bl 0x1d811e240
1d2b04ea8	cbz w0,0x1d2b04f04
1d2b04eac	ldr x0,[x20, #0x10]
1d2b04eb0	cbz x0,0x1d2b04ed4
1d2b04eb4	bl 0x1d8042020
1d2b04eb8	mov x29,x29
1d2b04ebc	bl 0x1d81083b0
1d2b04ec0	cbz x0,0x1d2b04edc
1d2b04ec4	bl 0x1d2b0f454
1d2b04ec8	mov x0,x19
1d2b04ecc	bl 0x1d810a760
1d2b04ed0	b 0x1d2b04ee0
1d2b04ed4	bl 0x1d2b0f43c
1d2b04ed8	b 0x1d2b04ef8
1d2b04edc	bl 0x1d2a9dcd4
1d2b04ee0	bl 0x1d2b0f3fc
1d2b04ee4	cbz x8,0x1d2b04ef8
1d2b04ee8	bl 0x1d2b0f40c
1d2b04eec	cbz w0,0x1d2b04f04
1d2b04ef0	ldrb w0,[sp]
1d2b04ef4	b 0x1d2b04f04
1d2b04ef8	add x0,sp,#0x20
1d2b04efc	bl 0x1d2a9ee64
1d2b04f00	mov w0,#0x0
1d2b04f04	ldp x29,x30,[sp, #0x50]
1d2b04f08	ldp x20,x19,[sp, #0x40]
1d2b04f0c	add sp,sp,#0x60
1d2b04f10	retab
