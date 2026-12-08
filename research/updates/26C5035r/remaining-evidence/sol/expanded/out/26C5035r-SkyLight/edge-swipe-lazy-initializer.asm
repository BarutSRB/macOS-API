182bfa6ac	pacibsp
182bfa6b0	stp x20,x19,[sp, #-0x20]!
182bfa6b4	stp x29,x30,[sp, #0x10]
182bfa6b8	add x29,sp,#0x10
182bfa6bc	mov x0,#0x0
182bfa6c0	bl 0x18807cd90
182bfa6c4	mov x19,x0
182bfa6c8	adrp x20,0x1eb1ad000
182bfa6cc	add x20,x20,#0xe88
182bfa6d0	mov x1,x20
182bfa6d4	bl 0x182ba6170
182bfa6d8	mov x0,x19
182bfa6dc	mov x1,x20
182bfa6e0	bl 0x182ba4a08
182bfa6e4	mov x19,x0
182bfa6e8	mov x0,#0x0
182bfa6ec	bl 0x18807cea0
182bfa6f0	ldr x16,[x0, #-0x8]!
182bfa6f4	mov x17,x0
182bfa6f8	movk x17,#0x2e3f, LSL #48
182bfa6fc	autda x16,x17
182bfa700	ldr x8,[x16, #0x40]
182bfa704	mov x9,x8
182bfa708	adrp x17,0x1e2111000
182bfa70c	add x17,x17,#0x118
182bfa710	ldr x16,[x17]
182bfa714	blraa x16,x17
182bfa718	mov x9,sp
182bfa71c	add x8,x8,#0xf
182bfa720	and x8,x8,#-0x10
182bfa724	sub x20,x9,x8
182bfa728	mov sp,x20
182bfa72c	adrp x8,0x182c78000
182bfa730	add x8,x8,#0x570
182bfa734	sub x8,x8,#0x20
182bfa738	orr x1,x8,#-0x8000000000000000
182bfa73c	mov x8,x20
182bfa740	mov x0,#0x27
182bfa744	movk x0,#0xd000, LSL #48
182bfa748	bl 0x18807ceb0
182bfa74c	adrp x1,0x1e01ca000
182bfa750	ldr x1,[x1, #0x348]
182bfa754	mov x8,x19
182bfa758	mov x0,x20
182bfa75c	bl 0x18807cd70
182bfa760	sub sp,x29,#0x10
182bfa764	ldp x29,x30,[sp, #0x10]
182bfa768	ldp x20,x19,[sp], #0x20
182bfa76c	retab
