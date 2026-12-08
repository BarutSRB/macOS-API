1d30f749c	pacibsp
1d30f74a0	sub sp,sp,#0x70
1d30f74a4	stp x20,x19,[sp, #0x50]
1d30f74a8	stp x29,x30,[sp, #0x60]
1d30f74ac	add x29,sp,#0x60
1d30f74b0	ldrb w19,[x20]
1d30f74b4	add x8,sp,#0x8
1d30f74b8	mov x0,#0x0
1d30f74bc	bl 0x1d80ea6f0
1d30f74c0	add x20,sp,#0x8
1d30f74c4	mov x0,x19
1d30f74c8	bl 0x1d80ebc40
1d30f74cc	add x20,sp,#0x8
1d30f74d0	bl 0x1d80ea700
1d30f74d4	ldp x29,x30,[sp, #0x60]
1d30f74d8	ldp x20,x19,[sp, #0x50]
1d30f74dc	add sp,sp,#0x70
1d30f74e0	retab
