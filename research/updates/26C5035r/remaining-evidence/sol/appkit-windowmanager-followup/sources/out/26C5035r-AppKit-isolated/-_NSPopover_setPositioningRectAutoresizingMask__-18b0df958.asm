18b0df958	pacibsp
18b0df95c	stp x20,x19,[sp, #-0x20]!
18b0df960	stp x29,x30,[sp, #0x10]
18b0df964	add x29,sp,#0x10
18b0df968	adrp x8,0x1eb4ae000
18b0df96c	ldrsw x8,[x8, #0x6a4]
18b0df970	add x8,x0,x8
18b0df974	str x2,[x8]
18b0df978	adrp x8,0x1eb4ae000
18b0df97c	ldrsw x8,[x8, #0x67c]
18b0df980	add x8,x0,x8
18b0df984	ldr w9,[x8]
18b0df988	orr w9,w9,#0x2
18b0df98c	str w9,[x8]
18b0df990	adrp x8,0x1eb4ae000
18b0df994	ldrsw x8,[x8, #0x6ac]
18b0df998	add x8,x0,x8
18b0df99c	adrp x9,0x1eb4ae000
18b0df9a0	ldrsw x9,[x9, #0x6a0]
18b0df9a4	add x9,x0,x9
18b0df9a8	ldp q1,q0,[x9]
18b0df9ac	stp q1,q0,[x8]
18b0df9b0	adrp x8,0x1eb4ae000
18b0df9b4	ldrsw x8,[x8, #0x6b0]
18b0df9b8	add x19,x0,x8
18b0df9bc	adrp x8,0x1eb4ae000
18b0df9c0	ldrsw x8,[x8, #0x69c]
18b0df9c4	add x8,x0,x8
18b0df9c8	ldr x0,[x8]
18b0df9cc	bl 0x1900457e0
18b0df9d0	stp d0,d1,[x19]
18b0df9d4	stp d2,d3,[x19, #0x10]
18b0df9d8	ldp x29,x30,[sp, #0x10]
18b0df9dc	ldp x20,x19,[sp], #0x20
18b0df9e0	retab
