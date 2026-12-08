18b21978c	pacibsp
18b219790	stp x20,x19,[sp, #-0x20]!
18b219794	stp x29,x30,[sp, #0x10]
18b219798	add x29,sp,#0x10
18b21979c	mov x19,x0
18b2197a0	ldr x0,[x0]
18b2197a4	and x8,x0,#0x1
18b2197a8	cmp x0,#0x0
18b2197ac	ccmp x8,#0x0,#0x0,ne
18b2197b0	b.eq 0x18b2197d4
18b2197b4	ldr x9,[x1]
18b2197b8	asr x8,x9,#0x20
18b2197bc	add x0,x1,w9, SXTW 
18b2197c0	mov x1,x8
18b2197c4	mov x2,#0x0
18b2197c8	mov x3,#0x0
18b2197cc	bl 0x1901099e0
18b2197d0	str x0,[x19]
18b2197d4	ldp x29,x30,[sp, #0x10]
18b2197d8	ldp x20,x19,[sp], #0x20
18b2197dc	retab
