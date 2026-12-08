18b0df7b0	pacibsp
18b0df7b4	stp x20,x19,[sp, #-0x20]!
18b0df7b8	stp x29,x30,[sp, #0x10]
18b0df7bc	add x29,sp,#0x10
18b0df7c0	mov x19,x0
18b0df7c4	ldp x2,x8,[x0, #0x40]
18b0df7c8	cmp x2,x8
18b0df7cc	b.eq 0x18b0df7d8
18b0df7d0	ldr x0,[x19, #0x20]
18b0df7d4	bl 0x190073600
18b0df7d8	ldr x0,[x19, #0x20]
18b0df7dc	bl 0x190038520
18b0df7e0	ldp x8,x9,[x19, #0x28]
18b0df7e4	cmp x8,x9
18b0df7e8	b.eq 0x18b0df844
18b0df7ec	adrp x8,0x1eb4d3000
18b0df7f0	add x8,x8,#0x773
18b0df7f4	ldarb w8,[x8]
18b0df7f8	cmp w8,#0x2
18b0df7fc	b.eq 0x18b0df818
18b0df800	cbz w8,0x18b0df86c
18b0df804	ldp x0,x20,[x19, #0x20]
18b0df808	bl 0x19004a430
18b0df80c	bl 0x19008d750
18b0df810	cmp x20,x0
18b0df814	b.eq 0x18b0df850
18b0df818	ldr x0,[x19, #0x38]
18b0df81c	ldr x2,[x19, #0x28]
18b0df820	bl 0x1900758b0
18b0df824	ldr x0,[x19, #0x38]
18b0df828	ldp x29,x30,[sp, #0x10]
18b0df82c	ldp x20,x19,[sp], #0x20
18b0df830	autibsp
18b0df834	eor x16,x30,x30, LSL #0x1
18b0df838	tbz x16,#0x3e,0x18b0df840
18b0df83c	brk #0xc471
18b0df840	b 0x190030420
18b0df844	ldp x29,x30,[sp, #0x10]
18b0df848	ldp x20,x19,[sp], #0x20
18b0df84c	retab
18b0df850	ldr x20,[x19, #0x38]
18b0df854	ldr x0,[x19, #0x20]
18b0df858	bl 0x19004a430
18b0df85c	mov x2,x0
18b0df860	mov x0,x20
18b0df864	bl 0x1900758c0
18b0df868	b 0x18b0df824
18b0df86c	adrp x0,0x1e28d2000
18b0df870	add x0,x0,#0x200
18b0df874	adrp x2,0x1eb4d3000
18b0df878	add x2,x2,#0x773
18b0df87c	adrp x16,0x18a4a6000
18b0df880	add x16,x16,#0x7ec
18b0df884	paciza x16
18b0df888	mov x3,x16
18b0df88c	mov w1,#0x1
18b0df890	bl 0x18a3d2c00
18b0df894	cbnz w0,0x18b0df804
18b0df898	b 0x18b0df818
