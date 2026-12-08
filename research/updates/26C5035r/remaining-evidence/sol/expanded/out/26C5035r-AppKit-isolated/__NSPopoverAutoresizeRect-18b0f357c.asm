18b0f357c	cbz x0,0x18b0f35f8
18b0f3580	pacibsp
18b0f3584	stp d13,d12,[sp, #-0x50]!
18b0f3588	stp d11,d10,[sp, #0x10]
18b0f358c	stp d9,d8,[sp, #0x20]
18b0f3590	stp x20,x19,[sp, #0x30]
18b0f3594	stp x29,x30,[sp, #0x40]
18b0f3598	add x29,sp,#0x40
18b0f359c	mov x19,x0
18b0f35a0	mov v8.16B,v7.16B
18b0f35a4	mov v9.16B,v6.16B
18b0f35a8	ldp d11,d10,[x29, #0x20]
18b0f35ac	fneg d4,d4
18b0f35b0	fneg d5,d5
18b0f35b4	ldp d13,d12,[x29, #0x10]
18b0f35b8	bl 0x190105090
18b0f35bc	mov v4.16B,v9.16B
18b0f35c0	mov v5.16B,v8.16B
18b0f35c4	mov v6.16B,v11.16B
18b0f35c8	mov v7.16B,v10.16B
18b0f35cc	mov x0,x19
18b0f35d0	bl 0x18ad58a60
18b0f35d4	mov v4.16B,v13.16B
18b0f35d8	mov v5.16B,v12.16B
18b0f35dc	bl 0x190105090
18b0f35e0	ldp x29,x30,[sp, #0x40]
18b0f35e4	ldp x20,x19,[sp, #0x30]
18b0f35e8	ldp d9,d8,[sp, #0x20]
18b0f35ec	ldp d11,d10,[sp, #0x10]
18b0f35f0	ldp d13,d12,[sp], #0x50
18b0f35f4	autibsp
18b0f35f8	ret
