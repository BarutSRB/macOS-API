192a0cd78	pacibsp
192a0cd7c	sub sp,sp,#0x30
192a0cd80	stp x29,x30,[sp, #0x20]
192a0cd84	add x29,sp,#0x20
192a0cd88	ldp q0,q1,[x0, #0x20]
192a0cd8c	stp q0,q1,[sp]
192a0cd90	mov x0,sp
192a0cd94	bl 0x192a0cda4
192a0cd98	ldp x29,x30,[sp, #0x20]
192a0cd9c	add sp,sp,#0x30
192a0cda0	retab
