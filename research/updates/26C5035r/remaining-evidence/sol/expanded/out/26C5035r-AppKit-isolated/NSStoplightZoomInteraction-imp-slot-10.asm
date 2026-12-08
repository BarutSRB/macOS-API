18b52b004	pacibsp
18b52b008	sub sp,sp,#0x40
18b52b00c	stp x20,x19,[sp, #0x20]
18b52b010	stp x29,x30,[sp, #0x30]
18b52b014	add x29,sp,#0x30
18b52b018	adrp x8,0x1eb4c9000
18b52b01c	ldr x8,[x8, #0x7a8]
18b52b020	add x19,x0,x8
18b52b024	add x1,sp,#0x8
18b52b028	mov x0,x19
18b52b02c	mov x2,#0x0
18b52b030	mov x3,#0x0
18b52b034	bl 0x1901095e0
18b52b038	ldr x0,[x19]
18b52b03c	ldp x29,x30,[sp, #0x30]
18b52b040	ldp x20,x19,[sp, #0x20]
18b52b044	add sp,sp,#0x40
18b52b048	retab
