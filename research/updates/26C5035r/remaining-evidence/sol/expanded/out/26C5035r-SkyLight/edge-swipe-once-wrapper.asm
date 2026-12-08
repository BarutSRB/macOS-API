182bfa794	pacibsp
182bfa798	stp x22,x21,[sp, #-0x30]!
182bfa79c	stp x20,x19,[sp, #0x10]
182bfa7a0	stp x29,x30,[sp, #0x20]
182bfa7a4	add x29,sp,#0x20
182bfa7a8	mov x20,x1
182bfa7ac	mov x19,x8
182bfa7b0	ldr x8,[x0]
182bfa7b4	cmn x8,#0x1
182bfa7b8	b.ne 0x182bfa818
182bfa7bc	mov x0,#0x0
182bfa7c0	bl 0x18807cd90
182bfa7c4	mov x21,x0
182bfa7c8	mov x1,x20
182bfa7cc	bl 0x182ba4a08
182bfa7d0	mov x1,x0
182bfa7d4	mov x8,x21
182bfa7d8	ldr x16,[x8, #-0x8]!
182bfa7dc	mov x17,x8
182bfa7e0	movk x17,#0x2e3f, LSL #48
182bfa7e4	autda x16,x17
182bfa7e8	ldr x3,[x16, #0x10]!
182bfa7ec	mov x0,x19
182bfa7f0	mov x2,x21
182bfa7f4	ldp x29,x30,[sp, #0x20]
182bfa7f8	ldp x20,x19,[sp, #0x10]
182bfa7fc	ldp x22,x21,[sp], #0x30
182bfa800	autibsp
182bfa804	eor x17,x30,x30, LSL #0x1
182bfa808	tbz x17,#0x3e,0x182bfa810
182bfa80c	brk #0xc471
182bfa810	movk x16,#0xe3ba, LSL #48
182bfa814	braa x3,x16
182bfa818	mov x1,x2
182bfa81c	bl 0x188077cf0
182bfa820	b 0x182bfa7bc
