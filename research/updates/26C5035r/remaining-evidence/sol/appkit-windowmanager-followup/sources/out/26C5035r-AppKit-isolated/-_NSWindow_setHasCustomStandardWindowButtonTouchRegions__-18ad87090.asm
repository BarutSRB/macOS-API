18ad87090	pacibsp
18ad87094	stp x20,x19,[sp, #-0x20]!
18ad87098	stp x29,x30,[sp, #0x10]
18ad8709c	add x29,sp,#0x10
18ad870a0	mov x19,x2
18ad870a4	mov x20,x0
18ad870a8	bl 0x190006b40
18ad870ac	adrp x8,0x1f5a0f000
18ad870b0	add x1,x8,#0xbb3
18ad870b4	bl 0x190108ee0
18ad870b8	tbz w0,#0x0,0x18ad870e4
18ad870bc	mov x0,x20
18ad870c0	bl 0x190006b40
18ad870c4	mov x2,x19
18ad870c8	ldp x29,x30,[sp, #0x10]
18ad870cc	ldp x20,x19,[sp], #0x20
18ad870d0	autibsp
18ad870d4	eor x16,x30,x30, LSL #0x1
18ad870d8	tbz x16,#0x3e,0x18ad870e0
18ad870dc	brk #0xc471
18ad870e0	b 0x190078580
18ad870e4	ldp x29,x30,[sp, #0x10]
18ad870e8	ldp x20,x19,[sp], #0x20
18ad870ec	retab
