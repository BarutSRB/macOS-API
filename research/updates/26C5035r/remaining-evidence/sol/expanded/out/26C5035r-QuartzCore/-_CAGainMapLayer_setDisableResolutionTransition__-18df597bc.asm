18df597bc	pacibsp
18df597c0	sub sp,sp,#0x20
18df597c4	stp x29,x30,[sp, #0x10]
18df597c8	add x29,sp,#0x10
18df597cc	adrp x8,0x1e01cb000
18df597d0	ldr x8,[x8, #0xd68]
18df597d4	ldr x8,[x8]
18df597d8	str x8,[sp, #0x8]
18df597dc	ldr x0,[x0, #0x10]
18df597e0	strb w2,[sp, #0x7]
18df597e4	add x3,sp,#0x7
18df597e8	mov w1,#0xce
18df597ec	mov w2,#0x6
18df597f0	bl 0x18de2d048
18df597f4	ldr x8,[sp, #0x8]
18df597f8	adrp x9,0x1e01cb000
18df597fc	ldr x9,[x9, #0xd68]
18df59800	ldr x9,[x9]
18df59804	cmp x9,x8
18df59808	b.ne 0x18df59818
18df5980c	ldp x29,x30,[sp, #0x10]
18df59810	add sp,sp,#0x20
18df59814	retab
18df59818	bl 0x1900f5ac0
