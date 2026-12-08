18b52ac14	pacibsp
18b52ac18	stp x20,x19,[sp, #-0x20]!
18b52ac1c	stp x29,x30,[sp, #0x10]
18b52ac20	add x29,sp,#0x10
18b52ac24	adrp x0,0x1ed999000
18b52ac28	add x0,x0,#0x9e0
18b52ac2c	adrp x1,0x18b7e2000
18b52ac30	add x1,x1,#0xc70
18b52ac34	bl 0x18b21978c
18b52ac38	mov w1,#0x28
18b52ac3c	mov w2,#0x7
18b52ac40	bl 0x190109580
18b52ac44	mov x19,x0
18b52ac48	adrp x8,0x18b7e1000
18b52ac4c	ldr q0,[x8, #0x590]
18b52ac50	str q0,[x0, #0x10]
18b52ac54	mov x0,x20
18b52ac58	bl 0x190062d00
18b52ac5c	mov x29,x29
18b52ac60	bl 0x190108f50
18b52ac64	mov x8,x0
18b52ac68	mov x0,x19
18b52ac6c	str x8,[x19, #0x20]
18b52ac70	ldp x29,x30,[sp, #0x10]
18b52ac74	ldp x20,x19,[sp], #0x20
18b52ac78	retab
