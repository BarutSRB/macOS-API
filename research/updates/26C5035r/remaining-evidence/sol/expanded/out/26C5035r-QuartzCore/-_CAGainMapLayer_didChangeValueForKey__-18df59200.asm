18df59200	pacibsp
18df59204	sub sp,sp,#0x40
18df59208	stp x20,x19,[sp, #0x20]
18df5920c	stp x29,x30,[sp, #0x30]
18df59210	add x29,sp,#0x30
18df59214	mov x19,x2
18df59218	mov x20,x0
18df5921c	adrp x8,0x1e01cb000
18df59220	ldr x8,[x8, #0xd68]
18df59224	ldr x8,[x8]
18df59228	str x8,[sp, #0x18]
18df5922c	mov x0,x2
18df59230	mov w1,#0x0
18df59234	bl 0x18de28c88
18df59238	mov x8,#0x0
18df5923c	mov w9,#0x6
18df59240	adrp x10,0x18e24a000
18df59244	add x10,x10,#0x884
18df59248	ldrh w11,[x10, x8, LSL #0x1]
18df5924c	cmp w0,w11
18df59250	b.eq 0x18df59264
18df59254	add x8,x8,#0x1
18df59258	subs x9,x9,#0x1
18df5925c	b.ne 0x18df59248
18df59260	b 0x18df59278
18df59264	bl 0x18de2938c
18df59268	mov x1,x0
18df5926c	ldr x0,[x20, #0x10]
18df59270	mov w2,#0x10000
18df59274	bl 0x18de3b0bc
18df59278	adrp x8,0x1e0824000
18df5927c	ldr x8,[x8, #0x140]
18df59280	stp x20,x8,[sp, #0x8]
18df59284	adrp x8,0x1f4a1f000
18df59288	add x1,x8,#0xcb0
18df5928c	add x0,sp,#0x8
18df59290	mov x2,x19
18df59294	bl 0x190108ea0
18df59298	ldr x8,[sp, #0x18]
18df5929c	adrp x9,0x1e01cb000
18df592a0	ldr x9,[x9, #0xd68]
18df592a4	ldr x9,[x9]
18df592a8	cmp x9,x8
18df592ac	b.ne 0x18df592c0
18df592b0	ldp x29,x30,[sp, #0x30]
18df592b4	ldp x20,x19,[sp, #0x20]
18df592b8	add sp,sp,#0x40
18df592bc	retab
18df592c0	bl 0x1900f5ac0
