1d2a07704	pacibsp
1d2a07708	stp x26,x25,[sp, #-0x50]!
1d2a0770c	stp x24,x23,[sp, #0x10]
1d2a07710	stp x22,x21,[sp, #0x20]
1d2a07714	stp x20,x19,[sp, #0x30]
1d2a07718	stp x29,x30,[sp, #0x40]
1d2a0771c	add x29,sp,#0x40
1d2a07720	sub sp,sp,#0x80
1d2a07724	mov x22,x0
1d2a07728	mov x0,#0x0
1d2a0772c	bl 0x1d811df90
1d2a07730	ldr x16,[x0, #-0x8]!
1d2a07734	mov x17,x0
1d2a07738	movk x17,#0x2e3f, LSL #48
1d2a0773c	autda x16,x17
1d2a07740	ldr x8,[x16, #0x40]
1d2a07744	mov x9,x8
1d2a07748	adrp x17,0x1e2125000
1d2a0774c	add x17,x17,#0x200
1d2a07750	ldr x16,[x17]
1d2a07754	blraa x16,x17
1d2a07758	mov x9,sp
1d2a0775c	add x8,x8,#0xf
1d2a07760	and x8,x8,#-0x10
1d2a07764	sub x19,x9,x8
1d2a07768	mov sp,x19
1d2a0776c	ldr w26,[x22, #0x10]
1d2a07770	ldp q0,q1,[x20]
1d2a07774	stp q0,q1,[x29, #-0x80]
1d2a07778	ldr q0,[x20, #0x20]
1d2a0777c	stur q0,[x29, #-0x60]
1d2a07780	ldur q0,[x20, #0x29]
1d2a07784	stur q0,[x29, #-0x57]
1d2a07788	adrp x0,0x1ed182000
1d2a0778c	add x0,x0,#0x1f0
1d2a07790	adrp x1,0x1d2b16000
1d2a07794	add x1,x1,#0x750
1d2a07798	bl 0x1d29fb904
1d2a0779c	mov x23,x0
1d2a077a0	ldurb w21,[x29, #-0x70]
1d2a077a4	sturb w21,[x29, #-0xc0]
1d2a077a8	ldur q0,[x20, #0x11]
1d2a077ac	stur q0,[x29, #-0xbf]
1d2a077b0	ldur q0,[x20, #0x21]
1d2a077b4	stur q0,[x29, #-0xaf]
1d2a077b8	ldur x8,[x20, #0x31]
1d2a077bc	stur x8,[x29, #-0x9f]
1d2a077c0	sub x0,x29,#0xc0
1d2a077c4	mov x8,x19
1d2a077c8	bl 0x1d2a087e0
1d2a077cc	adrp x0,0x1e827e000
1d2a077d0	add x0,x0,#0x4d8
1d2a077d4	mov w1,#0x61
1d2a077d8	mov w2,#0x7
1d2a077dc	bl 0x1d810a2f0
1d2a077e0	mov x24,x0
1d2a077e4	ldr x25,[x22, #0x8]
1d2a077e8	ldr q0,[x22]
1d2a077ec	str q0,[x0, #0x10]
1d2a077f0	fmov x22,d0
1d2a077f4	str w26,[x0, #0x20]
1d2a077f8	ldp q0,q1,[x20]
1d2a077fc	stur q0,[x0, #0x28]
1d2a07800	stur q1,[x0, #0x38]
1d2a07804	ldr q0,[x20, #0x20]
1d2a07808	stur q0,[x0, #0x48]
1d2a0780c	ldur q0,[x20, #0x29]
1d2a07810	stur q0,[x0, #0x51]
1d2a07814	mov x0,x22
1d2a07818	mov w1,#0x2
1d2a0781c	bl 0x1d8113770
1d2a07820	sub x0,x29,#0x80
1d2a07824	sub x1,x29,#0xc0
1d2a07828	bl 0x1d2a0919c
1d2a0782c	adrp x16,0x1d2a09000
1d2a07830	add x16,x16,#0x18c
1d2a07834	mov x17,#0x18ca
1d2a07838	pacia x16,x17
1d2a0783c	mov x3,x16
1d2a07840	mov x0,x19
1d2a07844	mov x1,x22
1d2a07848	mov x2,x25
1d2a0784c	mov x4,x24
1d2a07850	mov x20,x23
1d2a07854	bl 0x1d811dcc0
1d2a07858	mov x19,x0
1d2a0785c	adrp x8,0x1d2b2b000
1d2a07860	add x8,x8,#0x980
1d2a07864	sub x8,x8,#0x20
1d2a07868	orr x1,x8,#-0x8000000000000000
1d2a0786c	mov x0,#0x2b
1d2a07870	movk x0,#0xd000, LSL #48
1d2a07874	bl 0x1d811d970
1d2a07878	mov x22,x0
1d2a0787c	mov x23,x1
1d2a07880	mov x8,#-0x2000000000000000
1d2a07884	stp xzr,x8,[x29, #-0xc0]
1d2a07888	sub x20,x29,#0xc0
1d2a0788c	mov x0,x21
1d2a07890	bl 0x1d2a06a78
1d2a07894	ldp x21,x24,[x29, #-0xc0]
1d2a07898	stp x22,x23,[x29, #-0xc0]
1d2a0789c	mov x0,x23
1d2a078a0	bl 0x1d810a370
1d2a078a4	mov w0,#0x2e
1d2a078a8	mov x1,#-0x1f00000000000000
1d2a078ac	bl 0x1d8109450
1d2a078b0	mov x0,x21
1d2a078b4	mov x1,x24
1d2a078b8	bl 0x1d8109450
1d2a078bc	ldp x0,x1,[x29, #-0xc0]
1d2a078c0	bl 0x1d811d970
1d2a078c4	mov x20,x0
1d2a078c8	mov x21,x1
1d2a078cc	mov x0,x23
1d2a078d0	bl 0x1d810a350
1d2a078d4	mov x0,x24
1d2a078d8	bl 0x1d810a350
1d2a078dc	mov x0,x20
1d2a078e0	bl 0x1d2a098cc
1d2a078e4	bl 0x1d811de30
1d2a078e8	bl 0x1d811e0f0
1d2a078ec	mov x21,x0
1d2a078f0	bl 0x1d811de10
1d2a078f4	mov x0,x21
1d2a078f8	bl 0x1d810a350
1d2a078fc	adrp x0,0x1ed182000
1d2a07900	add x0,x0,#0x1f8
1d2a07904	adrp x1,0x1d2b14000
1d2a07908	add x1,x1,#0x820
1d2a0790c	bl 0x1d29fb904
1d2a07910	mov x21,x0
1d2a07914	mov x0,#0x0
1d2a07918	bl 0x1d811d9b0
1d2a0791c	mov x20,x0
1d2a07920	bl 0x1d29fc6bc
1d2a07924	movk x17,#0x2e3f, LSL #48
1d2a07928	autda x16,x17
1d2a0792c	mov x17,x16
1d2a07930	xpacd x17
1d2a07934	cmp x16,x17
1d2a07938	b.eq 0x1d2a07940
1d2a0793c	brk #0xc472
1d2a07940	mov x23,x16
1d2a07944	mov x16,x8
1d2a07948	mov x17,x9
1d2a0794c	movk x17,#0x2e3f, LSL #48
1d2a07950	autda x16,x17
1d2a07954	ldr x24,[x16, #0x48]
1d2a07958	add x8,x24,x24, LSL #0x1
1d2a0795c	ldrb w9,[x23, #0x50]
1d2a07960	add x10,x9,#0x20
1d2a07964	bic x25,x10,x9
1d2a07968	add x1,x25,x8
1d2a0796c	orr x2,x9,#0x7
1d2a07970	mov x0,x21
1d2a07974	bl 0x1d810a2f0
1d2a07978	mov x21,x0
1d2a0797c	adrp x8,0x1d2b14000
1d2a07980	ldr q0,[x8, #0x7f0]
1d2a07984	str q0,[x0, #0x10]
1d2a07988	add x22,x0,x25
1d2a0798c	adrp x8,0x1ed183000
1d2a07990	ldr x8,[x8, #0x1a0]
1d2a07994	cmn x8,#0x1
1d2a07998	b.eq 0x1d2a079b8
1d2a0799c	adrp x0,0x1ed183000
1d2a079a0	add x0,x0,#0x1a0
1d2a079a4	adrp x16,0x1d2a55000
1d2a079a8	add x16,x16,#0xfc
1d2a079ac	paciza x16
1d2a079b0	mov x1,x16
1d2a079b4	bl 0x1d810a670
1d2a079b8	adrp x1,0x1ed183000
1d2a079bc	add x1,x1,#0x1a8
1d2a079c0	mov x0,x20
1d2a079c4	bl 0x1d29fba6c
1d2a079c8	mov x1,x0
1d2a079cc	ldr x25,[x23, #0x10]!
1d2a079d0	mov x26,x23
1d2a079d4	movk x26,#0xe3ba, LSL #48
1d2a079d8	mov x0,x22
1d2a079dc	mov x2,x20
1d2a079e0	mov x17,x23
1d2a079e4	movk x17,#0xe3ba, LSL #48
1d2a079e8	blraa x25,x17
1d2a079ec	adrp x8,0x1ed183000
1d2a079f0	ldr x8,[x8, #0x180]
1d2a079f4	cmn x8,#0x1
1d2a079f8	b.eq 0x1d2a07a18
1d2a079fc	adrp x0,0x1ed183000
1d2a07a00	add x0,x0,#0x180
1d2a07a04	adrp x16,0x1d2a55000
1d2a07a08	add x16,x16,#0x48
1d2a07a0c	paciza x16
1d2a07a10	mov x1,x16
1d2a07a14	bl 0x1d810a670
1d2a07a18	add x23,x22,x24
1d2a07a1c	adrp x1,0x1ed183000
1d2a07a20	add x1,x1,#0x188
1d2a07a24	mov x0,x20
1d2a07a28	bl 0x1d29fba6c
1d2a07a2c	mov x1,x0
1d2a07a30	mov x0,x23
1d2a07a34	mov x2,x20
1d2a07a38	blraa x25,x26
1d2a07a3c	add x8,x22,x24, LSL #0x1
1d2a07a40	bl 0x1d811d980
1d2a07a44	mov x0,x21
1d2a07a48	mov x20,x19
1d2a07a4c	bl 0x1d2af2684
1d2a07a50	mov x0,x21
1d2a07a54	bl 0x1d810a6c0
1d2a07a58	mov x20,x21
1d2a07a5c	bl 0x1d29fb800
1d2a07a60	mov x0,x19
1d2a07a64	sub sp,x29,#0x40
1d2a07a68	ldp x29,x30,[sp, #0x40]
1d2a07a6c	ldp x20,x19,[sp, #0x30]
1d2a07a70	ldp x22,x21,[sp, #0x20]
1d2a07a74	ldp x24,x23,[sp, #0x10]
1d2a07a78	ldp x26,x25,[sp], #0x50
1d2a07a7c	retab
