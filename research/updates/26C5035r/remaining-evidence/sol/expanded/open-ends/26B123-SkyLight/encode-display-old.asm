182ace300	pacibsp
182ace304	sub sp,sp,#0x1e0
182ace308	stp d9,d8,[sp, #0x170]
182ace30c	stp x28,x27,[sp, #0x180]
182ace310	stp x26,x25,[sp, #0x190]
182ace314	stp x24,x23,[sp, #0x1a0]
182ace318	stp x22,x21,[sp, #0x1b0]
182ace31c	stp x20,x19,[sp, #0x1c0]
182ace320	stp x29,x30,[sp, #0x1d0]
182ace324	add x29,sp,#0x1d0
182ace328	mov x23,x1
182ace32c	mov x19,x0
182ace330	adrp x8,0x1e01cc000
182ace334	ldr x8,[x8, #0x7f0]
182ace338	ldr x8,[x8]
182ace33c	stur x8,[x29, #-0x70]
182ace340	ldp x9,x8,[x0]
182ace344	sub x20,x8,x9
182ace348	add x1,x20,#0x4
182ace34c	bl 0x1828dd344
182ace350	ldr x8,[x19]
182ace354	mov w9,#0xa
182ace358	str w9,[x8, x20#0x0]
182ace35c	ldr x16,[x23]
182ace360	mov x24,x23
182ace364	movk x24,#0xc333, LSL #48
182ace368	mov x17,x23
182ace36c	movk x17,#0xc333, LSL #48
182ace370	autda x16,x17
182ace374	ldr x8,[x16, #0x28]!
182ace378	mov x0,x23
182ace37c	movk x16,#0x1608, LSL #48
182ace380	blraa x8,x16
182ace384	mov x21,x0
182ace388	ldp x9,x8,[x19]
182ace38c	sub x20,x8,x9
182ace390	add x1,x20,#0x4
182ace394	mov x0,x19
182ace398	bl 0x1828dd344
182ace39c	mov x17,x23
182ace3a0	ldr x8,[x19]
182ace3a4	str w21,[x8, x20#0x0]
182ace3a8	ldr x16,[x23]
182ace3ac	movk x17,#0xc333, LSL #48
182ace3b0	autda x16,x17
182ace3b4	mov x17,x16
182ace3b8	xpacd x17
182ace3bc	cmp x16,x17
182ace3c0	b.eq 0x182ace3c8
182ace3c4	brk #0xc472
182ace3c8	add x8,x16,#0x518
182ace3cc	ldr x9,[x16, #0x518]
182ace3d0	mov x0,x23
182ace3d4	mov x17,x8
182ace3d8	movk x17,#0x79f1, LSL #48
182ace3dc	blraa x9,x17
182ace3e0	mov x21,x0
182ace3e4	ldp x9,x8,[x19]
182ace3e8	sub x20,x8,x9
182ace3ec	add x1,x20,#0x4
182ace3f0	mov x0,x19
182ace3f4	bl 0x1828dd344
182ace3f8	mov x17,x23
182ace3fc	ldr x8,[x19]
182ace400	str w21,[x8, x20#0x0]
182ace404	ldr x16,[x23]
182ace408	movk x17,#0xc333, LSL #48
182ace40c	autda x16,x17
182ace410	mov x17,x16
182ace414	xpacd x17
182ace418	cmp x16,x17
182ace41c	b.eq 0x182ace424
182ace420	brk #0xc472
182ace424	add x8,x16,#0x518
182ace428	ldr x9,[x16, #0x518]
182ace42c	mov x0,x23
182ace430	mov x17,x8
182ace434	movk x17,#0x79f1, LSL #48
182ace438	blraa x9,x17
182ace43c	mov x21,x0
182ace440	ldp x9,x8,[x19]
182ace444	sub x20,x8,x9
182ace448	add x1,x20,#0x4
182ace44c	mov x0,x19
182ace450	bl 0x1828dd344
182ace454	ldr x8,[x19]
182ace458	str w21,[x8, x20#0x0]
182ace45c	ldr x16,[x23]
182ace460	mov x17,x23
182ace464	movk x17,#0xc333, LSL #48
182ace468	autda x16,x17
182ace46c	ldr x8,[x16, #0x48]!
182ace470	mov x0,x23
182ace474	movk x16,#0x1eeb, LSL #48
182ace478	blraa x8,x16
182ace47c	mov x21,x0
182ace480	ldp x9,x8,[x19]
182ace484	sub x20,x8,x9
182ace488	add x1,x20,#0x4
182ace48c	mov x0,x19
182ace490	bl 0x1828dd344
182ace494	ldr x8,[x19]
182ace498	str w21,[x8, x20#0x0]
182ace49c	ldr x16,[x23]
182ace4a0	mov x17,x23
182ace4a4	movk x17,#0xc333, LSL #48
182ace4a8	autda x16,x17
182ace4ac	ldr x8,[x16, #0x40]!
182ace4b0	mov x0,x23
182ace4b4	movk x16,#0x5e61, LSL #48
182ace4b8	blraa x8,x16
182ace4bc	mov x21,x0
182ace4c0	ldp x9,x8,[x19]
182ace4c4	sub x20,x8,x9
182ace4c8	add x1,x20,#0x4
182ace4cc	mov x0,x19
182ace4d0	bl 0x1828dd344
182ace4d4	ldr x8,[x19]
182ace4d8	str w21,[x8, x20#0x0]
182ace4dc	ldr x16,[x23]
182ace4e0	mov x17,x23
182ace4e4	movk x17,#0xc333, LSL #48
182ace4e8	autda x16,x17
182ace4ec	ldr x8,[x16, #0x38]!
182ace4f0	mov x0,x23
182ace4f4	movk x16,#0x1363, LSL #48
182ace4f8	blraa x8,x16
182ace4fc	mov x21,x0
182ace500	ldp x9,x8,[x19]
182ace504	sub x20,x8,x9
182ace508	add x1,x20,#0x4
182ace50c	mov x0,x19
182ace510	bl 0x1828dd344
182ace514	ldr x8,[x19]
182ace518	str w21,[x8, x20#0x0]
182ace51c	ldr w20,[x23, #0x388]
182ace520	ldp x9,x8,[x19]
182ace524	sub x21,x8,x9
182ace528	add x1,x21,#0x4
182ace52c	mov x0,x19
182ace530	bl 0x1828dd344
182ace534	ldr x8,[x19]
182ace538	str w20,[x8, x21#0x0]
182ace53c	ldr x16,[x23]
182ace540	mov x17,x23
182ace544	movk x17,#0xc333, LSL #48
182ace548	autda x16,x17
182ace54c	ldr x8,[x16, #0x68]!
182ace550	mov x0,x23
182ace554	movk x16,#0xca8, LSL #48
182ace558	blraa x8,x16
182ace55c	mov x21,x0
182ace560	ldp x9,x8,[x19]
182ace564	sub x20,x8,x9
182ace568	add x1,x20,#0x4
182ace56c	mov x0,x19
182ace570	bl 0x1828dd344
182ace574	mov x17,x23
182ace578	ldr x8,[x19]
182ace57c	str w21,[x8, x20#0x0]
182ace580	ldr x16,[x23]
182ace584	movk x17,#0xc333, LSL #48
182ace588	autda x16,x17
182ace58c	mov x17,x16
182ace590	xpacd x17
182ace594	cmp x16,x17
182ace598	b.eq 0x182ace5a0
182ace59c	brk #0xc472
182ace5a0	add x8,x16,#0x728
182ace5a4	ldr x9,[x16, #0x728]
182ace5a8	mov x0,x23
182ace5ac	mov x17,x8
182ace5b0	movk x17,#0xdd59, LSL #48
182ace5b4	blraa x9,x17
182ace5b8	mov x21,x0
182ace5bc	ldp x9,x8,[x19]
182ace5c0	sub x20,x8,x9
182ace5c4	add x1,x20,#0x4
182ace5c8	mov x0,x19
182ace5cc	bl 0x1828dd344
182ace5d0	mov x17,x23
182ace5d4	ldr x8,[x19]
182ace5d8	str w21,[sp, #0x7c]
182ace5dc	str w21,[x8, x20#0x0]
182ace5e0	ldr x16,[x23]
182ace5e4	movk x17,#0xc333, LSL #48
182ace5e8	autda x16,x17
182ace5ec	mov x17,x16
182ace5f0	xpacd x17
182ace5f4	cmp x16,x17
182ace5f8	b.eq 0x182ace600
182ace5fc	brk #0xc472
182ace600	add x8,x16,#0x330
182ace604	ldr x9,[x16, #0x330]
182ace608	mov x0,x23
182ace60c	mov x17,x8
182ace610	movk x17,#0xb898, LSL #48
182ace614	blraa x9,x17
182ace618	cbz x0,0x182ace648
182ace61c	ldr x16,[x23]
182ace620	autda x16,x24
182ace624	mov x17,#0x330
182ace628	add x16,x16,x17
182ace62c	ldr x8,[x16]
182ace630	mov x0,x23
182ace634	movk x16,#0xb898, LSL #48
182ace638	blraa x8,x16
182ace63c	bl 0x18807e7d0
182ace640	mov x22,x0
182ace644	b 0x182ace64c
182ace648	mov w22,#0x0
182ace64c	ldp x9,x8,[x19]
182ace650	sub x20,x8,x9
182ace654	add x1,x20,#0x4
182ace658	mov x0,x19
182ace65c	bl 0x1828dd344
182ace660	ldr x8,[x19]
182ace664	str w22,[x8, x20#0x0]
182ace668	ldp x9,x8,[x19]
182ace66c	sub x20,x8,x9
182ace670	add x1,x20,#0x4
182ace674	mov x0,x19
182ace678	bl 0x1828dd344
182ace67c	ldr x8,[x19]
182ace680	str wzr,[x8, x20#0x0]
182ace684	ldr x16,[x23]
182ace688	mov x17,x24
182ace68c	autda x16,x17
182ace690	mov x17,x16
182ace694	xpacd x17
182ace698	cmp x16,x17
182ace69c	b.eq 0x182ace6a4
182ace6a0	brk #0xc472
182ace6a4	ldr x8,[x16]
182ace6a8	mov x0,x23
182ace6ac	movk x16,#0xe069, LSL #48
182ace6b0	blraa x8,x16
182ace6b4	mov x22,x0
182ace6b8	ldp x9,x8,[x19]
182ace6bc	sub x20,x8,x9
182ace6c0	add x1,x20,#0x4
182ace6c4	mov x0,x19
182ace6c8	bl 0x1828dd344
182ace6cc	ldr x8,[x19]
182ace6d0	str w22,[x8, x20#0x0]
182ace6d4	ldr x16,[x23]
182ace6d8	autda x16,x24
182ace6dc	ldr x8,[x16, #0x8]!
182ace6e0	mov x0,x23
182ace6e4	movk x16,#0x3cc8, LSL #48
182ace6e8	blraa x8,x16
182ace6ec	mov x22,x0
182ace6f0	ldp x9,x8,[x19]
182ace6f4	sub x20,x8,x9
182ace6f8	add x1,x20,#0x4
182ace6fc	mov x0,x19
182ace700	bl 0x1828dd344
182ace704	ldr x8,[x19]
182ace708	str w22,[x8, x20#0x0]
182ace70c	ldr x16,[x23]
182ace710	autda x16,x24
182ace714	ldr x8,[x16, #0x10]!
182ace718	mov x0,x23
182ace71c	movk x16,#0xd70c, LSL #48
182ace720	blraa x8,x16
182ace724	mov x22,x0
182ace728	ldp x9,x8,[x19]
182ace72c	sub x20,x8,x9
182ace730	add x1,x20,#0x4
182ace734	mov x0,x19
182ace738	bl 0x1828dd344
182ace73c	ldr x8,[x19]
182ace740	str w22,[x8, x20#0x0]
182ace744	ldr x16,[x23]
182ace748	autda x16,x24
182ace74c	ldr x8,[x16, #0x50]!
182ace750	mov x0,x23
182ace754	movk x16,#0x3a64, LSL #48
182ace758	blraa x8,x16
182ace75c	stp x0,x1,[x29, #-0x80]
182ace760	sub x1,x29,#0x80
182ace764	mov x0,x19
182ace768	bl 0x1828dd024
182ace76c	ldr x16,[x23]
182ace770	autda x16,x24
182ace774	ldr x8,[x16, #0xa8]!
182ace778	mov x0,x23
182ace77c	movk x16,#0x79ac, LSL #48
182ace780	blraa x8,x16
182ace784	stp d0,d1,[x29, #-0xa0]
182ace788	stp d2,d3,[x29, #-0x90]
182ace78c	sub x1,x29,#0xa0
182ace790	mov x0,x19
182ace794	bl 0x1828dd2bc
182ace798	ldr x16,[x23]
182ace79c	autda x16,x24
182ace7a0	ldr x8,[x16, #0xb0]!
182ace7a4	mov x0,x23
182ace7a8	movk x16,#0x8060, LSL #48
182ace7ac	blraa x8,x16
182ace7b0	stp d0,d1,[x29, #-0xc0]
182ace7b4	stp d2,d3,[x29, #-0xb0]
182ace7b8	sub x1,x29,#0xc0
182ace7bc	mov x0,x19
182ace7c0	bl 0x1828dd2bc
182ace7c4	ldr x16,[x23]
182ace7c8	autda x16,x24
182ace7cc	ldr x8,[x16, #0xb8]!
182ace7d0	mov x0,x23
182ace7d4	movk x16,#0xb498, LSL #48
182ace7d8	blraa x8,x16
182ace7dc	stp d0,d1,[x29, #-0xe0]
182ace7e0	stp d2,d3,[x29, #-0xd0]
182ace7e4	sub x1,x29,#0xe0
182ace7e8	mov x0,x19
182ace7ec	bl 0x1828dd2bc
182ace7f0	ldr x16,[x23]
182ace7f4	autda x16,x24
182ace7f8	ldr x8,[x16, #0xe0]!
182ace7fc	mov x0,x23
182ace800	movk x16,#0xa824, LSL #48
182ace804	blraa x8,x16
182ace808	stp d0,d1,[sp, #0xe0]
182ace80c	add x1,sp,#0xe0
182ace810	mov x0,x19
182ace814	bl 0x1828dd24c
182ace818	mov x17,x24
182ace81c	ldr x16,[x23]
182ace820	autda x16,x17
182ace824	mov x17,x16
182ace828	xpacd x17
182ace82c	cmp x16,x17
182ace830	b.eq 0x182ace838
182ace834	brk #0xc472
182ace838	add x8,x16,#0x170
182ace83c	ldr x9,[x16, #0x170]
182ace840	mov x0,x23
182ace844	mov x17,x8
182ace848	movk x17,#0x4fef, LSL #48
182ace84c	blraa x9,x17
182ace850	mov x22,x0
182ace854	ldp x9,x8,[x19]
182ace858	sub x20,x8,x9
182ace85c	add x1,x20,#0x1
182ace860	mov x0,x19
182ace864	bl 0x1828dd344
182ace868	mov x17,x24
182ace86c	ldr x8,[x19]
182ace870	strb w22,[x8, x20]
182ace874	ldr x16,[x23]
182ace878	autda x16,x17
182ace87c	mov x17,x16
182ace880	xpacd x17
182ace884	cmp x16,x17
182ace888	b.eq 0x182ace890
182ace88c	brk #0xc472
182ace890	add x8,x16,#0x198
182ace894	ldr x9,[x16, #0x198]
182ace898	mov x0,x23
182ace89c	mov x17,x8
182ace8a0	movk x17,#0x444a, LSL #48
182ace8a4	blraa x9,x17
182ace8a8	mov x22,x0
182ace8ac	ldp x9,x8,[x19]
182ace8b0	sub x20,x8,x9
182ace8b4	add x1,x20,#0x1
182ace8b8	mov x0,x19
182ace8bc	bl 0x1828dd344
182ace8c0	mov x17,x24
182ace8c4	ldr x8,[x19]
182ace8c8	strb w22,[x8, x20]
182ace8cc	ldr x16,[x23]
182ace8d0	autda x16,x17
182ace8d4	mov x17,x16
182ace8d8	xpacd x17
182ace8dc	cmp x16,x17
182ace8e0	b.eq 0x182ace8e8
182ace8e4	brk #0xc472
182ace8e8	add x8,x16,#0x1a0
182ace8ec	ldr x9,[x16, #0x1a0]
182ace8f0	mov x0,x23
182ace8f4	mov x17,x8
182ace8f8	movk x17,#0x9cb9, LSL #48
182ace8fc	blraa x9,x17
182ace900	mov x22,x0
182ace904	ldp x9,x8,[x19]
182ace908	sub x20,x8,x9
182ace90c	add x1,x20,#0x1
182ace910	mov x0,x19
182ace914	bl 0x1828dd344
182ace918	mov x17,x24
182ace91c	ldr x8,[x19]
182ace920	strb w22,[x8, x20]
182ace924	ldr x16,[x23]
182ace928	autda x16,x17
182ace92c	mov x17,x16
182ace930	xpacd x17
182ace934	cmp x16,x17
182ace938	b.eq 0x182ace940
182ace93c	brk #0xc472
182ace940	add x8,x16,#0x1a8
182ace944	ldr x9,[x16, #0x1a8]
182ace948	mov x0,x23
182ace94c	mov x17,x8
182ace950	movk x17,#0x1ffd, LSL #48
182ace954	blraa x9,x17
182ace958	mov x22,x0
182ace95c	ldp x9,x8,[x19]
182ace960	sub x20,x8,x9
182ace964	add x1,x20,#0x1
182ace968	mov x0,x19
182ace96c	bl 0x1828dd344
182ace970	mov x17,x24
182ace974	ldr x8,[x19]
182ace978	strb w22,[x8, x20]
182ace97c	ldr x16,[x23]
182ace980	autda x16,x17
182ace984	mov x17,x16
182ace988	xpacd x17
182ace98c	cmp x16,x17
182ace990	b.eq 0x182ace998
182ace994	brk #0xc472
182ace998	add x8,x16,#0x1b0
182ace99c	ldr x9,[x16, #0x1b0]
182ace9a0	mov x0,x23
182ace9a4	mov x17,x8
182ace9a8	movk x17,#0xf084, LSL #48
182ace9ac	blraa x9,x17
182ace9b0	mov x22,x0
182ace9b4	ldp x9,x8,[x19]
182ace9b8	sub x20,x8,x9
182ace9bc	add x1,x20,#0x1
182ace9c0	mov x0,x19
182ace9c4	bl 0x1828dd344
182ace9c8	ldr x8,[x19]
182ace9cc	strb w22,[x8, x20]
182ace9d0	ldp x9,x8,[x19]
182ace9d4	sub x20,x8,x9
182ace9d8	add x1,x20,#0x1
182ace9dc	mov x0,x19
182ace9e0	bl 0x1828dd344
182ace9e4	mov x17,x24
182ace9e8	ldr x8,[x19]
182ace9ec	strb wzr,[x8, x20]
182ace9f0	ldr x16,[x23]
182ace9f4	autda x16,x17
182ace9f8	mov x17,x16
182ace9fc	xpacd x17
182acea00	cmp x16,x17
182acea04	b.eq 0x182acea0c
182acea08	brk #0xc472
182acea0c	add x8,x16,#0x1e0
182acea10	ldr x9,[x16, #0x1e0]
182acea14	mov x0,x23
182acea18	mov x17,x8
182acea1c	movk x17,#0x9f26, LSL #48
182acea20	blraa x9,x17
182acea24	mov x22,x0
182acea28	ldp x9,x8,[x19]
182acea2c	sub x20,x8,x9
182acea30	add x1,x20,#0x1
182acea34	mov x0,x19
182acea38	bl 0x1828dd344
182acea3c	ldr x8,[x19]
182acea40	strb w22,[x8, x20]
182acea44	ldp x9,x8,[x19]
182acea48	sub x20,x8,x9
182acea4c	add x1,x20,#0x1
182acea50	mov x0,x19
182acea54	bl 0x1828dd344
182acea58	ldr x8,[x19]
182acea5c	strb wzr,[x8, x20]
182acea60	ldp x9,x8,[x19]
182acea64	sub x20,x8,x9
182acea68	add x1,x20,#0x1
182acea6c	mov x0,x19
182acea70	bl 0x1828dd344
182acea74	mov x17,x24
182acea78	mov w8,#0x1
182acea7c	ldr x9,[x19]
182acea80	strb w8,[x9, x20]
182acea84	ldr x16,[x23]
182acea88	autda x16,x17
182acea8c	mov x17,x16
182acea90	xpacd x17
182acea94	cmp x16,x17
182acea98	b.eq 0x182aceaa0
182acea9c	brk #0xc472
182aceaa0	add x8,x16,#0x220
182aceaa4	ldr x9,[x16, #0x220]
182aceaa8	mov x0,x23
182aceaac	mov x17,x8
182aceab0	movk x17,#0x14d5, LSL #48
182aceab4	blraa x9,x17
182aceab8	mov x22,x0
182aceabc	ldp x9,x8,[x19]
182aceac0	sub x20,x8,x9
182aceac4	add x1,x20,#0x1
182aceac8	mov x0,x19
182aceacc	bl 0x1828dd344
182acead0	mov x17,x24
182acead4	ldr x8,[x19]
182acead8	strb w22,[x8, x20]
182aceadc	ldr x16,[x23]
182aceae0	autda x16,x17
182aceae4	mov x17,x16
182aceae8	xpacd x17
182aceaec	cmp x16,x17
182aceaf0	b.eq 0x182aceaf8
182aceaf4	brk #0xc472
182aceaf8	add x8,x16,#0x260
182aceafc	ldr x9,[x16, #0x260]
182aceb00	mov x0,x23
182aceb04	mov x17,x8
182aceb08	movk x17,#0xf27b, LSL #48
182aceb0c	blraa x9,x17
182aceb10	mov w22,#0x0
182aceb14	tbnz w0,#0x0,0x182aceb3c
182aceb18	ldr x16,[x23]
182aceb1c	autda x16,x24
182aceb20	mov x17,#0x228
182aceb24	add x16,x16,x17
182aceb28	ldr x8,[x16]
182aceb2c	mov x0,x23
182aceb30	movk x16,#0x99e0, LSL #48
182aceb34	blraa x8,x16
182aceb38	mov x22,x0
182aceb3c	ldp x9,x8,[x19]
182aceb40	sub x20,x8,x9
182aceb44	add x1,x20,#0x1
182aceb48	mov x0,x19
182aceb4c	bl 0x1828dd344
182aceb50	mov x17,x24
182aceb54	ldr x8,[x19]
182aceb58	strb w22,[x8, x20]
182aceb5c	ldr x16,[x23]
182aceb60	autda x16,x17
182aceb64	mov x17,x16
182aceb68	xpacd x17
182aceb6c	cmp x16,x17
182aceb70	b.eq 0x182aceb78
182aceb74	brk #0xc472
182aceb78	add x8,x16,#0x210
182aceb7c	ldr x9,[x16, #0x210]
182aceb80	mov x0,x23
182aceb84	mov x17,x8
182aceb88	movk x17,#0xff6b, LSL #48
182aceb8c	blraa x9,x17
182aceb90	mov x22,x0
182aceb94	ldp x9,x8,[x19]
182aceb98	sub x20,x8,x9
182aceb9c	add x1,x20,#0x1
182aceba0	mov x0,x19
182aceba4	bl 0x1828dd344
182aceba8	mov x17,x24
182acebac	ldr x8,[x19]
182acebb0	strb w22,[x8, x20]
182acebb4	ldr x16,[x23]
182acebb8	autda x16,x17
182acebbc	mov x17,x16
182acebc0	xpacd x17
182acebc4	cmp x16,x17
182acebc8	b.eq 0x182acebd0
182acebcc	brk #0xc472
182acebd0	add x8,x16,#0x210
182acebd4	ldr x9,[x16, #0x210]
182acebd8	mov x0,x23
182acebdc	mov x17,x8
182acebe0	movk x17,#0xff6b, LSL #48
182acebe4	blraa x9,x17
182acebe8	mov x22,x0
182acebec	ldp x9,x8,[x19]
182acebf0	sub x20,x8,x9
182acebf4	add x1,x20,#0x1
182acebf8	mov x0,x19
182acebfc	bl 0x1828dd344
182acec00	mov x17,x24
182acec04	ldr x8,[x19]
182acec08	strb w22,[x8, x20]
182acec0c	ldr x16,[x23]
182acec10	autda x16,x17
182acec14	mov x17,x16
182acec18	xpacd x17
182acec1c	cmp x16,x17
182acec20	b.eq 0x182acec28
182acec24	brk #0xc472
182acec28	add x8,x16,#0x218
182acec2c	ldr x9,[x16, #0x218]
182acec30	mov x0,x23
182acec34	mov x17,x8
182acec38	movk x17,#0xaad0, LSL #48
182acec3c	blraa x9,x17
182acec40	mov x22,x0
182acec44	ldp x9,x8,[x19]
182acec48	sub x20,x8,x9
182acec4c	add x1,x20,#0x1
182acec50	mov x0,x19
182acec54	bl 0x1828dd344
182acec58	mov x17,x24
182acec5c	ldr x8,[x19]
182acec60	strb w22,[x8, x20]
182acec64	ldr x16,[x23]
182acec68	autda x16,x17
182acec6c	mov x17,x16
182acec70	xpacd x17
182acec74	cmp x16,x17
182acec78	b.eq 0x182acec80
182acec7c	brk #0xc472
182acec80	add x8,x16,#0x228
182acec84	ldr x9,[x16, #0x228]
182acec88	mov x0,x23
182acec8c	mov x17,x8
182acec90	movk x17,#0x99e0, LSL #48
182acec94	blraa x9,x17
182acec98	cbz w0,0x182acecc4
182acec9c	ldr x16,[x23]
182aceca0	autda x16,x24
182aceca4	mov x17,#0x1c0
182aceca8	add x16,x16,x17
182acecac	ldr x8,[x16]
182acecb0	mov x0,x23
182acecb4	movk x16,#0x7d7, LSL #48
182acecb8	blraa x8,x16
182acecbc	eor w20,w0,#0x1
182acecc0	b 0x182acecc8
182acecc4	mov w20,#0x0
182acecc8	ldp x9,x8,[x19]
182aceccc	sub x21,x8,x9
182acecd0	add x1,x21,#0x1
182acecd4	mov x0,x19
182acecd8	bl 0x1828dd344
182acecdc	mov x17,x24
182acece0	ldr x8,[x19]
182acece4	strb w20,[x8, x21]
182acece8	ldr x16,[x23]
182acecec	autda x16,x17
182acecf0	mov x17,x16
182acecf4	xpacd x17
182acecf8	cmp x16,x17
182acecfc	b.eq 0x182aced04
182aced00	brk #0xc472
182aced04	add x8,x16,#0x240
182aced08	ldr x9,[x16, #0x240]
182aced0c	mov x0,x23
182aced10	mov x17,x8
182aced14	movk x17,#0xfe00, LSL #48
182aced18	blraa x9,x17
182aced1c	mov x22,x0
182aced20	ldp x9,x8,[x19]
182aced24	sub x20,x8,x9
182aced28	add x1,x20,#0x1
182aced2c	mov x0,x19
182aced30	bl 0x1828dd344
182aced34	ldr x8,[x19]
182aced38	strb w22,[x8, x20]
182aced3c	ldp x9,x8,[x19]
182aced40	sub x20,x8,x9
182aced44	add x1,x20,#0x1
182aced48	mov x0,x19
182aced4c	bl 0x1828dd344
182aced50	ldr x8,[x19]
182aced54	mov w9,#0x1
182aced58	strb w9,[x8, x20]
182aced5c	ldp x9,x8,[x19]
182aced60	sub x20,x8,x9
182aced64	add x1,x20,#0x1
182aced68	mov x0,x19
182aced6c	bl 0x1828dd344
182aced70	mov x17,x24
182aced74	ldr x8,[x19]
182aced78	strb wzr,[x8, x20]
182aced7c	ldr x16,[x23]
182aced80	autda x16,x17
182aced84	mov x17,x16
182aced88	xpacd x17
182aced8c	cmp x16,x17
182aced90	b.eq 0x182aced98
182aced94	brk #0xc472
182aced98	add x8,x16,#0x258
182aced9c	ldr x9,[x16, #0x258]
182aceda0	mov x0,x23
182aceda4	mov x17,x8
182aceda8	movk x17,#0x73ac, LSL #48
182acedac	blraa x9,x17
182acedb0	mov x22,x0
182acedb4	ldp x9,x8,[x19]
182acedb8	sub x20,x8,x9
182acedbc	add x1,x20,#0x1
182acedc0	mov x0,x19
182acedc4	bl 0x1828dd344
182acedc8	ldr x8,[x19]
182acedcc	strb w22,[x8, x20]
182acedd0	mov x0,x23
182acedd4	bl 0x182aa373c
182acedd8	mov w22,#0x0
182aceddc	tbnz w0,#0x0,0x182acee04
182acede0	ldr x16,[x23]
182acede4	autda x16,x24
182acede8	mov x17,#0x260
182acedec	add x16,x16,x17
182acedf0	ldr x8,[x16]
182acedf4	mov x0,x23
182acedf8	movk x16,#0xf27b, LSL #48
182acedfc	blraa x8,x16
182acee00	mov x22,x0
182acee04	str x24,[sp, #0x18]
182acee08	mov x21,x19
182acee0c	ldr x8,[x21, #0x8]!
182acee10	ldr x9,[x19]
182acee14	sub x20,x8,x9
182acee18	add x1,x20,#0x1
182acee1c	mov x0,x19
182acee20	bl 0x1828dd344
182acee24	ldr x8,[x19]
182acee28	strb w22,[x8, x20]
182acee2c	ldr x8,[x21]
182acee30	ldr x9,[x19]
182acee34	sub x20,x8,x9
182acee38	add x1,x20,#0x4
182acee3c	mov x0,x19
182acee40	bl 0x1828dd344
182acee44	ldr x8,[x19]
182acee48	str wzr,[x8, x20#0x0]
182acee4c	ldr x8,[x21]
182acee50	ldr x9,[x19]
182acee54	sub x20,x8,x9
182acee58	add x1,x20,#0x4
182acee5c	mov x0,x19
182acee60	bl 0x1828dd344
182acee64	ldr x8,[x19]
182acee68	str wzr,[x8, x20#0x0]
182acee6c	add x0,sp,#0xa0
182acee70	mov x1,x23
182acee74	bl 0x182a9864c
182acee78	add x20,x23,#0x198
182acee7c	add x0,x20,#0xb20
182acee80	bl 0x1829e9fd4
182acee84	ldr q0,[sp, #0xa0]
182acee88	str x20,[sp, #0x10]
182acee8c	str q0,[x20, #0xb20]
182acee90	ldr x8,[sp, #0xb0]
182acee94	str x8,[x23, #0xcc8]
182acee98	stp xzr,xzr,[sp, #0xa8]
182acee9c	str xzr,[sp, #0xa0]
182aceea0	add x0,sp,#0xa0
182aceea4	bl 0x1828ff5b0
182aceea8	add x0,sp,#0xa0
182aceeac	mov x1,x23
182aceeb0	bl 0x182a9864c
182aceeb4	ldp x9,x8,[sp, #0xa0]
182aceeb8	sub x8,x8,x9
182aceebc	lsr x8,x8,#0x3
182aceec0	mov w9,#0x7bdf
182aceec4	movk w9,#0xbdef, LSL #16
182aceec8	mul w8,w8,w9
182aceecc	str w8,[x23, #0xcd0]
182aceed0	add x0,sp,#0xa0
182aceed4	bl 0x1828ff5b0
182aceed8	ldr w8,[x23, #0x7d8]
182aceedc	str w8,[x23, #0xcd4]
182aceee0	ldr x0,[x23, #0x848]
182aceee4	bl 0x1828f4894
182aceee8	str x0,[x23, #0xcd8]
182aceeec	str x1,[x23, #0xce0]
182aceef0	add x20,sp,#0xc8
182aceef4	add x0,sp,#0xc8
182aceef8	mov x1,x23
182aceefc	bl 0x182a9864c
182acef00	str x23,[sp, #0x8]
182acef04	ldur x22,[x20, #0x8]
182acef08	ldr x27,[sp, #0xc8]
182acef0c	ldr x8,[x21]
182acef10	ldr x9,[x19]
182acef14	sub x20,x8,x9
182acef18	add x1,x20,#0x4
182acef1c	mov x0,x19
182acef20	bl 0x1828dd344
182acef24	str x22,[sp, #0x70]
182acef28	subs x8,x22,x27
182acef2c	lsr x8,x8,#0x3
182acef30	mov w9,#0x7bdf
182acef34	movk w9,#0xbdef, LSL #16
182acef38	mul w8,w8,w9
182acef3c	ldr x9,[x19]
182acef40	str w8,[x9, x20#0x0]
182acef44	b.eq 0x182acf4ec
182acef48	adrp x8,0x182c2d000
182acef4c	ldr q0,[x8, #0x620]
182acef50	str q0,[sp, #0x60]
182acef54	adrp x8,0x182c2d000
182acef58	ldr q0,[x8, #0x630]
182acef5c	str q0,[sp, #0x50]
182acef60	adrp x8,0x182c2d000
182acef64	ldr q0,[x8, #0x5f0]
182acef68	str q0,[sp, #0x40]
182acef6c	adrp x8,0x182c2d000
182acef70	ldr q0,[x8, #0x600]
182acef74	str q0,[sp, #0x30]
182acef78	adrp x8,0x182c2d000
182acef7c	ldr q0,[x8, #0x610]
182acef80	str q0,[sp, #0x20]
182acef84	orr x26,xzr,#-0x5555555555555556
182acef88	ldp x9,x8,[x19]
182acef8c	sub x20,x8,x9
182acef90	add x1,x20,#0x4
182acef94	mov x0,x19
182acef98	bl 0x1828dd344
182acef9c	ldr x8,[x19]
182acefa0	mov w9,#0x6
182acefa4	str w9,[x8, x20#0x0]
182acefa8	ldr w20,[x27]
182acefac	ldp x9,x8,[x19]
182acefb0	sub x21,x8,x9
182acefb4	add x1,x21,#0x4
182acefb8	mov x0,x19
182acefbc	bl 0x1828dd344
182acefc0	ldr x8,[x19]
182acefc4	str w20,[x8, x21#0x0]
182acefc8	ldr w20,[x27]
182acefcc	ldp x9,x8,[x19]
182acefd0	sub x21,x8,x9
182acefd4	add x1,x21,#0x4
182acefd8	mov x0,x19
182acefdc	bl 0x1828dd344
182acefe0	ldr x8,[x19]
182acefe4	str w20,[x8, x21#0x0]
182acefe8	ldr w8,[x27, #0xc0]
182acefec	lsr w9,w8,#0x7
182aceff0	lsl w10,w8,#0x18
182aceff4	and w10,w10,#0x60000000
182aceff8	lsr w11,w8,#0x6
182aceffc	and w11,w11,#0x8
182acf000	bfxil w10,w8,#0x1,#0x2
182acf004	bfm w11,w9,#0xc,#0x0
182acf008	orr w9,w11,w10
182acf00c	and w10,w9,#0xfffffff9
182acf010	tst w8,#0x1
182acf014	csel w9,w10,w9,ne
182acf018	and w10,w8,#0x4
182acf01c	dup v0.4S,w8
182acf020	ldp q1,q2,[sp, #0x50]
182acf024	ushl v0.4S,v0.4S,v2.4S
182acf028	and v0.16B,v0.16B,v1.16B
182acf02c	ext v1.16B,v0.16B,v0.16B,0x8
182acf030	orr v0.8B,v0.8B,v1.8B
182acf034	fmov x8,d0
182acf038	lsr x12,x8,#0x20
182acf03c	orr w8,w8,w10
182acf040	orr w8,w8,w12
182acf044	orr w9,w11,w9
182acf048	orr w20,w8,w9
182acf04c	ldp x9,x8,[x19]
182acf050	sub x21,x8,x9
182acf054	add x1,x21,#0x4
182acf058	mov x0,x19
182acf05c	bl 0x1828dd344
182acf060	ldr x8,[x19]
182acf064	str w20,[x8, x21#0x0]
182acf068	ldr w8,[x27, #0xc0]
182acf06c	lsr w9,w8,#0xe
182acf070	and w10,w8,#0x6
182acf074	dup v0.4S,w8
182acf078	ldp q2,q1,[sp, #0x30]
182acf07c	ushl v1.4S,v0.4S,v1.4S
182acf080	ushl v0.4S,v0.4S,v2.4S
182acf084	mov v1.S[0x3],v0.S[0x3]
182acf088	ldr q0,[sp, #0x20]
182acf08c	and v0.16B,v1.16B,v0.16B
182acf090	lsl w8,w8,#0x6
182acf094	and w8,w8,#0x200000
182acf098	ext v1.16B,v0.16B,v0.16B,0x8
182acf09c	orr v0.8B,v0.8B,v1.8B
182acf0a0	fmov x11,d0
182acf0a4	lsr x12,x11,#0x20
182acf0a8	orr w10,w11,w10
182acf0ac	orr w10,w10,w12
182acf0b0	bfm w8,w9,#0x9,#0x0
182acf0b4	orr w8,w10,w8
182acf0b8	orr w20,w8,#0x1
182acf0bc	ldp x9,x8,[x19]
182acf0c0	sub x21,x8,x9
182acf0c4	add x1,x21,#0x4
182acf0c8	mov x0,x19
182acf0cc	bl 0x1828dd344
182acf0d0	ldr x8,[x19]
182acf0d4	str w20,[x8, x21#0x0]
182acf0d8	ldr s8,[x27, #0x38]
182acf0dc	ldp x9,x8,[x19]
182acf0e0	sub x20,x8,x9
182acf0e4	add x1,x20,#0x4
182acf0e8	mov x0,x19
182acf0ec	bl 0x1828dd344
182acf0f0	ldr x8,[x19]
182acf0f4	str s8,[x8,x20]
182acf0f8	ldr w8,[sp, #0x7c]
182acf0fc	cmp w8,#0x10e
182acf100	b.eq 0x182acf110
182acf104	ldr w8,[sp, #0x7c]
182acf108	cmp w8,#0x5a
182acf10c	b.ne 0x182acf124
182acf110	ldrb w8,[x27, #0xc0]
182acf114	tbnz w8,#0x3,0x182acf124
182acf118	mov w20,#0x1
182acf11c	mov w8,#0x8
182acf120	b 0x182acf12c
182acf124	mov w20,#0x0
182acf128	mov w8,#0x4
182acf12c	ldr w21,[x27, x8#0x0]
182acf130	ldp x9,x8,[x19]
182acf134	sub x22,x8,x9
182acf138	add x1,x22,#0x4
182acf13c	mov x0,x19
182acf140	bl 0x1828dd344
182acf144	ldr x8,[x19]
182acf148	str w21,[x8, x22#0x0]
182acf14c	ldp x9,x8,[x19]
182acf150	sub x22,x8,x9
182acf154	cmp w20,#0x0
182acf158	mov w8,#0x8
182acf15c	mov w9,#0x4
182acf160	csel x8,x9,x8,ne
182acf164	ldr w20,[x27, x8#0x0]
182acf168	mov w8,#0x18
182acf16c	mov w9,#0x1c
182acf170	csel x23,x9,x8,ne
182acf174	csel x24,x8,x9,ne
182acf178	mov w8,#0xd8
182acf17c	mov w9,#0xdc
182acf180	csel x25,x9,x8,ne
182acf184	csel x28,x8,x9,ne
182acf188	add x1,x22,#0x4
182acf18c	mov x0,x19
182acf190	bl 0x1828dd344
182acf194	ldr x8,[x19]
182acf198	str w20,[x8, x22#0x0]
182acf19c	ldr w20,[x27, x23#0x0]
182acf1a0	ldp x9,x8,[x19]
182acf1a4	sub x22,x8,x9
182acf1a8	add x1,x22,#0x4
182acf1ac	mov x0,x19
182acf1b0	bl 0x1828dd344
182acf1b4	ldr x8,[x19]
182acf1b8	str w20,[x8, x22#0x0]
182acf1bc	ldr w20,[x27, x24#0x0]
182acf1c0	ldp x9,x8,[x19]
182acf1c4	sub x22,x8,x9
182acf1c8	add x1,x22,#0x4
182acf1cc	mov x0,x19
182acf1d0	bl 0x1828dd344
182acf1d4	ldr x8,[x19]
182acf1d8	str w20,[x8, x22#0x0]
182acf1dc	lsl w20,w21,#0x2
182acf1e0	ldp x9,x8,[x19]
182acf1e4	sub x21,x8,x9
182acf1e8	add x1,x21,#0x4
182acf1ec	mov x0,x19
182acf1f0	bl 0x1828dd344
182acf1f4	ldr x8,[x19]
182acf1f8	str w20,[x8, x21#0x0]
182acf1fc	ldr w20,[x27, x25#0x0]
182acf200	ldp x9,x8,[x19]
182acf204	sub x21,x8,x9
182acf208	add x1,x21,#0x4
182acf20c	mov x0,x19
182acf210	bl 0x1828dd344
182acf214	ldr x8,[x19]
182acf218	str w20,[x8, x21#0x0]
182acf21c	ldr w20,[x27, x28#0x0]
182acf220	ldp x9,x8,[x19]
182acf224	sub x21,x8,x9
182acf228	add x1,x21,#0x4
182acf22c	mov x0,x19
182acf230	bl 0x1828dd344
182acf234	ldr x8,[x19]
182acf238	str w20,[x8, x21#0x0]
182acf23c	ldr s8,[x27, #0x14]
182acf240	ldp x9,x8,[x19]
182acf244	sub x20,x8,x9
182acf248	add x1,x20,#0x4
182acf24c	mov x0,x19
182acf250	bl 0x1828dd344
182acf254	ldr x8,[x19]
182acf258	str s8,[x8,x20]
182acf25c	stp x26,x26,[sp, #0xa8]
182acf260	str x26,[sp, #0xa0]
182acf264	ldrsb w8,[x27, #0xf7]
182acf268	tbnz w8,#0x1f,0x182acf280
182acf26c	ldur q0,[x27, #0xe0]
182acf270	str q0,[sp, #0xa0]
182acf274	ldur x8,[x27, #0xf0]
182acf278	str x8,[sp, #0xb0]
182acf27c	b 0x182acf28c
182acf280	ldp x1,x2,[x27, #0xe0]
182acf284	add x0,sp,#0xa0
182acf288	bl 0x1826d4774
182acf28c	ldp x9,x8,[x19]
182acf290	sub x20,x8,x9
182acf294	ldrb w8,[sp, #0xb7]
182acf298	sxtb w21,w8
182acf29c	ldr x9,[sp, #0xa8]
182acf2a0	cmp w21,#0x0
182acf2a4	csel x8,x9,x8,lt
182acf2a8	add x23,x8,#0x1
182acf2ac	add x1,x23,x20
182acf2b0	mov x0,x19
182acf2b4	bl 0x1828dd344
182acf2b8	cmp w21,#0x0
182acf2bc	ldr x8,[x19]
182acf2c0	ldr x22,[sp, #0xa0]
182acf2c4	add x9,sp,#0xa0
182acf2c8	csel x1,x22,x9,lt
182acf2cc	add x0,x8,x20
182acf2d0	mov x2,x23
182acf2d4	bl 0x18806c550
182acf2d8	ldr w20,[x27, #0xc8]
182acf2dc	ldp x9,x8,[x19]
182acf2e0	sub x23,x8,x9
182acf2e4	add x1,x23,#0x4
182acf2e8	mov x0,x19
182acf2ec	bl 0x1828dd344
182acf2f0	ldr x8,[x19]
182acf2f4	str w20,[x8, x23#0x0]
182acf2f8	ldr w20,[x27, #0xcc]
182acf2fc	ldp x9,x8,[x19]
182acf300	sub x23,x8,x9
182acf304	add x1,x23,#0x4
182acf308	mov x0,x19
182acf30c	bl 0x1828dd344
182acf310	ldr x8,[x19]
182acf314	str w20,[x8, x23#0x0]
182acf318	ldr w20,[x27, #0xd0]
182acf31c	ldp x9,x8,[x19]
182acf320	sub x23,x8,x9
182acf324	add x1,x23,#0x4
182acf328	mov x0,x19
182acf32c	bl 0x1828dd344
182acf330	ldr x8,[x19]
182acf334	str w20,[x8, x23#0x0]
182acf338	ldr w20,[x27, #0xd4]
182acf33c	ldp x9,x8,[x19]
182acf340	sub x23,x8,x9
182acf344	add x1,x23,#0x4
182acf348	mov x0,x19
182acf34c	bl 0x1828dd344
182acf350	ldr x8,[x19]
182acf354	str w20,[x8, x23#0x0]
182acf358	ldp x9,x8,[x19]
182acf35c	sub x20,x8,x9
182acf360	add x1,x20,#0x1
182acf364	mov x0,x19
182acf368	bl 0x1828dd344
182acf36c	ldr x8,[x19]
182acf370	strb wzr,[x8, x20]
182acf374	stp x26,x26,[sp, #0x88]
182acf378	str x26,[sp, #0x80]
182acf37c	add x0,sp,#0x80
182acf380	add x1,x27,#0x40
182acf384	bl 0x1828fdc38
182acf388	ldp x20,x28,[sp, #0x80]
182acf38c	ldp x9,x8,[x19]
182acf390	sub x24,x8,x9
182acf394	add x1,x24,#0x4
182acf398	mov x0,x19
182acf39c	bl 0x1828dd344
182acf3a0	mov x23,x20
182acf3a4	subs x8,x28,x20
182acf3a8	lsr x8,x8,#0x3
182acf3ac	ldr x9,[x19]
182acf3b0	str w8,[x9, x24#0x0]
182acf3b4	b.eq 0x182acf3f0
182acf3b8	ldr x0,[x23], #0x8
182acf3bc	bl 0x1828f4894
182acf3c0	mov x24,x0
182acf3c4	mov x25,x1
182acf3c8	ldp x9,x8,[x19]
182acf3cc	sub x26,x8,x9
182acf3d0	add x1,x26,#0x10
182acf3d4	mov x0,x19
182acf3d8	bl 0x1828dd344
182acf3dc	ldr x8,[x19]
182acf3e0	add x9,x8,x26
182acf3e4	stp x24,x25,[x9]
182acf3e8	cmp x23,x28
182acf3ec	b.ne 0x182acf3b8
182acf3f0	ldr w23,[x27, #0xc0]
182acf3f4	ldp x9,x8,[x19]
182acf3f8	sub x24,x8,x9
182acf3fc	add x1,x24,#0x1
182acf400	mov x0,x19
182acf404	bl 0x1828dd344
182acf408	ubfx w8,w23,#0xa,#0x1
182acf40c	ldr x9,[x19]
182acf410	strb w8,[x9, x24]
182acf414	ldr s8,[x27, #0x3c]
182acf418	ldp x9,x8,[x19]
182acf41c	sub x23,x8,x9
182acf420	add x1,x23,#0x4
182acf424	mov x0,x19
182acf428	bl 0x1828dd344
182acf42c	ldr x8,[x19]
182acf430	str s8,[x8,x23]
182acf434	ldrb w23,[x27, #0xc1]
182acf438	ldp x9,x8,[x19]
182acf43c	sub x24,x8,x9
182acf440	add x1,x24,#0x1
182acf444	mov x0,x19
182acf448	bl 0x1828dd344
182acf44c	and w8,w23,#0x1
182acf450	ldr x9,[x19]
182acf454	strb w8,[x9, x24]
182acf458	ldr w23,[x27, #0xc0]
182acf45c	ldp x9,x8,[x19]
182acf460	sub x24,x8,x9
182acf464	add x1,x24,#0x1
182acf468	mov x0,x19
182acf46c	bl 0x1828dd344
182acf470	ubfx w8,w23,#0xb,#0x1
182acf474	ldr x9,[x19]
182acf478	strb w8,[x9, x24]
182acf47c	ldr s8,[x27, #0xc4]
182acf480	ldp x9,x8,[x19]
182acf484	sub x23,x8,x9
182acf488	add x1,x23,#0x4
182acf48c	mov x0,x19
182acf490	bl 0x1828dd344
182acf494	ldr x8,[x19]
182acf498	str s8,[x8,x23]
182acf49c	ldrb w23,[x27, #0xc2]
182acf4a0	ldp x9,x8,[x19]
182acf4a4	sub x24,x8,x9
182acf4a8	add x1,x24,#0x1
182acf4ac	mov x0,x19
182acf4b0	bl 0x1828dd344
182acf4b4	and w8,w23,#0x1
182acf4b8	ldr x9,[x19]
182acf4bc	strb w8,[x9, x24]
182acf4c0	cbz x20,0x182acf4cc
182acf4c4	mov x0,x20
182acf4c8	bl 0x188080870
182acf4cc	orr x26,xzr,#-0x5555555555555556
182acf4d0	tbz w21,#0x1f,0x182acf4dc
182acf4d4	mov x0,x22
182acf4d8	bl 0x188080870
182acf4dc	add x27,x27,#0xf8
182acf4e0	ldr x8,[sp, #0x70]
182acf4e4	cmp x27,x8
182acf4e8	b.ne 0x182acef88
182acf4ec	ldr x23,[sp, #0x8]
182acf4f0	ldr w20,[x23, #0x7d8]
182acf4f4	ldp x9,x8,[x19]
182acf4f8	sub x21,x8,x9
182acf4fc	add x1,x21,#0x4
182acf500	mov x0,x19
182acf504	bl 0x1828dd344
182acf508	ldr x8,[x19]
182acf50c	str w20,[x8, x21#0x0]
182acf510	ldr x0,[x23, #0x848]
182acf514	bl 0x1828f4894
182acf518	mov x21,x0
182acf51c	mov x22,x1
182acf520	ldp x9,x8,[x19]
182acf524	sub x20,x8,x9
182acf528	add x1,x20,#0x10
182acf52c	mov x0,x19
182acf530	bl 0x1828dd344
182acf534	ldr x8,[x19]
182acf538	add x9,x8,x20
182acf53c	stp x21,x22,[x9]
182acf540	ldr x24,[sp, #0x10]
182acf544	ldp q0,q1,[x24]
182acf548	stp q0,q1,[sp, #0xa0]
182acf54c	add x1,sp,#0xa0
182acf550	mov x0,x19
182acf554	bl 0x1828dd2bc
182acf558	ldr w20,[x23, #0x208]
182acf55c	ldp x9,x8,[x19]
182acf560	sub x21,x8,x9
182acf564	add x1,x21,#0x4
182acf568	mov x0,x19
182acf56c	bl 0x1828dd344
182acf570	ldr x22,[sp, #0x18]
182acf574	mov x17,x22
182acf578	ldr x8,[x19]
182acf57c	str w20,[x8, x21#0x0]
182acf580	ldr x16,[x23]
182acf584	autda x16,x17
182acf588	mov x17,x16
182acf58c	xpacd x17
182acf590	cmp x16,x17
182acf594	b.eq 0x182acf59c
182acf598	brk #0xc472
182acf59c	add x8,x16,#0x268
182acf5a0	ldr x9,[x16, #0x268]
182acf5a4	mov x0,x23
182acf5a8	mov x17,x8
182acf5ac	movk x17,#0x4939, LSL #48
182acf5b0	blraa x9,x17
182acf5b4	mov x21,x0
182acf5b8	ldp x9,x8,[x19]
182acf5bc	sub x20,x8,x9
182acf5c0	add x1,x20,#0x1
182acf5c4	mov x0,x19
182acf5c8	bl 0x1828dd344
182acf5cc	ldr x8,[x19]
182acf5d0	strb w21,[x8, x20]
182acf5d4	mov x0,x23
182acf5d8	bl 0x182aa373c
182acf5dc	mov x21,x0
182acf5e0	ldp x9,x8,[x19]
182acf5e4	sub x20,x8,x9
182acf5e8	add x1,x20,#0x1
182acf5ec	mov x0,x19
182acf5f0	bl 0x1828dd344
182acf5f4	mov x17,x22
182acf5f8	ldr x8,[x19]
182acf5fc	strb w21,[x8, x20]
182acf600	ldr x16,[x23]
182acf604	autda x16,x17
182acf608	mov x17,x16
182acf60c	xpacd x17
182acf610	cmp x16,x17
182acf614	b.eq 0x182acf61c
182acf618	brk #0xc472
182acf61c	add x8,x16,#0x810
182acf620	ldr x9,[x16, #0x810]
182acf624	mov x0,x23
182acf628	mov x17,x8
182acf62c	movk x17,#0xcb08, LSL #48
182acf630	blraa x9,x17
182acf634	mov x21,x0
182acf638	ldp x9,x8,[x19]
182acf63c	sub x20,x8,x9
182acf640	add x1,x20,#0x8
182acf644	mov x0,x19
182acf648	bl 0x1828dd344
182acf64c	mov x17,x22
182acf650	ldr x8,[x19]
182acf654	str x21,[x8, x20#0x0]
182acf658	ldr x16,[x23]
182acf65c	autda x16,x17
182acf660	mov x17,x16
182acf664	xpacd x17
182acf668	cmp x16,x17
182acf66c	b.eq 0x182acf674
182acf670	brk #0xc472
182acf674	add x8,x16,#0x4d8
182acf678	ldr x9,[x16, #0x4d8]
182acf67c	mov x0,x23
182acf680	mov x17,x8
182acf684	movk x17,#0xd91e, LSL #48
182acf688	blraa x9,x17
182acf68c	mov x21,x0
182acf690	ldp x9,x8,[x19]
182acf694	sub x20,x8,x9
182acf698	add x1,x20,#0x1
182acf69c	mov x0,x19
182acf6a0	bl 0x1828dd344
182acf6a4	ldr x8,[x19]
182acf6a8	strb w21,[x8, x20]
182acf6ac	ldr d8,[x23, #0x1d8]
182acf6b0	ldp x9,x8,[x19]
182acf6b4	sub x20,x8,x9
182acf6b8	add x1,x20,#0x8
182acf6bc	mov x0,x19
182acf6c0	bl 0x1828dd344
182acf6c4	ldr x8,[x19]
182acf6c8	str d8,[x8,x20]
182acf6cc	ldr d8,[x23, #0x1e0]
182acf6d0	ldp x9,x8,[x19]
182acf6d4	sub x20,x8,x9
182acf6d8	add x1,x20,#0x8
182acf6dc	mov x0,x19
182acf6e0	bl 0x1828dd344
182acf6e4	ldr x8,[x19]
182acf6e8	str d8,[x8,x20]
182acf6ec	ldp q0,q1,[x24, #0x20]
182acf6f0	stp q0,q1,[sp, #0x80]
182acf6f4	add x1,sp,#0x80
182acf6f8	mov x0,x19
182acf6fc	bl 0x1828dd2bc
182acf700	mov x17,x22
182acf704	ldr x16,[x23]
182acf708	autda x16,x17
182acf70c	mov x17,x16
182acf710	xpacd x17
182acf714	cmp x16,x17
182acf718	b.eq 0x182acf720
182acf71c	brk #0xc472
182acf720	add x8,x16,#0x4f0
182acf724	ldr x9,[x16, #0x4f0]
182acf728	mov x0,x23
182acf72c	mov x17,x8
182acf730	movk x17,#0xac63, LSL #48
182acf734	blraa x9,x17
182acf738	mov x21,x0
182acf73c	ldp x9,x8,[x19]
182acf740	sub x20,x8,x9
182acf744	add x1,x20,#0x1
182acf748	mov x0,x19
182acf74c	bl 0x1828dd344
182acf750	mov x17,x22
182acf754	ldr x8,[x19]
182acf758	strb w21,[x8, x20]
182acf75c	ldr x16,[x23]
182acf760	autda x16,x17
182acf764	mov x17,x16
182acf768	xpacd x17
182acf76c	cmp x16,x17
182acf770	b.eq 0x182acf778
182acf774	brk #0xc472
182acf778	add x8,x16,#0x4f8
182acf77c	ldr x9,[x16, #0x4f8]
182acf780	mov x0,x23
182acf784	mov x17,x8
182acf788	movk x17,#0x2878, LSL #48
182acf78c	blraa x9,x17
182acf790	mov x21,x0
182acf794	ldp x9,x8,[x19]
182acf798	sub x20,x8,x9
182acf79c	add x1,x20,#0x1
182acf7a0	mov x0,x19
182acf7a4	bl 0x1828dd344
182acf7a8	mov x17,x22
182acf7ac	ldr x8,[x19]
182acf7b0	strb w21,[x8, x20]
182acf7b4	ldr x16,[x23]
182acf7b8	autda x16,x17
182acf7bc	mov x17,x16
182acf7c0	xpacd x17
182acf7c4	cmp x16,x17
182acf7c8	b.eq 0x182acf7d0
182acf7cc	brk #0xc472
182acf7d0	add x8,x16,#0x150
182acf7d4	ldr x9,[x16, #0x150]
182acf7d8	mov x0,x23
182acf7dc	mov x17,x8
182acf7e0	movk x17,#0xbc43, LSL #48
182acf7e4	blraa x9,x17
182acf7e8	mov x20,x0
182acf7ec	ldp x9,x8,[x19]
182acf7f0	sub x21,x8,x9
182acf7f4	add x1,x21,#0x1
182acf7f8	mov x0,x19
182acf7fc	bl 0x1828dd344
182acf800	ldr x8,[x19]
182acf804	strb w20,[x8, x21]
182acf808	add x0,sp,#0xc8
182acf80c	bl 0x1828ff5b0
182acf810	ldur x8,[x29, #-0x70]
182acf814	adrp x9,0x1e01cc000
182acf818	ldr x9,[x9, #0x7f0]
182acf81c	ldr x9,[x9]
182acf820	cmp x9,x8
182acf824	b.ne 0x182acf84c
182acf828	ldp x29,x30,[sp, #0x1d0]
182acf82c	ldp x20,x19,[sp, #0x1c0]
182acf830	ldp x22,x21,[sp, #0x1b0]
182acf834	ldp x24,x23,[sp, #0x1a0]
182acf838	ldp x26,x25,[sp, #0x190]
182acf83c	ldp x28,x27,[sp, #0x180]
182acf840	ldp d9,d8,[sp, #0x170]
182acf844	add sp,sp,#0x1e0
182acf848	retab
182acf84c	bl 0x18806c140
182acf850	b 0x182acf86c
182acf854	b 0x182acf86c
182acf858	b 0x182acf86c
182acf85c	b 0x182acf86c
182acf860	b 0x182acf86c
182acf864	b 0x182acf86c
182acf868	b 0x182acf86c
182acf86c	mov x19,x0
182acf870	b 0x182acf8a0
182acf874	mov x19,x0
182acf878	b 0x182acf8a8
182acf87c	mov x19,x0
182acf880	b 0x182acf894
182acf884	mov x19,x0
182acf888	cbz x20,0x182acf894
182acf88c	mov x0,x20
182acf890	bl 0x188080870
182acf894	tbz w21,#0x1f,0x182acf8a0
182acf898	mov x0,x22
182acf89c	bl 0x188080870
182acf8a0	add x0,sp,#0xc8
182acf8a4	bl 0x1828ff5b0
182acf8a8	mov x0,x19
182acf8ac	bl 0x18806c090
