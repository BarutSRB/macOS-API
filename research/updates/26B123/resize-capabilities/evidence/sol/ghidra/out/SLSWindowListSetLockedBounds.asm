1829b5a9c	pacibsp
1829b5aa0	stp d13,d12,[sp, #-0x80]!
1829b5aa4	stp d11,d10,[sp, #0x10]
1829b5aa8	stp d9,d8,[sp, #0x20]
1829b5aac	stp x26,x25,[sp, #0x30]
1829b5ab0	stp x24,x23,[sp, #0x40]
1829b5ab4	stp x22,x21,[sp, #0x50]
1829b5ab8	stp x20,x19,[sp, #0x60]
1829b5abc	stp x29,x30,[sp, #0x70]
1829b5ac0	add x29,sp,#0x70
1829b5ac4	mov x21,x3
1829b5ac8	mov x23,x2
1829b5acc	mov x20,x1
1829b5ad0	mov x22,x0
1829b5ad4	ubfiz x0,x21,#0x5,#0x20
1829b5ad8	mov x1,#0xb150
1829b5adc	movk x1,#0xe0ea, LSL #16
1829b5ae0	movk x1,#0x40, LSL #32
1829b5ae4	movk x1,#0x100, LSL #48
1829b5ae8	bl 0x18806c4f0
1829b5aec	mov x19,x0
1829b5af0	cbz w21,0x1829b5ba0
1829b5af4	mov x24,#0x0
1829b5af8	mov w25,w21
1829b5afc	movi v12.2D,#0x0
1829b5b00	mov x8,#0x7ff0000000000000
1829b5b04	fmov d13,x8
1829b5b08	add x26,x19,x24, LSL #0x5
1829b5b0c	add x8,x23,x24, LSL #0x5
1829b5b10	ldp d8,d9,[x8]
1829b5b14	ldp d10,d11,[x8, #0x10]
1829b5b18	mov v0.16B,v8.16B
1829b5b1c	mov v1.16B,v9.16B
1829b5b20	mov v2.16B,v10.16B
1829b5b24	mov v3.16B,v11.16B
1829b5b28	bl 0x18807eea0
1829b5b2c	tbz w0,#0x0,0x1829b5b48
1829b5b30	mov x8,#0x7ff0000000000000
1829b5b34	fmov d0,x8
1829b5b38	mov v3.16B,v0.16B
1829b5b3c	movi v1.2D,#0x0
1829b5b40	movi v2.2D,#0x0
1829b5b44	b 0x1829b5b70
1829b5b48	mov v0.16B,v8.16B
1829b5b4c	mov v1.16B,v9.16B
1829b5b50	mov v2.16B,v10.16B
1829b5b54	mov v3.16B,v11.16B
1829b5b58	bl 0x18807ee90
1829b5b5c	cmp w0,#0x0
1829b5b60	fcsel d0,d12,d8,ne
1829b5b64	fcsel d3,d12,d9,ne
1829b5b68	fcsel d1,d13,d10,ne
1829b5b6c	fcsel d2,d13,d11,ne
1829b5b70	stp d0,d3,[x26]
1829b5b74	add x24,x24,#0x1
1829b5b78	stp d1,d2,[x26, #0x10]
1829b5b7c	subs x25,x25,#0x1
1829b5b80	b.ne 0x1829b5b08
1829b5b84	mov x0,x22
1829b5b88	bl 0x1826974b0
1829b5b8c	mov x1,x20
1829b5b90	mov x2,x21
1829b5b94	mov x3,x19
1829b5b98	mov x4,x21
1829b5b9c	b 0x1829b5bb8
1829b5ba0	mov x0,x22
1829b5ba4	bl 0x1826974b0
1829b5ba8	mov x1,x20
1829b5bac	mov w2,#0x0
1829b5bb0	mov x3,x19
1829b5bb4	mov w4,#0x0
1829b5bb8	bl 0x182b2f2e4
1829b5bbc	mov x0,x19
1829b5bc0	ldp x29,x30,[sp, #0x70]
1829b5bc4	ldp x20,x19,[sp, #0x60]
1829b5bc8	ldp x22,x21,[sp, #0x50]
1829b5bcc	ldp x24,x23,[sp, #0x40]
1829b5bd0	ldp x26,x25,[sp, #0x30]
1829b5bd4	ldp d9,d8,[sp, #0x20]
1829b5bd8	ldp d11,d10,[sp, #0x10]
1829b5bdc	ldp d13,d12,[sp], #0x80
1829b5be0	autibsp
1829b5be4	eor x16,x30,x30, LSL #0x1
1829b5be8	tbz x16,#0x3e,0x1829b5bf0
1829b5bec	brk #0xc471
1829b5bf0	b 0x18806c3d0
