18e19e784	pacibsp
18e19e788	stp x20,x19,[sp, #-0x20]!
18e19e78c	stp x29,x30,[sp, #0x10]
18e19e790	add x29,sp,#0x10
18e19e794	mov x19,x0
18e19e798	adrp x8,0x1ed9f3000
18e19e79c	ldr w9,[x8, #0x358]
18e19e7a0	sub w9,w9,#0x1
18e19e7a4	str w9,[x8, #0x358]
18e19e7a8	adrp x16,0x1e2cef000
18e19e7ac	add x16,x16,#0x98
18e19e7b0	add x16,x16,#0x10
18e19e7b4	mov x17,x0
18e19e7b8	movk x17,#0x660e, LSL #48
18e19e7bc	pacda x16,x17
18e19e7c0	str x16,[x0]
18e19e7c4	ldr w8,[x0, #0xc]
18e19e7c8	tbz w8,#0x1f,0x18e19e7d4
18e19e7cc	mov x0,x19
18e19e7d0	bl 0x18de9e844
18e19e7d4	adrp x8,0x1ed9f8000
18e19e7d8	ldr x8,[x8, #0x1a0]
18e19e7dc	cmn x8,#0x1
18e19e7e0	b.ne 0x18e19e80c
18e19e7e4	adrp x8,0x1ed9f8000
18e19e7e8	ldr x0,[x8, #0x648]
18e19e7ec	mov x1,x19
18e19e7f0	ldp x29,x30,[sp, #0x10]
18e19e7f4	ldp x20,x19,[sp], #0x20
18e19e7f8	autibsp
18e19e7fc	eor x16,x30,x30, LSL #0x1
18e19e800	tbz x16,#0x3e,0x18e19e808
18e19e804	brk #0xc471
18e19e808	b 0x190108b10
18e19e80c	adrp x0,0x1ed9f8000
18e19e810	add x0,x0,#0x1a0
18e19e814	adrp x16,0x18de26000
18e19e818	add x16,x16,#0x2bc
18e19e81c	paciza x16
18e19e820	mov x2,x16
18e19e824	mov x1,#0x0
18e19e828	bl 0x19010b900
18e19e82c	b 0x18e19e7e4
