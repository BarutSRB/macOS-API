1d2a11b58	pacibsp
1d2a11b5c	sub sp,sp,#0x90
1d2a11b60	stp d9,d8,[sp, #0x50]
1d2a11b64	stp x22,x21,[sp, #0x60]
1d2a11b68	stp x20,x19,[sp, #0x70]
1d2a11b6c	stp x29,x30,[sp, #0x80]
1d2a11b70	add x29,sp,#0x80
1d2a11b74	ldrb w19,[x20]
1d2a11b78	ldp d9,d8,[x20, #0x8]
1d2a11b7c	ldrb w21,[x20, #0x18]
1d2a11b80	add x8,sp,#0x8
1d2a11b84	mov x0,#0x0
1d2a11b88	bl 0x1d8109da0
1d2a11b8c	add x20,sp,#0x8
1d2a11b90	mov x0,#0x0
1d2a11b94	bl 0x1d8109db0
1d2a11b98	add x20,sp,#0x8
1d2a11b9c	mov x0,x19
1d2a11ba0	bl 0x1d8109db0
1d2a11ba4	add x20,sp,#0x8
1d2a11ba8	cmp w21,#0x1
1d2a11bac	b.ne 0x1d2a11bbc
1d2a11bb0	mov w0,#0x0
1d2a11bb4	bl 0x1d8109dc0
1d2a11bb8	b 0x1d2a11bdc
1d2a11bbc	mov w0,#0x1
1d2a11bc0	bl 0x1d8109dc0
1d2a11bc4	add x0,sp,#0x8
1d2a11bc8	mov v0.16B,v9.16B
1d2a11bcc	bl 0x1d81124f0
1d2a11bd0	add x0,sp,#0x8
1d2a11bd4	mov v0.16B,v8.16B
1d2a11bd8	bl 0x1d81124f0
1d2a11bdc	add x20,sp,#0x8
1d2a11be0	bl 0x1d8109df0
1d2a11be4	ldp x29,x30,[sp, #0x80]
1d2a11be8	ldp x20,x19,[sp, #0x70]
1d2a11bec	ldp x22,x21,[sp, #0x60]
1d2a11bf0	ldp d9,d8,[sp, #0x50]
1d2a11bf4	add sp,sp,#0x90
1d2a11bf8	retab
