18b0df55c	pacibsp
18b0df560	stp x22,x21,[sp, #-0x30]!
18b0df564	stp x20,x19,[sp, #0x10]
18b0df568	stp x29,x30,[sp, #0x20]
18b0df56c	add x29,sp,#0x20
18b0df570	mov x19,x0
18b0df574	ldr x20,[x0, #0x20]
18b0df578	mov x0,x20
18b0df57c	bl 0x1900457e0
18b0df580	mov x0,x20
18b0df584	mov w1,#0x0
18b0df588	bl 0x18b0df640
18b0df58c	mov x20,x0
18b0df590	ldr x0,[x19, #0x28]
18b0df594	mov x2,#0x0
18b0df598	bl 0x1900758b0
18b0df59c	ldr x0,[x19, #0x28]
18b0df5a0	ldp d0,d1,[x19, #0x38]
18b0df5a4	ldp d2,d3,[x19, #0x48]
18b0df5a8	mov w2,#0x0
18b0df5ac	bl 0x190077ef0
18b0df5b0	ldp x0,x2,[x19, #0x28]
18b0df5b4	bl 0x1900758b0
18b0df5b8	ldr x21,[x19, #0x30]
18b0df5bc	mov x0,x21
18b0df5c0	bl 0x1900457e0
18b0df5c4	mov x0,x21
18b0df5c8	mov w1,#0x0
18b0df5cc	bl 0x18b0df640
18b0df5d0	mov x21,x0
18b0df5d4	ldr x0,[x19, #0x28]
18b0df5d8	mov x2,#0x0
18b0df5dc	bl 0x1900758b0
18b0df5e0	ldr x0,[x19, #0x28]
18b0df5e4	ldp d0,d1,[x19, #0x58]
18b0df5e8	ldp d2,d3,[x19, #0x68]
18b0df5ec	mov w2,#0x0
18b0df5f0	bl 0x190077ef0
18b0df5f4	adrp x8,0x1eebe8000
18b0df5f8	add x0,x8,#0x1f8
18b0df5fc	bl 0x190108cc0
18b0df600	mov x2,x20
18b0df604	mov x3,x21
18b0df608	bl 0x19005aff0
18b0df60c	mov x20,x0
18b0df610	ldr x0,[x19, #0x28]
18b0df614	mov x2,x20
18b0df618	bl 0x1900758b0
18b0df61c	mov x0,x20
18b0df620	ldp x29,x30,[sp, #0x20]
18b0df624	ldp x20,x19,[sp, #0x10]
18b0df628	ldp x22,x21,[sp], #0x30
18b0df62c	autibsp
18b0df630	eor x16,x30,x30, LSL #0x1
18b0df634	tbz x16,#0x3e,0x18b0df63c
18b0df638	brk #0xc471
18b0df63c	b 0x190108f10
