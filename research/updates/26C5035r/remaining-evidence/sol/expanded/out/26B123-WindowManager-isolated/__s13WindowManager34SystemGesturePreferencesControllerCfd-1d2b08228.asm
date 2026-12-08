1d2b08228	pacibsp
1d2b0822c	stp x20,x19,[sp, #-0x20]!
1d2b08230	stp x29,x30,[sp, #0x10]
1d2b08234	add x29,sp,#0x10
1d2b08238	ldr x0,[x20, #0x10]
1d2b0823c	bl 0x1d8108370
1d2b08240	bl 0x1d2b0f46c
1d2b08244	bl 0x1d2a2545c
1d2b08248	movk x17,#0x2e3f, LSL #48
1d2b0824c	autda x16,x17
1d2b08250	ldr x8,[x16, #0x8]!
1d2b08254	mov x0,x19
1d2b08258	movk x16,#0x4f8, LSL #48
1d2b0825c	blraa x8,x16
1d2b08260	mov x0,x20
1d2b08264	ldp x29,x30,[sp, #0x10]
1d2b08268	ldp x20,x19,[sp], #0x20
1d2b0826c	retab
