182a7b358	pacibsp
182a7b35c	sub sp,sp,#0x70
182a7b360	stp x24,x23,[sp, #0x30]
182a7b364	stp x22,x21,[sp, #0x40]
182a7b368	stp x20,x19,[sp, #0x50]
182a7b36c	stp x29,x30,[sp, #0x60]
182a7b370	add x29,sp,#0x60
182a7b374	mov x21,x4
182a7b378	mov x22,x3
182a7b37c	mov x23,x2
182a7b380	mov x20,x0
182a7b384	adrp x8,0x1e01cb000
182a7b388	ldr x8,[x8, #0xd68]
182a7b38c	ldr x8,[x8]
182a7b390	str x8,[sp, #0x28]
182a7b394	mov x0,x1
182a7b398	bl 0x182a12634
182a7b39c	mov x19,x0
182a7b3a0	cbz x0,0x182a7b3ec
182a7b3a4	mov x0,x20
182a7b3a8	mov x1,x23
182a7b3ac	mov x2,x19
182a7b3b0	mov w3,#0x0
182a7b3b4	mov x4,x22
182a7b3b8	bl 0x18288558c
182a7b3bc	tbnz w0,#0x0,0x182a7b3ec
182a7b3c0	cbz w21,0x182a7b3e8
182a7b3c4	ldr w8,[x19, #0x8dc]
182a7b3c8	cmp w8,#0x2
182a7b3cc	b.ne 0x182a7b3e8
182a7b3d0	add x8,sp,#0x8
182a7b3d4	mov x0,x20
182a7b3d8	bl 0x1828f4e8c
182a7b3dc	add x0,sp,#0x8
182a7b3e0	bl 0x182736b98
182a7b3e4	tbnz w0,#0x0,0x182a7b3ec
182a7b3e8	mov x19,#0x0
182a7b3ec	ldr x8,[sp, #0x28]
182a7b3f0	adrp x9,0x1e01cb000
182a7b3f4	ldr x9,[x9, #0xd68]
182a7b3f8	ldr x9,[x9]
182a7b3fc	cmp x9,x8
182a7b400	b.ne 0x182a7b420
182a7b404	mov x0,x19
182a7b408	ldp x29,x30,[sp, #0x60]
182a7b40c	ldp x20,x19,[sp, #0x50]
182a7b410	ldp x22,x21,[sp, #0x40]
182a7b414	ldp x24,x23,[sp, #0x30]
182a7b418	add sp,sp,#0x70
182a7b41c	retab
182a7b420	bl 0x18806c140
