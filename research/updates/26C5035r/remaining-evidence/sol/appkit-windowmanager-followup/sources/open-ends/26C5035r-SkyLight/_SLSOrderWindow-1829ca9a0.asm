1829ca9a0	pacibsp
1829ca9a4	sub sp,sp,#0x30
1829ca9a8	stp x29,x30,[sp, #0x20]
1829ca9ac	add x29,sp,#0x20
1829ca9b0	adrp x8,0x1e01cb000
1829ca9b4	ldr x8,[x8, #0xd68]
1829ca9b8	ldr x8,[x8]
1829ca9bc	stur x8,[x29, #-0x8]
1829ca9c0	stur w1,[x29, #-0xc]
1829ca9c4	stp w3,w2,[sp, #0xc]
1829ca9c8	sub x1,x29,#0xc
1829ca9cc	add x2,sp,#0x10
1829ca9d0	add x3,sp,#0xc
1829ca9d4	mov w4,#0x1
1829ca9d8	bl 0x1829ca6bc
1829ca9dc	adrp x8,0x1e01cb000
1829ca9e0	ldr x8,[x8, #0xd68]
1829ca9e4	ldr x8,[x8]
1829ca9e8	ldur x9,[x29, #-0x8]
1829ca9ec	cmp x8,x9
1829ca9f0	b.ne 0x1829caa00
1829ca9f4	ldp x29,x30,[sp, #0x20]
1829ca9f8	add sp,sp,#0x30
1829ca9fc	retab
1829caa00	bl 0x18806c140
