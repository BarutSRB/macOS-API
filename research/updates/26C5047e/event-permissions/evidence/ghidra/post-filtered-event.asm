1829ed14c	pacibsp
1829ed150	sub sp,sp,#0x110
1829ed154	stp x28,x27,[sp, #0xb0]
1829ed158	stp x26,x25,[sp, #0xc0]
1829ed15c	stp x24,x23,[sp, #0xd0]
1829ed160	stp x22,x21,[sp, #0xe0]
1829ed164	stp x20,x19,[sp, #0xf0]
1829ed168	stp x29,x30,[sp, #0x100]
1829ed16c	add x29,sp,#0x100
1829ed170	mov x23,x5
1829ed174	mov x24,x4
1829ed178	str w3,[sp, #0x38]
1829ed17c	mov x25,x2
1829ed180	mov x21,x1
1829ed184	adrp x8,0x1e01eb000
1829ed188	ldr x8,[x8, #0x5c8]
1829ed18c	ldr x8,[x8]
1829ed190	stur x8,[x29, #-0x60]
1829ed194	cmp x4,#0x0
1829ed198	ccmp w5,#0x0,#0x4,ne
1829ed19c	cset w20,ne
1829ed1a0	str w0,[sp, #0x4c]
1829ed1a4	b.eq 0x1829ed314
1829ed1a8	adrp x8,0x1eb1ee000
1829ed1ac	ldr x22,[x8, #0x448]
1829ed1b0	cbz x22,0x1829ed1c4
1829ed1b4	ldr w8,[x22, #0x4]
1829ed1b8	cmp w8,#0x34
1829ed1bc	b.cs 0x1829ed208
1829ed1c0	mov x22,#0x0
1829ed1c4	mov w19,#0x0
1829ed1c8	cbz w0,0x1829ed228
1829ed1cc	cmp w0,#0x2
1829ed1d0	b.eq 0x1829ed258
1829ed1d4	cmp w0,#0x1
1829ed1d8	b.ne 0x1829ed270
1829ed1dc	cmp w19,#0x2
1829ed1e0	b.eq 0x1829ed284
1829ed1e4	cmp w19,#0x1
1829ed1e8	b.ne 0x1829ed340
1829ed1ec	cmp w21,#0x2
1829ed1f0	mov w8,#0x3
1829ed1f4	csinc w22,w8,wzr,eq
1829ed1f8	cmp w21,#0x1
1829ed1fc	b.ne 0x1829ed278
1829ed200	mov w22,#0x2
1829ed204	b 0x1829ed41c
1829ed208	ldur q0,[x22, #0x14]
1829ed20c	ldur q1,[x22, #0x24]
1829ed210	stp q0,q1,[sp, #0x80]
1829ed214	add x0,sp,#0x80
1829ed218	bl 0x182738748
1829ed21c	mov x19,x0
1829ed220	ldr w0,[sp, #0x4c]
1829ed224	cbnz w0,0x1829ed1cc
1829ed228	adrp x8,0x1eb1f1000
1829ed22c	ldr x26,[x8, #0x1f8]
1829ed230	cbz x26,0x1829ed248
1829ed234	ldr w8,[x26, #0x20]
1829ed238	cmp w8,w21
1829ed23c	b.eq 0x1829ed28c
1829ed240	ldr x26,[x26, #0x8]
1829ed244	cbnz x26,0x1829ed234
1829ed248	mov w8,#0x0
1829ed24c	mov w10,#0x0
1829ed250	mov w9,#0x0
1829ed254	b 0x1829ed2e4
1829ed258	cmp w19,#0x2
1829ed25c	b.eq 0x1829ed284
1829ed260	cmp w19,#0x1
1829ed264	b.ne 0x1829ed340
1829ed268	mov w22,#0x5
1829ed26c	b 0x1829ed41c
1829ed270	cmp w19,#0x2
1829ed274	cset w22,ne
1829ed278	cmp w22,#0x1
1829ed27c	b.ne 0x1829ed318
1829ed280	b 0x1829ed340
1829ed284	mov w22,#0x0
1829ed288	b 0x1829ed41c
1829ed28c	cbz x22,0x1829ed2d8
1829ed290	ldr x27,[x26, #0x98]
1829ed294	ldur q0,[x22, #0x14]
1829ed298	ldur q1,[x22, #0x24]
1829ed29c	stp q0,q1,[sp, #0x60]
1829ed2a0	stp q0,q1,[sp, #0x80]
1829ed2a4	add x0,sp,#0x80
1829ed2a8	bl 0x188080a80
1829ed2ac	mov x22,x0
1829ed2b0	ldp q0,q1,[sp, #0x60]
1829ed2b4	stp q0,q1,[sp, #0x80]
1829ed2b8	add x0,sp,#0x80
1829ed2bc	bl 0x188080a90
1829ed2c0	mov w8,w22
1829ed2c4	orr x8,x8,x0, LSL #0x20
1829ed2c8	ldr w0,[sp, #0x4c]
1829ed2cc	cmp x27,x8
1829ed2d0	cset w8,eq
1829ed2d4	b 0x1829ed2dc
1829ed2d8	mov w8,#0x0
1829ed2dc	ldr w9,[x26, #0x24]
1829ed2e0	mov w10,#0x1
1829ed2e4	cmp w19,#0x2
1829ed2e8	b.eq 0x1829ed314
1829ed2ec	cmp w19,#0x1
1829ed2f0	b.ne 0x1829ed340
1829ed2f4	and w8,w10,w8
1829ed2f8	cmp w8,#0x1
1829ed2fc	b.ne 0x1829ed340
1829ed300	sub w8,w9,#0x1
1829ed304	cmp w8,#0x3
1829ed308	b.cs 0x1829ed340
1829ed30c	add w22,w9,#0x1
1829ed310	b 0x1829ed278
1829ed314	mov w22,#0x0
1829ed318	cbnz w0,0x1829ed418
1829ed31c	adrp x8,0x1eb1f1000
1829ed320	ldr x19,[x8, #0x1f8]
1829ed324	cbz x19,0x1829ed418
1829ed328	ldr w8,[x19, #0x20]
1829ed32c	cmp w8,w21
1829ed330	b.eq 0x1829ed360
1829ed334	ldr x19,[x19, #0x8]
1829ed338	cbnz x19,0x1829ed328
1829ed33c	b 0x1829ed418
1829ed340	bl 0x182893b98
1829ed344	cmp w0,#0x1
1829ed348	b.ne 0x1829eda10
1829ed34c	adrp x0,0x182cad000
1829ed350	add x0,x0,#0x4ed
1829ed354	mov x1,#0x0
1829ed358	bl 0x18286b64c
1829ed35c	b 0x1829eda2c
1829ed360	mov x0,x19
1829ed364	bl 0x1829ee060
1829ed368	cbz w0,0x1829ed418
1829ed36c	ldr w8,[x19, #0x40]
1829ed370	cmp w8,w25
1829ed374	b.ne 0x1829ed414
1829ed378	ldrb w8,[x19, #0x4c]
1829ed37c	cmp w8,#0x1
1829ed380	b.ne 0x1829ed414
1829ed384	mov x26,x22
1829ed388	ldrb w8,[x19, #0x104]
1829ed38c	cmp w8,#0x1
1829ed390	b.ne 0x1829ed3f0
1829ed394	adrp x8,0x1ed96f000
1829ed398	ldr x22,[x8, #0xf68]
1829ed39c	mov x0,x22
1829ed3a0	mov w1,#0x0
1829ed3a4	bl 0x1880770b0
1829ed3a8	cbz w0,0x1829ed3f0
1829ed3ac	ldr w8,[x19, #0x20]
1829ed3b0	adrp x9,0x182c5d000
1829ed3b4	ldr d0,[x9, #0x1d0]
1829ed3b8	str s0,[sp, #0x80]
1829ed3bc	str w8,[sp, #0x84]
1829ed3c0	mov w8,#0x400
1829ed3c4	strh w8,[sp, #0x88]
1829ed3c8	stur w25,[sp, #0x8a]
1829ed3cc	adrp x0,0x1826b0000
1829ed3d0	add x0,x0,#0x0
1829ed3d4	adrp x3,0x182d00000
1829ed3d8	add x3,x3,#0x7d4
1829ed3dc	add x4,sp,#0x80
1829ed3e0	mov x1,x22
1829ed3e4	mov w2,#0x0
1829ed3e8	mov w5,#0xe
1829ed3ec	bl 0x188075f70
1829ed3f0	ldr w0,[x19, #0x20]
1829ed3f4	ldrb w1,[x19, #0x24]
1829ed3f8	ldr w2,[x19, #0x98]
1829ed3fc	bl 0x18271aafc
1829ed400	strb wzr,[x19, #0x4c]
1829ed404	strb wzr,[x19, #0x51]
1829ed408	str xzr,[x19, #0xe8]
1829ed40c	str wzr,[x19, #0xf0]
1829ed410	mov x22,x26
1829ed414	str w25,[x19, #0x44]
1829ed418	cbz w20,0x1829edad4
1829ed41c	bl 0x1829edc94
1829ed420	str w0,[sp, #0x3c]
1829ed424	cmp w23,#0x8
1829ed428	b.cc 0x1829edad4
1829ed42c	str w22,[sp, #0x5c]
1829ed430	mov w23,w23
1829ed434	adrp x8,0x1e0183000
1829ed438	ldr x8,[x8, #0xd30]
1829ed43c	ldr x8,[x8]
1829ed440	str x8,[sp, #0x40]
1829ed444	mov w8,w21
1829ed448	orr x8,x8,x25, LSL #0x20
1829ed44c	str x8,[sp, #0x30]
1829ed450	adrp x8,0x1eb1f1000
1829ed454	add x8,x8,#0x200
1829ed458	add x8,x8,w21, UXTW  #0x4
1829ed45c	str x8,[sp, #0x18]
1829ed460	mov w20,#0x2
1829ed464	adrp x8,0x182c5d000
1829ed468	ldr d0,[x8, #0x728]
1829ed46c	str q0,[sp]
1829ed470	adrp x8,0x182c5d000
1829ed474	ldr d0,[x8, #0x170]
1829ed478	str q0,[sp, #0x20]
1829ed47c	ldr w22,[x24]
1829ed480	cbnz w22,0x1829eda34
1829ed484	ldr w25,[x24, #0x4]
1829ed488	sub x22,x23,#0x8
1829ed48c	subs x23,x22,x25
1829ed490	b.lt 0x1829eda7c
1829ed494	add x19,x24,#0x8
1829ed498	mov x0,#0x0
1829ed49c	mov x1,x19
1829ed4a0	mov x2,x25
1829ed4a4	ldr x3,[sp, #0x40]
1829ed4a8	bl 0x188072f00
1829ed4ac	mov x28,x0
1829ed4b0	mov x1,#0x0
1829ed4b4	bl 0x182784b08
1829ed4b8	cbz x0,0x1829ed8b4
1829ed4bc	mov x26,x0
1829ed4c0	str x19,[sp, #0x50]
1829ed4c4	ldr x24,[x0, #0x18]
1829ed4c8	cbz x24,0x1829eda00
1829ed4cc	ldr w8,[x26, #0x10]
1829ed4d0	mov w9,#0x9453
1829ed4d4	movk w9,#0xade4, LSL #16
1829ed4d8	cmp w8,w9
1829ed4dc	b.ne 0x1829eda00
1829ed4e0	ldr w8,[sp, #0x4c]
1829ed4e4	cmp w8,#0x2
1829ed4e8	ldr w19,[sp, #0x5c]
1829ed4ec	b.cs 0x1829ed4f8
1829ed4f0	mov x20,x21
1829ed4f4	b 0x1829ed4fc
1829ed4f8	b.ne 0x1829ed514
1829ed4fc	cmp w20,#0x2
1829ed500	b.cc 0x1829ed514
1829ed504	ldr w8,[x24, #0x54]
1829ed508	tbnz w8,#0x4,0x1829ed514
1829ed50c	orr w8,w8,#0x10
1829ed510	str w8,[x24, #0x54]
1829ed514	adrp x8,0x1eb1f1000
1829ed518	ldr x2,[x8, #0x1f8]
1829ed51c	cbz x2,0x1829ed534
1829ed520	ldr w8,[x2, #0x20]
1829ed524	cmp w8,w20
1829ed528	b.eq 0x1829ed534
1829ed52c	ldr x2,[x2, #0x8]
1829ed530	cbnz x2,0x1829ed520
1829ed534	mov x0,x24
1829ed538	mov w1,#0x20
1829ed53c	movk w1,#0x2be5, LSL #16
1829ed540	bl 0x1829ef624
1829ed544	cbz w19,0x1829ed5b8
1829ed548	ldr w8,[x24, #0x8]
1829ed54c	cmp w8,#0x1e
1829ed550	b.hi 0x1829ed564
1829ed554	mov w9,#0xa0e1
1829ed558	movk w9,#0x4981, LSL #16
1829ed55c	lsr w8,w9,w8
1829ed560	tbnz w8,#0x0,0x1829ed57c
1829ed564	mov x0,x24
1829ed568	bl 0x182893c14
1829ed56c	mov x8,x0
1829ed570	adrp x0,0x182cad000
1829ed574	add x0,x0,#0x562
1829ed578	cbz w8,0x1829ed8a0
1829ed57c	cmp w19,#0x4
1829ed580	b.ne 0x1829ed5b8
1829ed584	ldr w8,[x24, #0x7c]
1829ed588	cbnz w8,0x1829ed5b8
1829ed58c	adrp x8,0x1eb1f1000
1829ed590	ldr x8,[x8, #0x1f8]
1829ed594	cbz x8,0x1829ed5b8
1829ed598	ldr w9,[x8, #0x20]
1829ed59c	cmp w9,w21
1829ed5a0	b.eq 0x1829ed5b0
1829ed5a4	ldr x8,[x8, #0x8]
1829ed5a8	cbnz x8,0x1829ed598
1829ed5ac	b 0x1829ed5b8
1829ed5b0	ldr w8,[x8, #0x94]
1829ed5b4	str w8,[x24, #0x7c]
1829ed5b8	ldrb w8,[x24, #0x54]
1829ed5bc	tbnz w8,#0x4,0x1829ed5e0
1829ed5c0	ldr w8,[x24, #0x8]
1829ed5c4	mov w9,#0x1
1829ed5c8	lsl w8,w9,w8
1829ed5cc	mov w9,#0xfe
1829ed5d0	movk w9,#0x1fc0, LSL #16
1829ed5d4	tst w8,w9
1829ed5d8	cset w19,ne
1829ed5dc	b 0x1829ed5e4
1829ed5e0	mov w19,#0x0
1829ed5e4	mov x0,x24
1829ed5e8	bl 0x18288f368
1829ed5ec	bl 0x1826ecdb4
1829ed5f0	cmp w20,#0x2
1829ed5f4	b.cc 0x1829ed668
1829ed5f8	cbz w0,0x1829ed668
1829ed5fc	adrp x8,0x1eb1ef000
1829ed600	ldr x8,[x8, #0x8c0]
1829ed604	cbz x8,0x1829ed668
1829ed608	ldr x22,[x8, #0x20]
1829ed60c	cbz x22,0x1829ed668
1829ed610	mov x0,x22
1829ed614	bl 0x18288dd2c
1829ed618	cbz x0,0x1829ed668
1829ed61c	ldr x8,[x22, #0xe0]
1829ed620	ldr x3,[x8, #0x18]
1829ed624	cbz x3,0x1829ed668
1829ed628	str xzr,[sp, #0x60]
1829ed62c	add x4,sp,#0x60
1829ed630	mov x2,x24
1829ed634	bl 0x18801db90
1829ed638	tbnz w0,#0x0,0x1829ed668
1829ed63c	adrp x8,0x1ed96f000
1829ed640	ldr x22,[x8, #0xfe0]
1829ed644	mov x0,x22
1829ed648	mov w1,#0x2
1829ed64c	bl 0x1880770b0
1829ed650	cbnz w0,0x1829ed9bc
1829ed654	ldr x8,[x24, #0xe0]
1829ed658	cbz x8,0x1829ed668
1829ed65c	add x0,x8,#0x88
1829ed660	mov x1,#0x0
1829ed664	bl 0x18286bf00
1829ed668	ldr w1,[x24, #0x60]
1829ed66c	cmp w1,#0x2
1829ed670	ldr w22,[sp, #0x5c]
1829ed674	b.cc 0x1829ed6b0
1829ed678	ldr w8,[x24, #0x8]
1829ed67c	and w8,w8,#0xfffffffe
1829ed680	cmp w8,#0xa
1829ed684	b.ne 0x1829ed690
1829ed688	mov x0,x24
1829ed68c	bl 0x18276b6d0
1829ed690	ldrb w8,[x24, #0x54]
1829ed694	tbnz w8,#0x3,0x1829ed6b0
1829ed698	ldr w1,[x24, #0x60]
1829ed69c	mov x0,x24
1829ed6a0	bl 0x18276ade0
1829ed6a4	ldr w8,[x24, #0x54]
1829ed6a8	orr w8,w8,#0x8
1829ed6ac	str w8,[x24, #0x54]
1829ed6b0	mov x0,x24
1829ed6b4	mov x1,x19
1829ed6b8	mov w2,#0x0
1829ed6bc	bl 0x18288f5b4
1829ed6c0	ldr w8,[x24, #0x48]
1829ed6c4	ldrb w9,[x24, #0x54]
1829ed6c8	and w9,w9,#0x4
1829ed6cc	cmp w8,#0x0
1829ed6d0	ccmp w9,#0x0,#0x4,eq
1829ed6d4	ldr w8,[x24, #0x8]
1829ed6d8	b.ne 0x1829ed700
1829ed6dc	and w9,w8,#0xfffffffe
1829ed6e0	cmp w9,#0xa
1829ed6e4	b.ne 0x1829ed700
1829ed6e8	ldrh w8,[x24, #0x90]
1829ed6ec	adrp x27,0x182cad000
1829ed6f0	add x27,x27,#0x583
1829ed6f4	cmp w8,#0x7f
1829ed6f8	b.eq 0x1829ed718
1829ed6fc	b 0x1829ed75c
1829ed700	ldr w9,[sp, #0x3c]
1829ed704	tbnz w9,#0x3,0x1829ed738
1829ed708	adrp x27,0x182cad000
1829ed70c	add x27,x27,#0x5a0
1829ed710	cmp w8,#0x12
1829ed714	b.ne 0x1829ed738
1829ed718	adrp x8,0x1eb1ee000
1829ed71c	ldr x8,[x8, #0x448]
1829ed720	cbz x8,0x1829ed730
1829ed724	ldr w9,[x8, #0x4]
1829ed728	cmp w9,#0x34
1829ed72c	b.cs 0x1829ed7b4
1829ed730	mov w19,#0x0
1829ed734	b 0x1829ed7e0
1829ed738	cmp w8,#0x1d
1829ed73c	b.ne 0x1829ed75c
1829ed740	ldr w8,[sp, #0x3c]
1829ed744	tbnz w8,#0x3,0x1829ed75c
1829ed748	ldr w8,[x24, #0x88]
1829ed74c	adrp x27,0x182cad000
1829ed750	add x27,x27,#0x5d0
1829ed754	cmp w8,#0x3f
1829ed758	b.eq 0x1829ed718
1829ed75c	cmp w22,#0x4
1829ed760	b.eq 0x1829ed84c
1829ed764	cmp w22,#0x3
1829ed768	b.ne 0x1829ed8d8
1829ed76c	ldr w8,[x24, #0x80]
1829ed770	adrp x0,0x182cad000
1829ed774	add x0,x0,#0x39a
1829ed778	mov w9,#0x2
1829ed77c	movk w9,#0x8000, LSL #16
1829ed780	tst w8,w9
1829ed784	b.ne 0x1829ed8a0
1829ed788	str wzr,[x24, #0x80]
1829ed78c	ldr w0,[x24, #0x7c]
1829ed790	bl 0x1828f6d80
1829ed794	cbz x0,0x1829ed8d0
1829ed798	ldr w1,[x24, #0x7c]
1829ed79c	mov x0,x24
1829ed7a0	adrp x2,0x182cad000
1829ed7a4	add x2,x2,#0x3be
1829ed7a8	bl 0x18286bccc
1829ed7ac	tbz w0,#0x0,0x1829ed8a8
1829ed7b0	b 0x1829ed8d8
1829ed7b4	ldur q0,[x8, #0x14]
1829ed7b8	ldur q1,[x8, #0x24]
1829ed7bc	stp q0,q1,[sp, #0x60]
1829ed7c0	stp q0,q1,[sp, #0x80]
1829ed7c4	add x0,sp,#0x80
1829ed7c8	bl 0x188080a80
1829ed7cc	mov x19,x0
1829ed7d0	ldp q0,q1,[sp, #0x60]
1829ed7d4	stp q0,q1,[sp, #0x80]
1829ed7d8	add x0,sp,#0x80
1829ed7dc	bl 0x188080a90
1829ed7e0	bl 0x1829562b4
1829ed7e4	adrp x8,0x1ed96f000
1829ed7e8	ldr x22,[x8, #0xf68]
1829ed7ec	mov x0,x22
1829ed7f0	mov w1,#0x10
1829ed7f4	bl 0x1880770b0
1829ed7f8	cbz w0,0x1829ed8a8
1829ed7fc	ldr w8,[x24, #0x8]
1829ed800	ldr q0,[sp, #0x20]
1829ed804	str s0,[sp, #0x80]
1829ed808	str w8,[sp, #0x84]
1829ed80c	mov w8,#0x400
1829ed810	strh w8,[sp, #0x88]
1829ed814	stur w19,[sp, #0x8a]
1829ed818	mov w8,#0x822
1829ed81c	strh w8,[sp, #0x8e]
1829ed820	str x27,[sp, #0x90]
1829ed824	add x4,sp,#0x80
1829ed828	adrp x0,0x1826b0000
1829ed82c	add x0,x0,#0x0
1829ed830	mov x1,x22
1829ed834	mov w2,#0x10
1829ed838	adrp x3,0x182d00000
1829ed83c	add x3,x3,#0x84f
1829ed840	mov w5,#0x18
1829ed844	bl 0x188075f50
1829ed848	b 0x1829ed8a8
1829ed84c	adrp x8,0x1eb1f1000
1829ed850	ldr x8,[x8, #0x1f8]
1829ed854	cbz x8,0x1829ed898
1829ed858	ldr w9,[x8, #0x20]
1829ed85c	cmp w9,w21
1829ed860	b.eq 0x1829ed870
1829ed864	ldr x8,[x8, #0x8]
1829ed868	cbz x8,0x1829ed898
1829ed86c	b 0x1829ed858
1829ed870	ldr w1,[x24, #0x7c]
1829ed874	ldr w8,[x8, #0x94]
1829ed878	cmp w1,w8
1829ed87c	b.ne 0x1829ed898
1829ed880	mov x0,x24
1829ed884	adrp x2,0x182cad000
1829ed888	add x2,x2,#0x401
1829ed88c	bl 0x18286bccc
1829ed890	cbz w0,0x1829ed8a8
1829ed894	b 0x1829ed8d8
1829ed898	adrp x0,0x182cad000
1829ed89c	add x0,x0,#0x3cd
1829ed8a0	mov x1,x24
1829ed8a4	bl 0x18286b64c
1829ed8a8	mov x0,x26
1829ed8ac	bl 0x188073780
1829ed8b0	ldr x19,[sp, #0x50]
1829ed8b4	cbz x28,0x1829ed8c0
1829ed8b8	mov x0,x28
1829ed8bc	bl 0x188073780
1829ed8c0	add x24,x19,x25
1829ed8c4	cmp x23,#0x7
1829ed8c8	b.hi 0x1829ed47c
1829ed8cc	b 0x1829edad4
1829ed8d0	movi v0.2D,#0x0
1829ed8d4	stp q0,q0,[x24, #0xf0]
1829ed8d8	ldr w8,[sp, #0x4c]
1829ed8dc	cmp w8,#0x2
1829ed8e0	b.eq 0x1829ed940
1829ed8e4	cmp w8,#0x1
1829ed8e8	b.eq 0x1829ed91c
1829ed8ec	cbnz w8,0x1829edb3c
1829ed8f0	adrp x8,0x1eb1f1000
1829ed8f4	ldr x8,[x8, #0x1f8]
1829ed8f8	ldr w22,[sp, #0x38]
1829ed8fc	cbz x8,0x1829ed954
1829ed900	ldr w9,[x8, #0x20]
1829ed904	cmp w9,w21
1829ed908	b.eq 0x1829ed950
1829ed90c	ldr x8,[x8, #0x8]
1829ed910	cbnz x8,0x1829ed900
1829ed914	ldr w22,[sp, #0x38]
1829ed918	b 0x1829ed954
1829ed91c	cmp w21,#0x2
1829ed920	b.hi 0x1829ed8a8
1829ed924	ldr x8,[sp, #0x18]
1829ed928	ldr x8,[x8]
1829ed92c	cbz x8,0x1829ed8a8
1829ed930	mov x0,x21
1829ed934	mov x1,x24
1829ed938	bl 0x1829ec508
1829ed93c	b 0x1829ed8a8
1829ed940	ldr x0,[sp, #0x30]
1829ed944	mov x1,x24
1829ed948	bl 0x1826d7d14
1829ed94c	b 0x1829ed8a8
1829ed950	ldr w22,[x8, #0x24]
1829ed954	mov w0,#0x8
1829ed958	mov x27,#0x7f09
1829ed95c	movk x27,#0x9383, LSL #16
1829ed960	movk x27,#0xc00, LSL #32
1829ed964	movk x27,#0x2, LSL #48
1829ed968	mov x1,x27
1829ed96c	bl 0x188080900
1829ed970	mov x19,x0
1829ed974	str x24,[x0]
1829ed978	mov w0,#0x8
1829ed97c	mov x1,x27
1829ed980	bl 0x188080900
1829ed984	str x0,[sp, #0x80]
1829ed988	ldr x8,[x19]
1829ed98c	str x8,[x0], #0x8
1829ed990	stp x0,x0,[sp, #0x88]
1829ed994	add x2,sp,#0x80
1829ed998	mov x0,x21
1829ed99c	mov x1,x22
1829ed9a0	bl 0x1829ee454
1829ed9a4	ldr x0,[sp, #0x80]
1829ed9a8	cbz x0,0x1829ed9b0
1829ed9ac	bl 0x1880808d0
1829ed9b0	mov x0,x19
1829ed9b4	bl 0x1880808d0
1829ed9b8	b 0x1829ed8a8
1829ed9bc	ldr x8,[sp, #0x60]
1829ed9c0	ldr q0,[sp]
1829ed9c4	str s0,[sp, #0x80]
1829ed9c8	stur x24,[sp, #0x84]
1829ed9cc	mov w9,#0x840
1829ed9d0	strh w9,[sp, #0x8c]
1829ed9d4	stur x8,[sp, #0x8e]
1829ed9d8	add x4,sp,#0x80
1829ed9dc	adrp x0,0x1826b0000
1829ed9e0	add x0,x0,#0x0
1829ed9e4	mov x1,x22
1829ed9e8	mov w2,#0x2
1829ed9ec	adrp x3,0x182cf6000
1829ed9f0	add x3,x3,#0x83
1829ed9f4	mov w5,#0x16
1829ed9f8	bl 0x188075f40
1829ed9fc	b 0x1829ed654
1829eda00	mov x0,x26
1829eda04	bl 0x182781f10
1829eda08	mov x24,#0x0
1829eda0c	b 0x1829ed4e0
1829eda10	bl 0x1829562b4
1829eda14	adrp x8,0x1ed96f000
1829eda18	ldr x19,[x8, #0xf68]
1829eda1c	mov x0,x19
1829eda20	mov w1,#0x10
1829eda24	bl 0x1880770b0
1829eda28	cbnz w0,0x1829edb10
1829eda2c	mov w0,#0x3ef
1829eda30	b 0x1829edad8
1829eda34	adrp x8,0x1ed96f000
1829eda38	ldr x19,[x8, #0xf68]
1829eda3c	mov x0,x19
1829eda40	mov w1,#0x0
1829eda44	bl 0x1880770b0
1829eda48	cbz w0,0x1829edad8
1829eda4c	adrp x8,0x182c5d000
1829eda50	ldr d0,[x8, #0x1d0]
1829eda54	str s0,[sp, #0x80]
1829eda58	str w22,[sp, #0x84]
1829eda5c	mov w8,#0x400
1829eda60	strh w8,[sp, #0x88]
1829eda64	stur wzr,[sp, #0x8a]
1829eda68	adrp x0,0x1826b0000
1829eda6c	add x0,x0,#0x0
1829eda70	adrp x3,0x182d00000
1829eda74	add x3,x3,#0x7f8
1829eda78	b 0x1829edac0
1829eda7c	adrp x8,0x1ed96f000
1829eda80	ldr x19,[x8, #0xf68]
1829eda84	mov x0,x19
1829eda88	mov w1,#0x0
1829eda8c	bl 0x1880770b0
1829eda90	cbz w0,0x1829edad8
1829eda94	adrp x8,0x182c5d000
1829eda98	ldr d0,[x8, #0x1d0]
1829eda9c	str s0,[sp, #0x80]
1829edaa0	str w25,[sp, #0x84]
1829edaa4	mov w8,#0x400
1829edaa8	strh w8,[sp, #0x88]
1829edaac	stur w22,[sp, #0x8a]
1829edab0	adrp x0,0x1826b0000
1829edab4	add x0,x0,#0x0
1829edab8	adrp x3,0x182d00000
1829edabc	add x3,x3,#0x827
1829edac0	add x4,sp,#0x80
1829edac4	mov x1,x19
1829edac8	mov w2,#0x0
1829edacc	mov w5,#0xe
1829edad0	bl 0x188075f70
1829edad4	mov w0,#0x0
1829edad8	ldur x8,[x29, #-0x60]
1829edadc	adrp x9,0x1e01eb000
1829edae0	ldr x9,[x9, #0x5c8]
1829edae4	ldr x9,[x9]
1829edae8	cmp x9,x8
1829edaec	b.ne 0x1829edb50
1829edaf0	ldp x29,x30,[sp, #0x100]
1829edaf4	ldp x20,x19,[sp, #0xf0]
1829edaf8	ldp x22,x21,[sp, #0xe0]
1829edafc	ldp x24,x23,[sp, #0xd0]
1829edb00	ldp x26,x25,[sp, #0xc0]
1829edb04	ldp x28,x27,[sp, #0xb0]
1829edb08	add sp,sp,#0x110
1829edb0c	retab
1829edb10	strh wzr,[sp, #0x80]
1829edb14	adrp x0,0x1826b0000
1829edb18	add x0,x0,#0x0
1829edb1c	adrp x3,0x182d00000
1829edb20	add x3,x3,#0x7a6
1829edb24	add x4,sp,#0x80
1829edb28	mov x1,x19
1829edb2c	mov w2,#0x10
1829edb30	mov w5,#0x2
1829edb34	bl 0x188075f50
1829edb38	b 0x1829eda2c
1829edb3c	mov x0,x26
1829edb40	bl 0x188073780
1829edb44	mov x0,x28
1829edb48	bl 0x188073780
1829edb4c	b 0x1829eda2c
1829edb50	bl 0x18806c140
