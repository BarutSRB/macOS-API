18b272b98	pacibsp
18b272b9c	stp x22,x21,[sp, #-0x30]!
18b272ba0	stp x20,x19,[sp, #0x10]
18b272ba4	stp x29,x30,[sp, #0x20]
18b272ba8	add x29,sp,#0x20
18b272bac	mov x19,x0
18b272bb0	mov x20,x8
18b272bb4	adrp x0,0x1eb4fa000
18b272bb8	add x0,x0,#0xc48
18b272bbc	adrp x1,0x18b816000
18b272bc0	add x1,x1,#0x780
18b272bc4	bl 0x18b229eac
18b272bc8	ldrsw x8,[x0, #0x30]
18b272bcc	add x21,x20,x8
18b272bd0	mov x0,#0x0
18b272bd4	bl 0x1900f7100
18b272bd8	mov x2,x0
18b272bdc	mov x8,x0
18b272be0	ldr x16,[x8, #-0x8]!
18b272be4	mov x17,x8
18b272be8	movk x17,#0x2e3f, LSL #48
18b272bec	autda x16,x17
18b272bf0	ldr x8,[x16, #0x10]!
18b272bf4	mov x0,x20
18b272bf8	mov x1,x19
18b272bfc	movk x16,#0xe3ba, LSL #48
18b272c00	blraa x8,x16
18b272c04	mov x0,#0x0
18b272c08	bl 0x18b5a9f80
18b272c0c	ldrsw x8,[x0, #0x1c]
18b272c10	add x8,x19,x8
18b272c14	ldr x8,[x8]
18b272c18	str x8,[x21]
18b272c1c	mov x0,#0x0
18b272c20	bl 0x18b44b0e8
18b272c24	mov x1,x0
18b272c28	mov x0,x20
18b272c2c	mov w2,#0xa
18b272c30	ldp x29,x30,[sp, #0x20]
18b272c34	ldp x20,x19,[sp, #0x10]
18b272c38	ldp x22,x21,[sp], #0x30
18b272c3c	autibsp
18b272c40	eor x16,x30,x30, LSL #0x1
18b272c44	tbz x16,#0x3e,0x18b272c4c
18b272c48	brk #0xc471
18b272c4c	b 0x190109c40
