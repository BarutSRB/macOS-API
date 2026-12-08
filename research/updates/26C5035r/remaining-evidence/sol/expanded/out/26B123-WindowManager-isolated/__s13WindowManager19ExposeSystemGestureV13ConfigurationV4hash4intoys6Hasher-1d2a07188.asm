1d2a07188	pacibsp
1d2a0718c	stp d9,d8,[sp, #-0x40]!
1d2a07190	stp x22,x21,[sp, #0x10]
1d2a07194	stp x20,x19,[sp, #0x20]
1d2a07198	stp x29,x30,[sp, #0x30]
1d2a0719c	add x29,sp,#0x30
1d2a071a0	mov x19,x20
1d2a071a4	mov x20,x0
1d2a071a8	mov x0,#0x0
1d2a071ac	bl 0x1d8109db0
1d2a071b0	ldrb w0,[x19]
1d2a071b4	bl 0x1d8109db0
1d2a071b8	ldrb w8,[x19, #0x10]
1d2a071bc	cmp w8,#0x1
1d2a071c0	b.ne 0x1d2a071d0
1d2a071c4	mov w0,#0x0
1d2a071c8	bl 0x1d8109dc0
1d2a071cc	b 0x1d2a071e4
1d2a071d0	ldr x21,[x19, #0x8]
1d2a071d4	mov w0,#0x1
1d2a071d8	bl 0x1d8109dc0
1d2a071dc	mov x0,x21
1d2a071e0	bl 0x1d8109db0
1d2a071e4	ldrb w8,[x19, #0x28]
1d2a071e8	cmp w8,#0x1
1d2a071ec	b.ne 0x1d2a0720c
1d2a071f0	mov w0,#0x0
1d2a071f4	bl 0x1d8109dc0
1d2a071f8	ldp x29,x30,[sp, #0x30]
1d2a071fc	ldp x20,x19,[sp, #0x20]
1d2a07200	ldp x22,x21,[sp, #0x10]
1d2a07204	ldp d9,d8,[sp], #0x40
1d2a07208	retab
1d2a0720c	ldp d9,d8,[x19, #0x18]
1d2a07210	mov w0,#0x1
1d2a07214	bl 0x1d8109dc0
1d2a07218	mov x0,x20
1d2a0721c	mov v0.16B,v9.16B
1d2a07220	bl 0x1d81124f0
1d2a07224	mov x0,x20
1d2a07228	mov v0.16B,v8.16B
1d2a0722c	ldp x29,x30,[sp, #0x30]
1d2a07230	ldp x20,x19,[sp, #0x20]
1d2a07234	ldp x22,x21,[sp, #0x10]
1d2a07238	ldp d9,d8,[sp], #0x40
1d2a0723c	autibsp
1d2a07240	eor x16,x30,x30, LSL #0x1
1d2a07244	tbz x16,#0x3e,0x1d2a0724c
1d2a07248	brk #0xc471
1d2a0724c	b 0x1d81124f0
