18ee3c8a8	pacibsp
18ee3c8ac	sub sp,sp,#0x50
18ee3c8b0	stp d13,d12,[sp, #0x10]
18ee3c8b4	stp d11,d10,[sp, #0x20]
18ee3c8b8	stp d9,d8,[sp, #0x30]
18ee3c8bc	stp x29,x30,[sp, #0x40]
18ee3c8c0	add x29,sp,#0x40
18ee3c8c4	mov v8.16B,v5.16B
18ee3c8c8	mov v9.16B,v4.16B
18ee3c8cc	mov v10.16B,v3.16B
18ee3c8d0	mov v11.16B,v2.16B
18ee3c8d4	mov v12.16B,v1.16B
18ee3c8d8	mov v13.16B,v0.16B
18ee3c8dc	adrp x8,0x1e0883000
18ee3c8e0	ldr x8,[x8, #0xe70]
18ee3c8e4	stp x0,x8,[sp]
18ee3c8e8	adrp x8,0x1f5225000
18ee3c8ec	add x1,x8,#0xd20
18ee3c8f0	mov x0,sp
18ee3c8f4	bl 0x19010ce60
18ee3c8f8	cbz x0,0x18ee3c908
18ee3c8fc	stp d13,d12,[x0, #0x8]
18ee3c900	stp d11,d10,[x0, #0x18]
18ee3c904	stp d9,d8,[x0, #0x28]
18ee3c908	ldp x29,x30,[sp, #0x40]
18ee3c90c	ldp d9,d8,[sp, #0x30]
18ee3c910	ldp d11,d10,[sp, #0x20]
18ee3c914	ldp d13,d12,[sp, #0x10]
18ee3c918	add sp,sp,#0x50
18ee3c91c	retab
