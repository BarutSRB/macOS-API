182af56d0	pacibsp
182af56d4	sub sp,sp,#0x80
182af56d8	stp x26,x25,[sp, #0x30]
182af56dc	stp x24,x23,[sp, #0x40]
182af56e0	stp x22,x21,[sp, #0x50]
182af56e4	stp x20,x19,[sp, #0x60]
182af56e8	stp x29,x30,[sp, #0x70]
182af56ec	add x29,sp,#0x70
182af56f0	mov x22,x0
182af56f4	adrp x8,0x1e01cb000
182af56f8	ldr x8,[x8, #0xd68]
182af56fc	ldr x8,[x8]
182af5700	str x8,[sp, #0x28]
182af5704	mov w0,#0x3e8
182af5708	cbz x3,0x182af5aa8
182af570c	mov x19,x4
182af5710	cbz x4,0x182af5aa8
182af5714	mov x20,x3
182af5718	ldr x25,[x22, #0x398]
182af571c	cbz x2,0x182af5738
182af5720	cmp x2,x25
182af5724	b.ne 0x182af5738
182af5728	mov w0,#0x0
182af572c	str xzr,[x20]
182af5730	str wzr,[x19]
182af5734	b 0x182af5aa8
182af5738	ldr x16,[x22]
182af573c	mov x17,x22
182af5740	movk x17,#0x80ec, LSL #48
182af5744	autda x16,x17
182af5748	mov x17,#0x788
182af574c	add x16,x16,x17
182af5750	ldr x8,[x16]
182af5754	mov x0,x22
182af5758	movk x16,#0x6bd4, LSL #48
182af575c	blraa x8,x16
182af5760	mov x21,x0
182af5764	ldr x8,[x0, #0x140]
182af5768	cmp x25,x8
182af576c	b.eq 0x182af5a44
182af5770	stp xzr,xzr,[sp]
182af5774	str xzr,[sp, #0x10]
182af5778	mov x0,sp
182af577c	mov w1,#0x4
182af5780	bl 0x1828fea2c
182af5784	ldr x8,[sp]
182af5788	str wzr,[x8]
182af578c	ldr x23,[x22, #0x398]
182af5790	ldp x9,x8,[sp]
182af5794	sub x24,x8,x9
182af5798	mov x0,sp
182af579c	add x1,x24,#0x8
182af57a0	bl 0x1828fea2c
182af57a4	ldr x8,[sp]
182af57a8	str x23,[x8, x24#0x0]
182af57ac	mov x0,x22
182af57b0	bl 0x182adfc7c
182af57b4	mov x23,x0
182af57b8	ldr x8,[x0, #0xf0]
182af57bc	ldr w24,[x8, #0x4]
182af57c0	ldp x9,x8,[sp]
182af57c4	sub x26,x8,x9
182af57c8	mov x0,sp
182af57cc	add x1,x26,#0x4
182af57d0	bl 0x1828fea2c
182af57d4	ldr x8,[sp]
182af57d8	str w24,[x8, x26#0x0]
182af57dc	ldr x8,[x23, #0xf0]
182af57e0	ldr w24,[x8, #0x8]
182af57e4	ldp x9,x8,[sp]
182af57e8	sub x26,x8,x9
182af57ec	mov x0,sp
182af57f0	add x1,x26,#0x4
182af57f4	bl 0x1828fea2c
182af57f8	ldr x8,[sp]
182af57fc	str w24,[x8, x26#0x0]
182af5800	ldr x8,[x23, #0xf0]
182af5804	ldrb w24,[x8, #0x14]
182af5808	ldp x9,x8,[sp]
182af580c	sub x26,x8,x9
182af5810	mov x0,sp
182af5814	add x1,x26,#0x4
182af5818	bl 0x1828fea2c
182af581c	ldr x8,[sp]
182af5820	str w24,[x8, x26#0x0]
182af5824	ldr x8,[x23, #0xf0]
182af5828	ldrb w9,[x8, #0x16]
182af582c	tbz w9,#0x0,0x182af5838
182af5830	mov w24,#0x1
182af5834	b 0x182af5840
182af5838	ldrb w8,[x8, #0x15]
182af583c	lsl w24,w8,#0x1
182af5840	ldp x9,x8,[sp]
182af5844	sub x26,x8,x9
182af5848	mov x0,sp
182af584c	add x1,x26,#0x4
182af5850	bl 0x1828fea2c
182af5854	ldr x8,[sp]
182af5858	str w24,[x8, x26#0x0]
182af585c	ldr x8,[x23, #0xf0]
182af5860	ldr w23,[x8, #0x18]
182af5864	ldp x9,x8,[sp]
182af5868	sub x24,x8,x9
182af586c	mov x0,sp
182af5870	add x1,x24,#0x4
182af5874	bl 0x1828fea2c
182af5878	ldr x8,[sp]
182af587c	str w23,[x8, x24#0x0]
182af5880	mov x0,x22
182af5884	bl 0x182aef4a4
182af5888	mov x23,x0
182af588c	cmp x0,#0x0
182af5890	cset w24,ne
182af5894	ldp x9,x8,[sp]
182af5898	sub x26,x8,x9
182af589c	mov x0,sp
182af58a0	add x1,x26,#0x1
182af58a4	bl 0x1828fea2c
182af58a8	ldr x8,[sp]
182af58ac	strb w24,[x8, x26]
182af58b0	cbz x23,0x182af58d4
182af58b4	orr x8,xzr,#-0x5555555555555556
182af58b8	stp x8,x8,[sp, #0x18]
182af58bc	add x2,sp,#0x18
182af58c0	mov x0,x23
182af58c4	bl 0x18800bf80
182af58c8	mov x0,sp
182af58cc	add x1,sp,#0x18
182af58d0	bl 0x1828fe70c
182af58d4	mov x23,x22
182af58d8	movk x23,#0x80ec, LSL #48
182af58dc	ldr x16,[x22]
182af58e0	autda x16,x23
182af58e4	ldr x8,[x16, #0x58]!
182af58e8	mov x0,x22
182af58ec	movk x16,#0x3690, LSL #48
182af58f0	blraa x8,x16
182af58f4	ldp x26,x24,[x0]
182af58f8	ldr x16,[x22]
182af58fc	autda x16,x23
182af5900	ldr x8,[x16, #0x98]!
182af5904	mov x0,x22
182af5908	movk x16,#0xdf57, LSL #48
182af590c	blraa x8,x16
182af5910	sub x8,x24,x26
182af5914	lsr x8,x8,#0x4
182af5918	ldp x10,x9,[x0]
182af591c	sub x9,x9,x10
182af5920	lsr x9,x9,#0x4
182af5924	add w24,w9,w8
182af5928	ldp x9,x8,[sp]
182af592c	sub x26,x8,x9
182af5930	mov x0,sp
182af5934	add x1,x26,#0x4
182af5938	bl 0x1828fea2c
182af593c	ldr x8,[sp]
182af5940	str w24,[x8, x26#0x0]
182af5944	ldr x16,[x22]
182af5948	autda x16,x23
182af594c	ldr x8,[x16, #0x58]!
182af5950	mov x0,x22
182af5954	movk x16,#0x3690, LSL #48
182af5958	blraa x8,x16
182af595c	ldp x24,x26,[x0]
182af5960	cmp x24,x26
182af5964	b.eq 0x182af5978
182af5968	ldr x1,[x24], #0x10
182af596c	mov x0,sp
182af5970	bl 0x182af2988
182af5974	b 0x182af5960
182af5978	ldr x16,[x22]
182af597c	autda x16,x23
182af5980	ldr x8,[x16, #0x98]!
182af5984	mov x0,x22
182af5988	movk x16,#0xdf57, LSL #48
182af598c	blraa x8,x16
182af5990	ldp x22,x23,[x0]
182af5994	cmp x22,x23
182af5998	b.eq 0x182af59ac
182af599c	ldr x1,[x22], #0x10
182af59a0	mov x0,sp
182af59a4	bl 0x182af2988
182af59a8	b 0x182af5994
182af59ac	ldp x23,x8,[sp]
182af59b0	subs x24,x8,x23
182af59b4	b.eq 0x182af59ec
182af59b8	b.mi 0x182af5b0c
182af59bc	mov x1,#0x4924
182af59c0	movk x1,#0x7777, LSL #16
182af59c4	movk x1,#0xc00, LSL #32
182af59c8	movk x1,#0x100, LSL #48
182af59cc	mov x0,x24
182af59d0	bl 0x1880808c0
182af59d4	mov x22,x0
182af59d8	add x26,x0,x24
182af59dc	mov x1,x23
182af59e0	mov x2,x24
182af59e4	bl 0x18806c560
182af59e8	b 0x182af59f4
182af59ec	mov x22,#0x0
182af59f0	mov x26,#0x0
182af59f4	sub x1,x26,x22
182af59f8	str x1,[x21, #0x150]
182af59fc	ldr x0,[x21, #0x148]
182af5a00	mov x2,#0x4924
182af5a04	movk x2,#0x7777, LSL #16
182af5a08	movk x2,#0x40, LSL #32
182af5a0c	movk x2,#0x100, LSL #48
182af5a10	bl 0x18806c510
182af5a14	str x0,[x21, #0x148]
182af5a18	ldr x2,[x21, #0x150]
182af5a1c	mov x1,x22
182af5a20	bl 0x18806c550
182af5a24	str x25,[x21, #0x140]
182af5a28	cbz x22,0x182af5a34
182af5a2c	mov x0,x22
182af5a30	bl 0x188080890
182af5a34	ldr x0,[sp]
182af5a38	cbz x0,0x182af5a44
182af5a3c	str x0,[sp, #0x8]
182af5a40	bl 0x188080890
182af5a44	ldp x22,x21,[x21, #0x148]
182af5a48	adrp x8,0x1e01cb000
182af5a4c	ldr x8,[x8, #0xff0]
182af5a50	ldr w0,[x8]
182af5a54	mov x1,x20
182af5a58	mov x2,x21
182af5a5c	mov w3,#0x1
182af5a60	movk w3,#0x2a00, LSL #16
182af5a64	bl 0x188076bf0
182af5a68	cbz w0,0x182af5a90
182af5a6c	bl 0x182951bf8
182af5a70	adrp x8,0x1ed947000
182af5a74	ldr x19,[x8, #0xf68]
182af5a78	mov x0,x19
182af5a7c	mov w1,#0x10
182af5a80	bl 0x1880770b0
182af5a84	cbnz w0,0x182af5adc
182af5a88	mov w0,#0x3e8
182af5a8c	b 0x182af5aa8
182af5a90	ldr x0,[x20]
182af5a94	mov x1,x22
182af5a98	mov x2,x21
182af5a9c	bl 0x18806c550
182af5aa0	mov w0,#0x0
182af5aa4	str w21,[x19]
182af5aa8	ldr x8,[sp, #0x28]
182af5aac	adrp x9,0x1e01cb000
182af5ab0	ldr x9,[x9, #0xd68]
182af5ab4	ldr x9,[x9]
182af5ab8	cmp x9,x8
182af5abc	b.ne 0x182af5b08
182af5ac0	ldp x29,x30,[sp, #0x70]
182af5ac4	ldp x20,x19,[sp, #0x60]
182af5ac8	ldp x22,x21,[sp, #0x50]
182af5acc	ldp x24,x23,[sp, #0x40]
182af5ad0	ldp x26,x25,[sp, #0x30]
182af5ad4	add sp,sp,#0x80
182af5ad8	retab
182af5adc	strh wzr,[sp]
182af5ae0	adrp x0,0x1826af000
182af5ae4	add x0,x0,#0x0
182af5ae8	adrp x3,0x182cff000
182af5aec	add x3,x3,#0xda9
182af5af0	mov x4,sp
182af5af4	mov x1,x19
182af5af8	mov w2,#0x10
182af5afc	mov w5,#0x2
182af5b00	bl 0x188075f50
182af5b04	b 0x182af5a88
182af5b08	bl 0x18806c140
182af5b0c	bl 0x182c3c78c
182af5b10	mov x19,x0
182af5b14	cbz x22,0x182af5b38
182af5b18	mov x0,x22
182af5b1c	bl 0x188080890
182af5b20	b 0x182af5b38
182af5b24	mov x19,x0
182af5b28	b 0x182af5b48
182af5b2c	b 0x182af5b34
182af5b30	b 0x182af5b34
182af5b34	mov x19,x0
182af5b38	ldr x0,[sp]
182af5b3c	cbz x0,0x182af5b48
182af5b40	str x0,[sp, #0x8]
182af5b44	bl 0x188080890
182af5b48	mov x0,x19
182af5b4c	bl 0x18806c090
