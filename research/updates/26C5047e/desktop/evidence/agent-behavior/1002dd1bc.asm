1002dd1bc	pacibsp
1002dd1c0	mov x1,x30
1002dd1c4	bl 0x1000145bc
1002dd1c8	mov x30,x1
1002dd1cc	stp x29,x30,[sp, #0x50]
1002dd1d0	add x29,sp,#0x50
1002dd1d4	sub sp,sp,#0x150
1002dd1d8	bl 0x100033864
1002dd1dc	bl 0x10049bfdc
1002dd1e0	mov x22,x0
1002dd1e4	bl 0x100014068
1002dd1e8	movk x17,#0x2e3f, LSL #48
1002dd1ec	autda x16,x17
1002dd1f0	mov x17,x16
1002dd1f4	xpacd x17
1002dd1f8	cmp x16,x17
1002dd1fc	b.eq 0x1002dd204
1002dd200	brk #0xc472
1002dd204	stur x16,[x29, #-0xb8]
1002dd208	mov x16,x8
1002dd20c	mov x17,x9
1002dd210	movk x17,#0x2e3f, LSL #48
1002dd214	autda x16,x17
1002dd218	ldr x8,[x16, #0x40]
1002dd21c	mov x9,x8
1002dd220	adrp x17,0x1005df000
1002dd224	add x17,x17,#0x518
1002dd228	ldr x16,[x17]
1002dd22c	blraa x16,x17
1002dd230	bl 0x100014104
1002dd234	bl 0x1002ec470
1002dd238	adrp x17,0x1005df000
1002dd23c	add x17,x17,#0x518
1002dd240	ldr x16,[x17]
1002dd244	blraa x16,x17
1002dd248	bl 0x1000144f0
1002dd24c	stur x8,[x29, #-0xd8]
1002dd250	bl 0x1000142f0
1002dd254	bl 0x1001cbf78
1002dd258	sub x8,x29,#0x20
1002dd25c	stur x0,[x8, #-0x100]
1002dd260	bl 0x100014068
1002dd264	movk x17,#0x2e3f, LSL #48
1002dd268	autda x16,x17
1002dd26c	mov x17,x16
1002dd270	xpacd x17
1002dd274	cmp x16,x17
1002dd278	b.eq 0x1002dd280
1002dd27c	brk #0xc472
1002dd280	stur x16,[x29, #-0xc0]
1002dd284	mov x16,x8
1002dd288	mov x17,x9
1002dd28c	movk x17,#0x2e3f, LSL #48
1002dd290	autda x16,x17
1002dd294	ldr x8,[x16, #0x40]
1002dd298	mov x9,x8
1002dd29c	adrp x17,0x1005df000
1002dd2a0	add x17,x17,#0x518
1002dd2a4	ldr x16,[x17]
1002dd2a8	blraa x16,x17
1002dd2ac	bl 0x100014104
1002dd2b0	sub x26,x9,x12
1002dd2b4	mov sp,x26
1002dd2b8	mov x9,x8
1002dd2bc	adrp x17,0x1005df000
1002dd2c0	add x17,x17,#0x518
1002dd2c4	ldr x16,[x17]
1002dd2c8	blraa x16,x17
1002dd2cc	bl 0x1000144f0
1002dd2d0	sub x9,x29,#0x38
1002dd2d4	stur x8,[x9, #-0x100]
1002dd2d8	bl 0x1000142f0
1002dd2dc	bl 0x1002a4478
1002dd2e0	stur x0,[x29, #-0xe0]
1002dd2e4	bl 0x100014444
1002dd2e8	movk x17,#0x2e3f, LSL #48
1002dd2ec	autda x16,x17
1002dd2f0	ldr x8,[x16, #0x40]
1002dd2f4	mov x9,x8
1002dd2f8	adrp x17,0x1005df000
1002dd2fc	add x17,x17,#0x518
1002dd300	ldr x16,[x17]
1002dd304	blraa x16,x17
1002dd308	bl 0x1001b57f0
1002dd30c	stur x8,[x29, #-0xe8]
1002dd310	mov sp,x8
1002dd314	bl 0x1002ebcd8
1002dd318	sub x8,x29,#0x28
1002dd31c	stur x0,[x8, #-0x100]
1002dd320	bl 0x100014444
1002dd324	movk x17,#0x2e3f, LSL #48
1002dd328	autda x16,x17
1002dd32c	ldr x9,[x16, #0x40]
1002dd330	bl 0x1000144fc
1002dd334	adrp x17,0x1005df000
1002dd338	add x17,x17,#0x518
1002dd33c	ldr x16,[x17]
1002dd340	blraa x16,x17
1002dd344	bl 0x10006c8dc
1002dd348	sub x9,x29,#0x30
1002dd34c	stur x8,[x9, #-0x100]
1002dd350	bl 0x1000142f0
1002dd354	bl 0x1002a4320
1002dd358	bl 0x100014460
1002dd35c	movk x17,#0x2e3f, LSL #48
1002dd360	autda x16,x17
1002dd364	ldr x8,[x16, #0x40]
1002dd368	mov x9,x8
1002dd36c	adrp x17,0x1005df000
1002dd370	add x17,x17,#0x518
1002dd374	ldr x16,[x17]
1002dd378	blraa x16,x17
1002dd37c	bl 0x1000140d0
1002dd380	stur x9,[x29, #-0xf0]
1002dd384	bl 0x10001424c
1002dd388	adrp x17,0x1005df000
1002dd38c	add x17,x17,#0x518
1002dd390	ldr x16,[x17]
1002dd394	blraa x16,x17
1002dd398	mov x8,sp
1002dd39c	sub x27,x8,x12
1002dd3a0	mov sp,x27
1002dd3a4	mov x0,#0x0
1002dd3a8	bl 0x1001d7738
1002dd3ac	mov x19,x0
1002dd3b0	bl 0x100014444
1002dd3b4	movk x17,#0x2e3f, LSL #48
1002dd3b8	autda x16,x17
1002dd3bc	ldr x8,[x16, #0x40]
1002dd3c0	mov x9,x8
1002dd3c4	adrp x17,0x1005df000
1002dd3c8	add x17,x17,#0x518
1002dd3cc	ldr x16,[x17]
1002dd3d0	blraa x16,x17
1002dd3d4	bl 0x10001409c
1002dd3d8	sub x24,x9,x8
1002dd3dc	mov sp,x24
1002dd3e0	bl 0x1002ebef4
1002dd3e4	bl 0x1002ec1ec
1002dd3e8	bl 0x1002e9f80
1002dd3ec	ldrsw x23,[x0, #0x28]
1002dd3f0	add x0,x28,x23
1002dd3f4	mov w1,#0x1
1002dd3f8	stur x19,[x29, #-0x100]
1002dd3fc	mov x2,x19
1002dd400	bl 0x100013cb0
1002dd404	adrp x19,0x1005dc000
1002dd408	ldr x19,[x19, #0x2c8]
1002dd40c	cmp w0,#0x1
1002dd410	b.eq 0x1002dde3c
1002dd414	sub x8,x29,#0x18
1002dd418	stur x27,[x8, #-0x100]
1002dd41c	sub x8,x29,#0x68
1002dd420	stur x26,[x8, #-0x100]
1002dd424	bl 0x1002eb964
1002dd428	sub x8,x29,#0x70
1002dd42c	stur x28,[x8, #-0x100]
1002dd430	add x0,x28,x23
1002dd434	mov x1,x24
1002dd438	bl 0x1002eadbc
1002dd43c	mov x26,#0x0
1002dd440	bl 0x1002ebec8
1002dd444	stur x19,[x29, #-0x60]
1002dd448	add x28,x20,x8
1002dd44c	bl 0x1002ec0d4
1002dd450	sub x9,x29,#0x8
1002dd454	bl 0x1002ebb30
1002dd458	sub x8,x29,#0x10
1002dd45c	stur x9,[x8, #-0x100]
1002dd460	ldr x10,[x21, #0x10]
1002dd464	ldur x9,[x29, #-0xb8]
1002dd468	add x11,x9,#0x10
1002dd46c	add x8,x9,#0x8
1002dd470	stp x8,x11,[x29, #-0xd0]
1002dd474	ldur x27,[x29, #-0x100]
1002dd478	stp x24,x10,[x29, #-0xb8]
1002dd47c	stur x25,[x29, #-0xf8]
1002dd480	sub x8,x29,#0x58
1002dd484	stur x21,[x8, #-0x100]
1002dd488	sub x8,x29,#0x50
1002dd48c	stur x28,[x8, #-0x100]
1002dd490	sub x8,x29,#0x60
1002dd494	stur x22,[x8, #-0x100]
1002dd498	ldur x8,[x29, #-0xb0]
1002dd49c	cmp x26,x8
1002dd4a0	b.eq 0x1002dde2c
1002dd4a4	mov x0,#0x0
1002dd4a8	bl 0x1001e988c
1002dd4ac	mov x1,x0
1002dd4b0	bl 0x100014068
1002dd4b4	movk x17,#0x2e3f, LSL #48
1002dd4b8	autda x16,x17
1002dd4bc	mov x17,x16
1002dd4c0	xpacd x17
1002dd4c4	cmp x16,x17
1002dd4c8	b.eq 0x1002dd4d0
1002dd4cc	brk #0xc472
1002dd4d0	ldrb w10,[x16, #0x50]
1002dd4d4	bl 0x1001f180c
1002dd4d8	movk x17,#0x2e3f, LSL #48
1002dd4dc	autda x16,x17
1002dd4e0	ldr x8,[x16, #0x48]
1002dd4e4	mul x8,x8,x26
1002dd4e8	add x26,x26,#0x1
1002dd4ec	bl 0x1002ec36c
1002dd4f0	cbz w0,0x1002dd5c4
1002dd4f4	cmp w0,#0x1
1002dd4f8	b.ne 0x1002dd63c
1002dd4fc	bl 0x1002ec7b4
1002dd500	cbz x8,0x1002dd6fc
1002dd504	bl 0x1000a44c8
1002dd508	b.eq 0x1002dd518
1002dd50c	bl 0x10028b368
1002dd510	bl 0x10028b674
1002dd514	bl 0x1004a165c
1002dd518	mov x0,x22
1002dd51c	bl 0x10028b668
1002dd520	bl 0x1002ec320
1002dd524	ldur x9,[x29, #-0xc8]
1002dd528	ldr x8,[x9]
1002dd52c	ldur x24,[x29, #-0xd8]
1002dd530	mov x0,x24
1002dd534	mov x2,x22
1002dd538	mov x17,x9
1002dd53c	movk x17,#0xe3ba, LSL #48
1002dd540	blraa x8,x17
1002dd544	mov x20,x24
1002dd548	bl 0x10049bfac
1002dd54c	mov x19,x0
1002dd550	bl 0x10049d52c
1002dd554	mov x20,x0
1002dd558	and w1,w0,#0xff
1002dd55c	mov x0,x19
1002dd560	bl 0x1004a107c
1002dd564	cbz w0,0x1002dd970
1002dd568	mov w0,#0x2
1002dd56c	mov x1,#-0x1
1002dd570	bl 0x1004a16fc
1002dd574	mov x23,x0
1002dd578	strh wzr,[x0]
1002dd57c	and w2,w20,#0xff
1002dd580	bl 0x1000141c4
1002dd584	mov x1,x19
1002dd588	adrp x3,0x1004f9000
1002dd58c	add x3,x3,#0xb50
1002dd590	mov x4,x23
1002dd594	mov w5,#0x2
1002dd598	bl 0x1004a0a3c
1002dd59c	bl 0x1002ec110
1002dd5a0	mov x0,x19
1002dd5a4	bl 0x1004a0fec
1002dd5a8	bl 0x1002ec7a8
1002dd5ac	bl 0x100099adc
1002dd5b0	mov x17,x9
1002dd5b4	movk x17,#0x4f8, LSL #48
1002dd5b8	blraa x8,x17
1002dd5bc	ldur x24,[x29, #-0xb8]
1002dd5c0	b 0x1002dd498
1002dd5c4	ldur x20,[x29, #-0x60]
1002dd5c8	mov x0,x20
1002dd5cc	bl 0x1004a162c
1002dd5d0	tbnz w0,#0x0,0x1002dd5e8
1002dd5d4	ldr x8,[x20, #0x10]
1002dd5d8	bl 0x10021071c
1002dd5dc	mov x3,x20
1002dd5e0	bl 0x100128210
1002dd5e4	mov x20,x0
1002dd5e8	ldp x24,x8,[x20, #0x10]
1002dd5ec	add x23,x24,#0x1
1002dd5f0	cmp x24,x8, LSR #0x1
1002dd5f4	b.cc 0x1002dd60c
1002dd5f8	bl 0x1000ca7b8
1002dd5fc	mov x1,x23
1002dd600	bl 0x10021a96c
1002dd604	bl 0x100128210
1002dd608	mov x20,x0
1002dd60c	str x23,[x20, #0x10]
1002dd610	ldur x10,[x29, #-0xc0]
1002dd614	ldrb w8,[x10, #0x50]
1002dd618	bl 0x100228414
1002dd61c	ldr x8,[x10, #0x48]
1002dd620	bl 0x1002eba60
1002dd624	bl 0x1002eb930
1002dd628	mov x0,x19
1002dd62c	bl 0x1002eadbc
1002dd630	stur x20,[x29, #-0x60]
1002dd634	ldur x24,[x29, #-0xb8]
1002dd638	b 0x1002dd498
1002dd63c	bl 0x1002ec7b4
1002dd640	cbz x8,0x1002dd91c
1002dd644	bl 0x1000a44c8
1002dd648	b.eq 0x1002dd658
1002dd64c	bl 0x10028b368
1002dd650	bl 0x10028b674
1002dd654	bl 0x1004a165c
1002dd658	mov x0,x22
1002dd65c	bl 0x10028b668
1002dd660	bl 0x1002ec320
1002dd664	ldur x9,[x29, #-0xc8]
1002dd668	ldr x8,[x9]
1002dd66c	mov x0,x25
1002dd670	mov x2,x22
1002dd674	mov x17,x9
1002dd678	movk x17,#0xe3ba, LSL #48
1002dd67c	blraa x8,x17
1002dd680	mov x20,x25
1002dd684	bl 0x10049bfac
1002dd688	mov x19,x0
1002dd68c	bl 0x10049d52c
1002dd690	mov x20,x0
1002dd694	and w1,w0,#0xff
1002dd698	mov x0,x19
1002dd69c	bl 0x1004a107c
1002dd6a0	cbz w0,0x1002dd994
1002dd6a4	mov w0,#0x2
1002dd6a8	mov x1,#-0x1
1002dd6ac	bl 0x1004a16fc
1002dd6b0	mov x23,x0
1002dd6b4	strh wzr,[x0]
1002dd6b8	and w2,w20,#0xff
1002dd6bc	bl 0x1000141c4
1002dd6c0	mov x1,x19
1002dd6c4	adrp x3,0x1004f9000
1002dd6c8	add x3,x3,#0xb00
1002dd6cc	mov x4,x23
1002dd6d0	mov w5,#0x2
1002dd6d4	bl 0x1004a0a3c
1002dd6d8	bl 0x1002ec110
1002dd6dc	mov x0,x19
1002dd6e0	bl 0x1004a0fec
1002dd6e4	bl 0x1002ec7a8
1002dd6e8	bl 0x1002ec55c
1002dd6ec	mov x17,x9
1002dd6f0	movk x17,#0x4f8, LSL #48
1002dd6f4	blraa x8,x17
1002dd6f8	b 0x1002dd498
1002dd6fc	sub x8,x29,#0x10
1002dd700	ldur x8,[x8, #-0x100]
1002dd704	ldrb w8,[x8, #0x8]
1002dd708	cmp w8,#0x1
1002dd70c	sub x8,x29,#0x8
1002dd710	ldur x20,[x8, #-0x100]
1002dd714	b.ne 0x1002dd9b4
1002dd718	ldrb w8,[x19]
1002dd71c	sub x9,x29,#0x40
1002dd720	stur w8,[x9, #-0x100]
1002dd724	ldr x8,[x19, #0x8]
1002dd728	sub x9,x29,#0x48
1002dd72c	stur x8,[x9, #-0x100]
1002dd730	mov x0,x28
1002dd734	sub x8,x29,#0x30
1002dd738	ldur x21,[x8, #-0x100]
1002dd73c	mov x1,x21
1002dd740	adrp x25,0x100610000
1002dd744	add x25,x25,#0xa00
1002dd748	mov x2,x25
1002dd74c	adrp x19,0x1004cf000
1002dd750	add x19,x19,#0x910
1002dd754	mov x3,x19
1002dd758	bl 0x1000d5cc0
1002dd75c	sub x8,x29,#0x28
1002dd760	ldur x22,[x8, #-0x100]
1002dd764	ldrsw x8,[x22, #0x2c]
1002dd768	bl 0x1002ec544
1002dd76c	sub x8,x29,#0x18
1002dd770	ldur x27,[x8, #-0x100]
1002dd774	mov x8,x27
1002dd778	mov x0,x21
1002dd77c	bl 0x1003ec978
1002dd780	mov x0,x21
1002dd784	mov x1,x25
1002dd788	mov x2,x19
1002dd78c	bl 0x100013e80
1002dd790	ldp x24,x1,[x29, #-0xe8]
1002dd794	mov x0,x24
1002dd798	mov w2,#0x9
1002dd79c	bl 0x1004a172c
1002dd7a0	mov x0,x24
1002dd7a4	mov x20,x28
1002dd7a8	bl 0x1002a1000
1002dd7ac	mov x23,x0
1002dd7b0	bl 0x1001ed8a0
1002dd7b4	bl 0x1002eb97c
1002dd7b8	mov x0,x24
1002dd7bc	bl 0x1002eae5c
1002dd7c0	mov x0,x23
1002dd7c4	bl 0x1002dad7c
1002dd7c8	mov x24,x0
1002dd7cc	mov x0,x23
1002dd7d0	bl 0x1004a129c
1002dd7d4	sub x20,x29,#0x60
1002dd7d8	mov x0,x24
1002dd7dc	bl 0x10016d044
1002dd7e0	mov x0,x28
1002dd7e4	mov x1,x21
1002dd7e8	mov x2,x25
1002dd7ec	mov x3,x19
1002dd7f0	bl 0x1000d5cc0
1002dd7f4	ldrsw x8,[x22, #0x2c]
1002dd7f8	bl 0x1002ec544
1002dd7fc	ldur x23,[x29, #-0xf0]
1002dd800	mov x8,x23
1002dd804	mov x0,x21
1002dd808	bl 0x1003ec978
1002dd80c	mov x0,x21
1002dd810	mov x1,x25
1002dd814	mov x2,x19
1002dd818	bl 0x100013e80
1002dd81c	ldrb w8,[x23]
1002dd820	sub x9,x29,#0x40
1002dd824	ldur w9,[x9, #-0x100]
1002dd828	and w9,w8,w9
1002dd82c	cmp w9,#0x1
1002dd830	b.ne 0x1002dda80
1002dd834	sub x8,x29,#0x38
1002dd838	ldur x0,[x8, #-0x100]
1002dd83c	sub x8,x29,#0x48
1002dd840	ldur x19,[x8, #-0x100]
1002dd844	stp x19,xzr,[x0]
1002dd848	mov w8,#0x1000
1002dd84c	strh w8,[x0, #0x10]
1002dd850	str x19,[x0, #0x18]
1002dd854	sub x8,x29,#0x20
1002dd858	bl 0x1002eca58
1002dd85c	ldur x20,[x29, #-0x60]
1002dd860	mov x0,x19
1002dd864	mov w1,#0x2
1002dd868	bl 0x1004a16bc
1002dd86c	mov x0,x20
1002dd870	bl 0x1004a162c
1002dd874	ldur x25,[x29, #-0xf8]
1002dd878	sub x8,x29,#0x58
1002dd87c	ldur x21,[x8, #-0x100]
1002dd880	sub x8,x29,#0x60
1002dd884	ldur x22,[x8, #-0x100]
1002dd888	tbnz w0,#0x0,0x1002dd8a0
1002dd88c	ldr x8,[x20, #0x10]
1002dd890	bl 0x10021071c
1002dd894	mov x3,x20
1002dd898	bl 0x100128210
1002dd89c	mov x20,x0
1002dd8a0	ldur x27,[x29, #-0x100]
1002dd8a4	ldur x24,[x29, #-0xb8]
1002dd8a8	bl 0x1002ec7c8
1002dd8ac	ldp x23,x8,[x20, #0x10]
1002dd8b0	add x19,x23,#0x1
1002dd8b4	cmp x23,x8, LSR #0x1
1002dd8b8	b.cc 0x1002dd8d0
1002dd8bc	bl 0x1000ca7b8
1002dd8c0	mov x1,x19
1002dd8c4	bl 0x10021a96c
1002dd8c8	bl 0x100128210
1002dd8cc	mov x20,x0
1002dd8d0	str x19,[x20, #0x10]
1002dd8d4	ldur x10,[x29, #-0xc0]
1002dd8d8	ldrb w8,[x10, #0x50]
1002dd8dc	bl 0x100228414
1002dd8e0	ldr x8,[x10, #0x48]
1002dd8e4	mul x8,x8,x23
1002dd8e8	bl 0x1002eb948
1002dd8ec	sub x8,x29,#0x38
1002dd8f0	ldur x0,[x8, #-0x100]
1002dd8f4	bl 0x1002eb848
1002dd8f8	bl 0x1002eb9c4
1002dd8fc	ldur x0,[x29, #-0xf0]
1002dd900	mov x1,x16
1002dd904	bl 0x1002eae5c
1002dd908	bl 0x1002ec338
1002dd90c	mov x1,x19
1002dd910	bl 0x1002eae5c
1002dd914	stur x20,[x29, #-0x60]
1002dd918	b 0x1002dd498
1002dd91c	ldp x23,x1,[x29, #-0xe8]
1002dd920	mov x0,x23
1002dd924	mov w2,#0xa
1002dd928	bl 0x1004a172c
1002dd92c	mov x0,x23
1002dd930	mov x20,x28
1002dd934	bl 0x1002a1000
1002dd938	mov x19,x0
1002dd93c	bl 0x1001ed8a0
1002dd940	bl 0x1002eb97c
1002dd944	mov x0,x23
1002dd948	bl 0x1002eae5c
1002dd94c	mov x0,x19
1002dd950	bl 0x1002dad7c
1002dd954	mov x23,x0
1002dd958	mov x0,x19
1002dd95c	bl 0x1004a129c
1002dd960	sub x20,x29,#0x60
1002dd964	mov x0,x23
1002dd968	bl 0x10016d044
1002dd96c	b 0x1002dd498
1002dd970	bl 0x1002ec7a8
1002dd974	bl 0x100099adc
1002dd978	mov x17,x9
1002dd97c	movk x17,#0x4f8, LSL #48
1002dd980	blraa x8,x17
1002dd984	mov x0,x19
1002dd988	bl 0x1004a0fec
1002dd98c	ldur x24,[x29, #-0xb8]
1002dd990	b 0x1002dd498
1002dd994	bl 0x1002ec7a8
1002dd998	bl 0x1002ec55c
1002dd99c	mov x17,x9
1002dd9a0	movk x17,#0x4f8, LSL #48
1002dd9a4	blraa x8,x17
1002dd9a8	mov x0,x19
1002dd9ac	bl 0x1004a0fec
1002dd9b0	b 0x1002dd498
1002dd9b4	mov w0,#0x0
1002dd9b8	bl 0x1002daba8
1002dd9bc	ldr x20,[x0, #0x10]
1002dd9c0	ldur x19,[x29, #-0x60]
1002dd9c4	ldr x24,[x19, #0x10]
1002dd9c8	adds x25,x24,x20
1002dd9cc	b.vs 0x1002dde58
1002dd9d0	mov x23,x0
1002dd9d4	mov x0,x19
1002dd9d8	bl 0x1004a162c
1002dd9dc	cbz w0,0x1002dd9f0
1002dd9e0	ldr x8,[x19, #0x18]
1002dd9e4	lsr x8,x8,#0x1
1002dd9e8	cmp x8,x25
1002dd9ec	b.ge 0x1002dda10
1002dd9f0	cmp x24,x25
1002dd9f4	csel x1,x24,x25,gt
1002dd9f8	mov w2,#0x1
1002dd9fc	mov x3,x19
1002dda00	bl 0x100128210
1002dda04	mov x19,x0
1002dda08	ldr x8,[x0, #0x18]
1002dda0c	lsr x8,x8,#0x1
1002dda10	ldur x25,[x29, #-0xf8]
1002dda14	ldur x24,[x29, #-0xb8]
1002dda18	ldr x9,[x23, #0x10]
1002dda1c	cbz x9,0x1002ddad4
1002dda20	ldr x9,[x19, #0x10]
1002dda24	sub x8,x8,x9
1002dda28	cmp x8,x20
1002dda2c	b.cc 0x1002dde60
1002dda30	ldur x11,[x29, #-0xc0]
1002dda34	ldrb w8,[x11, #0x50]
1002dda38	add x10,x8,#0x20
1002dda3c	bic x8,x10,x8
1002dda40	add x10,x19,x8
1002dda44	ldr x11,[x11, #0x48]
1002dda48	bl 0x1002ec1f8
1002dda4c	add x1,x23,x8
1002dda50	mov x2,x20
1002dda54	sub x8,x29,#0x20
1002dda58	ldur x3,[x8, #-0x100]
1002dda5c	bl 0x1004a125c
1002dda60	mov x0,x23
1002dda64	bl 0x1004a129c
1002dda68	cbz x20,0x1002ddae0
1002dda6c	ldr x8,[x19, #0x10]
1002dda70	adds x8,x8,x20
1002dda74	b.vs 0x1002dde64
1002dda78	str x8,[x19, #0x10]
1002dda7c	b 0x1002ddae0
1002dda80	ldrb w9,[x27]
1002dda84	cmp w9,#0x1
1002dda88	ldur x25,[x29, #-0xf8]
1002dda8c	sub x9,x29,#0x58
1002dda90	ldur x21,[x9, #-0x100]
1002dda94	ldur x24,[x29, #-0xb8]
1002dda98	sub x9,x29,#0x60
1002dda9c	ldur x22,[x9, #-0x100]
1002ddaa0	b.ne 0x1002ddae8
1002ddaa4	sub x9,x29,#0x50
1002ddaa8	ldur x28,[x9, #-0x100]
1002ddaac	tbz w8,#0x0,0x1002ddb10
1002ddab0	bl 0x1002eb9c4
1002ddab4	ldur x0,[x29, #-0xf0]
1002ddab8	mov x1,x16
1002ddabc	bl 0x1002eae5c
1002ddac0	bl 0x1002ec338
1002ddac4	mov x1,x19
1002ddac8	bl 0x1002eae5c
1002ddacc	ldur x27,[x29, #-0x100]
1002ddad0	b 0x1002dd498
1002ddad4	mov x0,x23
1002ddad8	bl 0x1004a129c
1002ddadc	cbnz x20,0x1002dde5c
1002ddae0	stur x19,[x29, #-0x60]
1002ddae4	b 0x1002dd498
1002ddae8	bl 0x1002eb9c4
1002ddaec	ldur x0,[x29, #-0xf0]
1002ddaf0	mov x1,x16
1002ddaf4	bl 0x1002eae5c
1002ddaf8	mov x0,x27
1002ddafc	mov x1,x19
1002ddb00	bl 0x1002eae5c
1002ddb04	ldur x27,[x29, #-0x100]
1002ddb08	bl 0x1002ec7c8
1002ddb0c	b 0x1002dd498
1002ddb10	sub x8,x29,#0x70
1002ddb14	ldur x8,[x8, #-0x100]
1002ddb18	ldr x0,[x8, #0x98]
1002ddb1c	bl 0x1004a12bc
1002ddb20	bl 0x100081d18
1002ddb24	mov x19,x0
1002ddb28	ldur x27,[x29, #-0x100]
1002ddb2c	ldrsw x8,[x27, #0x1c]
1002ddb30	add x8,x24,x8
1002ddb34	ldr x23,[x8]
1002ddb38	mov x0,x23
1002ddb3c	bl 0x10005fc30
1002ddb40	cbz x0,0x1002ddcc8
1002ddb44	mov x25,x0
1002ddb48	mov x0,#0x0
1002ddb4c	bl 0x10011db24
1002ddb50	sub x8,x29,#0x48
1002ddb54	stur x0,[x8, #-0x100]
1002ddb58	and x8,x23,#-0x3fffffffffffffff
1002ddb5c	sub x9,x29,#0x78
1002ddb60	stur x8,[x9, #-0x100]
1002ddb64	and x8,x19,#-0x3fffffffffffffff
1002ddb68	sub x9,x29,#0x80
1002ddb6c	stur x8,[x9, #-0x100]
1002ddb70	and x8,x23,#0xffffffffffffff8
1002ddb74	sub x9,x29,#0xa0
1002ddb78	stur x8,[x9, #-0x100]
1002ddb7c	add x8,x23,#0x20
1002ddb80	sub x9,x29,#0x90
1002ddb84	stur x8,[x9, #-0x100]
1002ddb88	and x8,x19,#0xffffffffffffff8
1002ddb8c	cmn x19,#0x1
1002ddb90	csel x8,x8,x19,gt
1002ddb94	sub x9,x29,#0x88
1002ddb98	stur x8,[x9, #-0x100]
1002ddb9c	add x8,x19,#0x38
1002ddba0	sub x9,x29,#0x40
1002ddba4	stur x8,[x9, #-0x100]
1002ddba8	sub x8,x29,#0x98
1002ddbac	stur x23,[x8, #-0x100]
1002ddbb0	subs x25,x25,#0x1
1002ddbb4	b.vs 0x1002dde68
1002ddbb8	sub x8,x29,#0x78
1002ddbbc	ldur x8,[x8, #-0x100]
1002ddbc0	cbz x8,0x1002ddbd8
1002ddbc4	mov x0,x25
1002ddbc8	mov x1,x23
1002ddbcc	bl 0x10049db8c
1002ddbd0	mov x24,x0
1002ddbd4	b 0x1002ddc04
1002ddbd8	tbnz x25,#0x3f,0x1002dde6c
1002ddbdc	sub x8,x29,#0xa0
1002ddbe0	ldur x8,[x8, #-0x100]
1002ddbe4	ldr x8,[x8, #0x10]
1002ddbe8	cmp x25,x8
1002ddbec	b.cs 0x1002dde70
1002ddbf0	sub x8,x29,#0x90
1002ddbf4	ldur x8,[x8, #-0x100]
1002ddbf8	ldr x24,[x8, x25, LSL #0x3]
1002ddbfc	mov x0,x24
1002ddc00	bl 0x1004a16ac
1002ddc04	sub x8,x29,#0x80
1002ddc08	ldur x8,[x8, #-0x100]
1002ddc0c	cbz x8,0x1002ddc38
1002ddc10	mov x0,x24
1002ddc14	bl 0x1004a16ac
1002ddc18	sub x8,x29,#0x88
1002ddc1c	ldur x1,[x8, #-0x100]
1002ddc20	bl 0x10049d9dc
1002ddc24	mov x20,x0
1002ddc28	bl 0x1002ec920
1002ddc2c	bl 0x1004a169c
1002ddc30	tbz w20,#0x0,0x1002ddd08
1002ddc34	b 0x1002ddcc0
1002ddc38	ldr x8,[x19, #0x10]
1002ddc3c	cbz x8,0x1002ddcf4
1002ddc40	ldr x0,[x19, #0x28]
1002ddc44	sub x8,x29,#0xa8
1002ddc48	bl 0x10049e7bc
1002ddc4c	ldr x0,[x24, #0x10]
1002ddc50	sub x20,x29,#0xa8
1002ddc54	bl 0x10049e7dc
1002ddc58	bl 0x10049e81c
1002ddc5c	ldrb w8,[x19, #0x20]
1002ddc60	bl 0x1000602d8
1002ddc64	mvn x28,x8
1002ddc68	and x23,x0,x28
1002ddc6c	lsr x8,x23,#0x3
1002ddc70	and x8,x8,#0xffffffffffffff8
1002ddc74	sub x9,x29,#0x40
1002ddc78	ldur x9,[x9, #-0x100]
1002ddc7c	ldr x8,[x9, x8#0x0]
1002ddc80	lsr x8,x8,x23
1002ddc84	tbz w8,#0x0,0x1002ddcf4
1002ddc88	ldr x8,[x19, #0x30]
1002ddc8c	ldr x0,[x8, x23, LSL #0x3]
1002ddc90	mov x1,x24
1002ddc94	sub x8,x29,#0x48
1002ddc98	ldur x20,[x8, #-0x100]
1002ddc9c	bl 0x10011ce5c
1002ddca0	mov x8,x0
1002ddca4	add x0,x23,#0x1
1002ddca8	tbz w8,#0x0,0x1002ddc68
1002ddcac	mov x0,x24
1002ddcb0	bl 0x1004a168c
1002ddcb4	bl 0x1002ec7c8
1002ddcb8	sub x8,x29,#0x98
1002ddcbc	ldur x23,[x8, #-0x100]
1002ddcc0	ldur x24,[x29, #-0xb8]
1002ddcc4	cbnz x25,0x1002ddbb0
1002ddcc8	mov x0,x19
1002ddccc	bl 0x1004a129c
1002ddcd0	bl 0x1002eb9c4
1002ddcd4	ldur x0,[x29, #-0xf0]
1002ddcd8	mov x1,x16
1002ddcdc	bl 0x1002eae5c
1002ddce0	bl 0x1002ec338
1002ddce4	mov x1,x19
1002ddce8	bl 0x1002eae5c
1002ddcec	ldur x25,[x29, #-0xf8]
1002ddcf0	b 0x1002dd498
1002ddcf4	mov x0,x24
1002ddcf8	bl 0x1004a168c
1002ddcfc	bl 0x1002ec7c8
1002ddd00	sub x8,x29,#0x98
1002ddd04	ldur x23,[x8, #-0x100]
1002ddd08	sub x8,x29,#0x78
1002ddd0c	ldur x8,[x8, #-0x100]
1002ddd10	cbz x8,0x1002ddd30
1002ddd14	mov x0,x25
1002ddd18	mov x1,x23
1002ddd1c	bl 0x10049db8c
1002ddd20	mov x20,x0
1002ddd24	mov x0,x19
1002ddd28	bl 0x1004a129c
1002ddd2c	b 0x1002ddd4c
1002ddd30	mov x0,x19
1002ddd34	bl 0x1004a129c
1002ddd38	sub x8,x29,#0x90
1002ddd3c	ldur x8,[x8, #-0x100]
1002ddd40	ldr x20,[x8, x25, LSL #0x3]
1002ddd44	mov x0,x20
1002ddd48	bl 0x1004a16ac
1002ddd4c	sub x8,x29,#0x68
1002ddd50	ldur x0,[x8, #-0x100]
1002ddd54	stp x20,xzr,[x0]
1002ddd58	mov w8,#0x1000
1002ddd5c	strh w8,[x0, #0x10]
1002ddd60	str x20,[x0, #0x18]
1002ddd64	sub x8,x29,#0x20
1002ddd68	bl 0x1002eca58
1002ddd6c	ldur x19,[x29, #-0x60]
1002ddd70	bl 0x1002ec5c8
1002ddd74	bl 0x1004a16bc
1002ddd78	mov x0,x19
1002ddd7c	bl 0x1004a162c
1002ddd80	ldur x25,[x29, #-0xf8]
1002ddd84	tbnz w0,#0x0,0x1002ddd9c
1002ddd88	ldr x8,[x19, #0x10]
1002ddd8c	bl 0x10021071c
1002ddd90	mov x3,x19
1002ddd94	bl 0x100128210
1002ddd98	mov x19,x0
1002ddd9c	ldp x24,x8,[x19, #0x10]
1002ddda0	add x23,x24,#0x1
1002ddda4	cmp x24,x8, LSR #0x1
1002ddda8	b.cc 0x1002dddc4
1002dddac	bl 0x1000ca7b8
1002dddb0	mov x1,x23
1002dddb4	mov w2,#0x1
1002dddb8	mov x3,x19
1002dddbc	bl 0x100128210
1002dddc0	mov x19,x0
1002dddc4	str x23,[x19, #0x10]
1002dddc8	ldur x10,[x29, #-0xc0]
1002dddcc	ldrb w8,[x10, #0x50]
1002dddd0	bl 0x1002eba38
1002dddd4	ldr x8,[x10, #0x48]
1002dddd8	mul x8,x8,x24
1002ddddc	bl 0x1002eb948
1002ddde0	sub x8,x29,#0x68
1002ddde4	ldur x0,[x8, #-0x100]
1002ddde8	bl 0x1002eb848
1002dddec	mov x0,x20
1002dddf0	bl 0x1004a168c
1002dddf4	adrp x16,0x1002a4000
1002dddf8	add x16,x16,#0x320
1002dddfc	mov x17,#0xfabc
1002dde00	pacia x16,x17
1002dde04	mov x20,x16
1002dde08	ldur x0,[x29, #-0xf0]
1002dde0c	mov x1,x16
1002dde10	bl 0x1002eae5c
1002dde14	bl 0x1002ec338
1002dde18	mov x1,x20
1002dde1c	bl 0x1002eae5c
1002dde20	stur x19,[x29, #-0x60]
1002dde24	ldur x24,[x29, #-0xb8]
1002dde28	b 0x1002dd498
1002dde2c	bl 0x1002eb994
1002dde30	mov x0,x24
1002dde34	bl 0x1002eae5c
1002dde38	ldur x19,[x29, #-0x60]
1002dde3c	mov x0,x19
1002dde40	sub sp,x29,#0x50
1002dde44	ldp x29,x30,[sp, #0x50]
1002dde48	mov x1,x30
1002dde4c	bl 0x1000145a4
1002dde50	mov x30,x1
1002dde54	retab
1002dde58	brk #0x1
1002dde5c	brk #0x1
1002dde60	brk #0x1
1002dde64	brk #0x1
1002dde68	brk #0x1
1002dde6c	brk #0x1
1002dde70	brk #0x1
