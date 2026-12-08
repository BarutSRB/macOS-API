187faee90	pacibsp
187faee94	sub sp,sp,#0xb0
187faee98	stp d9,d8,[sp, #0x70]
187faee9c	stp x22,x21,[sp, #0x80]
187faeea0	stp x20,x19,[sp, #0x90]
187faeea4	stp x29,x30,[sp, #0xa0]
187faeea8	add x29,sp,#0xa0
187faeeac	mov x20,x0
187faeeb0	ldr x0,[x0, #0x8]
187faeeb4	bl 0x188076400
187faeeb8	adrp x8,0x1e01ae000
187faeebc	ldr x19,[x8, #0xd38]
187faeec0	adrp x8,0x1e0716000
187faeec4	ldr x0,[x8, #0x170]
187faeec8	bl 0x1880646a0
187faeecc	bl 0x18806e980
187faeed0	mov x21,x0
187faeed4	mov x0,x19
187faeed8	mov x2,x21
187faeedc	bl 0x188064850
187faeee0	bl 0x18806e980
187faeee4	mov x19,x0
187faeee8	mov x0,x21
187faeeec	bl 0x18806ead0
187faeef0	sub x0,x29,#0x38
187faeef4	mov x1,x20
187faeef8	bl 0x18806ea00
187faeefc	sub x0,x29,#0x40
187faef00	mov x1,x19
187faef04	bl 0x18806ea00
187faef08	add x21,sp,#0x28
187faef0c	adrp x16,0x1e01eb000
187faef10	ldr x16,[x16, #0x5a8]
187faef14	mov x17,x21
187faef18	movk x17,#0x6ae1, LSL #48
187faef1c	pacda x16,x17
187faef20	str x16,[sp, #0x28]
187faef24	adrp x8,0x187fc2000
187faef28	ldr d8,[x8, #0xf80]
187faef2c	str d8,[sp, #0x30]
187faef30	add x8,x21,#0x10
187faef34	adrp x16,0x187faf000
187faef38	add x16,x16,#0x3c
187faef3c	pacia x16,x8
187faef40	adrp x8,0x1e274b000
187faef44	add x8,x8,#0x2c0
187faef48	stp x16,x8,[sp, #0x38]
187faef4c	str x20,[sp, #0x48]
187faef50	add x0,x21,#0x28
187faef54	sub x1,x29,#0x38
187faef58	bl 0x18806e9a0
187faef5c	add x0,x21,#0x30
187faef60	sub x1,x29,#0x40
187faef64	bl 0x18806e9a0
187faef68	add x2,sp,#0x28
187faef6c	mov x0,x19
187faef70	bl 0x188018520
187faef74	cbnz x19,0x187faefc4
187faef78	ldr x0,[x20, #0x8]
187faef7c	mov x8,sp
187faef80	adrp x16,0x1e01eb000
187faef84	ldr x16,[x16, #0x5a8]
187faef88	mov x17,x8
187faef8c	movk x17,#0x6ae1, LSL #48
187faef90	pacda x16,x17
187faef94	str x16,[sp]
187faef98	str d8,[sp, #0x8]
187faef9c	add x8,x8,#0x10
187faefa0	adrp x16,0x187faf000
187faefa4	add x16,x16,#0x5c4
187faefa8	pacia x16,x8
187faefac	adrp x8,0x1e274b000
187faefb0	add x8,x8,#0x2f0
187faefb4	stp x16,x8,[sp, #0x10]
187faefb8	str x20,[sp, #0x20]
187faefbc	mov x1,sp
187faefc0	bl 0x188076420
187faefc4	add x0,x21,#0x30
187faefc8	bl 0x18806e9b0
187faefcc	add x0,x21,#0x28
187faefd0	bl 0x18806e9b0
187faefd4	sub x0,x29,#0x40
187faefd8	bl 0x18806e9b0
187faefdc	sub x0,x29,#0x38
187faefe0	bl 0x18806e9b0
187faefe4	mov x0,x19
187faefe8	ldp x29,x30,[sp, #0xa0]
187faefec	ldp x20,x19,[sp, #0x90]
187faeff0	ldp x22,x21,[sp, #0x80]
187faeff4	ldp d9,d8,[sp, #0x70]
187faeff8	add sp,sp,#0xb0
187faeffc	autibsp
187faf000	eor x16,x30,x30, LSL #0x1
187faf004	tbz x16,#0x3e,0x187faf00c
187faf008	brk #0xc471
187faf00c	b 0x18806e970
187faf010	mov x19,x0
187faf014	add x0,x21,#0x30
187faf018	bl 0x18806e9b0
187faf01c	add x0,x21,#0x28
187faf020	bl 0x18806e9b0
187faf024	sub x0,x29,#0x40
187faf028	bl 0x18806e9b0
187faf02c	sub x0,x29,#0x38
187faf030	bl 0x18806e9b0
187faf034	mov x0,x19
187faf038	bl 0x18806c090
