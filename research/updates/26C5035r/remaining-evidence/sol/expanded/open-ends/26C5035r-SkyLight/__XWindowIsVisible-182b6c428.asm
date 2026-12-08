182b6c428	pacibsp
182b6c42c	stp x22,x21,[sp, #-0x30]!
182b6c430	stp x20,x19,[sp, #0x10]
182b6c434	stp x29,x30,[sp, #0x20]
182b6c438	add x29,sp,#0x20
182b6c43c	mov x19,x1
182b6c440	ldr w8,[x0]
182b6c444	tbnz w8,#0x1f,0x182b6c4a8
182b6c448	ldr w8,[x0, #0x4]
182b6c44c	cmp w8,#0x24
182b6c450	b.ne 0x182b6c4a8
182b6c454	ldr w21,[x0, #0xc]
182b6c458	ldr w0,[x0, #0x20]
182b6c45c	bl 0x182a12634
182b6c460	cbz x0,0x182b6c4a0
182b6c464	mov x20,x0
182b6c468	mov x0,x21
182b6c46c	bl 0x1828f1a04
182b6c470	ldr w8,[x20, #0x8dc]
182b6c474	sub w8,w8,#0x1
182b6c478	cmp w8,#0x2
182b6c47c	b.cc 0x182b6c4c4
182b6c480	adrp x3,0x182ca9000
182b6c484	add x3,x3,#0xc42
182b6c488	mov x1,x20
182b6c48c	mov w2,#0x10000
182b6c490	mov w4,#0x1
182b6c494	mov w5,#0x1
182b6c498	bl 0x182885668
182b6c49c	cbz w0,0x182b6c4c4
182b6c4a0	mov w8,#0x0
182b6c4a4	b 0x182b6c4cc
182b6c4a8	mov w8,#0xfffffed0
182b6c4ac	str w8,[x19, #0x20]
182b6c4b0	adrp x8,0x1e01cb000
182b6c4b4	ldr x8,[x8, #0xf70]
182b6c4b8	ldr x8,[x8]
182b6c4bc	str x8,[x19, #0x18]
182b6c4c0	b 0x182b6c4ec
182b6c4c4	ldrb w8,[x20, #0x977]
182b6c4c8	ubfx w8,w8,#0x6,#0x1
182b6c4cc	strb w8,[x19, #0x24]
182b6c4d0	str wzr,[x19, #0x20]
182b6c4d4	adrp x8,0x1e01cb000
182b6c4d8	ldr x8,[x8, #0xf70]
182b6c4dc	ldr x8,[x8]
182b6c4e0	str x8,[x19, #0x18]
182b6c4e4	mov w8,#0x28
182b6c4e8	str w8,[x19, #0x4]
182b6c4ec	ldp x29,x30,[sp, #0x20]
182b6c4f0	ldp x20,x19,[sp, #0x10]
182b6c4f4	ldp x22,x21,[sp], #0x30
182b6c4f8	retab
