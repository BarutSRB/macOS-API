18b219a74	pacibsp
18b219a78	stp x20,x19,[sp, #-0x20]!
18b219a7c	stp x29,x30,[sp, #0x10]
18b219a80	add x29,sp,#0x10
18b219a84	mov x19,x0
18b219a88	mov x0,x1
18b219a8c	mov x1,x2
18b219a90	bl 0x18b21978c
18b219a94	mov x1,x0
18b219a98	mov x8,x0
18b219a9c	ldr x16,[x8, #-0x8]!
18b219aa0	mov x17,x8
18b219aa4	movk x17,#0x2e3f, LSL #48
18b219aa8	autda x16,x17
18b219aac	ldr x8,[x16, #0x8]!
18b219ab0	mov x0,x19
18b219ab4	movk x16,#0x4f8, LSL #48
18b219ab8	blraa x8,x16
18b219abc	mov x0,x19
18b219ac0	ldp x29,x30,[sp, #0x10]
18b219ac4	ldp x20,x19,[sp], #0x20
18b219ac8	retab
