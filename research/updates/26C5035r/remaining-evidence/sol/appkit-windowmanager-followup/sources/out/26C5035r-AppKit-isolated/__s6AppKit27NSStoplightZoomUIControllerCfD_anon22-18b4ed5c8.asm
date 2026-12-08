18b4ed5c8	pacibsp
18b4ed5cc	stp d9,d8,[sp, #-0x70]!
18b4ed5d0	stp x28,x27,[sp, #0x10]
18b4ed5d4	stp x26,x25,[sp, #0x20]
18b4ed5d8	stp x24,x23,[sp, #0x30]
18b4ed5dc	stp x22,x21,[sp, #0x40]
18b4ed5e0	stp x20,x19,[sp, #0x50]
18b4ed5e4	stp x29,x30,[sp, #0x60]
18b4ed5e8	add x29,sp,#0x60
18b4ed5ec	sub sp,sp,#0x60
18b4ed5f0	mov x0,#0x0
18b4ed5f4	bl 0x1900f9560
18b4ed5f8	mov x22,x0
18b4ed5fc	mov x9,x0
18b4ed600	ldr x8,[x9, #-0x8]!
18b4ed604	mov x16,x8
18b4ed608	mov x17,x9
18b4ed60c	movk x17,#0x2e3f, LSL #48
18b4ed610	autda x16,x17
18b4ed614	mov x17,x16
18b4ed618	xpacd x17
18b4ed61c	cmp x16,x17
18b4ed620	b.eq 0x18b4ed628
18b4ed624	brk #0xc472
18b4ed628	mov x23,x16
18b4ed62c	mov x16,x8
18b4ed630	mov x17,x9
18b4ed634	movk x17,#0x2e3f, LSL #48
18b4ed638	autda x16,x17
18b4ed63c	ldr x8,[x16, #0x40]
18b4ed640	mov x9,x8
18b4ed644	adrp x17,0x1e2111000
18b4ed648	add x17,x17,#0x118
18b4ed64c	ldr x16,[x17]
18b4ed650	blraa x16,x17
18b4ed654	mov x9,sp
18b4ed658	add x8,x8,#0xf
18b4ed65c	and x8,x8,#-0x10
18b4ed660	sub x26,x9,x8
18b4ed664	mov sp,x26
18b4ed668	adrp x8,0x1eb4c8000
18b4ed66c	ldr x8,[x8, #0x470]
18b4ed670	ldr x0,[x20, x8#0x0]
18b4ed674	cbz x0,0x18b4edba8
18b4ed678	bl 0x190108f20
18b4ed67c	mov x19,x0
18b4ed680	bl 0x190068430
18b4ed684	mov x29,x29
18b4ed688	bl 0x190108f50
18b4ed68c	cbz x0,0x18b4eda10
18b4ed690	mov x21,x0
18b4ed694	mov w2,#0x2
18b4ed698	bl 0x1900855a0
18b4ed69c	mov x29,x29
18b4ed6a0	bl 0x190108f50
18b4ed6a4	cbz x0,0x18b4eda18
18b4ed6a8	adrp x8,0x1eb4c8000
18b4ed6ac	ldr x8,[x8, #0x468]
18b4ed6b0	ldr x8,[x20, x8#0x0]
18b4ed6b4	cbz x8,0x18b4edbf4
18b4ed6b8	mov x24,x0
18b4ed6bc	adrp x9,0x1eb4c8000
18b4ed6c0	ldr x9,[x9, #0x4f0]
18b4ed6c4	ldr x0,[x8, x9#0x0]
18b4ed6c8	cbz x0,0x18b4eda28
18b4ed6cc	bl 0x190108f20
18b4ed6d0	mov x25,x0
18b4ed6d4	mov x0,x24
18b4ed6d8	bl 0x19005eb50
18b4ed6dc	tbz w0,#0x0,0x18b4eda40
18b4ed6e0	adrp x0,0x1e2828000
18b4ed6e4	add x0,x0,#0xba0
18b4ed6e8	mov w1,#0x30
18b4ed6ec	mov w2,#0x7
18b4ed6f0	bl 0x190109580
18b4ed6f4	sub x9,x29,#0x90
18b4ed6f8	stp x25,x19,[x0, #0x10]
18b4ed6fc	stp x21,x24,[x0, #0x20]
18b4ed700	adrp x16,0x18b4f1000
18b4ed704	add x16,x16,#0x674
18b4ed708	mov x17,#0x8438
18b4ed70c	pacia x16,x17
18b4ed710	stp x16,x0,[x29, #-0x70]
18b4ed714	adrp x16,0x1e01cb000
18b4ed718	ldr x16,[x16, #0xd48]
18b4ed71c	mov x17,x9
18b4ed720	movk x17,#0x6ae1, LSL #48
18b4ed724	pacda x16,x17
18b4ed728	stur x16,[x29, #-0x90]
18b4ed72c	adrp x8,0x18b7df000
18b4ed730	ldr d8,[x8, #0xb60]
18b4ed734	stur d8,[x29, #-0x88]
18b4ed738	add x8,x9,#0x10
18b4ed73c	stur x8,[x29, #-0xb8]
18b4ed740	adrp x16,0x18b35e000
18b4ed744	add x16,x16,#0xedc
18b4ed748	pacia x16,x8
18b4ed74c	adrp x8,0x1e2828000
18b4ed750	add x8,x8,#0xbb8
18b4ed754	stp x16,x8,[x29, #-0x80]
18b4ed758	sub x0,x29,#0x90
18b4ed75c	bl 0x190107030
18b4ed760	mov x27,x0
18b4ed764	ldur x28,[x29, #-0x68]
18b4ed768	mov x0,x19
18b4ed76c	bl 0x190108f20
18b4ed770	stur x0,[x29, #-0xb0]
18b4ed774	mov x0,x25
18b4ed778	bl 0x190108f20
18b4ed77c	mov x25,x0
18b4ed780	mov x0,x21
18b4ed784	bl 0x190108f20
18b4ed788	mov x21,x0
18b4ed78c	mov x0,x24
18b4ed790	bl 0x190108f20
18b4ed794	mov x24,x0
18b4ed798	mov x0,x28
18b4ed79c	bl 0x190109b00
18b4ed7a0	mov x0,x25
18b4ed7a4	mov w2,#0x1
18b4ed7a8	mov x3,x27
18b4ed7ac	bl 0x190021bc0
18b4ed7b0	mov x29,x29
18b4ed7b4	bl 0x190108f50
18b4ed7b8	mov x19,x0
18b4ed7bc	mov x0,x27
18b4ed7c0	bl 0x190107060
18b4ed7c4	adrp x8,0x1eb4c8000
18b4ed7c8	ldr x8,[x8, #0x4c8]
18b4ed7cc	ldr x27,[x20, x8#0x0]
18b4ed7d0	str x19,[x20, x8#0x0]
18b4ed7d4	cbz x27,0x18b4ed7f8
18b4ed7d8	mov x0,x19
18b4ed7dc	bl 0x190109c40
18b4ed7e0	mov x0,x27
18b4ed7e4	bl 0x19005d9d0
18b4ed7e8	mov x0,x19
18b4ed7ec	bl 0x190109c20
18b4ed7f0	mov x0,x27
18b4ed7f4	bl 0x190109c20
18b4ed7f8	adrp x8,0x1e0171000
18b4ed7fc	ldr x0,[x8, #0xcf0]
18b4ed800	bl 0x190108ef0
18b4ed804	bl 0x19004d010
18b4ed808	mov x29,x29
18b4ed80c	bl 0x190108f50
18b4ed810	mov x27,x0
18b4ed814	adrp x8,0x1e06ff000
18b4ed818	ldr x19,[x8, #0xe40]
18b4ed81c	stur x21,[x29, #-0xc0]
18b4ed820	mov x0,x21
18b4ed824	bl 0x19003da80
18b4ed828	mov x29,x29
18b4ed82c	bl 0x190108f50
18b4ed830	mov x28,x0
18b4ed834	adrp x0,0x1e2828000
18b4ed838	add x0,x0,#0xbf0
18b4ed83c	mov w1,#0x18
18b4ed840	mov w2,#0x7
18b4ed844	bl 0x190109580
18b4ed848	mov x21,x0
18b4ed84c	add x0,x0,#0x10
18b4ed850	mov x1,x20
18b4ed854	bl 0x190109cd0
18b4ed858	adrp x16,0x18b4f1000
18b4ed85c	add x16,x16,#0x6d4
18b4ed860	mov x17,#0x489d
18b4ed864	pacia x16,x17
18b4ed868	stp x16,x21,[x29, #-0x70]
18b4ed86c	sub x8,x29,#0x90
18b4ed870	adrp x16,0x1e01cb000
18b4ed874	ldr x16,[x16, #0xd48]
18b4ed878	mov x17,x8
18b4ed87c	movk x17,#0x6ae1, LSL #48
18b4ed880	pacda x16,x17
18b4ed884	stur x16,[x29, #-0x90]
18b4ed888	stur d8,[x29, #-0x88]
18b4ed88c	ldur x8,[x29, #-0xb8]
18b4ed890	adrp x16,0x18b477000
18b4ed894	add x16,x16,#0xe8
18b4ed898	pacia x16,x8
18b4ed89c	adrp x8,0x1e2828000
18b4ed8a0	add x8,x8,#0xc08
18b4ed8a4	stp x16,x8,[x29, #-0x80]
18b4ed8a8	sub x0,x29,#0x90
18b4ed8ac	bl 0x190107030
18b4ed8b0	mov x21,x0
18b4ed8b4	ldur x0,[x29, #-0x68]
18b4ed8b8	bl 0x190109b00
18b4ed8bc	mov x0,x27
18b4ed8c0	mov x2,x19
18b4ed8c4	mov x3,x28
18b4ed8c8	mov x4,#0x0
18b4ed8cc	mov x5,x21
18b4ed8d0	bl 0x190040c10
18b4ed8d4	mov x29,x29
18b4ed8d8	bl 0x190108f50
18b4ed8dc	mov x19,x0
18b4ed8e0	mov x0,x21
18b4ed8e4	bl 0x190107060
18b4ed8e8	mov x0,x27
18b4ed8ec	bl 0x190108f10
18b4ed8f0	mov x0,x28
18b4ed8f4	bl 0x190108f10
18b4ed8f8	mov x0,x19
18b4ed8fc	bl 0x190109980
18b4ed900	adrp x8,0x1eb4c8000
18b4ed904	ldr x8,[x8, #0x4a8]
18b4ed908	stur x0,[x29, #-0x78]
18b4ed90c	stur x19,[x29, #-0x90]
18b4ed910	mov x27,x20
18b4ed914	add x19,x20,x8
18b4ed918	sub x1,x29,#0xa8
18b4ed91c	mov x0,x19
18b4ed920	mov w2,#0x21
18b4ed924	mov x3,#0x0
18b4ed928	bl 0x1901095e0
18b4ed92c	sub x0,x29,#0x90
18b4ed930	mov x1,x19
18b4ed934	bl 0x18b4e7270
18b4ed938	sub x0,x29,#0xa8
18b4ed93c	bl 0x190109830
18b4ed940	adrp x8,0x1eb4c6000
18b4ed944	ldr x8,[x8, #0x280]
18b4ed948	cmn x8,#0x1
18b4ed94c	b.ne 0x18b4edbcc
18b4ed950	adrp x1,0x1eb4c6000
18b4ed954	add x1,x1,#0x288
18b4ed958	mov x0,x22
18b4ed95c	bl 0x18b22ada4
18b4ed960	mov x1,x0
18b4ed964	mov x8,x23
18b4ed968	ldr x9,[x8, #0x10]!
18b4ed96c	mov x0,x26
18b4ed970	mov x2,x22
18b4ed974	mov x17,x8
18b4ed978	movk x17,#0xe3ba, LSL #48
18b4ed97c	blraa x9,x17
18b4ed980	mov x20,x26
18b4ed984	bl 0x1900f9540
18b4ed988	mov x19,x0
18b4ed98c	bl 0x1900fd070
18b4ed990	mov x20,x0
18b4ed994	and w1,w0,#0xff
18b4ed998	mov x0,x19
18b4ed99c	bl 0x1900f60c0
18b4ed9a0	cbz w0,0x18b4eda90
18b4ed9a4	mov w0,#0x2
18b4ed9a8	mov x1,#-0x1
18b4ed9ac	bl 0x190109b70
18b4ed9b0	mov x21,x0
18b4ed9b4	strh wzr,[x0]
18b4ed9b8	adrp x0,0x18a3cd000
18b4ed9bc	add x0,x0,#0x0
18b4ed9c0	adrp x3,0x18b936000
18b4ed9c4	add x3,x3,#0x24b
18b4ed9c8	and w2,w20,#0xff
18b4ed9cc	mov x1,x19
18b4ed9d0	mov x4,x21
18b4ed9d4	mov w5,#0x2
18b4ed9d8	bl 0x1900f5b70
18b4ed9dc	mov x0,x21
18b4ed9e0	mov x1,#-0x1
18b4ed9e4	mov x2,#-0x1
18b4ed9e8	bl 0x190109b80
18b4ed9ec	mov x0,x19
18b4ed9f0	bl 0x190108f10
18b4ed9f4	ldr x8,[x23, #0x8]!
18b4ed9f8	mov x0,x26
18b4ed9fc	mov x1,x22
18b4eda00	mov x17,x23
18b4eda04	movk x17,#0x4f8, LSL #48
18b4eda08	blraa x8,x17
18b4eda0c	b 0x18b4edab0
18b4eda10	mov x0,x19
18b4eda14	b 0x18b4eda5c
18b4eda18	mov x0,x19
18b4eda1c	bl 0x190108f10
18b4eda20	mov x0,x21
18b4eda24	b 0x18b4eda5c
18b4eda28	mov x0,x19
18b4eda2c	bl 0x190108f10
18b4eda30	mov x0,x21
18b4eda34	bl 0x190108f10
18b4eda38	mov x0,x24
18b4eda3c	b 0x18b4eda5c
18b4eda40	mov x0,x19
18b4eda44	bl 0x190108f10
18b4eda48	mov x0,x21
18b4eda4c	bl 0x190108f10
18b4eda50	mov x0,x24
18b4eda54	bl 0x190108f10
18b4eda58	mov x0,x25
18b4eda5c	sub sp,x29,#0x60
18b4eda60	ldp x29,x30,[sp, #0x60]
18b4eda64	ldp x20,x19,[sp, #0x50]
18b4eda68	ldp x22,x21,[sp, #0x40]
18b4eda6c	ldp x24,x23,[sp, #0x30]
18b4eda70	ldp x26,x25,[sp, #0x20]
18b4eda74	ldp x28,x27,[sp, #0x10]
18b4eda78	ldp d9,d8,[sp], #0x70
18b4eda7c	autibsp
18b4eda80	eor x16,x30,x30, LSL #0x1
18b4eda84	tbz x16,#0x3e,0x18b4eda8c
18b4eda88	brk #0xc471
18b4eda8c	b 0x190108f10
18b4eda90	ldr x8,[x23, #0x8]!
18b4eda94	mov x0,x26
18b4eda98	mov x1,x22
18b4eda9c	mov x17,x23
18b4edaa0	movk x17,#0x4f8, LSL #48
18b4edaa4	blraa x8,x17
18b4edaa8	mov x0,x19
18b4edaac	bl 0x190108f10
18b4edab0	ldur x21,[x29, #-0xb0]
18b4edab4	mov x0,x24
18b4edab8	bl 0x1900470c0
18b4edabc	mov x29,x29
18b4edac0	bl 0x190108f50
18b4edac4	adrp x20,0x1e0770000
18b4edac8	cbz x0,0x18b4edb18
18b4edacc	mov x19,x0
18b4edad0	ldr x0,[x20, #0xb58]
18b4edad4	bl 0x190108ef0
18b4edad8	mov x1,x0
18b4edadc	mov x0,x19
18b4edae0	bl 0x1901097b0
18b4edae4	cbz x0,0x18b4edb10
18b4edae8	adrp x8,0x1eb4c8000
18b4edaec	ldr x8,[x8, #0x4e0]
18b4edaf0	ldr x4,[x27, x8#0x0]
18b4edaf4	tbnz x4,#0x3f,0x18b4edbec
18b4edaf8	lsr x8,x4,#0x20
18b4edafc	cbnz x8,0x18b4edbf0
18b4edb00	mov x2,x24
18b4edb04	mov w3,#0x1
18b4edb08	mov x5,x21
18b4edb0c	bl 0x190068d70
18b4edb10	mov x0,x19
18b4edb14	bl 0x190108f10
18b4edb18	mov x0,x25
18b4edb1c	bl 0x1900470c0
18b4edb20	mov x29,x29
18b4edb24	bl 0x190108f50
18b4edb28	cbz x0,0x18b4edb78
18b4edb2c	mov x19,x0
18b4edb30	ldr x0,[x20, #0xb58]
18b4edb34	bl 0x190108ef0
18b4edb38	mov x1,x0
18b4edb3c	mov x0,x19
18b4edb40	bl 0x1901097b0
18b4edb44	cbz x0,0x18b4edb80
18b4edb48	mov w2,#0x1
18b4edb4c	bl 0x19007c060
18b4edb50	mov x0,x19
18b4edb54	bl 0x190108f10
18b4edb58	mov x0,x25
18b4edb5c	bl 0x190108f10
18b4edb60	mov x0,x24
18b4edb64	bl 0x190108f10
18b4edb68	ldur x0,[x29, #-0xc0]
18b4edb6c	bl 0x190108f10
18b4edb70	mov x0,x21
18b4edb74	b 0x18b4edba4
18b4edb78	mov x0,x25
18b4edb7c	b 0x18b4edb8c
18b4edb80	mov x0,x25
18b4edb84	bl 0x190108f10
18b4edb88	mov x0,x19
18b4edb8c	bl 0x190108f10
18b4edb90	mov x0,x24
18b4edb94	bl 0x190108f10
18b4edb98	mov x0,x21
18b4edb9c	bl 0x190108f10
18b4edba0	ldur x0,[x29, #-0xc0]
18b4edba4	bl 0x190108f10
18b4edba8	sub sp,x29,#0x60
18b4edbac	ldp x29,x30,[sp, #0x60]
18b4edbb0	ldp x20,x19,[sp, #0x50]
18b4edbb4	ldp x22,x21,[sp, #0x40]
18b4edbb8	ldp x24,x23,[sp, #0x30]
18b4edbbc	ldp x26,x25,[sp, #0x20]
18b4edbc0	ldp x28,x27,[sp, #0x10]
18b4edbc4	ldp d9,d8,[sp], #0x70
18b4edbc8	retab
18b4edbcc	adrp x0,0x1eb4c6000
18b4edbd0	add x0,x0,#0x280
18b4edbd4	adrp x16,0x18b3ed000
18b4edbd8	add x16,x16,#0xadc
18b4edbdc	paciza x16
18b4edbe0	mov x1,x16
18b4edbe4	bl 0x190109ad0
18b4edbe8	b 0x18b4ed950
18b4edbec	brk #0x1
18b4edbf0	brk #0x1
18b4edbf4	brk #0x1
