18e19e654	pacibsp
18e19e658	sub sp,sp,#0x40
18e19e65c	stp x20,x19,[sp, #0x20]
18e19e660	stp x29,x30,[sp, #0x30]
18e19e664	add x29,sp,#0x30
18e19e668	mov x20,x1
18e19e66c	mov x19,x0
18e19e670	bl 0x18dfd1758
18e19e674	mov w8,#0x15
18e19e678	strb w8,[x0, #0xc]
18e19e67c	adrp x8,0x1ed9f3000
18e19e680	ldr w9,[x8, #0x35c]
18e19e684	add w9,w9,#0x1
18e19e688	str w9,[x8, #0x35c]
18e19e68c	adrp x16,0x1e2cf9000
18e19e690	add x16,x16,#0x7c8
18e19e694	add x16,x16,#0x10
18e19e698	mov x17,x0
18e19e69c	movk x17,#0x660e, LSL #48
18e19e6a0	pacda x16,x17
18e19e6a4	str x16,[x0]
18e19e6a8	mov x0,x20
18e19e6ac	bl 0x18e1429b8
18e19e6b0	cmp w0,#0x3
18e19e6b4	b.cc 0x18e19e6e0
18e19e6b8	mov w8,#0x3
18e19e6bc	stp x0,x8,[sp, #0x8]
18e19e6c0	adrp x8,0x18e289000
18e19e6c4	add x8,x8,#0x750
18e19e6c8	str x8,[sp]
18e19e6cc	adrp x1,0x18e289000
18e19e6d0	add x1,x1,#0x730
18e19e6d4	mov x0,x20
18e19e6d8	bl 0x18e142700
18e19e6dc	mov w0,#0x0
18e19e6e0	strb w0,[x19, #0x10]
18e19e6e4	mov x0,x20
18e19e6e8	bl 0x18e1423ac
18e19e6ec	str w0,[x19, #0x14]
18e19e6f0	mov x0,x20
18e19e6f4	bl 0x18e1423ac
18e19e6f8	str w0,[x19, #0x18]
18e19e6fc	adrp x1,0x18e287000
18e19e700	add x1,x1,#0xef4
18e19e704	mov x0,x20
18e19e708	mov w2,#0x120
18e19e70c	bl 0x18e142c2c
18e19e710	mov x0,x19
18e19e714	ldp x29,x30,[sp, #0x30]
18e19e718	ldp x20,x19,[sp, #0x20]
18e19e71c	add sp,sp,#0x40
18e19e720	retab
