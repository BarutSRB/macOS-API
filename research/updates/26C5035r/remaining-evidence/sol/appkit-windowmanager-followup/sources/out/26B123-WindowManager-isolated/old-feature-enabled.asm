1d2a627dc	pacibsp
1d2a627e0	sub sp,sp,#0x50
1d2a627e4	stp x20,x19,[sp, #0x30]
1d2a627e8	stp x29,x30,[sp, #0x40]
1d2a627ec	add x29,sp,#0x40
1d2a627f0	adrp x8,0x1e8286000
1d2a627f4	add x8,x8,#0xcc0
1d2a627f8	ldrb w19,[x0]
1d2a627fc	str x8,[sp, #0x20]
1d2a62800	bl 0x1d2a62834
1d2a62804	str x0,[sp, #0x28]
1d2a62808	strb w19,[sp, #0x8]
1d2a6280c	add x0,sp,#0x8
1d2a62810	bl 0x1d810bb30
1d2a62814	mov x19,x0
1d2a62818	add x0,sp,#0x8
1d2a6281c	bl 0x1d2a26650
1d2a62820	and w0,w19,#0x1
1d2a62824	ldp x29,x30,[sp, #0x40]
1d2a62828	ldp x20,x19,[sp, #0x30]
1d2a6282c	add sp,sp,#0x50
1d2a62830	retab
