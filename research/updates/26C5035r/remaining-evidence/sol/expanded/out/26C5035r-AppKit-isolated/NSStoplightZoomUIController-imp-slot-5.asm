18b4eb7a8	pacibsp
18b4eb7ac	stp x22,x21,[sp, #-0x30]!
18b4eb7b0	stp x20,x19,[sp, #0x10]
18b4eb7b4	stp x29,x30,[sp, #0x20]
18b4eb7b8	add x29,sp,#0x20
18b4eb7bc	mov x19,x3
18b4eb7c0	mov x20,x0
18b4eb7c4	mov x0,x2
18b4eb7c8	bl 0x190108f20
18b4eb7cc	mov x21,x0
18b4eb7d0	mov x0,x19
18b4eb7d4	bl 0x190108f20
18b4eb7d8	mov x19,x0
18b4eb7dc	mov x0,x20
18b4eb7e0	bl 0x190108f20
18b4eb7e4	mov x20,x0
18b4eb7e8	mov x0,x21
18b4eb7ec	mov x1,x19
18b4eb7f0	bl 0x18b4ea4dc
18b4eb7f4	mov x0,x21
18b4eb7f8	bl 0x190108f10
18b4eb7fc	mov x0,x19
18b4eb800	bl 0x190108f10
18b4eb804	mov x0,x20
18b4eb808	ldp x29,x30,[sp, #0x20]
18b4eb80c	ldp x20,x19,[sp, #0x10]
18b4eb810	ldp x22,x21,[sp], #0x30
18b4eb814	autibsp
18b4eb818	eor x16,x30,x30, LSL #0x1
18b4eb81c	tbz x16,#0x3e,0x18b4eb824
18b4eb820	brk #0xc471
18b4eb824	b 0x190108f10
