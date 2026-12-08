187fab72c	pacibsp
187fab730	sub sp,sp,#0x30
187fab734	stp x20,x19,[sp, #0x10]
187fab738	stp x29,x30,[sp, #0x20]
187fab73c	add x29,sp,#0x20
187fab740	adrp x8,0x1e0715000
187fab744	ldr x8,[x8, #0xf78]
187fab748	stp x0,x8,[sp]
187fab74c	adrp x8,0x1f48fe000
187fab750	add x1,x8,#0x6f0
187fab754	mov x0,sp
187fab758	bl 0x18806ea60
187fab75c	mov x19,x0
187fab760	cbz x0,0x187fab7a8
187fab764	mov w8,#0xffffffff
187fab768	str w8,[x19, #0x28]
187fab76c	mov x0,#0x0
187fab770	mov w1,#0x1
187fab774	bl 0x188076570
187fab778	bl 0x18806e980
187fab77c	mov x20,x0
187fab780	adrp x0,0x187fc3000
187fab784	add x0,x0,#0x360
187fab788	mov x1,x20
187fab78c	bl 0x1880765a0
187fab790	ldr x8,[x19, #0x8]
187fab794	str x0,[x19, #0x8]
187fab798	mov x0,x8
187fab79c	bl 0x18806ead0
187fab7a0	mov x0,x20
187fab7a4	bl 0x18806ead0
187fab7a8	mov x0,x19
187fab7ac	ldp x29,x30,[sp, #0x20]
187fab7b0	ldp x20,x19,[sp, #0x10]
187fab7b4	add sp,sp,#0x30
187fab7b8	retab
