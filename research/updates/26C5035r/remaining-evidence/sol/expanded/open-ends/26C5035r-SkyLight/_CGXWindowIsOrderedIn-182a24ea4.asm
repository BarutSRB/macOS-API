182a24ea4	cbz x0,0x182a24eb4
182a24ea8	ldrb w8,[x0, #0x976]
182a24eac	ubfx w0,w8,#0x2,#0x1
182a24eb0	ret
182a24eb4	pacibsp
182a24eb8	sub sp,sp,#0x30
182a24ebc	stp x20,x19,[sp, #0x10]
182a24ec0	stp x29,x30,[sp, #0x20]
182a24ec4	add x29,sp,#0x20
182a24ec8	adrp x8,0x1ed947000
182a24ecc	ldr x19,[x8, #0xf68]
182a24ed0	mov x0,x19
182a24ed4	mov w1,#0x0
182a24ed8	bl 0x1880770b0
182a24edc	cbz w0,0x182a24f1c
182a24ee0	adrp x8,0x182c55000
182a24ee4	ldr d0,[x8, #0x298]
182a24ee8	str s0,[sp]
182a24eec	adrp x8,0x182ca6000
182a24ef0	add x8,x8,#0xad2
182a24ef4	stur x8,[sp, #0x4]
182a24ef8	adrp x0,0x1826af000
182a24efc	add x0,x0,#0x0
182a24f00	adrp x3,0x182cfa000
182a24f04	add x3,x3,#0xa73
182a24f08	mov x4,sp
182a24f0c	mov x1,x19
182a24f10	mov w2,#0x0
182a24f14	mov w5,#0xc
182a24f18	bl 0x188075f70
182a24f1c	adrp x8,0x1eb1b9000
182a24f20	ldr x8,[x8, #0x578]
182a24f24	cmn x8,#0x1
182a24f28	b.ne 0x182a24f44
182a24f2c	mov w0,#0x0
182a24f30	ldp x29,x30,[sp, #0x20]
182a24f34	ldp x20,x19,[sp, #0x10]
182a24f38	add sp,sp,#0x30
182a24f3c	autibsp
182a24f40	ret
182a24f44	adrp x0,0x1eb1b9000
182a24f48	add x0,x0,#0x578
182a24f4c	adrp x1,0x1e2232000
182a24f50	add x1,x1,#0x660
182a24f54	bl 0x188076560
182a24f58	mov w0,#0x0
182a24f5c	b 0x182a24f30
