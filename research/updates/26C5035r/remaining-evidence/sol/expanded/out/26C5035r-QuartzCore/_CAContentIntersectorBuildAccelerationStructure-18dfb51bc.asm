18dfb51bc	pacibsp
18dfb51c0	stp d9,d8,[sp, #-0x70]!
18dfb51c4	stp x28,x27,[sp, #0x10]
18dfb51c8	stp x26,x25,[sp, #0x20]
18dfb51cc	stp x24,x23,[sp, #0x30]
18dfb51d0	stp x22,x21,[sp, #0x40]
18dfb51d4	stp x20,x19,[sp, #0x50]
18dfb51d8	stp x29,x30,[sp, #0x60]
18dfb51dc	add x29,sp,#0x60
18dfb51e0	sub sp,sp,#0x880
18dfb51e4	adrp x8,0x1e01cb000
18dfb51e8	ldr x8,[x8, #0xd68]
18dfb51ec	ldr x8,[x8]
18dfb51f0	stur x8,[x29, #-0x70]
18dfb51f4	cbz x0,0x18dfb532c
18dfb51f8	mov x24,x1
18dfb51fc	mov w20,#0x0
18dfb5200	cbz w1,0x18dfb57f4
18dfb5204	mov x26,x2
18dfb5208	cbz w2,0x18dfb57f4
18dfb520c	mov x27,x3
18dfb5210	cbz w3,0x18dfb57f4
18dfb5214	mov w8,#0x5241
18dfb5218	movk w8,#0x4247, LSL #16
18dfb521c	cmp w4,w8
18dfb5220	b.ne 0x18dfb57f4
18dfb5224	mov x28,x5
18dfb5228	mov w20,#0x0
18dfb522c	cbz x5,0x18dfb57f4
18dfb5230	fmov s1,0x3f800000
18dfb5234	fcmp s0,s1
18dfb5238	b.ge 0x18dfb57f4
18dfb523c	lsl w8,w24,#0x2
18dfb5240	cmp w27,w8
18dfb5244	b.cc 0x18dfb57f4
18dfb5248	mov x23,x6
18dfb524c	mov x19,x0
18dfb5250	str w7,[sp, #0x14]
18dfb5254	fcmp s0,s1
18dfb5258	fcsel s1,s1,s0,gt
18dfb525c	fcmp s0,#0.0
18dfb5260	movi v0.2D,#0x0
18dfb5264	fcsel s8,s0,s1,mi
18dfb5268	mov w21,w24
18dfb526c	mov w22,w26
18dfb5270	umull x20,w26,w24
18dfb5274	mov x1,#0x4924
18dfb5278	movk x1,#0x7777, LSL #16
18dfb527c	movk x1,#0xc00, LSL #32
18dfb5280	movk x1,#0x100, LSL #48
18dfb5284	mov x0,x20
18dfb5288	bl 0x19011a840
18dfb528c	mov x25,x0
18dfb5290	mov x1,x20
18dfb5294	bl 0x1900f5c30
18dfb5298	stp x28,x22,[sp, #0x50]
18dfb529c	mov w8,w27
18dfb52a0	stp x21,x8,[sp, #0x60]
18dfb52a4	stp x25,x22,[sp, #0x30]
18dfb52a8	stp x21,x21,[sp, #0x40]
18dfb52ac	add x0,sp,#0x50
18dfb52b0	add x1,sp,#0x30
18dfb52b4	mov w2,#0x3
18dfb52b8	mov w3,#0x0
18dfb52bc	bl 0x190118890
18dfb52c0	mov w20,#0x0
18dfb52c4	cbnz x0,0x18dfb57ec
18dfb52c8	str x25,[sp, #0x8]
18dfb52cc	add x0,sp,#0x70
18dfb52d0	mov w1,#0x800
18dfb52d4	bl 0x1900f5c30
18dfb52d8	add x0,sp,#0x30
18dfb52dc	add x1,sp,#0x70
18dfb52e0	mov w2,#0x0
18dfb52e4	bl 0x19011ad50
18dfb52e8	cmp x0,#0x0
18dfb52ec	cset w20,eq
18dfb52f0	cbnz x0,0x18dfb57e8
18dfb52f4	mov x10,#0x100000000
18dfb52f8	movk x10,#0x1, LSL #48
18dfb52fc	mul w9,w26,w24
18dfb5300	ldr x8,[sp, #0x70]
18dfb5304	cmp x8,x9
18dfb5308	b.ne 0x18dfb5334
18dfb530c	ldp x0,x8,[x19, #0x8]
18dfb5310	ldr w9,[x23]
18dfb5314	orr x1,x9,x10
18dfb5318	cmp x0,x8
18dfb531c	b.cs 0x18dfb5860
18dfb5320	str x1,[x0], #0x8
18dfb5324	str x0,[x19, #0x8]
18dfb5328	b 0x18dfb57e8
18dfb532c	mov w20,#0x0
18dfb5330	b 0x18dfb57f4
18dfb5334	cbz x8,0x18dfb5834
18dfb5338	mov x9,#0x0
18dfb533c	add x10,sp,#0x70
18dfb5340	add x8,x10,x9
18dfb5344	add x9,sp,#0x70
18dfb5348	sub w8,w8,w9
18dfb534c	ubfx w8,w8,#0x3,#0x8
18dfb5350	ucvtf s0,w8
18dfb5354	eor w8,w8,#0xff
18dfb5358	ucvtf s1,w8
18dfb535c	fmadd s0,s8,s1,s0
18dfb5360	fcvtzs w26,s0
18dfb5364	stp xzr,xzr,[sp, #0x18]
18dfb5368	str xzr,[sp, #0x28]
18dfb536c	add x0,sp,#0x18
18dfb5370	mov x1,x22
18dfb5374	bl 0x18dfb46fc
18dfb5378	mov x28,#0x0
18dfb537c	sub w27,w24,#0x1
18dfb5380	adrp x8,0x18e25d000
18dfb5384	ldr d0,[x8, #0xed0]
18dfb5388	movi v6.16B,#0xf
18dfb538c	ldr x13,[sp, #0x8]
18dfb5390	mov x14,#0x100000000
18dfb5394	movk x14,#0x1, LSL #48
18dfb5398	ldrh w8,[x23, #0x2]
18dfb539c	cmp x28,x8
18dfb53a0	b.ne 0x18dfb53b8
18dfb53a4	ldrh w8,[x23]
18dfb53a8	orr x8,x8,x28, LSL #0x10
18dfb53ac	orr x1,x8,x14
18dfb53b0	fmov d1,x1
18dfb53b4	b 0x18dfb53c0
18dfb53b8	mov x1,#0x0
18dfb53bc	movi v1.2D,#0x0
18dfb53c0	mov x8,#0x0
18dfb53c4	mul x10,x28,x21
18dfb53c8	add x9,x13,x10
18dfb53cc	ldrb w10,[x9, x8]
18dfb53d0	cmp w10,w26
18dfb53d4	b.hi 0x18dfb53e8
18dfb53d8	add x8,x8,#0x1
18dfb53dc	cmp x21,x8
18dfb53e0	b.ne 0x18dfb53cc
18dfb53e4	b 0x18dfb54c4
18dfb53e8	cmp w8,w24
18dfb53ec	b.eq 0x18dfb54c4
18dfb53f0	cmp w8,w27
18dfb53f4	csel w10,w8,w27,cc
18dfb53f8	mov x11,x27
18dfb53fc	cmp w27,w8
18dfb5400	b.ls 0x18dfb5424
18dfb5404	ldrb w12,[x9, x11]
18dfb5408	cmp w12,w26
18dfb540c	b.hi 0x18dfb5420
18dfb5410	sub x11,x11,#0x1
18dfb5414	cmp w11,w8
18dfb5418	b.ls 0x18dfb5424
18dfb541c	b 0x18dfb5404
18dfb5420	mov x10,x11
18dfb5424	sub w9,w10,w8
18dfb5428	add w9,w9,#0x1
18dfb542c	movi v3.4H,#0x1
18dfb5430	mov v3.H[0x0],w8
18dfb5434	mov v3.H[0x1],w28
18dfb5438	mov v2.16B,v3.16B
18dfb543c	mov v2.H[0x2],w9
18dfb5440	dup v4.2S,v1.S[0x1]
18dfb5444	cmeq v4.4H,v4.4H,#0
18dfb5448	umaxv h4,v4.4H
18dfb544c	fmov w9,s4
18dfb5450	dup v4.2S,v2.S[0x1]
18dfb5454	cmeq v4.4H,v4.4H,#0
18dfb5458	and v4.8B,v4.8B,v0.8B
18dfb545c	addv h4,v4.4H
18dfb5460	tbz w9,#0x0,0x18dfb5480
18dfb5464	movi v3.2D,#0x0
18dfb5468	and v3.16B,v3.16B,v6.16B
18dfb546c	and v4.16B,v4.16B,v6.16B
18dfb5470	cmeq v3.16B,v4.16B,v3.16B
18dfb5474	dup v3.8B,v3.B[0x0]
18dfb5478	bit v1.8B,v2.8B,v3.8B
18dfb547c	b 0x18dfb54c0
18dfb5480	fmov w8,s4
18dfb5484	tst w8,#0xf
18dfb5488	mov v4.16B,v1.16B
18dfb548c	mov v4.S[0x1],wzr
18dfb5490	mov v3.S[0x1],wzr
18dfb5494	umin v3.4H,v4.4H,v3.4H
18dfb5498	dup v4.2S,v1.S[0x1]
18dfb549c	add v4.4H,v1.4H,v4.4H
18dfb54a0	mov v4.S[0x1],wzr
18dfb54a4	dup v5.2S,v2.S[0x1]
18dfb54a8	add v2.4H,v2.4H,v5.4H
18dfb54ac	mov v2.S[0x1],wzr
18dfb54b0	umax v2.4H,v4.4H,v2.4H
18dfb54b4	sub v2.4H,v2.4H,v3.4H
18dfb54b8	zip1 v2.2S,v3.2S,v2.2S
18dfb54bc	fcsel d1,d1,d2,ne
18dfb54c0	fmov x1,d1
18dfb54c4	ubfx x8,x1,#0x20,#0x10
18dfb54c8	lsr x9,x1,#0x30
18dfb54cc	cmp w8,w9
18dfb54d0	csel w8,w8,w9,cc
18dfb54d4	cbz w8,0x18dfb5570
18dfb54d8	ldp x8,x0,[sp, #0x18]
18dfb54dc	cmp x8,x0
18dfb54e0	b.eq 0x18dfb555c
18dfb54e4	ldurh w8,[x0, #-0x8]
18dfb54e8	cmp w8,w1, UXTH 
18dfb54ec	b.ne 0x18dfb555c
18dfb54f0	lsr x8,x1,#0x20
18dfb54f4	ldurh w9,[x0, #-0x4]
18dfb54f8	cmp w9,w8, UXTH 
18dfb54fc	b.ne 0x18dfb555c
18dfb5500	lsr w8,w1,#0x10
18dfb5504	ldurh w9,[x0, #-0x6]
18dfb5508	ldurh w10,[x0, #-0x2]
18dfb550c	add w9,w10,w9
18dfb5510	cmp w9,w8
18dfb5514	b.ne 0x18dfb555c
18dfb5518	fmov d1,x1
18dfb551c	ldur s2,[x0, #-0x4]
18dfb5520	uxtl v2.4S,v2.4H
18dfb5524	uzp1 v3.4H,v2.4H,v2.4H
18dfb5528	cmeq v3.4H,v3.4H,#0
18dfb552c	umaxv h3,v3.4H
18dfb5530	fmov w9,s3
18dfb5534	dup v3.2S,v1.S[0x1]
18dfb5538	cmeq v3.4H,v3.4H,#0
18dfb553c	and v3.8B,v3.8B,v0.8B
18dfb5540	addv h3,v3.4H
18dfb5544	fmov w8,s3
18dfb5548	tst w8,#0xf
18dfb554c	tbz w9,#0x0,0x18dfb5580
18dfb5550	b.ne 0x18dfb5570
18dfb5554	stur x1,[x0, #-0x8]
18dfb5558	b 0x18dfb5570
18dfb555c	ldr x8,[sp, #0x28]
18dfb5560	cmp x0,x8
18dfb5564	b.cs 0x18dfb55c4
18dfb5568	str x1,[x0], #0x8
18dfb556c	str x0,[sp, #0x20]
18dfb5570	add x28,x28,#0x1
18dfb5574	cmp x28,x22
18dfb5578	b.ne 0x18dfb5398
18dfb557c	b 0x18dfb55e8
18dfb5580	b.ne 0x18dfb5570
18dfb5584	ldur d3,[x0, #-0x8]
18dfb5588	uzp1 v2.4H,v2.4H,v0.4H
18dfb558c	add v2.4H,v3.4H,v2.4H
18dfb5590	mov v3.S[0x1],wzr
18dfb5594	mov v4.16B,v1.16B
18dfb5598	mov v4.S[0x1],wzr
18dfb559c	umin v3.4H,v3.4H,v4.4H
18dfb55a0	mov v2.S[0x1],wzr
18dfb55a4	dup v4.2S,v1.S[0x1]
18dfb55a8	add v1.4H,v4.4H,v1.4H
18dfb55ac	mov v1.S[0x1],wzr
18dfb55b0	umax v1.4H,v2.4H,v1.4H
18dfb55b4	sub v1.4H,v1.4H,v3.4H
18dfb55b8	zip1 v1.2S,v3.2S,v1.2S
18dfb55bc	stur d1,[x0, #-0x8]
18dfb55c0	b 0x18dfb5570
18dfb55c4	add x0,sp,#0x18
18dfb55c8	mov v8.16B,v0.16B
18dfb55cc	bl 0x18dfb5e0c
18dfb55d0	movi v6.16B,#0xf
18dfb55d4	mov x14,#0x100000000
18dfb55d8	movk x14,#0x1, LSL #48
18dfb55dc	ldr x13,[sp, #0x8]
18dfb55e0	mov v0.16B,v8.16B
18dfb55e4	b 0x18dfb556c
18dfb55e8	mov w11,#0xbb8
18dfb55ec	ldr w8,[sp, #0x14]
18dfb55f0	cmp w8,#0x0
18dfb55f4	csel w9,w11,w8,eq
18dfb55f8	ldp x22,x8,[sp, #0x18]
18dfb55fc	sub x21,x8,x22
18dfb5600	asr x10,x21,#0x3
18dfb5604	cmp x10,#0xbb8
18dfb5608	b.cs 0x18dfb5624
18dfb560c	cmp x10,w9, UXTW 
18dfb5610	b.hi 0x18dfb562c
18dfb5614	cmp x8,x22
18dfb5618	b.eq 0x18dfb5858
18dfb561c	lsr x9,x21,#0x3
18dfb5620	b 0x18dfb562c
18dfb5624	cmp w9,#0xbb8
18dfb5628	csel w9,w9,w11,cc
18dfb562c	cmp x10,w9, UXTW 
18dfb5630	b.ls 0x18dfb575c
18dfb5634	lsr x11,x21,#0x3
18dfb5638	udiv w11,w11,w9
18dfb563c	mul w9,w11,w9
18dfb5640	cmp x10,x9
18dfb5644	cinc w9,w11,hi
18dfb5648	ucvtf s1,x10
18dfb564c	ucvtf s2,w9
18dfb5650	fdiv s1,s1,s2
18dfb5654	fcvtpu w1,s1
18dfb5658	cmp x8,x22
18dfb565c	b.eq 0x18dfb5748
18dfb5660	mov x13,#0x0
18dfb5664	mov w10,#0x0
18dfb5668	mov w11,#0x0
18dfb566c	mov w12,#0x1
18dfb5670	add x14,x22,w11, UXTW  #0x3
18dfb5674	add x15,x22,x13, LSL #0x3
18dfb5678	ldr s1,[x14, #0x4]
18dfb567c	uxtl v2.4S,v1.4H
18dfb5680	ldr s1,[x15, #0x4]
18dfb5684	uxtl v1.4S,v1.4H
18dfb5688	uzp1 v3.4H,v2.4H,v2.4H
18dfb568c	cmeq v3.4H,v3.4H,#0
18dfb5690	umaxv h3,v3.4H
18dfb5694	fmov w16,s3
18dfb5698	uzp1 v3.4H,v1.4H,v1.4H
18dfb569c	cmeq v3.4H,v3.4H,#0
18dfb56a0	and v3.8B,v3.8B,v0.8B
18dfb56a4	addv h3,v3.4H
18dfb56a8	fmov w13,s3
18dfb56ac	tst w13,#0xf
18dfb56b0	tbz w16,#0x0,0x18dfb56c8
18dfb56b4	b.ne 0x18dfb5708
18dfb56b8	ldr x8,[x15]
18dfb56bc	str x8,[x14]
18dfb56c0	ldp x22,x8,[sp, #0x18]
18dfb56c4	b 0x18dfb5708
18dfb56c8	b.ne 0x18dfb5708
18dfb56cc	ldr d3,[x14]
18dfb56d0	ldr d4,[x15]
18dfb56d4	uzp1 v2.4H,v2.4H,v0.4H
18dfb56d8	add v2.4H,v3.4H,v2.4H
18dfb56dc	mov v3.S[0x1],wzr
18dfb56e0	uzp1 v1.4H,v1.4H,v0.4H
18dfb56e4	add v1.4H,v4.4H,v1.4H
18dfb56e8	mov v4.S[0x1],wzr
18dfb56ec	umin v3.4H,v3.4H,v4.4H
18dfb56f0	mov v2.S[0x1],wzr
18dfb56f4	mov v1.S[0x1],wzr
18dfb56f8	umax v1.4H,v2.4H,v1.4H
18dfb56fc	sub v1.4H,v1.4H,v3.4H
18dfb5700	zip1 v1.2S,v3.2S,v1.2S
18dfb5704	str d1,[x14]
18dfb5708	add w10,w10,#0x1
18dfb570c	msub w14,w11,w9,w10
18dfb5710	mov w13,w12
18dfb5714	cmp w14,w9
18dfb5718	b.cc 0x18dfb5738
18dfb571c	add w11,w11,#0x1
18dfb5720	sub x14,x8,x22
18dfb5724	cmp x13,x14, ASR #0x3
18dfb5728	b.cs 0x18dfb5738
18dfb572c	ldr x8,[x22, x13, LSL #0x3]
18dfb5730	str x8,[x22, w11, UXTW #0x3]
18dfb5734	ldp x22,x8,[sp, #0x18]
18dfb5738	sub x14,x8,x22
18dfb573c	add w12,w12,#0x1
18dfb5740	cmp x13,x14, ASR #0x3
18dfb5744	b.cc 0x18dfb5670
18dfb5748	add x0,sp,#0x18
18dfb574c	bl 0x18dfb478c
18dfb5750	ldp x22,x24,[sp, #0x18]
18dfb5754	sub x21,x24,x22
18dfb5758	b 0x18dfb5760
18dfb575c	mov x24,x8
18dfb5760	mov x8,x22
18dfb5764	sub x8,x24,x8
18dfb5768	asr x1,x8,#0x2
18dfb576c	mov x0,x19
18dfb5770	bl 0x18dfb478c
18dfb5774	lsr x23,x21,#0x3
18dfb5778	ucvtf d0,w23
18dfb577c	bl 0x1900f5f00
18dfb5780	fcvtmu w8,d0
18dfb5784	add w8,w8,#0x1
18dfb5788	mov w9,#0xffffffff
18dfb578c	lsl w8,w9,w8
18dfb5790	mvn w8,w8
18dfb5794	sub w25,w8,w23
18dfb5798	sub w8,w23,w25
18dfb579c	ubfiz x23,x8,#0x3,#0x20
18dfb57a0	add x1,x22,w8, UXTW  #0x3
18dfb57a4	ldr x8,[x19]
18dfb57a8	and x21,x21,#0x7fffffff8
18dfb57ac	sub x2,x24,x1
18dfb57b0	add x0,x21,x8
18dfb57b4	bl 0x1900f6000
18dfb57b8	ldr x8,[x19]
18dfb57bc	add x8,x21,x8
18dfb57c0	add x0,x8,w25, UXTW  #0x3
18dfb57c4	mov x1,x22
18dfb57c8	mov x2,x23
18dfb57cc	bl 0x1900f6000
18dfb57d0	mov x0,x19
18dfb57d4	mov w1,#0x0
18dfb57d8	bl 0x18dfb48a4
18dfb57dc	cbz x22,0x18dfb57e8
18dfb57e0	mov x0,x22
18dfb57e4	bl 0x19011a810
18dfb57e8	ldr x25,[sp, #0x8]
18dfb57ec	mov x0,x25
18dfb57f0	bl 0x19011a810
18dfb57f4	ldur x8,[x29, #-0x70]
18dfb57f8	adrp x9,0x1e01cb000
18dfb57fc	ldr x9,[x9, #0xd68]
18dfb5800	ldr x9,[x9]
18dfb5804	cmp x9,x8
18dfb5808	b.ne 0x18dfb586c
18dfb580c	mov x0,x20
18dfb5810	add sp,sp,#0x880
18dfb5814	ldp x29,x30,[sp, #0x60]
18dfb5818	ldp x20,x19,[sp, #0x50]
18dfb581c	ldp x22,x21,[sp, #0x40]
18dfb5820	ldp x24,x23,[sp, #0x30]
18dfb5824	ldp x26,x25,[sp, #0x20]
18dfb5828	ldp x28,x27,[sp, #0x10]
18dfb582c	ldp d9,d8,[sp], #0x70
18dfb5830	retab
18dfb5834	add x10,sp,#0x70
18dfb5838	add x8,x10,#0x800
18dfb583c	mov w9,#0x8
18dfb5840	ldr x11,[x10, x9#0x0]
18dfb5844	cbnz x11,0x18dfb533c
18dfb5848	add x9,x9,#0x8
18dfb584c	cmp x9,#0x800
18dfb5850	b.ne 0x18dfb5840
18dfb5854	b 0x18dfb5344
18dfb5858	mov x24,x8
18dfb585c	b 0x18dfb5764
18dfb5860	mov x0,x19
18dfb5864	bl 0x18dfb5e0c
18dfb5868	b 0x18dfb5324
18dfb586c	bl 0x1900f5ac0
