18ee3c4c0	pacibsp
18ee3c4c4	sub sp,sp,#0x40
18ee3c4c8	stp d11,d10,[sp, #0x10]
18ee3c4cc	stp d9,d8,[sp, #0x20]
18ee3c4d0	stp x29,x30,[sp, #0x30]
18ee3c4d4	add x29,sp,#0x30
18ee3c4d8	mov v8.16B,v3.16B
18ee3c4dc	mov v9.16B,v2.16B
18ee3c4e0	mov v10.16B,v1.16B
18ee3c4e4	mov v11.16B,v0.16B
18ee3c4e8	adrp x8,0x1e088b000
18ee3c4ec	ldr x8,[x8, #0xd28]
18ee3c4f0	stp x0,x8,[sp]
18ee3c4f4	adrp x8,0x1f520d000
18ee3c4f8	add x1,x8,#0xd20
18ee3c4fc	mov x0,sp
18ee3c500	bl 0x19010ce60
18ee3c504	cbz x0,0x18ee3c510
18ee3c508	stp d11,d10,[x0, #0x8]
18ee3c50c	stp d9,d8,[x0, #0x18]
18ee3c510	ldp x29,x30,[sp, #0x30]
18ee3c514	ldp d9,d8,[sp, #0x20]
18ee3c518	ldp d11,d10,[sp, #0x10]
18ee3c51c	add sp,sp,#0x40
18ee3c520	retab
