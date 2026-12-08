1d2a11830	pacibsp
1d2a11834	sub sp,sp,#0x70
1d2a11838	stp x20,x19,[sp, #0x50]
1d2a1183c	stp x29,x30,[sp, #0x60]
1d2a11840	add x29,sp,#0x60
1d2a11844	ldrb w19,[x20]
1d2a11848	add x8,sp,#0x8
1d2a1184c	mov x0,#0x0
1d2a11850	bl 0x1d8109da0
1d2a11854	add x20,sp,#0x8
1d2a11858	mov x0,x19
1d2a1185c	bl 0x1d8109db0
1d2a11860	add x20,sp,#0x8
1d2a11864	bl 0x1d8109df0
1d2a11868	ldp x29,x30,[sp, #0x60]
1d2a1186c	ldp x20,x19,[sp, #0x50]
1d2a11870	add sp,sp,#0x70
1d2a11874	retab
