1d2a302e4	pacibsp
1d2a302e8	stp x20,x19,[sp, #-0x20]!
1d2a302ec	stp x29,x30,[sp, #0x10]
1d2a302f0	add x29,sp,#0x10
1d2a302f4	mov x19,x0
1d2a302f8	adrp x8,0x1ed182000
1d2a302fc	ldr x8,[x8, #0xae0]
1d2a30300	add x9,x0,x8
1d2a30304	ldr x0,[x9, #0x8]
1d2a30308	bl 0x1d810a350
1d2a3030c	bl 0x1d2a31540
1d2a30310	ldr x0,[x19, x8#0x0]
1d2a30314	bl 0x1d8108370
1d2a30318	adrp x8,0x1ed1a0000
1d2a3031c	ldr x8,[x8, #0x3c8]
1d2a30320	add x20,x19,x8
1d2a30324	mov x0,#0x0
1d2a30328	bl 0x1d8109340
1d2a3032c	bl 0x1d2a2545c
1d2a30330	movk x17,#0x2e3f, LSL #48
1d2a30334	autda x16,x17
1d2a30338	ldr x8,[x16, #0x8]!
1d2a3033c	mov x0,x20
1d2a30340	movk x16,#0x4f8, LSL #48
1d2a30344	blraa x8,x16
1d2a30348	adrp x8,0x1ed1a0000
1d2a3034c	ldr x8,[x8, #0x3d0]
1d2a30350	ldr x0,[x19, x8#0x0]
1d2a30354	ldp x29,x30,[sp, #0x10]
1d2a30358	ldp x20,x19,[sp], #0x20
1d2a3035c	autibsp
1d2a30360	eor x16,x30,x30, LSL #0x1
1d2a30364	tbz x16,#0x3e,0x1d2a3036c
1d2a30368	brk #0xc471
1d2a3036c	b 0x1d810a350
