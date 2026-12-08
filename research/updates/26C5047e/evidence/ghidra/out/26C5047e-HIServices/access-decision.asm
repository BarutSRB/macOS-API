192a06774	pacibsp
192a06778	stp x22,x21,[sp, #-0x30]!
192a0677c	stp x20,x19,[sp, #0x10]
192a06780	stp x29,x30,[sp, #0x20]
192a06784	add x29,sp,#0x20
192a06788	sub sp,sp,#0x480
192a0678c	mov x20,x2
192a06790	mov x21,x1
192a06794	mov x19,x0
192a06798	adrp x8,0x1e01eb000
192a0679c	ldr x8,[x8, #0x5c8]
192a067a0	ldr x8,[x8]
192a067a4	stur x8,[x29, #-0x28]
192a067a8	movi v0.2D,#0x0
192a067ac	stp q0,q0,[sp, #0x220]
192a067b0	stp q0,q0,[sp, #0x200]
192a067b4	stp q0,q0,[sp, #0x1e0]
192a067b8	stp q0,q0,[sp, #0x1c0]
192a067bc	stp q0,q0,[sp, #0x1a0]
192a067c0	stp q0,q0,[sp, #0x180]
192a067c4	stp q0,q0,[sp, #0x160]
192a067c8	stp q0,q0,[sp, #0x140]
192a067cc	stp q0,q0,[sp, #0x120]
192a067d0	stp q0,q0,[sp, #0x100]
192a067d4	stp q0,q0,[sp, #0xe0]
192a067d8	stp q0,q0,[sp, #0xc0]
192a067dc	stp q0,q0,[sp, #0xa0]
192a067e0	stp q0,q0,[sp, #0x80]
192a067e4	stp q0,q0,[sp, #0x60]
192a067e8	stp q0,q0,[sp, #0x40]
192a067ec	add x0,sp,#0x40
192a067f0	mov w1,#0x4
192a067f4	bl 0x192a10b84
192a067f8	ldp q0,q1,[x19]
192a067fc	stp q0,q1,[sp, #0x20]
192a06800	ldp q0,q1,[x21]
192a06804	stp q0,q1,[sp]
192a06808	add x0,sp,#0x20
192a0680c	mov x1,sp
192a06810	add x4,sp,#0x40
192a06814	mov x2,x20
192a06818	mov w3,#0x1
192a0681c	bl 0x192a06878
192a06820	mov x20,x0
192a06824	ldp q0,q1,[x19]
192a06828	stp q0,q1,[sp, #0x20]
192a0682c	add x0,sp,#0x20
192a06830	add x1,sp,#0x40
192a06834	mov x2,x20
192a06838	mov w3,#0x0
192a0683c	mov w4,#0xffffffff
192a06840	bl 0x192a06b04
192a06844	ldur x8,[x29, #-0x28]
192a06848	adrp x9,0x1e01eb000
192a0684c	ldr x9,[x9, #0x5c8]
192a06850	ldr x9,[x9]
192a06854	cmp x9,x8
192a06858	b.ne 0x192a06874
192a0685c	mov x0,x20
192a06860	add sp,sp,#0x480
192a06864	ldp x29,x30,[sp, #0x20]
192a06868	ldp x20,x19,[sp, #0x10]
192a0686c	ldp x22,x21,[sp], #0x30
192a06870	retab
192a06874	bl 0x198104320
