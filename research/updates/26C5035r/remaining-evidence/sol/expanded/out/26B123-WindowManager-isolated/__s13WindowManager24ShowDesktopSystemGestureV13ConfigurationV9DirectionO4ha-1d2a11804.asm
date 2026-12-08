1d2a11804	pacibsp
1d2a11808	stp x20,x19,[sp, #-0x20]!
1d2a1180c	stp x29,x30,[sp, #0x10]
1d2a11810	add x29,sp,#0x10
1d2a11814	mov x8,x0
1d2a11818	ldrb w0,[x20]
1d2a1181c	mov x20,x8
1d2a11820	bl 0x1d8109db0
1d2a11824	ldp x29,x30,[sp, #0x10]
1d2a11828	ldp x20,x19,[sp], #0x20
1d2a1182c	retab
