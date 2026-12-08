182b5ed74	pacibsp
182b5ed78	sub sp,sp,#0x30
182b5ed7c	stp x20,x19,[sp, #0x10]
182b5ed80	stp x29,x30,[sp, #0x20]
182b5ed84	add x29,sp,#0x20
182b5ed88	mov x19,x1
182b5ed8c	ldr w8,[x0]
182b5ed90	tbnz w8,#0x1f,0x182b5edb0
182b5ed94	ldr w8,[x0, #0x4]
182b5ed98	cmp w8,#0x24
182b5ed9c	b.ne 0x182b5edb0
182b5eda0	bl 0x182719bbc
182b5eda4	tbz w0,#0x0,0x182b5edcc
182b5eda8	mov w8,#0x3e8
182b5edac	b 0x182b5edec
182b5edb0	mov w8,#0xfffffed0
182b5edb4	str w8,[x19, #0x20]
182b5edb8	adrp x8,0x1e01cc000
182b5edbc	ldr x8,[x8, #0x9f8]
182b5edc0	ldr x8,[x8]
182b5edc4	str x8,[x19, #0x18]
182b5edc8	b 0x182b5edf0
182b5edcc	bl 0x18292fddc
182b5edd0	adrp x8,0x1ed87c000
182b5edd4	ldr x20,[x8, #0x10]
182b5edd8	mov x0,x20
182b5eddc	mov w1,#0x10
182b5ede0	bl 0x1880770a0
182b5ede4	cbnz w0,0x182b5ee00
182b5ede8	mov w8,#0x3ea
182b5edec	str w8,[x19, #0x20]
182b5edf0	ldp x29,x30,[sp, #0x20]
182b5edf4	ldp x20,x19,[sp, #0x10]
182b5edf8	add sp,sp,#0x30
182b5edfc	retab
182b5ee00	strh wzr,[sp]
182b5ee04	adrp x0,0x182693000
182b5ee08	add x0,x0,#0x0
182b5ee0c	adrp x3,0x182cc5000
182b5ee10	add x3,x3,#0xde9
182b5ee14	mov x4,sp
182b5ee18	mov x1,x20
182b5ee1c	mov w2,#0x10
182b5ee20	mov w5,#0x2
182b5ee24	bl 0x188075f50
182b5ee28	b 0x182b5ede8
