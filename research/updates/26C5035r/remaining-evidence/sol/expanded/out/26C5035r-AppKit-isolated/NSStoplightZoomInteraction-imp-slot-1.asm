18b52aab0	pacibsp
18b52aab4	stp x20,x19,[sp, #-0x20]!
18b52aab8	stp x29,x30,[sp, #0x10]
18b52aabc	add x29,sp,#0x10
18b52aac0	bl 0x190108f20
18b52aac4	mov x20,x0
18b52aac8	bl 0x18b52aae8
18b52aacc	mov x19,x0
18b52aad0	mov x0,x20
18b52aad4	bl 0x190108f10
18b52aad8	and w0,w19,#0x1
18b52aadc	ldp x29,x30,[sp, #0x10]
18b52aae0	ldp x20,x19,[sp], #0x20
18b52aae4	retab
