182acba18	pacibsp
182acba1c	stp x22,x21,[sp, #-0x30]!
182acba20	stp x20,x19,[sp, #0x10]
182acba24	stp x29,x30,[sp, #0x20]
182acba28	add x29,sp,#0x20
182acba2c	mov x19,x1
182acba30	mov x20,x0
182acba34	adrp x0,0x1e225c000
182acba38	add x0,x0,#0x870
182acba3c	bl 0x1880802d0
182acba40	mov x21,x0
182acba44	ldr x0,[x20, #0x408]
182acba48	mov x1,x21
182acba4c	bl 0x18806eaa0
182acba50	mov x22,x0
182acba54	tbz w0,#0x0,0x182acba68
182acba58	ldr x0,[x20, #0x408]
182acba5c	mov x1,x21
182acba60	mov x2,x19
182acba64	bl 0x18806ea50
182acba68	and w0,w22,#0x1
182acba6c	ldp x29,x30,[sp, #0x20]
182acba70	ldp x20,x19,[sp, #0x10]
182acba74	ldp x22,x21,[sp], #0x30
182acba78	retab
