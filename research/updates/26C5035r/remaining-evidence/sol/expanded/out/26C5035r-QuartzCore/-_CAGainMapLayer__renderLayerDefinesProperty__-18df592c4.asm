18df592c4	pacibsp
18df592c8	sub sp,sp,#0x30
18df592cc	stp x29,x30,[sp, #0x20]
18df592d0	add x29,sp,#0x20
18df592d4	mov x8,#0x0
18df592d8	adrp x9,0x1e01cb000
18df592dc	ldr x9,[x9, #0xd68]
18df592e0	ldr x9,[x9]
18df592e4	stur x9,[x29, #-0x8]
18df592e8	mov w9,#0x6
18df592ec	adrp x10,0x18e24a000
18df592f0	add x10,x10,#0x890
18df592f4	ldrh w11,[x10, x8, LSL #0x1]
18df592f8	cmp w2,w11
18df592fc	b.eq 0x18df5932c
18df59300	add x8,x8,#0x1
18df59304	subs x9,x9,#0x1
18df59308	b.ne 0x18df592f4
18df5930c	adrp x8,0x1e0824000
18df59310	ldr x8,[x8, #0x140]
18df59314	stp x0,x8,[sp, #0x8]
18df59318	adrp x8,0x1f495e000
18df5931c	add x1,x8,#0xc30
18df59320	add x0,sp,#0x8
18df59324	bl 0x190108ea0
18df59328	b 0x18df59330
18df5932c	mov w0,#0x1
18df59330	ldur x8,[x29, #-0x8]
18df59334	adrp x9,0x1e01cb000
18df59338	ldr x9,[x9, #0xd68]
18df5933c	ldr x9,[x9]
18df59340	cmp x9,x8
18df59344	b.ne 0x18df59354
18df59348	ldp x29,x30,[sp, #0x20]
18df5934c	add sp,sp,#0x30
18df59350	retab
18df59354	bl 0x1900f5ac0
