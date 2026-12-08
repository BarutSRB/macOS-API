1d2a06e4c	pacibsp
1d2a06e50	stp x20,x19,[sp, #-0x20]!
1d2a06e54	stp x29,x30,[sp, #0x10]
1d2a06e58	add x29,sp,#0x10
1d2a06e5c	mov x8,x0
1d2a06e60	ldrb w0,[x20]
1d2a06e64	mov x20,x8
1d2a06e68	bl 0x1d8109db0
1d2a06e6c	ldp x29,x30,[sp, #0x10]
1d2a06e70	ldp x20,x19,[sp], #0x20
1d2a06e74	retab
