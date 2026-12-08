187fad7fc	pacibsp
187fad800	sub sp,sp,#0x70
187fad804	stp x22,x21,[sp, #0x40]
187fad808	stp x20,x19,[sp, #0x50]
187fad80c	stp x29,x30,[sp, #0x60]
187fad810	add x29,sp,#0x60
187fad814	mov x19,x0
187fad818	mov x0,x2
187fad81c	bl 0x18806eae0
187fad820	mov x20,x0
187fad824	adrp x8,0x1ed9af000
187fad828	ldr x8,[x8, #0xd30]
187fad82c	cmn x8,#0x1
187fad830	b.ne 0x187fad920
187fad834	adrp x8,0x1e0191000
187fad838	ldr x0,[x8, #0xad8]
187fad83c	bl 0x18800eca0
187fad840	tbnz w0,#0x0,0x187fad898
187fad844	adrp x8,0x1ed9af000
187fad848	ldr x21,[x8, #0xd28]
187fad84c	mov x0,x21
187fad850	mov w1,#0x11
187fad854	bl 0x1880770b0
187fad858	cbz w0,0x187fad898
187fad85c	adrp x8,0x187fc2000
187fad860	ldr d0,[x8, #0xf78]
187fad864	str s0,[sp, #0x30]
187fad868	adrp x8,0x187fc3000
187fad86c	add x8,x8,#0x532
187fad870	stur x8,[sp, #0x34]
187fad874	adrp x0,0x187faa000
187fad878	add x0,x0,#0x0
187fad87c	adrp x3,0x187fc4000
187fad880	add x3,x3,#0x76d
187fad884	add x4,sp,#0x30
187fad888	mov x1,x21
187fad88c	mov w2,#0x11
187fad890	mov w5,#0xc
187fad894	bl 0x188075f70
187fad898	ldr x21,[x19, #0x8]
187fad89c	mov x8,sp
187fad8a0	adrp x16,0x1e01eb000
187fad8a4	ldr x16,[x16, #0x5a8]
187fad8a8	mov x17,x8
187fad8ac	movk x17,#0x6ae1, LSL #48
187fad8b0	pacda x16,x17
187fad8b4	str x16,[sp]
187fad8b8	adrp x9,0x187fc2000
187fad8bc	ldr d0,[x9, #0xf80]
187fad8c0	str d0,[sp, #0x8]
187fad8c4	add x8,x8,#0x10
187fad8c8	adrp x16,0x187fad000
187fad8cc	add x16,x16,#0x938
187fad8d0	pacia x16,x8
187fad8d4	adrp x8,0x1e274b000
187fad8d8	add x8,x8,#0x80
187fad8dc	stp x16,x8,[sp, #0x10]
187fad8e0	stp x19,x20,[sp, #0x20]
187fad8e4	mov x0,x20
187fad8e8	bl 0x18806eae0
187fad8ec	mov x19,x0
187fad8f0	mov x1,sp
187fad8f4	mov x0,x21
187fad8f8	bl 0x1880766d0
187fad8fc	ldr x0,[sp, #0x28]
187fad900	bl 0x18806ead0
187fad904	mov x0,x19
187fad908	bl 0x18806ead0
187fad90c	ldp x29,x30,[sp, #0x60]
187fad910	ldp x20,x19,[sp, #0x50]
187fad914	ldp x22,x21,[sp, #0x40]
187fad918	add sp,sp,#0x70
187fad91c	retab
187fad920	bl 0x187fbffac
187fad924	adrp x8,0x1e0191000
187fad928	ldr x0,[x8, #0xad8]
187fad92c	bl 0x18800eca0
187fad930	tbz w0,#0x0,0x187fad844
187fad934	b 0x187fad898
