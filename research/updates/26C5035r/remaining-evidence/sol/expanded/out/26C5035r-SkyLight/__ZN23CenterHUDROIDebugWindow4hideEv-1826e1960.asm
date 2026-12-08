1826e1960	pacibsp
1826e1964	sub sp,sp,#0x40
1826e1968	stp x20,x19,[sp, #0x20]
1826e196c	stp x29,x30,[sp, #0x30]
1826e1970	add x29,sp,#0x30
1826e1974	mov x19,x0
1826e1978	adrp x8,0x1e01cb000
1826e197c	ldr x8,[x8, #0xd68]
1826e1980	ldr x8,[x8]
1826e1984	str x8,[sp, #0x18]
1826e1988	ldr w8,[x0]
1826e198c	cbz w8,0x1826e19c4
1826e1990	stp wzr,w8,[sp, #0x10]
1826e1994	str wzr,[sp, #0xc]
1826e1998	add x1,sp,#0x14
1826e199c	add x2,sp,#0x10
1826e19a0	add x3,sp,#0xc
1826e19a4	mov x0,#0x0
1826e19a8	mov w4,#0x1
1826e19ac	mov w5,#0x0
1826e19b0	bl 0x182a1f65c
1826e19b4	ldr w0,[x19]
1826e19b8	bl 0x182a12634
1826e19bc	bl 0x182a1f524
1826e19c0	str wzr,[x19]
1826e19c4	stp xzr,xzr,[x19, #0x8]
1826e19c8	ldr x8,[sp, #0x18]
1826e19cc	adrp x9,0x1e01cb000
1826e19d0	ldr x9,[x9, #0xd68]
1826e19d4	ldr x9,[x9]
1826e19d8	cmp x9,x8
1826e19dc	b.ne 0x1826e19f0
1826e19e0	ldp x29,x30,[sp, #0x30]
1826e19e4	ldp x20,x19,[sp, #0x20]
1826e19e8	add sp,sp,#0x40
1826e19ec	retab
1826e19f0	bl 0x18806c140
