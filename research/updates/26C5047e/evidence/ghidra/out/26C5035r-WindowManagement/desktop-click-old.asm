18ef8f7fc	pacibsp
18ef8f800	sub sp,sp,#0x70
18ef8f804	stp x22,x21,[sp, #0x40]
18ef8f808	stp x20,x19,[sp, #0x50]
18ef8f80c	stp x29,x30,[sp, #0x60]
18ef8f810	add x29,sp,#0x60
18ef8f814	mov x19,x0
18ef8f818	mov x0,x2
18ef8f81c	bl 0x190108f20
18ef8f820	mov x20,x0
18ef8f824	adrp x8,0x1eda08000
18ef8f828	ldr x8,[x8, #0xb78]
18ef8f82c	cmn x8,#0x1
18ef8f830	b.ne 0x18ef8f920
18ef8f834	adrp x8,0x1e0171000
18ef8f838	ldr x0,[x8, #0xed0]
18ef8f83c	bl 0x19005f5a0
18ef8f840	tbnz w0,#0x0,0x18ef8f898
18ef8f844	adrp x8,0x1eda08000
18ef8f848	ldr x21,[x8, #0xb70]
18ef8f84c	mov x0,x21
18ef8f850	mov w1,#0x11
18ef8f854	bl 0x1900f60c0
18ef8f858	cbz w0,0x18ef8f898
18ef8f85c	adrp x8,0x18efa4000
18ef8f860	ldr d0,[x8, #0xac8]
18ef8f864	str s0,[sp, #0x30]
18ef8f868	adrp x8,0x18efa5000
18ef8f86c	add x8,x8,#0x82
18ef8f870	stur x8,[sp, #0x34]
18ef8f874	adrp x0,0x18ef8c000
18ef8f878	add x0,x0,#0x0
18ef8f87c	adrp x3,0x18efa6000
18ef8f880	add x3,x3,#0x25a
18ef8f884	add x4,sp,#0x30
18ef8f888	mov x1,x21
18ef8f88c	mov w2,#0x11
18ef8f890	mov w5,#0xc
18ef8f894	bl 0x1900f5b70
18ef8f898	ldr x21,[x19, #0x8]
18ef8f89c	mov x8,sp
18ef8f8a0	adrp x16,0x1e01cb000
18ef8f8a4	ldr x16,[x16, #0xd48]
18ef8f8a8	mov x17,x8
18ef8f8ac	movk x17,#0x6ae1, LSL #48
18ef8f8b0	pacda x16,x17
18ef8f8b4	str x16,[sp]
18ef8f8b8	adrp x9,0x18efa4000
18ef8f8bc	ldr d0,[x9, #0xad0]
18ef8f8c0	str d0,[sp, #0x8]
18ef8f8c4	add x8,x8,#0x10
18ef8f8c8	adrp x16,0x18ef8f000
18ef8f8cc	add x16,x16,#0x938
18ef8f8d0	pacia x16,x8
18ef8f8d4	adrp x8,0x1e2e66000
18ef8f8d8	add x8,x8,#0x408
18ef8f8dc	stp x16,x8,[sp, #0x10]
18ef8f8e0	stp x19,x20,[sp, #0x20]
18ef8f8e4	mov x0,x20
18ef8f8e8	bl 0x190108f20
18ef8f8ec	mov x19,x0
18ef8f8f0	mov x1,sp
18ef8f8f4	mov x0,x21
18ef8f8f8	bl 0x1901085b0
18ef8f8fc	ldr x0,[sp, #0x28]
18ef8f900	bl 0x190108f10
18ef8f904	mov x0,x19
18ef8f908	bl 0x190108f10
18ef8f90c	ldp x29,x30,[sp, #0x60]
18ef8f910	ldp x20,x19,[sp, #0x50]
18ef8f914	ldp x22,x21,[sp, #0x40]
18ef8f918	add sp,sp,#0x70
18ef8f91c	retab
18ef8f920	bl 0x18efa1b98
18ef8f924	adrp x8,0x1e0171000
18ef8f928	ldr x0,[x8, #0xed0]
18ef8f92c	bl 0x19005f5a0
18ef8f930	tbz w0,#0x0,0x18ef8f844
18ef8f934	b 0x18ef8f898
