18b223a9c	ldr x0,[x1]
18b223aa0	cbz x0,0x18b223aac
18b223aa4	mov x1,#0x0
18b223aa8	ret
18b223aac	pacibsp
18b223ab0	stp x20,x19,[sp, #-0x20]!
18b223ab4	stp x29,x30,[sp, #0x10]
18b223ab8	add x29,sp,#0x10
18b223abc	mov x19,x1
18b223ac0	ldr x0,[x2]
18b223ac4	bl 0x190108ef0
18b223ac8	bl 0x190109970
18b223acc	stlr x0,[x19]
18b223ad0	ldp x29,x30,[sp, #0x10]
18b223ad4	ldp x20,x19,[sp], #0x20
18b223ad8	autibsp
18b223adc	mov x1,#0x0
18b223ae0	ret
