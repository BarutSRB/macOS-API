182b6c348	pacibsp
182b6c34c	stp x22,x21,[sp, #-0x30]!
182b6c350	stp x20,x19,[sp, #0x10]
182b6c354	stp x29,x30,[sp, #0x20]
182b6c358	add x29,sp,#0x20
182b6c35c	mov x19,x1
182b6c360	ldr w8,[x0]
182b6c364	tbnz w8,#0x1f,0x182b6c3d4
182b6c368	ldr w8,[x0, #0x4]
182b6c36c	cmp w8,#0x24
182b6c370	b.ne 0x182b6c3d4
182b6c374	ldr w8,[x0, #0xc]
182b6c378	ldr w20,[x0, #0x20]
182b6c37c	mov x0,x8
182b6c380	bl 0x1828f1a04
182b6c384	mov x21,x0
182b6c388	mov x0,x20
182b6c38c	bl 0x182a12634
182b6c390	cbz x0,0x182b6c3cc
182b6c394	mov x20,x0
182b6c398	ldr w8,[x0, #0x8dc]
182b6c39c	sub w8,w8,#0x1
182b6c3a0	cmp w8,#0x2
182b6c3a4	b.cc 0x182b6c3f0
182b6c3a8	adrp x3,0x182ca9000
182b6c3ac	add x3,x3,#0xc2c
182b6c3b0	mov x0,x21
182b6c3b4	mov x1,x20
182b6c3b8	mov w2,#0x10000
182b6c3bc	mov w4,#0x1
182b6c3c0	mov w5,#0x11
182b6c3c4	bl 0x182885668
182b6c3c8	cbz w0,0x182b6c3f0
182b6c3cc	mov w8,#0x0
182b6c3d0	b 0x182b6c3f8
182b6c3d4	mov w8,#0xfffffed0
182b6c3d8	str w8,[x19, #0x20]
182b6c3dc	adrp x8,0x1e01cb000
182b6c3e0	ldr x8,[x8, #0xf70]
182b6c3e4	ldr x8,[x8]
182b6c3e8	str x8,[x19, #0x18]
182b6c3ec	b 0x182b6c418
182b6c3f0	ldrb w8,[x20, #0x976]
182b6c3f4	ubfx w8,w8,#0x2,#0x1
182b6c3f8	strb w8,[x19, #0x24]
182b6c3fc	str wzr,[x19, #0x20]
182b6c400	adrp x8,0x1e01cb000
182b6c404	ldr x8,[x8, #0xf70]
182b6c408	ldr x8,[x8]
182b6c40c	str x8,[x19, #0x18]
182b6c410	mov w8,#0x28
182b6c414	str w8,[x19, #0x4]
182b6c418	ldp x29,x30,[sp, #0x20]
182b6c41c	ldp x20,x19,[sp, #0x10]
182b6c420	ldp x22,x21,[sp], #0x30
182b6c424	retab
