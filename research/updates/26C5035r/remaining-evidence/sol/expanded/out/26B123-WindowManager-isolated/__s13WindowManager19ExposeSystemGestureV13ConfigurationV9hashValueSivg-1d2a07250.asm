1d2a07250	pacibsp
1d2a07254	sub sp,sp,#0xa0
1d2a07258	stp d9,d8,[sp, #0x50]
1d2a0725c	stp x24,x23,[sp, #0x60]
1d2a07260	stp x22,x21,[sp, #0x70]
1d2a07264	stp x20,x19,[sp, #0x80]
1d2a07268	stp x29,x30,[sp, #0x90]
1d2a0726c	add x29,sp,#0x90
1d2a07270	ldrb w21,[x20]
1d2a07274	ldr x19,[x20, #0x8]
1d2a07278	ldrb w23,[x20, #0x10]
1d2a0727c	ldp d9,d8,[x20, #0x18]
1d2a07280	ldrb w22,[x20, #0x28]
1d2a07284	add x8,sp,#0x8
1d2a07288	mov x0,#0x0
1d2a0728c	bl 0x1d8109da0
1d2a07290	add x20,sp,#0x8
1d2a07294	mov x0,#0x0
1d2a07298	bl 0x1d8109db0
1d2a0729c	add x20,sp,#0x8
1d2a072a0	mov x0,x21
1d2a072a4	bl 0x1d8109db0
1d2a072a8	add x20,sp,#0x8
1d2a072ac	cmp w23,#0x1
1d2a072b0	b.ne 0x1d2a072c0
1d2a072b4	mov w0,#0x0
1d2a072b8	bl 0x1d8109dc0
1d2a072bc	b 0x1d2a072d4
1d2a072c0	mov w0,#0x1
1d2a072c4	bl 0x1d8109dc0
1d2a072c8	add x20,sp,#0x8
1d2a072cc	mov x0,x19
1d2a072d0	bl 0x1d8109db0
1d2a072d4	add x20,sp,#0x8
1d2a072d8	cmp w22,#0x1
1d2a072dc	b.ne 0x1d2a072ec
1d2a072e0	mov w0,#0x0
1d2a072e4	bl 0x1d8109dc0
1d2a072e8	b 0x1d2a0730c
1d2a072ec	mov w0,#0x1
1d2a072f0	bl 0x1d8109dc0
1d2a072f4	add x0,sp,#0x8
1d2a072f8	mov v0.16B,v9.16B
1d2a072fc	bl 0x1d81124f0
1d2a07300	add x0,sp,#0x8
1d2a07304	mov v0.16B,v8.16B
1d2a07308	bl 0x1d81124f0
1d2a0730c	add x20,sp,#0x8
1d2a07310	bl 0x1d8109df0
1d2a07314	ldp x29,x30,[sp, #0x90]
1d2a07318	ldp x20,x19,[sp, #0x80]
1d2a0731c	ldp x22,x21,[sp, #0x70]
1d2a07320	ldp x24,x23,[sp, #0x60]
1d2a07324	ldp d9,d8,[sp, #0x50]
1d2a07328	add sp,sp,#0xa0
1d2a0732c	retab
