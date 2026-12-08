18e19e4fc	mov x8,#0x7fefffffffffffff
18e19e500	fmov d2,x8
18e19e504	ldur q0,[x1, #0x48]
18e19e508	ldur q1,[x1, #0x58]
18e19e50c	stp q0,q1,[x2]
18e19e510	ldp d1,d0,[x2, #0x10]
18e19e514	fcmp d1,d0
18e19e518	fcsel d3,d1,d0,gt
18e19e51c	fcmp d3,d2
18e19e520	b.pl 0x18e19e568
18e19e524	fcmp d1,d0
18e19e528	fcsel d2,d1,d0,mi
18e19e52c	fcmp d2,#0.0
18e19e530	b.le 0x18e19e568
18e19e534	ldr q2,[x2]
18e19e538	fmov v3.2D,#-0x4000000000000000
18e19e53c	fadd v2.2D,v2.2D,v3.2D
18e19e540	str q2,[x2]
18e19e544	fmov d2,0x4010000000000000
18e19e548	fadd d1,d1,d2
18e19e54c	fadd d0,d0,d2
18e19e550	stp d1,d0,[x2, #0x10]
18e19e554	fcmp d1,#0.0
18e19e558	b.ls 0x18e19e564
18e19e55c	fcmp d0,#0.0
18e19e560	b.hi 0x18e19e568
18e19e564	stp xzr,xzr,[x2, #0x10]
18e19e568	cbz x3,0x18e19e574
18e19e56c	movi v0.2D,#0x0
18e19e570	stp q0,q0,[x3]
18e19e574	mov w0,#0x1
18e19e578	ret
