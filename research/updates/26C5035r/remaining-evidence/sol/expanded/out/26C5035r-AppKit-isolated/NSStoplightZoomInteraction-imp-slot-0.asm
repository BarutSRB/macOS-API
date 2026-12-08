18b52ab6c	pacibsp
18b52ab70	stp x20,x19,[sp, #-0x20]!
18b52ab74	stp x29,x30,[sp, #0x10]
18b52ab78	add x29,sp,#0x10
18b52ab7c	mov x19,x0
18b52ab80	adrp x0,0x1ed999000
18b52ab84	add x0,x0,#0x9e0
18b52ab88	adrp x1,0x18b7e2000
18b52ab8c	add x1,x1,#0xc70
18b52ab90	bl 0x18b21978c
18b52ab94	mov w1,#0x28
18b52ab98	mov w2,#0x7
18b52ab9c	bl 0x190109580
18b52aba0	mov x20,x0
18b52aba4	adrp x8,0x18b7e1000
18b52aba8	ldr q0,[x8, #0x590]
18b52abac	str q0,[x0, #0x10]
18b52abb0	mov x0,x19
18b52abb4	bl 0x190062d00
18b52abb8	mov x29,x29
18b52abbc	bl 0x190108f50
18b52abc0	str x0,[x20, #0x20]
18b52abc4	adrp x1,0x1eb4c9000
18b52abc8	add x1,x1,#0x7b0
18b52abcc	adrp x2,0x1e076f000
18b52abd0	add x2,x2,#0x708
18b52abd4	mov x0,#0x0
18b52abd8	bl 0x18b223a9c
18b52abdc	mov x1,x0
18b52abe0	mov x0,x20
18b52abe4	bl 0x1900fc9f0
18b52abe8	mov x19,x0
18b52abec	mov x0,x20
18b52abf0	bl 0x190109b00
18b52abf4	mov x0,x19
18b52abf8	ldp x29,x30,[sp, #0x10]
18b52abfc	ldp x20,x19,[sp], #0x20
18b52ac00	autibsp
18b52ac04	eor x16,x30,x30, LSL #0x1
18b52ac08	tbz x16,#0x3e,0x18b52ac10
18b52ac0c	brk #0xc471
18b52ac10	b 0x190108d30
