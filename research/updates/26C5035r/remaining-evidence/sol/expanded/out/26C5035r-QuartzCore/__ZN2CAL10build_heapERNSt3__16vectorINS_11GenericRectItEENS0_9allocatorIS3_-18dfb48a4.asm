18dfb48a4	ldp x9,x8,[x0]
18dfb48a8	sub x8,x8,x9
18dfb48ac	asr x10,x8,#0x3
18dfb48b0	cmp x10,w1, UXTW 
18dfb48b4	b.ls 0x18dfb4988
18dfb48b8	pacibsp
18dfb48bc	stp x24,x23,[sp, #-0x40]!
18dfb48c0	stp x22,x21,[sp, #0x10]
18dfb48c4	stp x20,x19,[sp, #0x20]
18dfb48c8	stp x29,x30,[sp, #0x30]
18dfb48cc	add x29,sp,#0x30
18dfb48d0	mov w21,w1
18dfb48d4	mov w8,#0x1
18dfb48d8	bfm w8,w1,#0x1f,#0x1e
18dfb48dc	cmp x10,x8
18dfb48e0	b.ls 0x18dfb499c
18dfb48e4	mov x19,x0
18dfb48e8	lsl w22,w1,#0x1
18dfb48ec	mov x1,x8
18dfb48f0	bl 0x18dfb48a4
18dfb48f4	mov x20,x0
18dfb48f8	ubfx x23,x0,#0x20,#0x10
18dfb48fc	lsr x24,x0,#0x30
18dfb4900	add w1,w22,#0x2
18dfb4904	mov x0,x19
18dfb4908	bl 0x18dfb48a4
18dfb490c	cmp w23,w24
18dfb4910	csel w8,w23,w24,cc
18dfb4914	cbz w8,0x18dfb4990
18dfb4918	lsr x8,x0,#0x30
18dfb491c	ubfx x9,x0,#0x20,#0x10
18dfb4920	cmp w9,w8
18dfb4924	csel w8,w9,w8,cc
18dfb4928	ldr x9,[x19]
18dfb492c	str x20,[x9, x21, LSL #0x3]
18dfb4930	cbz w8,0x18dfb4998
18dfb4934	fmov d0,x0
18dfb4938	ldr x9,[x19]
18dfb493c	add x8,x9,x21, LSL #0x3
18dfb4940	ldr s1,[x8, #0x4]
18dfb4944	uxtl v1.4S,v1.4H
18dfb4948	uzp1 v2.4H,v1.4H,v1.4H
18dfb494c	cmeq v2.4H,v2.4H,#0
18dfb4950	umaxv h2,v2.4H
18dfb4954	fmov w10,s2
18dfb4958	dup v2.2S,v0.S[0x1]
18dfb495c	cmeq v2.4H,v2.4H,#0
18dfb4960	adrp x9,0x18e25d000
18dfb4964	ldr d3,[x9, #0xed0]
18dfb4968	and v2.8B,v2.8B,v3.8B
18dfb496c	addv h2,v2.4H
18dfb4970	fmov w9,s2
18dfb4974	tst w9,#0xf
18dfb4978	tbz w10,#0x0,0x18dfb49b8
18dfb497c	b.ne 0x18dfb4998
18dfb4980	str x0,[x8]
18dfb4984	b 0x18dfb4998
18dfb4988	mov x0,#0x0
18dfb498c	ret
18dfb4990	ldr x8,[x19]
18dfb4994	str x0,[x8, x21, LSL #0x3]
18dfb4998	ldr x9,[x19]
18dfb499c	ldr x0,[x9, x21, LSL #0x3]
18dfb49a0	ldp x29,x30,[sp, #0x30]
18dfb49a4	ldp x20,x19,[sp, #0x20]
18dfb49a8	ldp x22,x21,[sp, #0x10]
18dfb49ac	ldp x24,x23,[sp], #0x40
18dfb49b0	autibsp
18dfb49b4	ret
18dfb49b8	b.ne 0x18dfb4998
18dfb49bc	ldr d2,[x8]
18dfb49c0	uzp1 v1.4H,v1.4H,v0.4H
18dfb49c4	add v1.4H,v2.4H,v1.4H
18dfb49c8	mov v2.S[0x1],wzr
18dfb49cc	mov v3.16B,v0.16B
18dfb49d0	mov v3.S[0x1],wzr
18dfb49d4	umin v2.4H,v2.4H,v3.4H
18dfb49d8	mov v1.S[0x1],wzr
18dfb49dc	dup v3.2S,v0.S[0x1]
18dfb49e0	add v0.4H,v3.4H,v0.4H
18dfb49e4	mov v0.S[0x1],wzr
18dfb49e8	umax v0.4H,v1.4H,v0.4H
18dfb49ec	sub v0.4H,v0.4H,v2.4H
18dfb49f0	zip1 v0.2S,v2.2S,v0.2S
18dfb49f4	str d0,[x8]
18dfb49f8	b 0x18dfb4998
