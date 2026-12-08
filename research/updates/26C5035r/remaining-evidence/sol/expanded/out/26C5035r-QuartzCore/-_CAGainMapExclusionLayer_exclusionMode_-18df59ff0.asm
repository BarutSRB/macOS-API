18df59ff0	pacibsp
18df59ff4	sub sp,sp,#0x20
18df59ff8	stp x29,x30,[sp, #0x10]
18df59ffc	add x29,sp,#0x10
18df5a000	adrp x8,0x1e01cb000
18df5a004	ldr x8,[x8, #0xd68]
18df5a008	ldr x8,[x8]
18df5a00c	str x8,[sp, #0x8]
18df5a010	ldr x0,[x0, #0x10]
18df5a014	str xzr,[sp]
18df5a018	mov x3,sp
18df5a01c	mov w1,#0xfa
18df5a020	mov w2,#0x3
18df5a024	bl 0x18de2fe34
18df5a028	ldr x0,[sp]
18df5a02c	ldr x8,[sp, #0x8]
18df5a030	adrp x9,0x1e01cb000
18df5a034	ldr x9,[x9, #0xd68]
18df5a038	ldr x9,[x9]
18df5a03c	cmp x9,x8
18df5a040	b.ne 0x18df5a050
18df5a044	ldp x29,x30,[sp, #0x10]
18df5a048	add sp,sp,#0x20
18df5a04c	retab
18df5a050	bl 0x1900f5ac0
