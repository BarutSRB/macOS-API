18b4f1830	ldr x8,[x20]
18b4f1834	adrp x9,0x1e01ca000
18b4f1838	ldr x9,[x9, #0x3c0]
18b4f183c	ldr x9,[x9]
18b4f1840	and x16,x9,x8
18b4f1844	mov x17,x20
18b4f1848	movk x17,#0x6ae1, LSL #48
18b4f184c	autda x16,x17
18b4f1850	mov x17,#0x330
18b4f1854	add x16,x16,x17
18b4f1858	ldr x2,[x16]
18b4f185c	movk x16,#0x70f8, LSL #48
18b4f1860	braa x2,x16
