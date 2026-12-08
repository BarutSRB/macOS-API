18a5f533c	pacibsp
18a5f5340	sub sp,sp,#0x1b0
18a5f5344	stp d15,d14,[sp, #0x130]
18a5f5348	stp d13,d12,[sp, #0x140]
18a5f534c	stp d11,d10,[sp, #0x150]
18a5f5350	stp d9,d8,[sp, #0x160]
18a5f5354	stp x24,x23,[sp, #0x170]
18a5f5358	stp x22,x21,[sp, #0x180]
18a5f535c	stp x20,x19,[sp, #0x190]
18a5f5360	stp x29,x30,[sp, #0x1a0]
18a5f5364	add x29,sp,#0x1a0
18a5f5368	mov x22,x3
18a5f536c	mov v8.16B,v1.16B
18a5f5370	mov v9.16B,v0.16B
18a5f5374	mov x20,x2
18a5f5378	mov x19,x0
18a5f537c	bl 0x19010cee0
18a5f5380	bl 0x19010ccc0
18a5f5384	adrp x8,0x1eb41c000
18a5f5388	ldrsw x8,[x8, #0xbc4]
18a5f538c	add x8,x19,x8
18a5f5390	ldr x21,[x8]
18a5f5394	cbz w22,0x18a5f5444
18a5f5398	cbz x21,0x18a5f5504
18a5f539c	adrp x8,0x1eb41c000
18a5f53a0	ldrsw x8,[x8, #0xbb8]
18a5f53a4	add x8,x19,x8
18a5f53a8	ldrb w8,[x8]
18a5f53ac	tbz w8,#0x0,0x18a5f5448
18a5f53b0	mov x0,x21
18a5f53b4	bl 0x1900602c0
18a5f53b8	cbz x20,0x18a5f5448
18a5f53bc	tbz w0,#0x0,0x18a5f5448
18a5f53c0	mov x0,x19
18a5f53c4	bl 0x19004a080
18a5f53c8	mov v11.16B,v0.16B
18a5f53cc	mov v10.16B,v1.16B
18a5f53d0	mov x0,x21
18a5f53d4	bl 0x19004a1a0
18a5f53d8	mov x22,x0
18a5f53dc	cmp x20,x0
18a5f53e0	b.ne 0x18a5f53fc
18a5f53e4	mov v0.16B,v11.16B
18a5f53e8	mov v1.16B,v10.16B
18a5f53ec	mov v2.16B,v9.16B
18a5f53f0	mov v3.16B,v8.16B
18a5f53f4	bl 0x190108df0
18a5f53f8	tbnz w0,#0x0,0x18a5f54dc
18a5f53fc	mov x0,x19
18a5f5400	bl 0x190042340
18a5f5404	mov x23,x0
18a5f5408	mov x0,x21
18a5f540c	bl 0x190054450
18a5f5410	mov v12.16B,v2.16B
18a5f5414	mov v13.16B,v3.16B
18a5f5418	fcmp d9,d11
18a5f541c	stur xzr,[x29, #-0xc0]
18a5f5420	b.ne 0x18a5f5548
18a5f5424	fcmp d8,d10
18a5f5428	b.ne 0x18a5f5548
18a5f542c	stur x23,[x29, #-0xc0]
18a5f5430	mov v14.16B,v13.16B
18a5f5434	mov v15.16B,v12.16B
18a5f5438	mov v11.16B,v1.16B
18a5f543c	mov v10.16B,v0.16B
18a5f5440	b 0x18a5f558c
18a5f5444	cbz x21,0x18a5f5504
18a5f5448	mov x0,x21
18a5f544c	bl 0x19004a1a0
18a5f5450	cmp x20,x0
18a5f5454	b.ne 0x18a5f5484
18a5f5458	mov x0,x19
18a5f545c	bl 0x19004a080
18a5f5460	mov v2.16B,v9.16B
18a5f5464	mov v3.16B,v8.16B
18a5f5468	bl 0x190108df0
18a5f546c	cbz w0,0x18a5f5484
18a5f5470	adrp x8,0x1eb41c000
18a5f5474	ldrsw x8,[x8, #0xbb8]
18a5f5478	add x8,x19,x8
18a5f547c	ldrb w8,[x8, #0x1]
18a5f5480	tbz w8,#0x5,0x18a5f54dc
18a5f5484	sub x8,x29,#0xb8
18a5f5488	adrp x16,0x1e01cc000
18a5f548c	ldr x16,[x16, #0x7d0]
18a5f5490	mov x17,x8
18a5f5494	movk x17,#0x6ae1, LSL #48
18a5f5498	pacda x16,x17
18a5f549c	stur x16,[x29, #-0xb8]
18a5f54a0	adrp x9,0x18b7ed000
18a5f54a4	ldr d0,[x9, #0x570]
18a5f54a8	stur d0,[x29, #-0xb0]
18a5f54ac	add x8,x8,#0x10
18a5f54b0	adrp x16,0x18afe7000
18a5f54b4	add x16,x16,#0x228
18a5f54b8	pacia x16,x8
18a5f54bc	adrp x8,0x1e281e000
18a5f54c0	add x8,x8,#0x3a8
18a5f54c4	stp x16,x8,[x29, #-0xa8]
18a5f54c8	stp x20,x21,[x29, #-0x98]
18a5f54cc	stur x19,[x29, #-0x88]
18a5f54d0	stp d9,d8,[x29, #-0x80]
18a5f54d4	sub x0,x29,#0xb8
18a5f54d8	bl 0x18a43ce08
18a5f54dc	ldp x29,x30,[sp, #0x1a0]
18a5f54e0	ldp x20,x19,[sp, #0x190]
18a5f54e4	ldp x22,x21,[sp, #0x180]
18a5f54e8	ldp x24,x23,[sp, #0x170]
18a5f54ec	ldp d9,d8,[sp, #0x160]
18a5f54f0	ldp d11,d10,[sp, #0x150]
18a5f54f4	ldp d13,d12,[sp, #0x140]
18a5f54f8	ldp d15,d14,[sp, #0x130]
18a5f54fc	add sp,sp,#0x1b0
18a5f5500	retab
18a5f5504	mov x0,x19
18a5f5508	mov v0.16B,v9.16B
18a5f550c	mov v1.16B,v8.16B
18a5f5510	ldp x29,x30,[sp, #0x1a0]
18a5f5514	ldp x20,x19,[sp, #0x190]
18a5f5518	ldp x22,x21,[sp, #0x180]
18a5f551c	ldp x24,x23,[sp, #0x170]
18a5f5520	ldp d9,d8,[sp, #0x160]
18a5f5524	ldp d11,d10,[sp, #0x150]
18a5f5528	ldp d13,d12,[sp, #0x140]
18a5f552c	ldp d15,d14,[sp, #0x130]
18a5f5530	add sp,sp,#0x1b0
18a5f5534	autibsp
18a5f5538	eor x16,x30,x30, LSL #0x1
18a5f553c	tbz x16,#0x3e,0x18a5f5544
18a5f5540	brk #0xc471
18a5f5544	b 0x19002c480
18a5f5548	stp d1,d0,[sp, #0x8]
18a5f554c	sub x2,x29,#0xc0
18a5f5550	mov x0,x19
18a5f5554	mov v0.16B,v9.16B
18a5f5558	mov v1.16B,v8.16B
18a5f555c	bl 0x19000d050
18a5f5560	mov v10.16B,v0.16B
18a5f5564	mov v11.16B,v1.16B
18a5f5568	mov v15.16B,v2.16B
18a5f556c	mov v14.16B,v3.16B
18a5f5570	ldur x8,[x29, #-0xc0]
18a5f5574	cmp x8,x23
18a5f5578	b.eq 0x18a5f5588
18a5f557c	mov x0,x19
18a5f5580	mov x2,#-0x1
18a5f5584	bl 0x1900732f0
18a5f5588	ldp d1,d0,[sp, #0x8]
18a5f558c	cmp x20,x22
18a5f5590	b.eq 0x18a5f55f8
18a5f5594	add x8,sp,#0x68
18a5f5598	adrp x16,0x1e01cc000
18a5f559c	ldr x16,[x16, #0x7d0]
18a5f55a0	mov x17,x8
18a5f55a4	movk x17,#0x6ae1, LSL #48
18a5f55a8	pacda x16,x17
18a5f55ac	str x16,[sp, #0x68]
18a5f55b0	adrp x9,0x18b7ed000
18a5f55b4	ldr d2,[x9, #0x570]
18a5f55b8	str d2,[sp, #0x70]
18a5f55bc	add x8,x8,#0x10
18a5f55c0	adrp x16,0x18afe7000
18a5f55c4	add x16,x16,#0x4e8
18a5f55c8	pacia x16,x8
18a5f55cc	adrp x8,0x1e2834000
18a5f55d0	add x8,x8,#0xce8
18a5f55d4	stp x16,x8,[sp, #0x78]
18a5f55d8	stp x22,x21,[sp, #0x88]
18a5f55dc	stp d10,d11,[sp, #0xa0]
18a5f55e0	stp d15,d14,[sp, #0xb0]
18a5f55e4	str x20,[sp, #0x98]
18a5f55e8	stp d0,d1,[sp, #0xc0]
18a5f55ec	stp d12,d13,[sp, #0xd0]
18a5f55f0	add x0,sp,#0x68
18a5f55f4	bl 0x18a43ce08
18a5f55f8	mov x0,x19
18a5f55fc	mov v0.16B,v9.16B
18a5f5600	mov v1.16B,v8.16B
18a5f5604	bl 0x19002c480
18a5f5608	mov x0,x21
18a5f560c	mov v0.16B,v10.16B
18a5f5610	mov v1.16B,v11.16B
18a5f5614	mov v2.16B,v15.16B
18a5f5618	mov v3.16B,v14.16B
18a5f561c	mov w2,#0x1
18a5f5620	mov w3,#0x1
18a5f5624	bl 0x190077bc0
18a5f5628	add x8,sp,#0x18
18a5f562c	adrp x16,0x1e01cc000
18a5f5630	ldr x16,[x16, #0x7d0]
18a5f5634	mov x17,x8
18a5f5638	movk x17,#0x6ae1, LSL #48
18a5f563c	pacda x16,x17
18a5f5640	str x16,[sp, #0x18]
18a5f5644	adrp x9,0x18b7ed000
18a5f5648	ldr d0,[x9, #0x570]
18a5f564c	str d0,[sp, #0x20]
18a5f5650	add x8,x8,#0x10
18a5f5654	adrp x16,0x18afe7000
18a5f5658	add x16,x16,#0x73c
18a5f565c	pacia x16,x8
18a5f5660	adrp x8,0x1e282d000
18a5f5664	add x8,x8,#0xa60
18a5f5668	stp x16,x8,[sp, #0x28]
18a5f566c	ldur x8,[x29, #-0xc0]
18a5f5670	stp x8,x23,[sp, #0x58]
18a5f5674	stp x19,x20,[sp, #0x38]
18a5f5678	stp x22,x21,[sp, #0x48]
18a5f567c	add x0,sp,#0x18
18a5f5680	b 0x18a5f54d8
