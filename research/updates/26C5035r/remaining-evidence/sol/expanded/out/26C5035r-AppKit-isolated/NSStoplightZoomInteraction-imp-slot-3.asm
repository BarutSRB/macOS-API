18b21a22c	pacibsp
18b21a230	stp x20,x19,[sp, #-0x20]!
18b21a234	stp x29,x30,[sp, #0x10]
18b21a238	add x29,sp,#0x10
18b21a23c	mov x19,x0
18b21a240	adrp x8,0x1eb4c9000
18b21a244	ldr x8,[x8, #0x7c0]
18b21a248	ldr x0,[x0, x8#0x0]
18b21a24c	bl 0x190108f10
18b21a250	adrp x8,0x1eb4c9000
18b21a254	ldr x8,[x8, #0x7c8]
18b21a258	ldr x0,[x19, x8#0x0]
18b21a25c	ldp x29,x30,[sp, #0x10]
18b21a260	ldp x20,x19,[sp], #0x20
18b21a264	autibsp
18b21a268	eor x16,x30,x30, LSL #0x1
18b21a26c	tbz x16,#0x3e,0x18b21a274
18b21a270	brk #0xc471
18b21a274	b 0x190108f10
