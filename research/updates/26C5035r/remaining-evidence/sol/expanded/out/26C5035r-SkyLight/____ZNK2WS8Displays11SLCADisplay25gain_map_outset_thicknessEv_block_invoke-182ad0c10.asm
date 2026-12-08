182ad0c10	pacibsp
182ad0c14	stp x20,x19,[sp, #-0x20]!
182ad0c18	stp x29,x30,[sp, #0x10]
182ad0c1c	add x29,sp,#0x10
182ad0c20	ldr x20,[x0, #0x20]
182ad0c24	adrp x0,0x1e225c000
182ad0c28	add x0,x0,#0x970
182ad0c2c	bl 0x1880802d0
182ad0c30	mov x19,x0
182ad0c34	ldr x0,[x20, #0x408]
182ad0c38	mov x1,x19
182ad0c3c	bl 0x18806eaa0
182ad0c40	tbz w0,#0x0,0x182ad0c5c
182ad0c44	ldr x0,[x20, #0x408]
182ad0c48	mov x1,x19
182ad0c4c	bl 0x18806ea50
182ad0c50	frintp s0,s0
182ad0c54	adrp x8,0x1eb1ac000
182ad0c58	str s0,[x8, #0xc54]
182ad0c5c	ldp x29,x30,[sp, #0x10]
182ad0c60	ldp x20,x19,[sp], #0x20
182ad0c64	retab
