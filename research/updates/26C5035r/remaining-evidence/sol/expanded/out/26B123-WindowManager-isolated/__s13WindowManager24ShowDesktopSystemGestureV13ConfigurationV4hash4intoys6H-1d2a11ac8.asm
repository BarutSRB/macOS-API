1d2a11ac8	pacibsp
1d2a11acc	stp d9,d8,[sp, #-0x30]!
1d2a11ad0	stp x20,x19,[sp, #0x10]
1d2a11ad4	stp x29,x30,[sp, #0x20]
1d2a11ad8	add x29,sp,#0x20
1d2a11adc	mov x19,x20
1d2a11ae0	mov x20,x0
1d2a11ae4	mov x0,#0x0
1d2a11ae8	bl 0x1d8109db0
1d2a11aec	ldrb w0,[x19]
1d2a11af0	bl 0x1d8109db0
1d2a11af4	ldrb w8,[x19, #0x18]
1d2a11af8	cmp w8,#0x1
1d2a11afc	b.ne 0x1d2a11b18
1d2a11b00	mov w0,#0x0
1d2a11b04	bl 0x1d8109dc0
1d2a11b08	ldp x29,x30,[sp, #0x20]
1d2a11b0c	ldp x20,x19,[sp, #0x10]
1d2a11b10	ldp d9,d8,[sp], #0x30
1d2a11b14	retab
1d2a11b18	ldp d9,d8,[x19, #0x8]
1d2a11b1c	mov w0,#0x1
1d2a11b20	bl 0x1d8109dc0
1d2a11b24	mov x0,x20
1d2a11b28	mov v0.16B,v9.16B
1d2a11b2c	bl 0x1d81124f0
1d2a11b30	mov x0,x20
1d2a11b34	mov v0.16B,v8.16B
1d2a11b38	ldp x29,x30,[sp, #0x20]
1d2a11b3c	ldp x20,x19,[sp, #0x10]
1d2a11b40	ldp d9,d8,[sp], #0x30
1d2a11b44	autibsp
1d2a11b48	eor x16,x30,x30, LSL #0x1
1d2a11b4c	tbz x16,#0x3e,0x1d2a11b54
1d2a11b50	brk #0xc471
1d2a11b54	b 0x1d81124f0
