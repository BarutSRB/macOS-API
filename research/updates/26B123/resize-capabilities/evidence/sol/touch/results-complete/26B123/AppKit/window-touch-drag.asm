/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:
(__TEXT,__text) section
-[NSWindow(NSEventRouting) _attemptTouchWindowDragFromLocation:modifierFlags:]:
000000018adf4e24	pacibsp
000000018adf4e28	stp	d9, d8, [sp, #-0x30]!
000000018adf4e2c	stp	x20, x19, [sp, #0x10]
000000018adf4e30	stp	x29, x30, [sp, #0x20]
000000018adf4e34	add	x29, sp, #0x20
000000018adf4e38	mov	x20, x2
000000018adf4e3c	mov.16b	v8, v1
000000018adf4e40	mov.16b	v9, v0
000000018adf4e44	mov	x19, x0
000000018adf4e48	bl	0x1900602c0
000000018adf4e4c	cbz	w0, 0x18adf4e68
000000018adf4e50	mov	x0, x19
000000018adf4e54	bl	0x19005f430
000000018adf4e58	cbz	w0, 0x18adf4e68
000000018adf4e5c	mov	x0, x19
000000018adf4e60	bl	0x190018890
000000018adf4e64	tbz	w0, #0x0, 0x18adf4e78
000000018adf4e68	ldp	x29, x30, [sp, #0x20]
000000018adf4e6c	ldp	x20, x19, [sp, #0x10]
000000018adf4e70	ldp	d9, d8, [sp], #0x30
000000018adf4e74	retab
000000018adf4e78	mov	x0, x19
000000018adf4e7c	bl	0x19005fbd0
000000018adf4e80	tbnz	w20, #0x12, 0x18adf4e68
000000018adf4e84	tbnz	w0, #0x0, 0x18adf4e68
000000018adf4e88	mov	x0, x19
000000018adf4e8c	mov.16b	v0, v9
000000018adf4e90	mov.16b	v1, v8
000000018adf4e94	mov	x2, #0x0
000000018adf4e98	mov	x3, #0x0
000000018adf4e9c	ldp	x29, x30, [sp, #0x20]
000000018adf4ea0	ldp	x20, x19, [sp, #0x10]
000000018adf4ea4	ldp	d9, d8, [sp], #0x30
000000018adf4ea8	autibsp
000000018adf4eac	eor	x16, x30, x30, lsl #1
000000018adf4eb0	tbz	x16, #0x3e, 0x18adf4eb8
000000018adf4eb4	brk	#0xc471
000000018adf4eb8	b	0x190010ad0
