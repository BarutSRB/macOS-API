18286bed0	pacibsp
18286bed4	stp x20,x19,[sp, #-0x20]!
18286bed8	stp x29,x30,[sp, #0x10]
18286bedc	add x29,sp,#0x10
18286bee0	mov x19,x0
18286bee4	ldp d0,d1,[x0, #0x1d0]
18286bee8	ldp d2,d3,[x0, #0x1e0]
18286beec	bl 0x18807eea0
18286bef0	tbz w0,#0x0,0x18286befc
18286bef4	mov w0,#0x0
18286bef8	b 0x18286bf28
18286befc	ldr x16,[x19]
18286bf00	mov x17,x19
18286bf04	movk x17,#0xc333, LSL #48
18286bf08	autda x16,x17
18286bf0c	mov x17,#0x160
18286bf10	add x16,x16,x17
18286bf14	ldr x8,[x16]
18286bf18	mov x0,x19
18286bf1c	movk x16,#0x4813, LSL #48
18286bf20	blraa x8,x16
18286bf24	eor w0,w0,#0x1
18286bf28	ldp x29,x30,[sp, #0x10]
18286bf2c	ldp x20,x19,[sp], #0x20
18286bf30	retab
