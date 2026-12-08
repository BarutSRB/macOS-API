1d3128b8c	pacibsp
1d3128b90	stp x20,x19,[sp, #-0x20]!
1d3128b94	stp x29,x30,[sp, #0x10]
1d3128b98	add x29,sp,#0x10
1d3128b9c	mov x19,x0
1d3128ba0	adrp x8,0x1ed256000
1d3128ba4	ldr x8,[x8, #0x5b0]
1d3128ba8	add x9,x0,x8
1d3128bac	ldr x0,[x9, #0x8]
1d3128bb0	bl 0x1d80ea220
1d3128bb4	bl 0x1d3129e34
1d3128bb8	ldr x0,[x19, x8#0x0]
1d3128bbc	bl 0x1d80e9d20
1d3128bc0	adrp x8,0x1ed273000
1d3128bc4	ldr x8,[x8, #0xcf8]
1d3128bc8	add x20,x19,x8
1d3128bcc	mov x0,#0x0
1d3128bd0	bl 0x1d80e8020
1d3128bd4	bl 0x1d311d83c
1d3128bd8	movk x17,#0x2e3f, LSL #48
1d3128bdc	autda x16,x17
1d3128be0	ldr x8,[x16, #0x8]!
1d3128be4	mov x0,x20
1d3128be8	movk x16,#0x4f8, LSL #48
1d3128bec	blraa x8,x16
1d3128bf0	adrp x8,0x1ed273000
1d3128bf4	ldr x8,[x8, #0xd00]
1d3128bf8	ldr x0,[x19, x8#0x0]
1d3128bfc	ldp x29,x30,[sp, #0x10]
1d3128c00	ldp x20,x19,[sp], #0x20
1d3128c04	autibsp
1d3128c08	eor x16,x30,x30, LSL #0x1
1d3128c0c	tbz x16,#0x3e,0x1d3128c14
1d3128c10	brk #0xc471
1d3128c14	b 0x1d80ea220
