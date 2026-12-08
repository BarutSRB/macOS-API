182ad0914	pacibsp
182ad0918	stp d11,d10,[sp, #-0x40]!
182ad091c	stp d9,d8,[sp, #0x10]
182ad0920	stp x20,x19,[sp, #0x20]
182ad0924	stp x29,x30,[sp, #0x30]
182ad0928	add x29,sp,#0x30
182ad092c	mov v8.16B,v3.16B
182ad0930	mov v9.16B,v2.16B
182ad0934	mov v10.16B,v1.16B
182ad0938	mov v11.16B,v0.16B
182ad093c	mov x19,x0
182ad0940	add x0,x0,#0x720
182ad0944	bl 0x18806ebf0
182ad0948	str d11,[x19, #0x700]
182ad094c	str d10,[x19, #0x708]
182ad0950	str d9,[x19, #0x710]
182ad0954	str d8,[x19, #0x718]
182ad0958	add x0,x19,#0x720
182ad095c	bl 0x18806c600
182ad0960	ldrsb w20,[x19, #0xae0]
182ad0964	mov x0,x19
182ad0968	bl 0x182ad09f4
182ad096c	cmn w20,#0x1
182ad0970	cset w8,gt
182ad0974	eor w8,w8,w0
182ad0978	tbz w8,#0x0,0x182ad0990
182ad097c	ldp x29,x30,[sp, #0x30]
182ad0980	ldp x20,x19,[sp, #0x20]
182ad0984	ldp d9,d8,[sp, #0x10]
182ad0988	ldp d11,d10,[sp], #0x40
182ad098c	retab
182ad0990	bl 0x182712578
182ad0994	adrp x8,0x1eb1b7000
182ad0998	ldr x8,[x8, #0x840]
182ad099c	cbz x8,0x182ad09a8
182ad09a0	ldr x3,[x8, #0x20]
182ad09a4	b 0x182ad09ac
182ad09a8	mov x3,#0x0
182ad09ac	adrp x0,0x1eb1b5000
182ad09b0	add x0,x0,#0xe88
182ad09b4	adrp x16,0x182b07000
182ad09b8	add x16,x16,#0x584
182ad09bc	paciza x16
182ad09c0	mov x1,x16
182ad09c4	mov x2,#0x0
182ad09c8	mov w4,#0x0
182ad09cc	mov w5,#0x0
182ad09d0	ldp x29,x30,[sp, #0x30]
182ad09d4	ldp x20,x19,[sp, #0x20]
182ad09d8	ldp d9,d8,[sp, #0x10]
182ad09dc	ldp d11,d10,[sp], #0x40
182ad09e0	autibsp
182ad09e4	eor x16,x30,x30, LSL #0x1
182ad09e8	tbz x16,#0x3e,0x182ad09f0
182ad09ec	brk #0xc471
182ad09f0	b 0x18272fff4
