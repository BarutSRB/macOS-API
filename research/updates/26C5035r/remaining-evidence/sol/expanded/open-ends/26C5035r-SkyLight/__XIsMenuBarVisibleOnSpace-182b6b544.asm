182b6b544	pacibsp
182b6b548	stp x22,x21,[sp, #-0x30]!
182b6b54c	stp x20,x19,[sp, #0x10]
182b6b550	stp x29,x30,[sp, #0x20]
182b6b554	add x29,sp,#0x20
182b6b558	mov x19,x1
182b6b55c	ldr w8,[x0]
182b6b560	tbnz w8,#0x1f,0x182b6b5f4
182b6b564	ldr w8,[x0, #0x4]
182b6b568	cmp w8,#0x28
182b6b56c	b.ne 0x182b6b5f4
182b6b570	ldr x0,[x0, #0x20]
182b6b574	bl 0x1827cbe44
182b6b578	cbz x0,0x182b6b610
182b6b57c	ldr x20,[x0, #0x18]
182b6b580	cbz x20,0x182b6b610
182b6b584	ldr w8,[x20, #0x8]
182b6b588	cmp w8,#0x4
182b6b58c	mov w9,#0x1
182b6b590	lsl w8,w9,w8
182b6b594	mov w9,#0x13
182b6b598	and w8,w8,w9
182b6b59c	ccmp w8,#0x0,#0x4,ls
182b6b5a0	b.eq 0x182b6b610
182b6b5a4	ldr x8,[x20, #0x58]
182b6b5a8	cbz x8,0x182b6b614
182b6b5ac	ldr x21,[x8, #0x970]
182b6b5b0	mov x0,x20
182b6b5b4	bl 0x1827d2478
182b6b5b8	cbz w0,0x182b6b644
182b6b5bc	lsr x8,x21,#0x3e
182b6b5c0	adrp x9,0x1eb1b7000
182b6b5c4	ldr x9,[x9, #0x840]
182b6b5c8	ldr x9,[x9, #0x20]
182b6b5cc	ldr x9,[x9, #0xd8]
182b6b5d0	ldr x9,[x9, #0x240]
182b6b5d4	ldr d0,[x20, #0x80]
182b6b5d8	ldr d1,[x9, #0xe0]
182b6b5dc	fcmp d0,d1
182b6b5e0	fcsel d0,d0,d1,mi
182b6b5e4	fcmp d0,#0.0
182b6b5e8	cset w9,gt
182b6b5ec	and w8,w8,w9
182b6b5f0	b 0x182b6b614
182b6b5f4	mov w8,#0xfffffed0
182b6b5f8	str w8,[x19, #0x20]
182b6b5fc	adrp x8,0x1e01cb000
182b6b600	ldr x8,[x8, #0xf70]
182b6b604	ldr x8,[x8]
182b6b608	str x8,[x19, #0x18]
182b6b60c	b 0x182b6b634
182b6b610	mov w8,#0x0
182b6b614	strb w8,[x19, #0x24]
182b6b618	str wzr,[x19, #0x20]
182b6b61c	adrp x8,0x1e01cb000
182b6b620	ldr x8,[x8, #0xf70]
182b6b624	ldr x8,[x8]
182b6b628	str x8,[x19, #0x18]
182b6b62c	mov w8,#0x28
182b6b630	str w8,[x19, #0x4]
182b6b634	ldp x29,x30,[sp, #0x20]
182b6b638	ldp x20,x19,[sp, #0x10]
182b6b63c	ldp x22,x21,[sp], #0x30
182b6b640	retab
182b6b644	ubfx x8,x21,#0x3e,#0x1
182b6b648	b 0x182b6b614
