18e19dfb4	pacibsp
18e19dfb8	stp x22,x21,[sp, #-0x30]!
18e19dfbc	stp x20,x19,[sp, #0x10]
18e19dfc0	stp x29,x30,[sp, #0x20]
18e19dfc4	add x29,sp,#0x20
18e19dfc8	mov x19,x3
18e19dfcc	mov x20,x2
18e19dfd0	mov x21,x1
18e19dfd4	ldr x16,[x0]
18e19dfd8	mov x17,x0
18e19dfdc	movk x17,#0x660e, LSL #48
18e19dfe0	autda x16,x17
18e19dfe4	ldr x8,[x16, #0xd0]!
18e19dfe8	movk x16,#0xf258, LSL #48
18e19dfec	blraa x8,x16
18e19dff0	cbz w0,0x18e19e06c
18e19dff4	ldur q0,[x21, #0x48]
18e19dff8	ldur q1,[x21, #0x58]
18e19dffc	stp q0,q1,[x20]
18e19e000	ldp d1,d0,[x20, #0x10]
18e19e004	fcmp d1,d0
18e19e008	fcsel d2,d1,d0,gt
18e19e00c	mov x8,#0x7fefffffffffffff
18e19e010	fmov d3,x8
18e19e014	fcmp d2,d3
18e19e018	b.pl 0x18e19e060
18e19e01c	fcmp d1,d0
18e19e020	fcsel d2,d1,d0,mi
18e19e024	fcmp d2,#0.0
18e19e028	b.le 0x18e19e060
18e19e02c	ldr q2,[x20]
18e19e030	fmov v3.2D,#-0x4000000000000000
18e19e034	fadd v2.2D,v2.2D,v3.2D
18e19e038	str q2,[x20]
18e19e03c	fmov d2,0x4010000000000000
18e19e040	fadd d1,d1,d2
18e19e044	fadd d0,d0,d2
18e19e048	stp d1,d0,[x20, #0x10]
18e19e04c	fcmp d1,#0.0
18e19e050	b.ls 0x18e19e05c
18e19e054	fcmp d0,#0.0
18e19e058	b.hi 0x18e19e060
18e19e05c	stp xzr,xzr,[x20, #0x10]
18e19e060	cbz x19,0x18e19e06c
18e19e064	movi v0.2D,#0x0
18e19e068	stp q0,q0,[x19]
18e19e06c	ldp x29,x30,[sp, #0x20]
18e19e070	ldp x20,x19,[sp, #0x10]
18e19e074	ldp x22,x21,[sp], #0x30
18e19e078	retab
