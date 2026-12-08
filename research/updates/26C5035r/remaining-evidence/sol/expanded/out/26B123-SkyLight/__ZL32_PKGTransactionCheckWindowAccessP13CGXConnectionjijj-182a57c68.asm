182a57c68	pacibsp
182a57c6c	sub sp,sp,#0x70
182a57c70	stp x24,x23,[sp, #0x30]
182a57c74	stp x22,x21,[sp, #0x40]
182a57c78	stp x20,x19,[sp, #0x50]
182a57c7c	stp x29,x30,[sp, #0x60]
182a57c80	add x29,sp,#0x60
182a57c84	mov x21,x4
182a57c88	mov x22,x3
182a57c8c	mov x23,x2
182a57c90	mov x20,x0
182a57c94	adrp x8,0x1e01cc000
182a57c98	ldr x8,[x8, #0x7f0]
182a57c9c	ldr x8,[x8]
182a57ca0	str x8,[sp, #0x28]
182a57ca4	mov x0,x1
182a57ca8	bl 0x1829ef0e4
182a57cac	mov x19,x0
182a57cb0	cbz x0,0x182a57cfc
182a57cb4	mov x0,x20
182a57cb8	mov x1,x23
182a57cbc	mov x2,x19
182a57cc0	mov w3,#0x0
182a57cc4	mov x4,x22
182a57cc8	bl 0x18286485c
182a57ccc	tbnz w0,#0x0,0x182a57cfc
182a57cd0	cbz w21,0x182a57cf8
182a57cd4	ldr w8,[x19, #0x8dc]
182a57cd8	cmp w8,#0x2
182a57cdc	b.ne 0x182a57cf8
182a57ce0	add x8,sp,#0x8
182a57ce4	mov x0,x20
182a57ce8	bl 0x1828d3e5c
182a57cec	add x0,sp,#0x8
182a57cf0	bl 0x1827199c0
182a57cf4	tbnz w0,#0x0,0x182a57cfc
182a57cf8	mov x19,#0x0
182a57cfc	ldr x8,[sp, #0x28]
182a57d00	adrp x9,0x1e01cc000
182a57d04	ldr x9,[x9, #0x7f0]
182a57d08	ldr x9,[x9]
182a57d0c	cmp x9,x8
182a57d10	b.ne 0x182a57d30
182a57d14	mov x0,x19
182a57d18	ldp x29,x30,[sp, #0x60]
182a57d1c	ldp x20,x19,[sp, #0x50]
182a57d20	ldp x22,x21,[sp, #0x40]
182a57d24	ldp x24,x23,[sp, #0x30]
182a57d28	add sp,sp,#0x70
182a57d2c	retab
182a57d30	bl 0x18806c140
