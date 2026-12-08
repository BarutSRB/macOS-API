1d2a78594	pacibsp
1d2a78598	sub sp,sp,#0x50
1d2a7859c	stp x20,x19,[sp, #0x30]
1d2a785a0	stp x29,x30,[sp, #0x40]
1d2a785a4	add x29,sp,#0x40
1d2a785a8	adrp x8,0x1ed1a0000
1d2a785ac	ldr x8,[x8, #0x420]
1d2a785b0	ldrb w19,[x20, x8]
1d2a785b4	cmp w19,#0x2
1d2a785b8	b.ne 0x1d2a785e8
1d2a785bc	adrp x8,0x1e8286000
1d2a785c0	add x8,x8,#0xcc0
1d2a785c4	str x8,[sp, #0x20]
1d2a785c8	bl 0x1d2a62834
1d2a785cc	str x0,[sp, #0x28]
1d2a785d0	strb wzr,[sp, #0x8]
1d2a785d4	add x0,sp,#0x8
1d2a785d8	bl 0x1d810bb30
1d2a785dc	mov x19,x0
1d2a785e0	add x0,sp,#0x8
1d2a785e4	bl 0x1d2a26650
1d2a785e8	and w0,w19,#0x1
1d2a785ec	ldp x29,x30,[sp, #0x40]
1d2a785f0	ldp x20,x19,[sp, #0x30]
1d2a785f4	add sp,sp,#0x50
1d2a785f8	retab
