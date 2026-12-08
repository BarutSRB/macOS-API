1d2a06e78	pacibsp
1d2a06e7c	sub sp,sp,#0x70
1d2a06e80	stp x20,x19,[sp, #0x50]
1d2a06e84	stp x29,x30,[sp, #0x60]
1d2a06e88	add x29,sp,#0x60
1d2a06e8c	ldrb w19,[x20]
1d2a06e90	add x8,sp,#0x8
1d2a06e94	mov x0,#0x0
1d2a06e98	bl 0x1d8109da0
1d2a06e9c	add x20,sp,#0x8
1d2a06ea0	mov x0,x19
1d2a06ea4	bl 0x1d8109db0
1d2a06ea8	add x20,sp,#0x8
1d2a06eac	bl 0x1d8109df0
1d2a06eb0	ldp x29,x30,[sp, #0x60]
1d2a06eb4	ldp x20,x19,[sp, #0x50]
1d2a06eb8	add sp,sp,#0x70
1d2a06ebc	retab
