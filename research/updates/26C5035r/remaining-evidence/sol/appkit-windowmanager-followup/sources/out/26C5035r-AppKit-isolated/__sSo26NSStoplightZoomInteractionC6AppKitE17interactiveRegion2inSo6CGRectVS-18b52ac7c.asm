18b52ac7c	pacibsp
18b52ac80	sub sp,sp,#0xd0
18b52ac84	stp d15,d14,[sp, #0x60]
18b52ac88	stp d13,d12,[sp, #0x70]
18b52ac8c	stp d11,d10,[sp, #0x80]
18b52ac90	stp d9,d8,[sp, #0x90]
18b52ac94	stp x22,x21,[sp, #0xa0]
18b52ac98	stp x20,x19,[sp, #0xb0]
18b52ac9c	stp x29,x30,[sp, #0xc0]
18b52aca0	add x29,sp,#0xc0
18b52aca4	mov x19,x20
18b52aca8	mov x20,x0
18b52acac	mov x0,x19
18b52acb0	mov x2,x20
18b52acb4	bl 0x190045dd0
18b52acb8	mov v12.16B,v0.16B
18b52acbc	mov v13.16B,v1.16B
18b52acc0	mov v14.16B,v2.16B
18b52acc4	mov v15.16B,v3.16B
18b52acc8	bl 0x190101c80
18b52accc	movi v8.2D,#0x0
18b52acd0	movi v9.2D,#0x0
18b52acd4	movi v10.2D,#0x0
18b52acd8	movi v11.2D,#0x0
18b52acdc	tbnz w0,#0x0,0x18b52af84
18b52ace0	fmov d4,-0x3fde000000000000
18b52ace4	fmov d5,-0x3fde000000000000
18b52ace8	mov v0.16B,v12.16B
18b52acec	mov v1.16B,v13.16B
18b52acf0	mov v2.16B,v14.16B
18b52acf4	mov v3.16B,v15.16B
18b52acf8	bl 0x190101c40
18b52acfc	mov v8.16B,v0.16B
18b52ad00	mov v9.16B,v1.16B
18b52ad04	mov v10.16B,v2.16B
18b52ad08	mov v11.16B,v3.16B
18b52ad0c	bl 0x18b52afd8
18b52ad10	str x0,[sp, #0x58]
18b52ad14	str x19,[sp, #0x40]
18b52ad18	adrp x22,0x1eb4ca000
18b52ad1c	add x22,x22,#0x3e9
18b52ad20	add x1,sp,#0x28
18b52ad24	mov x0,x22
18b52ad28	mov w2,#0x20
18b52ad2c	mov x3,#0x0
18b52ad30	bl 0x1901095e0
18b52ad34	mov x0,x19
18b52ad38	bl 0x190108f20
18b52ad3c	mov x21,x0
18b52ad40	adrp x2,0x1eb4c9000
18b52ad44	add x2,x2,#0x8c0
18b52ad48	adrp x3,0x18b7fd000
18b52ad4c	add x3,x3,#0x660
18b52ad50	adrp x4,0x1eb4ca000
18b52ad54	add x4,x4,#0x3f0
18b52ad58	adrp x5,0x18b7f5000
18b52ad5c	add x5,x5,#0xd90
18b52ad60	add x0,sp,#0x40
18b52ad64	mov x1,x22
18b52ad68	bl 0x18b52a8e4
18b52ad6c	mov x19,x0
18b52ad70	add x0,sp,#0x28
18b52ad74	bl 0x190109830
18b52ad78	add x0,sp,#0x40
18b52ad7c	bl 0x18b224828
18b52ad80	cbz x19,0x18b52af84
18b52ad84	mov x0,x19
18b52ad88	bl 0x1900457e0
18b52ad8c	mov x0,x20
18b52ad90	mov x2,x19
18b52ad94	bl 0x19004af30
18b52ad98	mov v15.16B,v0.16B
18b52ad9c	mov v14.16B,v1.16B
18b52ada0	mov v13.16B,v2.16B
18b52ada4	mov v12.16B,v3.16B
18b52ada8	adrp x8,0x1ed99b000
18b52adac	ldr x8,[x8, #0x178]
18b52adb0	cmn x8,#0x1
18b52adb4	b.ne 0x18b52afb8
18b52adb8	adrp x8,0x1eb50d000
18b52adbc	add x8,x8,#0x600
18b52adc0	ldp d1,d0,[x8]
18b52adc4	stp d1,d0,[sp, #0x8]
18b52adc8	ldp d1,d0,[x8, #0x10]
18b52adcc	stp d1,d0,[sp, #0x18]
18b52add0	mov x0,x21
18b52add4	bl 0x190052810
18b52add8	cmp x0,#0x1
18b52addc	b.gt 0x18b52ae38
18b52ade0	cbz x0,0x18b52aea0
18b52ade4	cmp x0,#0x1
18b52ade8	b.ne 0x18b52ae98
18b52adec	mov v0.16B,v8.16B
18b52adf0	mov v1.16B,v9.16B
18b52adf4	mov v2.16B,v10.16B
18b52adf8	mov v3.16B,v11.16B
18b52adfc	bl 0x190101c20
18b52ae00	str d0,[sp, #0x18]
18b52ae04	mov v0.16B,v15.16B
18b52ae08	mov v1.16B,v14.16B
18b52ae0c	mov v2.16B,v13.16B
18b52ae10	mov v3.16B,v12.16B
18b52ae14	bl 0x190101c20
18b52ae18	ldp d1,d12,[sp, #0x18]
18b52ae1c	fsub d0,d1,d0
18b52ae20	fmov d1,0x4024000000000000
18b52ae24	fminnm d0,d0,d1
18b52ae28	fcmp d0,#0.0
18b52ae2c	movi v1.2D,#0x0
18b52ae30	fcsel d13,d1,d0,ls
18b52ae34	b 0x18b52af3c
18b52ae38	cmp x0,#0x2
18b52ae3c	b.eq 0x18b52aef4
18b52ae40	cmp x0,#0x3
18b52ae44	b.ne 0x18b52ae98
18b52ae48	mov v0.16B,v15.16B
18b52ae4c	mov v1.16B,v14.16B
18b52ae50	mov v2.16B,v13.16B
18b52ae54	mov v3.16B,v12.16B
18b52ae58	bl 0x190101be0
18b52ae5c	mov v12.16B,v0.16B
18b52ae60	mov v0.16B,v8.16B
18b52ae64	mov v1.16B,v9.16B
18b52ae68	mov v2.16B,v10.16B
18b52ae6c	mov v3.16B,v11.16B
18b52ae70	bl 0x190101be0
18b52ae74	fsub d0,d12,d0
18b52ae78	fmov d1,0x4024000000000000
18b52ae7c	fminnm d0,d0,d1
18b52ae80	fcmp d0,#0.0
18b52ae84	movi v1.2D,#0x0
18b52ae88	fcsel d15,d1,d0,ls
18b52ae8c	ldp d13,d12,[sp, #0x18]
18b52ae90	ldr d14,[sp, #0x10]
18b52ae94	b 0x18b52af40
18b52ae98	ldr d12,[sp, #0x20]
18b52ae9c	b 0x18b52af38
18b52aea0	mov v0.16B,v8.16B
18b52aea4	mov v1.16B,v9.16B
18b52aea8	mov v2.16B,v10.16B
18b52aeac	mov v3.16B,v11.16B
18b52aeb0	bl 0x190101c10
18b52aeb4	str d0,[sp, #0x10]
18b52aeb8	mov v0.16B,v15.16B
18b52aebc	mov v1.16B,v14.16B
18b52aec0	mov v2.16B,v13.16B
18b52aec4	mov v3.16B,v12.16B
18b52aec8	bl 0x190101c10
18b52aecc	ldp d1,d13,[sp, #0x10]
18b52aed0	fsub d0,d1,d0
18b52aed4	fmov d1,0x4024000000000000
18b52aed8	fminnm d0,d0,d1
18b52aedc	fcmp d0,#0.0
18b52aee0	movi v1.2D,#0x0
18b52aee4	fcsel d14,d1,d0,ls
18b52aee8	ldr d12,[sp, #0x20]
18b52aeec	ldr d15,[sp, #0x8]
18b52aef0	b 0x18b52af40
18b52aef4	mov v0.16B,v15.16B
18b52aef8	mov v1.16B,v14.16B
18b52aefc	mov v2.16B,v13.16B
18b52af00	mov v3.16B,v12.16B
18b52af04	bl 0x190101bd0
18b52af08	mov v12.16B,v0.16B
18b52af0c	mov v0.16B,v8.16B
18b52af10	mov v1.16B,v9.16B
18b52af14	mov v2.16B,v10.16B
18b52af18	mov v3.16B,v11.16B
18b52af1c	bl 0x190101bd0
18b52af20	fsub d0,d12,d0
18b52af24	fmov d1,0x4024000000000000
18b52af28	fminnm d0,d0,d1
18b52af2c	fcmp d0,#0.0
18b52af30	movi v1.2D,#0x0
18b52af34	fcsel d12,d1,d0,ls
18b52af38	ldr d13,[sp, #0x18]
18b52af3c	ldp d15,d14,[sp, #0x8]
18b52af40	mov x0,x19
18b52af44	bl 0x19005ef10
18b52af48	mov v0.16B,v8.16B
18b52af4c	mov v1.16B,v9.16B
18b52af50	mov v2.16B,v10.16B
18b52af54	mov v3.16B,v11.16B
18b52af58	mov v4.16B,v15.16B
18b52af5c	mov v5.16B,v14.16B
18b52af60	mov v6.16B,v13.16B
18b52af64	mov v7.16B,v12.16B
18b52af68	bl 0x18a66045c
18b52af6c	mov v8.16B,v0.16B
18b52af70	mov v9.16B,v1.16B
18b52af74	mov v10.16B,v2.16B
18b52af78	mov v11.16B,v3.16B
18b52af7c	mov x0,x19
18b52af80	bl 0x190108f10
18b52af84	mov v0.16B,v8.16B
18b52af88	mov v1.16B,v9.16B
18b52af8c	mov v2.16B,v10.16B
18b52af90	mov v3.16B,v11.16B
18b52af94	ldp x29,x30,[sp, #0xc0]
18b52af98	ldp x20,x19,[sp, #0xb0]
18b52af9c	ldp x22,x21,[sp, #0xa0]
18b52afa0	ldp d9,d8,[sp, #0x90]
18b52afa4	ldp d11,d10,[sp, #0x80]
18b52afa8	ldp d13,d12,[sp, #0x70]
18b52afac	ldp d15,d14,[sp, #0x60]
18b52afb0	add sp,sp,#0xd0
18b52afb4	retab
18b52afb8	adrp x0,0x1ed99b000
18b52afbc	add x0,x0,#0x178
18b52afc0	adrp x16,0x18b683000
18b52afc4	add x16,x16,#0x720
18b52afc8	paciza x16
18b52afcc	mov x1,x16
18b52afd0	bl 0x190109ad0
18b52afd4	b 0x18b52adb8
