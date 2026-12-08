187fafc3c	pacibsp
187fafc40	stp x20,x19,[sp, #-0x20]!
187fafc44	stp x29,x30,[sp, #0x10]
187fafc48	add x29,sp,#0x10
187fafc4c	mov x19,x0
187fafc50	ldr x0,[x0, #0x8]
187fafc54	bl 0x188076400
187fafc58	ldrb w8,[x19, #0x2c]
187fafc5c	tbz w8,#0x0,0x187fafc80
187fafc60	mov x0,#0x0
187fafc64	ldp x29,x30,[sp, #0x10]
187fafc68	ldp x20,x19,[sp], #0x20
187fafc6c	autibsp
187fafc70	eor x16,x30,x30, LSL #0x1
187fafc74	tbz x16,#0x3e,0x187fafc7c
187fafc78	brk #0xc471
187fafc7c	b 0x18806e970
187fafc80	ldr x0,[x19, #0x20]
187fafc84	cbz x0,0x187fafca8
187fafc88	bl 0x18806eae0
187fafc8c	ldp x29,x30,[sp, #0x10]
187fafc90	ldp x20,x19,[sp], #0x20
187fafc94	autibsp
187fafc98	eor x16,x30,x30, LSL #0x1
187fafc9c	tbz x16,#0x3e,0x187fafca4
187fafca0	brk #0xc471
187fafca4	b 0x18806e970
187fafca8	mov x0,x19
187fafcac	bl 0x1880645a0
187fafcb0	bl 0x18806e980
187fafcb4	ldr x8,[x19, #0x20]
187fafcb8	str x0,[x19, #0x20]
187fafcbc	mov x0,x8
187fafcc0	bl 0x18806ead0
187fafcc4	ldr x0,[x19, #0x20]
187fafcc8	bl 0x1880073d0
187fafccc	ldr x0,[x19, #0x20]
187fafcd0	bl 0x18806eae0
187fafcd4	ldp x29,x30,[sp, #0x10]
187fafcd8	ldp x20,x19,[sp], #0x20
187fafcdc	autibsp
187fafce0	eor x16,x30,x30, LSL #0x1
187fafce4	tbz x16,#0x3e,0x187fafcec
187fafce8	brk #0xc471
187fafcec	b 0x18806e970
