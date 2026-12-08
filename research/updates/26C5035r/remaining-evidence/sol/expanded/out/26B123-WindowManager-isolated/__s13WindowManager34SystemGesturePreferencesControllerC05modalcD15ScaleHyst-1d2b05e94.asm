1d2b05e94	pacibsp
1d2b05e98	stp x20,x19,[sp, #-0x20]!
1d2b05e9c	stp x29,x30,[sp, #0x10]
1d2b05ea0	add x29,sp,#0x10
1d2b05ea4	ldr x19,[x20, #0x10]
1d2b05ea8	cbz x19,0x1d2b05ed8
1d2b05eac	bl 0x1d81124a0
1d2b05eb0	bl 0x1d2a35460
1d2b05eb4	bl 0x1d8043360
1d2b05eb8	mov x0,x20
1d2b05ebc	ldp x29,x30,[sp, #0x10]
1d2b05ec0	ldp x20,x19,[sp], #0x20
1d2b05ec4	autibsp
1d2b05ec8	eor x16,x30,x30, LSL #0x1
1d2b05ecc	tbz x16,#0x3e,0x1d2b05ed4
1d2b05ed0	brk #0xc471
1d2b05ed4	b 0x1d8108370
1d2b05ed8	ldp x29,x30,[sp, #0x10]
1d2b05edc	ldp x20,x19,[sp], #0x20
1d2b05ee0	retab
