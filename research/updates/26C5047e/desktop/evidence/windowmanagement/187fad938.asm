187fad938	pacibsp
187fad93c	stp x20,x19,[sp, #-0x20]!
187fad940	stp x29,x30,[sp, #0x10]
187fad944	add x29,sp,#0x10
187fad948	mov x19,x0
187fad94c	ldr x0,[x0, #0x20]
187fad950	bl 0x188064630
187fad954	bl 0x18806e980
187fad958	mov x20,x0
187fad95c	ldr x2,[x19, #0x28]
187fad960	bl 0x188064c90
187fad964	mov x0,x20
187fad968	ldp x29,x30,[sp, #0x10]
187fad96c	ldp x20,x19,[sp], #0x20
187fad970	autibsp
187fad974	eor x16,x30,x30, LSL #0x1
187fad978	tbz x16,#0x3e,0x187fad980
187fad97c	brk #0xc471
187fad980	b 0x18806ead0
