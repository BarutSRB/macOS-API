18ad8b380	adrp x8,0x1eb4d6000
18ad8b384	ldr x8,[x8, #0xd80]
18ad8b388	cmn x8,#0x1
18ad8b38c	b.ne 0x18ad8b39c
18ad8b390	adrp x8,0x1eb4d6000
18ad8b394	ldrb w0,[x8, #0xd05]
18ad8b398	ret
18ad8b39c	pacibsp
18ad8b3a0	stp x29,x30,[sp, #-0x10]!
18ad8b3a4	mov x29,sp
18ad8b3a8	adrp x0,0x1eb4d6000
18ad8b3ac	add x0,x0,#0xd80
18ad8b3b0	adrp x1,0x1e2805000
18ad8b3b4	add x1,x1,#0xb58
18ad8b3b8	bl 0x190108470
18ad8b3bc	ldp x29,x30,[sp], #0x10
18ad8b3c0	autibsp
18ad8b3c4	b 0x18ad8b390
