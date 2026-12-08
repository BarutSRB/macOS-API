1d2b08270	pacibsp
1d2b08274	stp x20,x19,[sp, #-0x20]!
1d2b08278	stp x29,x30,[sp, #0x10]
1d2b0827c	add x29,sp,#0x10
1d2b08280	ldr x0,[x20, #0x10]
1d2b08284	bl 0x1d8108370
1d2b08288	bl 0x1d2b0f46c
1d2b0828c	bl 0x1d2a2545c
1d2b08290	movk x17,#0x2e3f, LSL #48
1d2b08294	autda x16,x17
1d2b08298	ldr x8,[x16, #0x8]!
1d2b0829c	mov x0,x19
1d2b082a0	movk x16,#0x4f8, LSL #48
1d2b082a4	blraa x8,x16
1d2b082a8	mov x17,x20
1d2b082ac	ldr x16,[x20]
1d2b082b0	movk x17,#0x6ae1, LSL #48
1d2b082b4	autda x16,x17
1d2b082b8	mov x17,x16
1d2b082bc	xpacd x17
1d2b082c0	cmp x16,x17
1d2b082c4	b.eq 0x1d2b082cc
1d2b082c8	brk #0xc472
1d2b082cc	ldr w1,[x16, #0x30]
1d2b082d0	ldrh w2,[x16, #0x34]
1d2b082d4	mov x0,x20
1d2b082d8	ldp x29,x30,[sp, #0x10]
1d2b082dc	ldp x20,x19,[sp], #0x20
1d2b082e0	autibsp
1d2b082e4	eor x16,x30,x30, LSL #0x1
1d2b082e8	tbz x16,#0x3e,0x1d2b082f0
1d2b082ec	brk #0xc471
1d2b082f0	b 0x1d810a440
