1826e1690	pacibsp
1826e1694	stp x20,x19,[sp, #-0x20]!
1826e1698	stp x29,x30,[sp, #0x10]
1826e169c	add x29,sp,#0x10
1826e16a0	mov x19,x0
1826e16a4	ldr x0,[x0, #0x8]
1826e16a8	bl 0x1826e8bec
1826e16ac	mov x0,x19
1826e16b0	ldp x29,x30,[sp, #0x10]
1826e16b4	ldp x20,x19,[sp], #0x20
1826e16b8	retab
