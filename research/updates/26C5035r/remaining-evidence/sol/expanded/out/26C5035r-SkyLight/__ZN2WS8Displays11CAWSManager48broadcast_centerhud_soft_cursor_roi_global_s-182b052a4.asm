182b052a4	pacibsp
182b052a8	stp d11,d10,[sp, #-0x40]!
182b052ac	stp d9,d8,[sp, #0x10]
182b052b0	stp x20,x19,[sp, #0x20]
182b052b4	stp x29,x30,[sp, #0x30]
182b052b8	add x29,sp,#0x30
182b052bc	mov v8.16B,v3.16B
182b052c0	mov v9.16B,v2.16B
182b052c4	mov v10.16B,v1.16B
182b052c8	mov v11.16B,v0.16B
182b052cc	ldr x16,[x0]
182b052d0	mov x17,x0
182b052d4	movk x17,#0x80ec, LSL #48
182b052d8	autda x16,x17
182b052dc	ldr x8,[x16, #0x58]!
182b052e0	movk x16,#0x3690, LSL #48
182b052e4	blraa x8,x16
182b052e8	ldp x19,x20,[x0]
182b052ec	cmp x19,x20
182b052f0	b.eq 0x182b05330
182b052f4	ldr x0,[x19], #0x10
182b052f8	ldr x16,[x0]
182b052fc	mov x17,x0
182b05300	movk x17,#0xc333, LSL #48
182b05304	autda x16,x17
182b05308	mov x17,#0x668
182b0530c	add x16,x16,x17
182b05310	ldr x8,[x16]
182b05314	mov v0.16B,v11.16B
182b05318	mov v1.16B,v10.16B
182b0531c	mov v2.16B,v9.16B
182b05320	mov v3.16B,v8.16B
182b05324	movk x16,#0xeb5a, LSL #48
182b05328	blraa x8,x16
182b0532c	b 0x182b052ec
182b05330	ldp x29,x30,[sp, #0x30]
182b05334	ldp x20,x19,[sp, #0x20]
182b05338	ldp d9,d8,[sp, #0x10]
182b0533c	ldp d11,d10,[sp], #0x40
182b05340	retab
