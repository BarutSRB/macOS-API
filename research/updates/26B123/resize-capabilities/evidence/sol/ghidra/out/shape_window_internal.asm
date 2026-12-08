1829ac464	pacibsp
1829ac468	sub sp,sp,#0xc0
1829ac46c	stp d9,d8,[sp, #0x50]
1829ac470	stp x28,x27,[sp, #0x60]
1829ac474	stp x26,x25,[sp, #0x70]
1829ac478	stp x24,x23,[sp, #0x80]
1829ac47c	stp x22,x21,[sp, #0x90]
1829ac480	stp x20,x19,[sp, #0xa0]
1829ac484	stp x29,x30,[sp, #0xb0]
1829ac488	add x29,sp,#0xb0
1829ac48c	mov x23,x5
1829ac490	mov x22,x4
1829ac494	mov x20,x3
1829ac498	mov x25,x2
1829ac49c	mov x24,x1
1829ac4a0	mov v8.16B,v1.16B
1829ac4a4	mov v9.16B,v0.16B
1829ac4a8	mov x21,x0
1829ac4ac	adrp x8,0x1e01cc000
1829ac4b0	ldr x8,[x8, #0x7f0]
1829ac4b4	ldr x8,[x8]
1829ac4b8	str x8,[sp, #0x48]
1829ac4bc	bl 0x188076e60
1829ac4c0	mov x19,x0
1829ac4c4	bl 0x1829c81e4
1829ac4c8	mov x1,x21
1829ac4cc	mov w2,#0x1
1829ac4d0	bl 0x182996a38
1829ac4d4	cbz x0,0x1829ac570
1829ac4d8	mov x27,x0
1829ac4dc	fcvt d0,s9
1829ac4e0	fcvt d1,s8
1829ac4e4	mov x0,x24
1829ac4e8	bl 0x18807eff0
1829ac4ec	mov x26,x0
1829ac4f0	add x8,sp,#0x8
1829ac4f4	adrp x16,0x1e01cc000
1829ac4f8	ldr x16,[x16, #0x7d0]
1829ac4fc	mov x17,x8
1829ac500	movk x17,#0x6ae1, LSL #48
1829ac504	pacda x16,x17
1829ac508	str x16,[sp, #0x8]
1829ac50c	adrp x9,0x182c2b000
1829ac510	ldr d0,[x9, #0x108]
1829ac514	str d0,[sp, #0x10]
1829ac518	add x8,x8,#0x10
1829ac51c	adrp x16,0x182997000
1829ac520	add x16,x16,#0x6c8
1829ac524	pacia x16,x8
1829ac528	adrp x8,0x1e023c000
1829ac52c	add x8,x8,#0xf48
1829ac530	stp x16,x8,[sp, #0x18]
1829ac534	stp x25,x27,[sp, #0x28]
1829ac538	strb w23,[sp, #0x44]
1829ac53c	str x24,[sp, #0x38]
1829ac540	str w22,[sp, #0x40]
1829ac544	add x1,sp,#0x8
1829ac548	bl 0x182a2c2f0
1829ac54c	cbz x26,0x1829ac558
1829ac550	mov x0,x26
1829ac554	bl 0x188073780
1829ac558	cbz x20,0x1829ac574
1829ac55c	mov x1,x21
1829ac560	mov x2,x20
1829ac564	bl 0x1829a67d4
1829ac568	mov w20,#0x0
1829ac56c	b 0x1829ac574
1829ac570	mov w20,#0x3e8
1829ac574	mov x0,x19
1829ac578	bl 0x188076e50
1829ac57c	ldr x8,[sp, #0x48]
1829ac580	adrp x9,0x1e01cc000
1829ac584	ldr x9,[x9, #0x7f0]
1829ac588	ldr x9,[x9]
1829ac58c	cmp x9,x8
1829ac590	b.ne 0x1829ac5bc
1829ac594	mov x0,x20
1829ac598	ldp x29,x30,[sp, #0xb0]
1829ac59c	ldp x20,x19,[sp, #0xa0]
1829ac5a0	ldp x22,x21,[sp, #0x90]
1829ac5a4	ldp x24,x23,[sp, #0x80]
1829ac5a8	ldp x26,x25,[sp, #0x70]
1829ac5ac	ldp x28,x27,[sp, #0x60]
1829ac5b0	ldp d9,d8,[sp, #0x50]
1829ac5b4	add sp,sp,#0xc0
1829ac5b8	retab
1829ac5bc	bl 0x18806c140
