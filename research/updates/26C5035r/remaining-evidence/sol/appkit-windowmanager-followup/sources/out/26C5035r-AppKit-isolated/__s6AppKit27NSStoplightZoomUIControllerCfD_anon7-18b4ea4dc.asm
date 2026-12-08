18b4ea4dc	pacibsp
18b4ea4e0	stp d15,d14,[sp, #-0xa0]!
18b4ea4e4	stp d13,d12,[sp, #0x10]
18b4ea4e8	stp d11,d10,[sp, #0x20]
18b4ea4ec	stp d9,d8,[sp, #0x30]
18b4ea4f0	stp x28,x27,[sp, #0x40]
18b4ea4f4	stp x26,x25,[sp, #0x50]
18b4ea4f8	stp x24,x23,[sp, #0x60]
18b4ea4fc	stp x22,x21,[sp, #0x70]
18b4ea500	stp x20,x19,[sp, #0x80]
18b4ea504	stp x29,x30,[sp, #0x90]
18b4ea508	add x29,sp,#0x90
18b4ea50c	sub sp,sp,#0x30
18b4ea510	mov x19,x20
18b4ea514	mov x23,x1
18b4ea518	mov x25,x0
18b4ea51c	mov x0,#0x0
18b4ea520	bl 0x1900f9560
18b4ea524	mov x24,x0
18b4ea528	mov x9,x0
18b4ea52c	ldr x8,[x9, #-0x8]!
18b4ea530	mov x16,x8
18b4ea534	mov x17,x9
18b4ea538	movk x17,#0x2e3f, LSL #48
18b4ea53c	autda x16,x17
18b4ea540	mov x17,x16
18b4ea544	xpacd x17
18b4ea548	cmp x16,x17
18b4ea54c	b.eq 0x18b4ea554
18b4ea550	brk #0xc472
18b4ea554	mov x20,x16
18b4ea558	mov x16,x8
18b4ea55c	mov x17,x9
18b4ea560	movk x17,#0x2e3f, LSL #48
18b4ea564	autda x16,x17
18b4ea568	ldr x8,[x16, #0x40]
18b4ea56c	mov x9,x8
18b4ea570	adrp x17,0x1e2111000
18b4ea574	add x17,x17,#0x118
18b4ea578	ldr x16,[x17]
18b4ea57c	blraa x16,x17
18b4ea580	mov x9,sp
18b4ea584	add x10,x8,#0xf
18b4ea588	and x12,x10,#-0x10
18b4ea58c	sub x26,x9,x12
18b4ea590	mov sp,x26
18b4ea594	mov x9,x8
18b4ea598	adrp x17,0x1e2111000
18b4ea59c	add x17,x17,#0x118
18b4ea5a0	ldr x16,[x17]
18b4ea5a4	blraa x16,x17
18b4ea5a8	mov x9,sp
18b4ea5ac	sub x27,x9,x12
18b4ea5b0	mov sp,x27
18b4ea5b4	mov x9,x8
18b4ea5b8	adrp x17,0x1e2111000
18b4ea5bc	add x17,x17,#0x118
18b4ea5c0	ldr x16,[x17]
18b4ea5c4	blraa x16,x17
18b4ea5c8	mov x8,sp
18b4ea5cc	sub x28,x8,x12
18b4ea5d0	mov sp,x28
18b4ea5d4	mov x0,x25
18b4ea5d8	bl 0x190085b30
18b4ea5dc	cmp x0,#0x3
18b4ea5e0	b.gt 0x18b4ea694
18b4ea5e4	cmp x0,#0x1
18b4ea5e8	b.eq 0x18b4ea7e8
18b4ea5ec	cmp x0,#0x2
18b4ea5f0	b.eq 0x18b4eb2cc
18b4ea5f4	cmp x0,#0x3
18b4ea5f8	b.ne 0x18b4eb3ac
18b4ea5fc	stur x20,[x29, #-0xb0]
18b4ea600	mov x0,x19
18b4ea604	mov x1,x23
18b4ea608	mov x2,x25
18b4ea60c	bl 0x18b4eb458
18b4ea610	adrp x8,0x1eb4c8000
18b4ea614	ldr x8,[x8, #0x4e0]
18b4ea618	str xzr,[x19, x8#0x0]
18b4ea61c	adrp x8,0x1eb4c8000
18b4ea620	ldr x8,[x8, #0x450]
18b4ea624	add x20,x19,x8
18b4ea628	sub x1,x29,#0xa8
18b4ea62c	mov x0,x20
18b4ea630	mov w2,#0x1
18b4ea634	mov x3,#0x0
18b4ea638	bl 0x1901095e0
18b4ea63c	ldr x22,[x20]
18b4ea640	adrp x11,0x1e01ca000
18b4ea644	ldr x11,[x11, #0x340]
18b4ea648	str x11,[x20]
18b4ea64c	ldr x8,[x22, #0x10]
18b4ea650	ldr x9,[x11, #0x10]
18b4ea654	cmp x8,x9
18b4ea658	b.ne 0x18b4ea8f0
18b4ea65c	cmp x8,#0x0
18b4ea660	ccmp x22,x11,#0x4,ne
18b4ea664	b.eq 0x18b4ea8f8
18b4ea668	mov x9,#0x0
18b4ea66c	add x10,x22,#0x20
18b4ea670	add x11,x11,#0x20
18b4ea674	ldr x12,[x10, x9, LSL #0x3]
18b4ea678	ldr x13,[x11, x9, LSL #0x3]
18b4ea67c	cmp x12,x13
18b4ea680	b.ne 0x18b4ea8f0
18b4ea684	add x9,x9,#0x1
18b4ea688	subs x8,x8,#0x1
18b4ea68c	b.ne 0x18b4ea674
18b4ea690	b 0x18b4ea8f8
18b4ea694	sub x8,x0,#0x4
18b4ea698	cmp x8,#0x2
18b4ea69c	b.cs 0x18b4eb3ac
18b4ea6a0	mov x0,x19
18b4ea6a4	mov x1,x23
18b4ea6a8	mov x2,x25
18b4ea6ac	bl 0x18b4eb458
18b4ea6b0	adrp x8,0x1eb4c8000
18b4ea6b4	ldr x8,[x8, #0x4d0]
18b4ea6b8	add x9,x19,x8
18b4ea6bc	stp xzr,xzr,[x9]
18b4ea6c0	adrp x8,0x1eb4c8000
18b4ea6c4	ldr x8,[x8, #0x4d8]
18b4ea6c8	str xzr,[x19, x8#0x0]
18b4ea6cc	adrp x8,0x1eb4c8000
18b4ea6d0	ldr x8,[x8, #0x4e0]
18b4ea6d4	str xzr,[x19, x8#0x0]
18b4ea6d8	adrp x8,0x1eb4c8000
18b4ea6dc	ldr x8,[x8, #0x450]
18b4ea6e0	add x20,x19,x8
18b4ea6e4	sub x1,x29,#0xa8
18b4ea6e8	mov x0,x20
18b4ea6ec	mov w2,#0x1
18b4ea6f0	mov x3,#0x0
18b4ea6f4	bl 0x1901095e0
18b4ea6f8	ldr x21,[x20]
18b4ea6fc	adrp x11,0x1e01ca000
18b4ea700	ldr x11,[x11, #0x340]
18b4ea704	str x11,[x20]
18b4ea708	ldr x8,[x21, #0x10]
18b4ea70c	ldr x9,[x11, #0x10]
18b4ea710	cmp x8,x9
18b4ea714	b.ne 0x18b4ea750
18b4ea718	cmp x8,#0x0
18b4ea71c	ccmp x21,x11,#0x4,ne
18b4ea720	b.eq 0x18b4ea758
18b4ea724	mov x9,#0x0
18b4ea728	add x10,x21,#0x20
18b4ea72c	add x11,x11,#0x20
18b4ea730	ldr x12,[x10, x9, LSL #0x3]
18b4ea734	ldr x13,[x11, x9, LSL #0x3]
18b4ea738	cmp x12,x13
18b4ea73c	b.ne 0x18b4ea750
18b4ea740	add x9,x9,#0x1
18b4ea744	subs x8,x8,#0x1
18b4ea748	b.ne 0x18b4ea730
18b4ea74c	b 0x18b4ea758
18b4ea750	mov x20,x19
18b4ea754	bl 0x18b4eb828
18b4ea758	mov x0,x21
18b4ea75c	bl 0x1901095f0
18b4ea760	adrp x8,0x1eb4c8000
18b4ea764	ldr x8,[x8, #0x468]
18b4ea768	ldr x0,[x19, x8#0x0]
18b4ea76c	cbz x0,0x18b4eb3ac
18b4ea770	bl 0x190108f20
18b4ea774	mov x20,x0
18b4ea778	bl 0x18b4e8d44
18b4ea77c	mov x19,x0
18b4ea780	lsr x8,x0,#0x3e
18b4ea784	cbnz x8,0x18b4eb284
18b4ea788	and x8,x19,#0xffffffffffffff8
18b4ea78c	ldr x21,[x8, #0x10]
18b4ea790	cbz x21,0x18b4eb29c
18b4ea794	cmp x21,#0x1
18b4ea798	b.lt 0x18b4eb3dc
18b4ea79c	mov x22,#0x0
18b4ea7a0	and x24,x19,#-0x3fffffffffffffff
18b4ea7a4	add x25,x19,#0x20
18b4ea7a8	b 0x18b4ea7d8
18b4ea7ac	mov x0,x22
18b4ea7b0	mov x1,x19
18b4ea7b4	bl 0x1900fd8a0
18b4ea7b8	mov x23,x0
18b4ea7bc	add x22,x22,#0x1
18b4ea7c0	mov w2,#0x0
18b4ea7c4	bl 0x190057050
18b4ea7c8	mov x0,x23
18b4ea7cc	bl 0x190108f10
18b4ea7d0	cmp x21,x22
18b4ea7d4	b.eq 0x18b4eb29c
18b4ea7d8	cbnz x24,0x18b4ea7ac
18b4ea7dc	ldr x0,[x25, x22, LSL #0x3]
18b4ea7e0	bl 0x190108f20
18b4ea7e4	b 0x18b4ea7b8
18b4ea7e8	adrp x8,0x1eb4c8000
18b4ea7ec	ldr x8,[x8, #0x470]
18b4ea7f0	ldr x20,[x19, x8#0x0]
18b4ea7f4	cbz x20,0x18b4ea840
18b4ea7f8	adrp x1,0x1ed99b000
18b4ea7fc	add x1,x1,#0xe40
18b4ea800	adrp x2,0x1e0770000
18b4ea804	add x2,x2,#0x5d8
18b4ea808	mov x0,#0x0
18b4ea80c	bl 0x18b223a9c
18b4ea810	mov x22,x0
18b4ea814	mov x0,x20
18b4ea818	bl 0x190108f20
18b4ea81c	mov x24,x0
18b4ea820	mov x0,x23
18b4ea824	mov x1,x24
18b4ea828	mov x20,x22
18b4ea82c	bl 0x1900fd350
18b4ea830	mov x20,x0
18b4ea834	mov x0,x24
18b4ea838	bl 0x190108f10
18b4ea83c	tbnz w20,#0x0,0x18b4eacc8
18b4ea840	mov x0,x23
18b4ea844	mov x2,#0x0
18b4ea848	bl 0x1900855a0
18b4ea84c	mov x29,x29
18b4ea850	bl 0x190108f50
18b4ea854	cbz x0,0x18b4eab5c
18b4ea858	bl 0x190108f20
18b4ea85c	mov x20,x0
18b4ea860	mov x0,x25
18b4ea864	mov x2,x20
18b4ea868	bl 0x190062aa0
18b4ea86c	mov v8.16B,v0.16B
18b4ea870	mov v9.16B,v1.16B
18b4ea874	mov x0,x20
18b4ea878	bl 0x1900457e0
18b4ea87c	mov v10.16B,v0.16B
18b4ea880	mov v11.16B,v1.16B
18b4ea884	mov v12.16B,v2.16B
18b4ea888	mov v13.16B,v3.16B
18b4ea88c	mov x0,x20
18b4ea890	bl 0x190108f10
18b4ea894	mov v0.16B,v10.16B
18b4ea898	mov v1.16B,v11.16B
18b4ea89c	mov v2.16B,v12.16B
18b4ea8a0	mov v3.16B,v13.16B
18b4ea8a4	bl 0x190101bf0
18b4ea8a8	mov v14.16B,v0.16B
18b4ea8ac	mov v0.16B,v10.16B
18b4ea8b0	mov v1.16B,v11.16B
18b4ea8b4	mov v2.16B,v12.16B
18b4ea8b8	mov v3.16B,v13.16B
18b4ea8bc	bl 0x190101c00
18b4ea8c0	mov v10.16B,v0.16B
18b4ea8c4	mov x0,x20
18b4ea8c8	bl 0x190108f10
18b4ea8cc	fsub d0,d14,d8
18b4ea8d0	fsub d1,d10,d9
18b4ea8d4	bl 0x190108920
18b4ea8d8	mov v8.16B,v0.16B
18b4ea8dc	mov x8,#0x7fefffffffffffff
18b4ea8e0	fmov d0,x8
18b4ea8e4	fcmp d8,d0
18b4ea8e8	b.pl 0x18b4eab60
18b4ea8ec	b 0x18b4eab64
18b4ea8f0	mov x20,x19
18b4ea8f4	bl 0x18b4eb828
18b4ea8f8	mov x0,x22
18b4ea8fc	bl 0x1901095f0
18b4ea900	adrp x8,0x1eb4c8000
18b4ea904	ldr x8,[x8, #0x470]
18b4ea908	stur x8,[x29, #-0xb8]
18b4ea90c	ldr x20,[x19, x8#0x0]
18b4ea910	adrp x21,0x1eb4c8000
18b4ea914	cbz x20,0x18b4ea96c
18b4ea918	adrp x1,0x1ed99b000
18b4ea91c	add x1,x1,#0xe40
18b4ea920	adrp x2,0x1e0770000
18b4ea924	add x2,x2,#0x5d8
18b4ea928	mov x0,#0x0
18b4ea92c	bl 0x18b223a9c
18b4ea930	mov x22,x0
18b4ea934	mov x0,x20
18b4ea938	bl 0x190108f20
18b4ea93c	mov x21,x25
18b4ea940	mov x25,x0
18b4ea944	mov x0,x23
18b4ea948	mov x1,x25
18b4ea94c	mov x20,x22
18b4ea950	bl 0x1900fd350
18b4ea954	mov x20,x0
18b4ea958	mov x0,x25
18b4ea95c	mov x25,x21
18b4ea960	adrp x21,0x1eb4c8000
18b4ea964	bl 0x190108f10
18b4ea968	tbnz w20,#0x0,0x18b4ea984
18b4ea96c	ldr x8,[x21, #0x4e8]
18b4ea970	ldrb w8,[x19, x8]
18b4ea974	cmp w8,#0x1
18b4ea978	b.ne 0x18b4ea984
18b4ea97c	mov x20,x19
18b4ea980	bl 0x18b4efce4
18b4ea984	adrp x8,0x1eb4c8000
18b4ea988	ldr x8,[x8, #0x468]
18b4ea98c	ldr x0,[x19, x8#0x0]
18b4ea990	cbz x0,0x18b4eb03c
18b4ea994	ldr x8,[x21, #0x4e8]
18b4ea998	ldrb w8,[x19, x8]
18b4ea99c	cmp w8,#0x2
18b4ea9a0	b.ne 0x18b4eb03c
18b4ea9a4	bl 0x190108f20
18b4ea9a8	mov x21,x0
18b4ea9ac	stur x25,[x29, #-0xc0]
18b4ea9b0	mov x0,x25
18b4ea9b4	mov x1,x23
18b4ea9b8	mov x20,x19
18b4ea9bc	bl 0x18b4ea3e8
18b4ea9c0	mov x20,x21
18b4ea9c4	bl 0x18b4e914c
18b4ea9c8	mov x23,x0
18b4ea9cc	ldr x8,[x0, #0x10]
18b4ea9d0	cbz x8,0x18b4eaec4
18b4ea9d4	ldr x8,[x23, #0x20]
18b4ea9d8	cmp x8,#0x2
18b4ea9dc	b.ne 0x18b4eada4
18b4ea9e0	ldur x8,[x29, #-0xb8]
18b4ea9e4	ldr x0,[x19, x8#0x0]
18b4ea9e8	cbz x0,0x18b4eada4
18b4ea9ec	bl 0x190068430
18b4ea9f0	mov x29,x29
18b4ea9f4	bl 0x190108f50
18b4ea9f8	cbz x0,0x18b4eada4
18b4ea9fc	mov x22,x0
18b4eaa00	mov w2,#0x2
18b4eaa04	bl 0x1900855a0
18b4eaa08	mov x29,x29
18b4eaa0c	bl 0x190108f50
18b4eaa10	mov x20,x0
18b4eaa14	mov x0,x22
18b4eaa18	bl 0x190108f10
18b4eaa1c	cbz x20,0x18b4eada4
18b4eaa20	mov x0,x20
18b4eaa24	bl 0x1900470c0
18b4eaa28	mov x29,x29
18b4eaa2c	bl 0x190108f50
18b4eaa30	mov x22,x0
18b4eaa34	mov x0,x20
18b4eaa38	bl 0x190108f10
18b4eaa3c	cbz x22,0x18b4eada4
18b4eaa40	adrp x25,0x1e0770000
18b4eaa44	ldr x0,[x25, #0xb58]
18b4eaa48	bl 0x190108ef0
18b4eaa4c	mov x1,x0
18b4eaa50	mov x0,x22
18b4eaa54	bl 0x1901097b0
18b4eaa58	cbz x0,0x18b4ead9c
18b4eaa5c	bl 0x190069140
18b4eaa60	mov x20,x0
18b4eaa64	mov x0,x22
18b4eaa68	bl 0x190108f10
18b4eaa6c	tbz w20,#0x0,0x18b4eada4
18b4eaa70	adrp x8,0x1eb4c8000
18b4eaa74	ldr x9,[x8, #0x4f8]
18b4eaa78	ldrb w8,[x19, x9]
18b4eaa7c	tbnz w8,#0x0,0x18b4eada4
18b4eaa80	stur x9,[x29, #-0xb8]
18b4eaa84	adrp x8,0x1eb4c6000
18b4eaa88	ldr x8,[x8, #0x280]
18b4eaa8c	cmn x8,#0x1
18b4eaa90	b.ne 0x18b4eb434
18b4eaa94	adrp x1,0x1eb4c6000
18b4eaa98	add x1,x1,#0x288
18b4eaa9c	mov x0,x24
18b4eaaa0	bl 0x18b22ada4
18b4eaaa4	mov x1,x0
18b4eaaa8	ldur x22,[x29, #-0xb0]
18b4eaaac	mov x8,x22
18b4eaab0	ldr x9,[x8, #0x10]!
18b4eaab4	mov x0,x28
18b4eaab8	mov x2,x24
18b4eaabc	mov x17,x8
18b4eaac0	movk x17,#0xe3ba, LSL #48
18b4eaac4	blraa x9,x17
18b4eaac8	mov x20,x28
18b4eaacc	bl 0x1900f9540
18b4eaad0	mov x20,x0
18b4eaad4	bl 0x1900fd070
18b4eaad8	mov x26,x0
18b4eaadc	and w1,w0,#0xff
18b4eaae0	mov x0,x20
18b4eaae4	bl 0x1900f60c0
18b4eaae8	cbz w0,0x18b4eb194
18b4eaaec	mov w0,#0x2
18b4eaaf0	mov x1,#-0x1
18b4eaaf4	bl 0x190109b70
18b4eaaf8	mov x27,x22
18b4eaafc	mov x22,x0
18b4eab00	strh wzr,[x0]
18b4eab04	adrp x0,0x18a3cd000
18b4eab08	add x0,x0,#0x0
18b4eab0c	adrp x3,0x18b936000
18b4eab10	add x3,x3,#0x210
18b4eab14	and w2,w26,#0xff
18b4eab18	mov x1,x20
18b4eab1c	mov x4,x22
18b4eab20	mov w5,#0x2
18b4eab24	bl 0x1900f5b70
18b4eab28	mov x0,x22
18b4eab2c	mov x1,#-0x1
18b4eab30	mov x2,#-0x1
18b4eab34	bl 0x190109b80
18b4eab38	mov x0,x20
18b4eab3c	bl 0x190108f10
18b4eab40	ldr x8,[x27, #0x8]!
18b4eab44	mov x0,x28
18b4eab48	mov x1,x24
18b4eab4c	mov x17,x27
18b4eab50	movk x17,#0x4f8, LSL #48
18b4eab54	blraa x8,x17
18b4eab58	b 0x18b4eb1b4
18b4eab5c	mov x8,#0x7fefffffffffffff
18b4eab60	fmov d8,x8
18b4eab64	mov x0,x23
18b4eab68	mov w2,#0x1
18b4eab6c	bl 0x1900855a0
18b4eab70	mov x29,x29
18b4eab74	bl 0x190108f50
18b4eab78	cbz x0,0x18b4eac10
18b4eab7c	bl 0x190108f20
18b4eab80	mov x20,x0
18b4eab84	mov x0,x25
18b4eab88	mov x2,x20
18b4eab8c	bl 0x190062aa0
18b4eab90	mov v9.16B,v0.16B
18b4eab94	mov v10.16B,v1.16B
18b4eab98	mov x0,x20
18b4eab9c	bl 0x1900457e0
18b4eaba0	mov v11.16B,v0.16B
18b4eaba4	mov v12.16B,v1.16B
18b4eaba8	mov v13.16B,v2.16B
18b4eabac	mov v14.16B,v3.16B
18b4eabb0	mov x0,x20
18b4eabb4	bl 0x190108f10
18b4eabb8	mov v0.16B,v11.16B
18b4eabbc	mov v1.16B,v12.16B
18b4eabc0	mov v2.16B,v13.16B
18b4eabc4	mov v3.16B,v14.16B
18b4eabc8	bl 0x190101bf0
18b4eabcc	mov v15.16B,v0.16B
18b4eabd0	mov v0.16B,v11.16B
18b4eabd4	mov v1.16B,v12.16B
18b4eabd8	mov v2.16B,v13.16B
18b4eabdc	mov v3.16B,v14.16B
18b4eabe0	bl 0x190101c00
18b4eabe4	mov v11.16B,v0.16B
18b4eabe8	mov x0,x20
18b4eabec	bl 0x190108f10
18b4eabf0	fsub d0,d15,d9
18b4eabf4	fsub d1,d11,d10
18b4eabf8	bl 0x190108920
18b4eabfc	fcmp d0,d8
18b4eac00	b.pl 0x18b4eac10
18b4eac04	mov w20,#0x1
18b4eac08	mov v8.16B,v0.16B
18b4eac0c	b 0x18b4eac14
18b4eac10	mov x20,#0x0
18b4eac14	mov x0,x23
18b4eac18	mov w2,#0x2
18b4eac1c	bl 0x1900855a0
18b4eac20	mov x29,x29
18b4eac24	bl 0x190108f50
18b4eac28	cbz x0,0x18b4eacb8
18b4eac2c	bl 0x190108f20
18b4eac30	mov x22,x0
18b4eac34	mov x0,x25
18b4eac38	mov x2,x22
18b4eac3c	bl 0x190062aa0
18b4eac40	mov v9.16B,v0.16B
18b4eac44	mov v10.16B,v1.16B
18b4eac48	mov x0,x22
18b4eac4c	bl 0x1900457e0
18b4eac50	mov v11.16B,v0.16B
18b4eac54	mov v12.16B,v1.16B
18b4eac58	mov v13.16B,v2.16B
18b4eac5c	mov v14.16B,v3.16B
18b4eac60	mov x0,x22
18b4eac64	bl 0x190108f10
18b4eac68	mov v0.16B,v11.16B
18b4eac6c	mov v1.16B,v12.16B
18b4eac70	mov v2.16B,v13.16B
18b4eac74	mov v3.16B,v14.16B
18b4eac78	bl 0x190101bf0
18b4eac7c	mov v15.16B,v0.16B
18b4eac80	mov v0.16B,v11.16B
18b4eac84	mov v1.16B,v12.16B
18b4eac88	mov v2.16B,v13.16B
18b4eac8c	mov v3.16B,v14.16B
18b4eac90	bl 0x190101c00
18b4eac94	mov v11.16B,v0.16B
18b4eac98	mov x0,x22
18b4eac9c	bl 0x190108f10
18b4eaca0	fsub d0,d15,d9
18b4eaca4	fsub d1,d11,d10
18b4eaca8	bl 0x190108920
18b4eacac	fcmp d0,d8
18b4eacb0	b.pl 0x18b4eacb8
18b4eacb4	mov w20,#0x2
18b4eacb8	mov x0,x23
18b4eacbc	mov x1,x20
18b4eacc0	mov x20,x19
18b4eacc4	bl 0x18b4e9e54
18b4eacc8	mov x0,x25
18b4eaccc	bl 0x19008a0c0
18b4eacd0	mov x29,x29
18b4eacd4	bl 0x190108f50
18b4eacd8	cbz x0,0x18b4eb454
18b4eacdc	mov x22,x0
18b4eace0	adrp x1,0x1eb4c4000
18b4eace4	add x1,x1,#0xcc8
18b4eace8	adrp x2,0x1e0770000
18b4eacec	add x2,x2,#0x3b0
18b4eacf0	mov x0,#0x0
18b4eacf4	bl 0x18b223a9c
18b4eacf8	mov x1,x0
18b4eacfc	mov x0,x22
18b4ead00	bl 0x1900fca20
18b4ead04	mov x20,x0
18b4ead08	mov x0,x22
18b4ead0c	bl 0x190108f10
18b4ead10	lsr x8,x20,#0x3e
18b4ead14	cbnz x8,0x18b4eb2b0
18b4ead18	and x8,x20,#0xffffffffffffff8
18b4ead1c	ldr x0,[x8, #0x10]
18b4ead20	cbz x0,0x18b4eb2c4
18b4ead24	tst x20,#-0x3fffffffffffffff
18b4ead28	b.ne 0x18b4eb3e0
18b4ead2c	and x8,x20,#0xffffffffffffff8
18b4ead30	ldr x8,[x8, #0x10]
18b4ead34	cbz x8,0x18b4eb3f0
18b4ead38	ldr x0,[x20, #0x20]
18b4ead3c	bl 0x190108f20
18b4ead40	mov x22,x0
18b4ead44	mov x0,x20
18b4ead48	bl 0x1901095f0
18b4ead4c	mov x0,x25
18b4ead50	mov x2,#0x0
18b4ead54	bl 0x190062aa0
18b4ead58	adrp x8,0x1eb4c8000
18b4ead5c	ldr x8,[x8, #0x4d0]
18b4ead60	add x9,x19,x8
18b4ead64	stp d0,d1,[x9]
18b4ead68	bl 0x18a8ac8e4
18b4ead6c	adrp x8,0x1eb4c8000
18b4ead70	ldr x8,[x8, #0x4d8]
18b4ead74	str d0,[x19,x8]
18b4ead78	mov x0,x22
18b4ead7c	bl 0x1900371d0
18b4ead80	mov x20,x0
18b4ead84	mov x0,x22
18b4ead88	bl 0x190108f10
18b4ead8c	adrp x8,0x1eb4c8000
18b4ead90	ldr x8,[x8, #0x4e0]
18b4ead94	str x20,[x19, x8#0x0]
18b4ead98	b 0x18b4eb2cc
18b4ead9c	mov x0,x22
18b4eada0	bl 0x190108f10
18b4eada4	ldr x8,[x23, #0x10]
18b4eada8	cbz x8,0x18b4eaec4
18b4eadac	ldr x8,[x23, #0x20]
18b4eadb0	cmp x8,#0x2
18b4eadb4	b.hi 0x18b4eaec4
18b4eadb8	adrp x9,0x1e0704000
18b4eadbc	add x9,x9,#0xb08
18b4eadc0	ldr x8,[x9, x8, LSL #0x3]
18b4eadc4	ldr x8,[x8]
18b4eadc8	ldr x20,[x21, x8#0x0]
18b4eadcc	mov x0,x20
18b4eadd0	bl 0x190108f20
18b4eadd4	cbz x20,0x18b4eaec4
18b4eadd8	mov x28,x0
18b4eaddc	adrp x8,0x1eb4c6000
18b4eade0	ldr x8,[x8, #0x280]
18b4eade4	cmn x8,#0x1
18b4eade8	b.ne 0x18b4eb414
18b4eadec	adrp x1,0x1eb4c6000
18b4eadf0	add x1,x1,#0x288
18b4eadf4	mov x0,x24
18b4eadf8	bl 0x18b22ada4
18b4eadfc	mov x1,x0
18b4eae00	ldur x22,[x29, #-0xb0]
18b4eae04	mov x8,x22
18b4eae08	ldr x9,[x8, #0x10]!
18b4eae0c	mov x0,x27
18b4eae10	mov x2,x24
18b4eae14	mov x17,x8
18b4eae18	movk x17,#0xe3ba, LSL #48
18b4eae1c	blraa x9,x17
18b4eae20	mov x20,x27
18b4eae24	bl 0x1900f9540
18b4eae28	mov x20,x0
18b4eae2c	bl 0x1900fd070
18b4eae30	mov x26,x0
18b4eae34	and w1,w0,#0xff
18b4eae38	mov x0,x20
18b4eae3c	bl 0x1900f60c0
18b4eae40	ldur x25,[x29, #-0xc0]
18b4eae44	cbz w0,0x18b4eb048
18b4eae48	mov w0,#0x2
18b4eae4c	mov x1,#-0x1
18b4eae50	bl 0x190109b70
18b4eae54	mov x25,x28
18b4eae58	mov x28,x22
18b4eae5c	mov x22,x0
18b4eae60	strh wzr,[x0]
18b4eae64	adrp x0,0x18a3cd000
18b4eae68	add x0,x0,#0x0
18b4eae6c	adrp x3,0x18b936000
18b4eae70	add x3,x3,#0x1f0
18b4eae74	and w2,w26,#0xff
18b4eae78	mov x1,x20
18b4eae7c	mov x4,x22
18b4eae80	mov w5,#0x2
18b4eae84	bl 0x1900f5b70
18b4eae88	mov x0,x22
18b4eae8c	mov x1,#-0x1
18b4eae90	mov x2,#-0x1
18b4eae94	bl 0x190109b80
18b4eae98	mov x0,x20
18b4eae9c	bl 0x190108f10
18b4eaea0	ldr x8,[x28, #0x8]!
18b4eaea4	mov x0,x27
18b4eaea8	mov x1,x24
18b4eaeac	mov x17,x28
18b4eaeb0	movk x17,#0x4f8, LSL #48
18b4eaeb4	blraa x8,x17
18b4eaeb8	mov x28,x25
18b4eaebc	ldur x25,[x29, #-0xc0]
18b4eaec0	b 0x18b4eb068
18b4eaec4	mov x25,x21
18b4eaec8	mov x0,x23
18b4eaecc	bl 0x1901095f0
18b4eaed0	adrp x8,0x1eb4c6000
18b4eaed4	ldr x8,[x8, #0x280]
18b4eaed8	cmn x8,#0x1
18b4eaedc	b.ne 0x18b4eb3f4
18b4eaee0	adrp x1,0x1eb4c6000
18b4eaee4	add x1,x1,#0x288
18b4eaee8	mov x0,x24
18b4eaeec	bl 0x18b22ada4
18b4eaef0	mov x1,x0
18b4eaef4	ldur x22,[x29, #-0xb0]
18b4eaef8	mov x8,x22
18b4eaefc	ldr x9,[x8, #0x10]!
18b4eaf00	mov x0,x26
18b4eaf04	mov x2,x24
18b4eaf08	mov x17,x8
18b4eaf0c	movk x17,#0xe3ba, LSL #48
18b4eaf10	blraa x9,x17
18b4eaf14	mov x20,x26
18b4eaf18	bl 0x1900f9540
18b4eaf1c	mov x20,x0
18b4eaf20	bl 0x1900fd070
18b4eaf24	mov x21,x0
18b4eaf28	and w1,w0,#0xff
18b4eaf2c	mov x0,x20
18b4eaf30	bl 0x1900f60c0
18b4eaf34	cbz w0,0x18b4eafa8
18b4eaf38	mov w0,#0x2
18b4eaf3c	mov x1,#-0x1
18b4eaf40	bl 0x190109b70
18b4eaf44	mov x23,x22
18b4eaf48	mov x22,x0
18b4eaf4c	strh wzr,[x0]
18b4eaf50	adrp x0,0x18a3cd000
18b4eaf54	add x0,x0,#0x0
18b4eaf58	adrp x3,0x18b936000
18b4eaf5c	add x3,x3,#0x1b0
18b4eaf60	and w2,w21,#0xff
18b4eaf64	mov x1,x20
18b4eaf68	mov x4,x22
18b4eaf6c	mov w5,#0x2
18b4eaf70	bl 0x1900f5b70
18b4eaf74	mov x0,x22
18b4eaf78	mov x1,#-0x1
18b4eaf7c	mov x2,#-0x1
18b4eaf80	bl 0x190109b80
18b4eaf84	mov x0,x20
18b4eaf88	bl 0x190108f10
18b4eaf8c	ldr x8,[x23, #0x8]!
18b4eaf90	mov x0,x26
18b4eaf94	mov x1,x24
18b4eaf98	mov x17,x23
18b4eaf9c	movk x17,#0x4f8, LSL #48
18b4eafa0	blraa x8,x17
18b4eafa4	b 0x18b4eafc8
18b4eafa8	ldr x8,[x22, #0x8]!
18b4eafac	mov x0,x26
18b4eafb0	mov x1,x24
18b4eafb4	mov x17,x22
18b4eafb8	movk x17,#0x4f8, LSL #48
18b4eafbc	blraa x8,x17
18b4eafc0	mov x0,x20
18b4eafc4	bl 0x190108f10
18b4eafc8	adrp x8,0x1eb4c8000
18b4eafcc	ldr x8,[x8, #0x4f0]
18b4eafd0	mov x21,x25
18b4eafd4	ldr x0,[x25, x8#0x0]
18b4eafd8	cbz x0,0x18b4eb01c
18b4eafdc	bl 0x1900470c0
18b4eafe0	mov x29,x29
18b4eafe4	bl 0x190108f50
18b4eafe8	cbz x0,0x18b4eb01c
18b4eafec	mov x20,x0
18b4eaff0	adrp x8,0x1e0770000
18b4eaff4	ldr x0,[x8, #0xb58]
18b4eaff8	bl 0x190108ef0
18b4eaffc	mov x1,x0
18b4eb000	mov x0,x20
18b4eb004	bl 0x1901097b0
18b4eb008	cbz x0,0x18b4eb014
18b4eb00c	mov w2,#0x1
18b4eb010	bl 0x19007f400
18b4eb014	mov x0,x20
18b4eb018	bl 0x190108f10
18b4eb01c	adrp x8,0x1eb4c8000
18b4eb020	ldr x8,[x8, #0x4f8]
18b4eb024	strb wzr,[x19, x8]
18b4eb028	mov w0,#0x1
18b4eb02c	mov x20,x19
18b4eb030	bl 0x18b4ebc0c
18b4eb034	mov x0,x21
18b4eb038	bl 0x190108f10
18b4eb03c	mov x0,x19
18b4eb040	bl 0x18b4eb680
18b4eb044	b 0x18b4eb3ac
18b4eb048	ldr x8,[x22, #0x8]!
18b4eb04c	mov x0,x27
18b4eb050	mov x1,x24
18b4eb054	mov x17,x22
18b4eb058	movk x17,#0x4f8, LSL #48
18b4eb05c	blraa x8,x17
18b4eb060	mov x0,x20
18b4eb064	bl 0x190108f10
18b4eb068	ldr x20,[x23, #0x20]
18b4eb06c	mov x0,x23
18b4eb070	bl 0x1901095f0
18b4eb074	mov x0,x25
18b4eb078	mov x2,#0x0
18b4eb07c	bl 0x190062aa0
18b4eb080	mov v8.16B,v0.16B
18b4eb084	mov v9.16B,v1.16B
18b4eb088	bl 0x18a8ac8e4
18b4eb08c	adrp x8,0x1eb4c8000
18b4eb090	ldr x8,[x8, #0x4d0]
18b4eb094	add x9,x19,x8
18b4eb098	adrp x8,0x1eb4c8000
18b4eb09c	ldr x8,[x8, #0x4d8]
18b4eb0a0	ldp d1,d2,[x9]
18b4eb0a4	fsub d8,d8,d1
18b4eb0a8	fsub d9,d9,d2
18b4eb0ac	ldr d1,[x19,x8]
18b4eb0b0	fsub d10,d0,d1
18b4eb0b4	adrp x8,0x1e076f000
18b4eb0b8	ldr x0,[x8, #0x848]
18b4eb0bc	bl 0x190108ef0
18b4eb0c0	mov x2,x20
18b4eb0c4	mov v0.16B,v10.16B
18b4eb0c8	mov v1.16B,v8.16B
18b4eb0cc	mov v2.16B,v9.16B
18b4eb0d0	bl 0x1900725d0
18b4eb0d4	adrp x8,0x1eb4c8000
18b4eb0d8	ldr x22,[x8, #0x4f0]
18b4eb0dc	mov x23,x21
18b4eb0e0	ldr x0,[x21, x22#0x0]
18b4eb0e4	cbz x0,0x18b4eb16c
18b4eb0e8	bl 0x1900470c0
18b4eb0ec	mov x29,x29
18b4eb0f0	bl 0x190108f50
18b4eb0f4	adrp x21,0x1e0770000
18b4eb0f8	cbz x0,0x18b4eb128
18b4eb0fc	mov x20,x0
18b4eb100	ldr x0,[x21, #0xb58]
18b4eb104	bl 0x190108ef0
18b4eb108	mov x1,x0
18b4eb10c	mov x0,x20
18b4eb110	bl 0x1901097b0
18b4eb114	cbz x0,0x18b4eb120
18b4eb118	mov w2,#0x1
18b4eb11c	bl 0x19007f400
18b4eb120	mov x0,x20
18b4eb124	bl 0x190108f10
18b4eb128	ldr x0,[x23, x22#0x0]
18b4eb12c	cbz x0,0x18b4eb16c
18b4eb130	bl 0x1900470c0
18b4eb134	mov x29,x29
18b4eb138	bl 0x190108f50
18b4eb13c	cbz x0,0x18b4eb16c
18b4eb140	mov x20,x0
18b4eb144	ldr x0,[x21, #0xb58]
18b4eb148	bl 0x190108ef0
18b4eb14c	mov x1,x0
18b4eb150	mov x0,x20
18b4eb154	bl 0x1901097b0
18b4eb158	cbz x0,0x18b4eb164
18b4eb15c	mov w2,#0x0
18b4eb160	bl 0x19007c060
18b4eb164	mov x0,x20
18b4eb168	bl 0x190108f10
18b4eb16c	adrp x8,0x1eb4c8000
18b4eb170	ldr x8,[x8, #0x4f8]
18b4eb174	strb wzr,[x19, x8]
18b4eb178	mov x0,x28
18b4eb17c	mov x2,x25
18b4eb180	bl 0x190068bf0
18b4eb184	mov x0,x28
18b4eb188	bl 0x190108f10
18b4eb18c	mov x0,x23
18b4eb190	b 0x18b4eb038
18b4eb194	ldr x8,[x22, #0x8]!
18b4eb198	mov x0,x28
18b4eb19c	mov x1,x24
18b4eb1a0	mov x17,x22
18b4eb1a4	movk x17,#0x4f8, LSL #48
18b4eb1a8	blraa x8,x17
18b4eb1ac	mov x0,x20
18b4eb1b0	bl 0x190108f10
18b4eb1b4	ldr x20,[x23, #0x20]
18b4eb1b8	mov x0,x23
18b4eb1bc	bl 0x1901095f0
18b4eb1c0	ldur x0,[x29, #-0xc0]
18b4eb1c4	mov x2,#0x0
18b4eb1c8	bl 0x190062aa0
18b4eb1cc	mov v8.16B,v0.16B
18b4eb1d0	mov v9.16B,v1.16B
18b4eb1d4	bl 0x18a8ac8e4
18b4eb1d8	adrp x8,0x1eb4c8000
18b4eb1dc	ldr x8,[x8, #0x4d0]
18b4eb1e0	add x9,x19,x8
18b4eb1e4	adrp x8,0x1eb4c8000
18b4eb1e8	ldr x8,[x8, #0x4d8]
18b4eb1ec	ldp d1,d2,[x9]
18b4eb1f0	fsub d8,d8,d1
18b4eb1f4	fsub d9,d9,d2
18b4eb1f8	ldr d1,[x19,x8]
18b4eb1fc	fsub d10,d0,d1
18b4eb200	adrp x8,0x1e076f000
18b4eb204	ldr x0,[x8, #0x848]
18b4eb208	bl 0x190108ef0
18b4eb20c	mov x2,x20
18b4eb210	mov v0.16B,v10.16B
18b4eb214	mov v1.16B,v8.16B
18b4eb218	mov v2.16B,v9.16B
18b4eb21c	bl 0x1900725d0
18b4eb220	adrp x8,0x1eb4c8000
18b4eb224	ldr x8,[x8, #0x4f0]
18b4eb228	ldr x0,[x21, x8#0x0]
18b4eb22c	cbz x0,0x18b4eb26c
18b4eb230	bl 0x1900470c0
18b4eb234	mov x29,x29
18b4eb238	bl 0x190108f50
18b4eb23c	cbz x0,0x18b4eb26c
18b4eb240	mov x20,x0
18b4eb244	ldr x0,[x25, #0xb58]
18b4eb248	bl 0x190108ef0
18b4eb24c	mov x1,x0
18b4eb250	mov x0,x20
18b4eb254	bl 0x1901097b0
18b4eb258	cbz x0,0x18b4eb264
18b4eb25c	mov w2,#0x0
18b4eb260	bl 0x19007f400
18b4eb264	mov x0,x20
18b4eb268	bl 0x190108f10
18b4eb26c	mov x0,x21
18b4eb270	bl 0x190108f10
18b4eb274	mov w8,#0x1
18b4eb278	ldur x9,[x29, #-0xb8]
18b4eb27c	strb w8,[x19, x9]
18b4eb280	b 0x18b4eb03c
18b4eb284	and x8,x19,#0xffffffffffffff8
18b4eb288	cmn x19,#0x1
18b4eb28c	csel x0,x8,x19,gt
18b4eb290	bl 0x1900fdbb0
18b4eb294	mov x21,x0
18b4eb298	cbnz x21,0x18b4ea794
18b4eb29c	mov x0,x20
18b4eb2a0	bl 0x190108f10
18b4eb2a4	mov x0,x19
18b4eb2a8	bl 0x1901095f0
18b4eb2ac	b 0x18b4eb3ac
18b4eb2b0	and x8,x20,#0xffffffffffffff8
18b4eb2b4	cmn x20,#0x1
18b4eb2b8	csel x0,x8,x20,gt
18b4eb2bc	bl 0x1900fdbb0
18b4eb2c0	cbnz x0,0x18b4ead24
18b4eb2c4	mov x0,x20
18b4eb2c8	bl 0x1901095f0
18b4eb2cc	mov x0,x19
18b4eb2d0	mov x1,x23
18b4eb2d4	mov x2,x25
18b4eb2d8	bl 0x18b4eb458
18b4eb2dc	adrp x8,0x1eb4c8000
18b4eb2e0	ldr x8,[x8, #0x468]
18b4eb2e4	ldr x0,[x19, x8#0x0]
18b4eb2e8	cbz x0,0x18b4eb3ac
18b4eb2ec	adrp x8,0x1eb4c8000
18b4eb2f0	ldr x8,[x8, #0x4e8]
18b4eb2f4	ldrb w8,[x19, x8]
18b4eb2f8	cmp w8,#0x2
18b4eb2fc	b.ne 0x18b4eb3ac
18b4eb300	bl 0x190108f20
18b4eb304	mov x22,x0
18b4eb308	mov x0,x25
18b4eb30c	mov x1,x23
18b4eb310	mov x20,x19
18b4eb314	bl 0x18b4ea3e8
18b4eb318	mov x20,x22
18b4eb31c	bl 0x18b4e914c
18b4eb320	mov x20,x0
18b4eb324	adrp x8,0x1eb4c8000
18b4eb328	ldr x8,[x8, #0x450]
18b4eb32c	add x23,x19,x8
18b4eb330	sub x1,x29,#0xa8
18b4eb334	mov x0,x23
18b4eb338	mov w2,#0x1
18b4eb33c	mov x3,#0x0
18b4eb340	bl 0x1901095e0
18b4eb344	ldr x21,[x23]
18b4eb348	str x20,[x23]
18b4eb34c	ldr x8,[x21, #0x10]
18b4eb350	ldr x9,[x20, #0x10]
18b4eb354	cmp x8,x9
18b4eb358	b.ne 0x18b4eb394
18b4eb35c	cmp x8,#0x0
18b4eb360	ccmp x21,x20,#0x4,ne
18b4eb364	b.eq 0x18b4eb39c
18b4eb368	mov x9,#0x0
18b4eb36c	add x10,x21,#0x20
18b4eb370	add x11,x20,#0x20
18b4eb374	ldr x12,[x10, x9, LSL #0x3]
18b4eb378	ldr x13,[x11, x9, LSL #0x3]
18b4eb37c	cmp x12,x13
18b4eb380	b.ne 0x18b4eb394
18b4eb384	add x9,x9,#0x1
18b4eb388	subs x8,x8,#0x1
18b4eb38c	b.ne 0x18b4eb374
18b4eb390	b 0x18b4eb39c
18b4eb394	mov x20,x19
18b4eb398	bl 0x18b4eb828
18b4eb39c	mov x0,x21
18b4eb3a0	bl 0x1901095f0
18b4eb3a4	mov x0,x22
18b4eb3a8	bl 0x190108f10
18b4eb3ac	sub sp,x29,#0x90
18b4eb3b0	ldp x29,x30,[sp, #0x90]
18b4eb3b4	ldp x20,x19,[sp, #0x80]
18b4eb3b8	ldp x22,x21,[sp, #0x70]
18b4eb3bc	ldp x24,x23,[sp, #0x60]
18b4eb3c0	ldp x26,x25,[sp, #0x50]
18b4eb3c4	ldp x28,x27,[sp, #0x40]
18b4eb3c8	ldp d9,d8,[sp, #0x30]
18b4eb3cc	ldp d11,d10,[sp, #0x20]
18b4eb3d0	ldp d13,d12,[sp, #0x10]
18b4eb3d4	ldp d15,d14,[sp], #0xa0
18b4eb3d8	retab
18b4eb3dc	brk #0x1
18b4eb3e0	mov x0,#0x0
18b4eb3e4	mov x1,x20
18b4eb3e8	bl 0x1900fd8a0
18b4eb3ec	b 0x18b4ead40
18b4eb3f0	brk #0x1
18b4eb3f4	adrp x0,0x1eb4c6000
18b4eb3f8	add x0,x0,#0x280
18b4eb3fc	adrp x16,0x18b3ed000
18b4eb400	add x16,x16,#0xadc
18b4eb404	paciza x16
18b4eb408	mov x1,x16
18b4eb40c	bl 0x190109ad0
18b4eb410	b 0x18b4eaee0
18b4eb414	adrp x0,0x1eb4c6000
18b4eb418	add x0,x0,#0x280
18b4eb41c	adrp x16,0x18b3ed000
18b4eb420	add x16,x16,#0xadc
18b4eb424	paciza x16
18b4eb428	mov x1,x16
18b4eb42c	bl 0x190109ad0
18b4eb430	b 0x18b4eadec
18b4eb434	adrp x0,0x1eb4c6000
18b4eb438	add x0,x0,#0x280
18b4eb43c	adrp x16,0x18b3ed000
18b4eb440	add x16,x16,#0xadc
18b4eb444	paciza x16
18b4eb448	mov x1,x16
18b4eb44c	bl 0x190109ad0
18b4eb450	b 0x18b4eaa94
18b4eb454	brk #0x1
