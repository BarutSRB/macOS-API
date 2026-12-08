18273abac	pacibsp
18273abb0	sub sp,sp,#0x50
18273abb4	stp x20,x19,[sp, #0x30]
18273abb8	stp x29,x30,[sp, #0x40]
18273abbc	add x29,sp,#0x40
18273abc0	mov x19,x1
18273abc4	mov x20,x0
18273abc8	adrp x8,0x1e01cc000
18273abcc	ldr x8,[x8, #0x7f0]
18273abd0	ldr x8,[x8]
18273abd4	stur x8,[x29, #-0x18]
18273abd8	movi v1.2D,#0x0
18273abdc	bl 0x18273ac60
18273abe0	mov x8,sp
18273abe4	adrp x16,0x1e01cc000
18273abe8	ldr x16,[x16, #0x7d0]
18273abec	mov x17,x8
18273abf0	movk x17,#0x6ae1, LSL #48
18273abf4	pacda x16,x17
18273abf8	str x16,[sp]
18273abfc	adrp x9,0x182c2b000
18273ac00	ldr d0,[x9, #0x108]
18273ac04	str d0,[sp, #0x8]
18273ac08	add x8,x8,#0x10
18273ac0c	adrp x16,0x18273a000
18273ac10	add x16,x16,#0xe94
18273ac14	pacia x16,x8
18273ac18	adrp x8,0x1e023a000
18273ac1c	add x8,x8,#0xe0
18273ac20	stp x16,x8,[sp, #0x10]
18273ac24	str w19,[sp, #0x20]
18273ac28	mov x1,sp
18273ac2c	mov x0,x20
18273ac30	bl 0x18273a8dc
18273ac34	ldur x8,[x29, #-0x18]
18273ac38	adrp x9,0x1e01cc000
18273ac3c	ldr x9,[x9, #0x7f0]
18273ac40	ldr x9,[x9]
18273ac44	cmp x9,x8
18273ac48	b.ne 0x18273ac5c
18273ac4c	ldp x29,x30,[sp, #0x40]
18273ac50	ldp x20,x19,[sp, #0x30]
18273ac54	add sp,sp,#0x50
18273ac58	retab
18273ac5c	bl 0x18806c140
