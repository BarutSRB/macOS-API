1829ca3b4	pacibsp
1829ca3b8	sub sp,sp,#0x80
1829ca3bc	stp x24,x23,[sp, #0x40]
1829ca3c0	stp x22,x21,[sp, #0x50]
1829ca3c4	stp x20,x19,[sp, #0x60]
1829ca3c8	stp x29,x30,[sp, #0x70]
1829ca3cc	add x29,sp,#0x70
1829ca3d0	mov x22,x2
1829ca3d4	mov x20,x1
1829ca3d8	mov x21,x0
1829ca3dc	adrp x8,0x1e01cb000
1829ca3e0	ldr x8,[x8, #0xd68]
1829ca3e4	ldr x8,[x8]
1829ca3e8	str x8,[sp, #0x38]
1829ca3ec	bl 0x188076e70
1829ca3f0	mov x19,x0
1829ca3f4	bl 0x1829eb390
1829ca3f8	mov x1,x20
1829ca3fc	mov w2,#0x1
1829ca400	bl 0x1829b9818
1829ca404	cbz x0,0x1829ca490
1829ca408	ldp d0,d1,[x22]
1829ca40c	fcvtzs w22,d0
1829ca410	scvtf d0,w22
1829ca414	fcvtzs w23,d1
1829ca418	scvtf d1,w23
1829ca41c	mov x1,#0x0
1829ca420	mov w2,#0x1
1829ca424	bl 0x1829bb070
1829ca428	mov x0,x21
1829ca42c	bl 0x1826b3590
1829ca430	adrp x8,0x182c55000
1829ca434	ldr d0,[x8, #0x490]
1829ca438	adrp x8,0x1e01cb000
1829ca43c	ldr x8,[x8, #0xf70]
1829ca440	ldr x8,[x8]
1829ca444	str x8,[sp, #0x18]
1829ca448	stp w20,w22,[sp, #0x20]
1829ca44c	str w23,[sp, #0x28]
1829ca450	str d0,[sp]
1829ca454	mov w8,#0x7536
1829ca458	stp wzr,w8,[sp, #0x10]
1829ca45c	stp w0,wzr,[sp, #0x8]
1829ca460	mov x0,sp
1829ca464	bl 0x188078e60
1829ca468	mov x0,sp
1829ca46c	mov w1,#0x1
1829ca470	mov w2,#0x2c
1829ca474	mov w3,#0x0
1829ca478	mov w4,#0x0
1829ca47c	mov w5,#0x0
1829ca480	mov w6,#0x0
1829ca484	bl 0x188076b70
1829ca488	mov x20,x0
1829ca48c	b 0x1829ca4b0
1829ca490	bl 0x182951bf8
1829ca494	adrp x8,0x1ed947000
1829ca498	ldr x21,[x8, #0xf68]
1829ca49c	mov x0,x21
1829ca4a0	mov w1,#0x10
1829ca4a4	bl 0x1880770b0
1829ca4a8	cbnz w0,0x1829ca4ec
1829ca4ac	mov w20,#0x3e8
1829ca4b0	mov x0,x19
1829ca4b4	bl 0x188076e60
1829ca4b8	ldr x8,[sp, #0x38]
1829ca4bc	adrp x9,0x1e01cb000
1829ca4c0	ldr x9,[x9, #0xd68]
1829ca4c4	ldr x9,[x9]
1829ca4c8	cmp x9,x8
1829ca4cc	b.ne 0x1829ca524
1829ca4d0	mov x0,x20
1829ca4d4	ldp x29,x30,[sp, #0x70]
1829ca4d8	ldp x20,x19,[sp, #0x60]
1829ca4dc	ldp x22,x21,[sp, #0x50]
1829ca4e0	ldp x24,x23,[sp, #0x40]
1829ca4e4	add sp,sp,#0x80
1829ca4e8	retab
1829ca4ec	adrp x8,0x182c55000
1829ca4f0	ldr d0,[x8, #0x280]
1829ca4f4	str s0,[sp]
1829ca4f8	str w20,[sp, #0x4]
1829ca4fc	adrp x0,0x1826af000
1829ca500	add x0,x0,#0x0
1829ca504	adrp x3,0x182cf7000
1829ca508	add x3,x3,#0x2b6
1829ca50c	mov x4,sp
1829ca510	mov x1,x21
1829ca514	mov w2,#0x10
1829ca518	mov w5,#0x8
1829ca51c	bl 0x188075f50
1829ca520	b 0x1829ca4ac
1829ca524	bl 0x18806c140
