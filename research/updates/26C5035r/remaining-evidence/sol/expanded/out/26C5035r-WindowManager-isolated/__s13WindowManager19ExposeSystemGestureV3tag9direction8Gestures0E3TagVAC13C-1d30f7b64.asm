1d30f7b64	pacibsp
1d30f7b68	sub sp,sp,#0x50
1d30f7b6c	stp x24,x23,[sp, #0x10]
1d30f7b70	stp x22,x21,[sp, #0x20]
1d30f7b74	stp x20,x19,[sp, #0x30]
1d30f7b78	stp x29,x30,[sp, #0x40]
1d30f7b7c	add x29,sp,#0x40
1d30f7b80	adrp x8,0x1d3218000
1d30f7b84	add x8,x8,#0xbf0
1d30f7b88	sub x8,x8,#0x20
1d30f7b8c	ldrb w19,[x0]
1d30f7b90	orr x1,x8,#-0x8000000000000000
1d30f7b94	mov x0,#0x2b
1d30f7b98	movk x0,#0xd000, LSL #48
1d30f7b9c	bl 0x1d81004a0
1d30f7ba0	mov x21,x0
1d30f7ba4	mov x22,x1
1d30f7ba8	bl 0x1d30fb058
1d30f7bac	mov x0,x19
1d30f7bb0	bl 0x1d30f709c
1d30f7bb4	ldp x19,x23,[sp]
1d30f7bb8	stp x21,x22,[sp]
1d30f7bbc	mov x0,x22
1d30f7bc0	bl 0x1d80ea230
1d30f7bc4	mov x20,sp
1d30f7bc8	mov w0,#0x2e
1d30f7bcc	mov x1,#-0x1f00000000000000
1d30f7bd0	bl 0x1d80eb580
1d30f7bd4	mov x20,sp
1d30f7bd8	mov x0,x19
1d30f7bdc	mov x1,x23
1d30f7be0	bl 0x1d80eb580
1d30f7be4	ldp x0,x1,[sp]
1d30f7be8	bl 0x1d81004a0
1d30f7bec	mov x19,x0
1d30f7bf0	mov x20,x1
1d30f7bf4	mov x0,x22
1d30f7bf8	bl 0x1d80ea220
1d30f7bfc	mov x0,x23
1d30f7c00	bl 0x1d80ea220
1d30f7c04	mov x0,x19
1d30f7c08	mov x1,x20
1d30f7c0c	ldp x29,x30,[sp, #0x40]
1d30f7c10	ldp x20,x19,[sp, #0x30]
1d30f7c14	ldp x22,x21,[sp, #0x20]
1d30f7c18	ldp x24,x23,[sp, #0x10]
1d30f7c1c	add sp,sp,#0x50
1d30f7c20	retab
