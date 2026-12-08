187fad984	pacibsp
187fad988	sub sp,sp,#0x80
187fad98c	stp d9,d8,[sp, #0x40]
187fad990	stp x22,x21,[sp, #0x50]
187fad994	stp x20,x19,[sp, #0x60]
187fad998	stp x29,x30,[sp, #0x70]
187fad99c	add x29,sp,#0x70
187fad9a0	mov x21,x3
187fad9a4	mov v8.16B,v1.16B
187fad9a8	mov v9.16B,v0.16B
187fad9ac	mov x20,x0
187fad9b0	mov x0,x2
187fad9b4	bl 0x18806eae0
187fad9b8	mov x19,x0
187fad9bc	adrp x8,0x1ed9af000
187fad9c0	ldr x8,[x8, #0xd30]
187fad9c4	cmn x8,#0x1
187fad9c8	b.ne 0x187fadae0
187fad9cc	adrp x8,0x1e0191000
187fad9d0	ldr x0,[x8, #0xad8]
187fad9d4	bl 0x18800eca0
187fad9d8	tbnz w0,#0x0,0x187fada30
187fad9dc	adrp x8,0x1ed9af000
187fad9e0	ldr x22,[x8, #0xd28]
187fad9e4	mov x0,x22
187fad9e8	mov w1,#0x11
187fad9ec	bl 0x1880770b0
187fad9f0	cbz w0,0x187fada30
187fad9f4	adrp x8,0x187fc2000
187fad9f8	ldr d0,[x8, #0xf78]
187fad9fc	str s0,[sp, #0x30]
187fada00	adrp x8,0x187fc3000
187fada04	add x8,x8,#0x577
187fada08	stur x8,[sp, #0x34]
187fada0c	adrp x0,0x187faa000
187fada10	add x0,x0,#0x0
187fada14	adrp x3,0x187fc4000
187fada18	add x3,x3,#0x76d
187fada1c	add x4,sp,#0x30
187fada20	mov x1,x22
187fada24	mov w2,#0x11
187fada28	mov w5,#0xc
187fada2c	bl 0x188075f70
187fada30	adrp x8,0x1e0716000
187fada34	ldr x0,[x8, #0x1c0]
187fada38	bl 0x188076e30
187fada3c	mov x2,x19
187fada40	mov v0.16B,v9.16B
187fada44	mov v1.16B,v8.16B
187fada48	mov x3,x21
187fada4c	bl 0x188064bc0
187fada50	mov x8,sp
187fada54	ldr x21,[x20, #0x8]
187fada58	adrp x16,0x1e01eb000
187fada5c	ldr x16,[x16, #0x5a8]
187fada60	mov x17,x8
187fada64	movk x17,#0x6ae1, LSL #48
187fada68	pacda x16,x17
187fada6c	str x16,[sp]
187fada70	adrp x9,0x187fc2000
187fada74	ldr d0,[x9, #0xf80]
187fada78	str d0,[sp, #0x8]
187fada7c	add x8,x8,#0x10
187fada80	adrp x16,0x187fad000
187fada84	add x16,x16,#0xaf8
187fada88	pacia x16,x8
187fada8c	adrp x8,0x1e274b000
187fada90	add x8,x8,#0x80
187fada94	stp x16,x8,[sp, #0x10]
187fada98	stp x20,x0,[sp, #0x20]
187fada9c	bl 0x18806eae0
187fadaa0	mov x20,x0
187fadaa4	mov x1,sp
187fadaa8	mov x0,x21
187fadaac	bl 0x1880766d0
187fadab0	ldr x0,[sp, #0x28]
187fadab4	bl 0x18806ead0
187fadab8	mov x0,x20
187fadabc	bl 0x18806ead0
187fadac0	mov x0,x19
187fadac4	bl 0x18806ead0
187fadac8	ldp x29,x30,[sp, #0x70]
187fadacc	ldp x20,x19,[sp, #0x60]
187fadad0	ldp x22,x21,[sp, #0x50]
187fadad4	ldp d9,d8,[sp, #0x40]
187fadad8	add sp,sp,#0x80
187fadadc	retab
187fadae0	bl 0x187fbffac
187fadae4	adrp x8,0x1e0191000
187fadae8	ldr x0,[x8, #0xad8]
187fadaec	bl 0x18800eca0
187fadaf0	tbz w0,#0x0,0x187fad9dc
187fadaf4	b 0x187fada30
