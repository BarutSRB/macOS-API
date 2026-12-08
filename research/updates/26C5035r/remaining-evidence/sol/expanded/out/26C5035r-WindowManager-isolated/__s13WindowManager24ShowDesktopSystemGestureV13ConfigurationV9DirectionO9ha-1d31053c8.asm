1d31053c8	pacibsp
1d31053cc	sub sp,sp,#0x70
1d31053d0	stp x20,x19,[sp, #0x50]
1d31053d4	stp x29,x30,[sp, #0x60]
1d31053d8	add x29,sp,#0x60
1d31053dc	ldrb w19,[x20]
1d31053e0	add x8,sp,#0x8
1d31053e4	mov x0,#0x0
1d31053e8	bl 0x1d80ea6f0
1d31053ec	add x20,sp,#0x8
1d31053f0	mov x0,x19
1d31053f4	bl 0x1d80ebc40
1d31053f8	add x20,sp,#0x8
1d31053fc	bl 0x1d80ea700
1d3105400	ldp x29,x30,[sp, #0x60]
1d3105404	ldp x20,x19,[sp, #0x50]
1d3105408	add sp,sp,#0x70
1d310540c	retab
