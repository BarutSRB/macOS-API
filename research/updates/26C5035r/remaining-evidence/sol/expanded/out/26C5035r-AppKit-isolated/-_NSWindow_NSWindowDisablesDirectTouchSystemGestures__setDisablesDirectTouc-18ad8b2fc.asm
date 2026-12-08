18ad8b2fc	pacibsp
18ad8b300	stp x20,x19,[sp, #-0x20]!
18ad8b304	stp x29,x30,[sp, #0x10]
18ad8b308	add x29,sp,#0x10
18ad8b30c	mov x19,x2
18ad8b310	mov x20,x0
18ad8b314	bl 0x190108eb0
18ad8b318	bl 0x19003dec0
18ad8b31c	cbz w0,0x18ad8b374
18ad8b320	cbz x20,0x18ad8b338
18ad8b324	adrp x8,0x1eb4ab000
18ad8b328	ldrsw x8,[x8, #0xdc0]
18ad8b32c	add x8,x20,x8
18ad8b330	ldr x8,[x8]
18ad8b334	ldr x20,[x8, #0x2d8]
18ad8b338	mov x0,x20
18ad8b33c	mov x2,x19
18ad8b340	bl 0x190081890
18ad8b344	mov x0,x20
18ad8b348	mov x2,x19
18ad8b34c	bl 0x1900817e0
18ad8b350	mov x0,x20
18ad8b354	mov x2,x19
18ad8b358	ldp x29,x30,[sp, #0x10]
18ad8b35c	ldp x20,x19,[sp], #0x20
18ad8b360	autibsp
18ad8b364	eor x16,x30,x30, LSL #0x1
18ad8b368	tbz x16,#0x3e,0x18ad8b370
18ad8b36c	brk #0xc471
18ad8b370	b 0x190081840
18ad8b374	ldp x29,x30,[sp, #0x10]
18ad8b378	ldp x20,x19,[sp], #0x20
18ad8b37c	retab
