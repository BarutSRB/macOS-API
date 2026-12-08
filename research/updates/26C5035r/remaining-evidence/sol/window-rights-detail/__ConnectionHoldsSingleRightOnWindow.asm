
/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001828853b8 <__ConnectionHoldsSingleRightOnWindow>:
1828853b8:     	pacibsp
1828853bc:     	stp	x24, x23, [sp, #-0x40]!
1828853c0:     	stp	x22, x21, [sp, #0x10]
1828853c4:     	stp	x20, x19, [sp, #0x20]
1828853c8:     	stp	x29, x30, [sp, #0x30]
1828853cc:     	add	x29, sp, #0x30
1828853d0:     	mov	x23, x3
1828853d4:     	mov	x21, x2
1828853d8:     	mov	x2, x1
1828853dc:     	mov	x19, x0
1828853e0:     	tst	w1, #0x7
1828853e4:     	b.eq	0x18288541c <__ConnectionHoldsSingleRightOnWindow+0x64>
1828853e8:     	mov	x0, x19
1828853ec:     	mov	x1, x2
1828853f0:     	mov	x2, x21
1828853f4:     	mov	x3, x23
1828853f8:     	ldp	x29, x30, [sp, #0x30]
1828853fc:     	ldp	x20, x19, [sp, #0x20]
182885400:     	ldp	x22, x21, [sp, #0x10]
182885404:     	ldp	x24, x23, [sp], #0x40
182885408:     	autibsp
18288540c:     	eor	x16, x30, x30, lsl #1
182885410:     	tbz	x16, #0x3e, 0x182885418 <__ConnectionHoldsSingleRightOnWindow+0x60>
182885414:     	brk	#0xc471
182885418:     	b	0x18288619c <__ConnectionHoldsExclusiveRightOnWindow>
18288541c:     	mov	x0, x21
182885420:     	mov	x1, x19
182885424:     	bl	0x182886258 <_window_grant_masked_rights_for_connection>
182885428:     	mov	x22, x0
18288542c:     	cmp	w0, #0x10, lsl #12      ; =0x10000
182885430:     	b.eq	0x182885444 <__ConnectionHoldsSingleRightOnWindow+0x8c>
182885434:     	cmp	w22, #0x20, lsl #12     ; =0x20000
182885438:     	b.ne	0x1828854f0 <__ConnectionHoldsSingleRightOnWindow+0x138>
18288543c:     	mov	w8, #0x20               ; =32
182885440:     	b	0x182885448 <__ConnectionHoldsSingleRightOnWindow+0x90>
182885444:     	mov	w8, #0x18               ; =24
182885448:     	add	x9, x21, #0x30
18288544c:     	ldr	x20, [x9, x8]
182885450:     	tbnz	w23, #0x0, 0x182885470 <__ConnectionHoldsSingleRightOnWindow+0xb8>
182885454:     	mov	w23, #0x1               ; =1
182885458:     	mov	x0, x19
18288545c:     	mov	w1, #0x1                ; =1
182885460:     	mov	x2, x21
182885464:     	mov	w3, #0x0                ; =0
182885468:     	bl	0x18288619c <__ConnectionHoldsExclusiveRightOnWindow>
18288546c:     	tbnz	w0, #0x0, 0x1828854f4 <__ConnectionHoldsSingleRightOnWindow+0x13c>
182885470:     	ldr	x1, [x21, #0x30]
182885474:     	mov	x0, x21
182885478:     	bl	0x182a19958 <__ZNK9CGXWindow38resolve_activation_dependent_ownershipEP13CGXConnection>
18288547c:     	mov	x1, x0
182885480:     	mov	x0, x19
182885484:     	bl	0x182885e94 <__ConnectionsEquivalent>
182885488:     	cbz	w0, 0x1828854a8 <__ConnectionHoldsSingleRightOnWindow+0xf0>
18288548c:     	ldr	x8, [x21, #0x58]
182885490:     	cbz	x8, 0x1828854a8 <__ConnectionHoldsSingleRightOnWindow+0xf0>
182885494:     	ldr	w8, [x21, #0x64]
182885498:     	tst	w8, w22
18288549c:     	b.eq	0x1828854a8 <__ConnectionHoldsSingleRightOnWindow+0xf0>
1828854a0:     	mov	w23, #0x1               ; =1
1828854a4:     	b	0x1828854f4 <__ConnectionHoldsSingleRightOnWindow+0x13c>
1828854a8:     	cbz	x20, 0x1828854f0 <__ConnectionHoldsSingleRightOnWindow+0x138>
1828854ac:     	mov	x0, x20
1828854b0:     	bl	0x188072920 <_objc_msgSend$zeroingContainer+0x5348980>
1828854b4:     	subs	x22, x0, #0x1
1828854b8:     	b.lt	0x1828854f0 <__ConnectionHoldsSingleRightOnWindow+0x138>
1828854bc:     	mov	x21, #0x0               ; =0
1828854c0:     	mov	x0, x20
1828854c4:     	mov	x1, x21
1828854c8:     	bl	0x188072950 <_objc_msgSend$zeroingContainer+0x53489b0>
1828854cc:     	mov	x1, x0
1828854d0:     	mov	x0, x19
1828854d4:     	bl	0x182885e94 <__ConnectionsEquivalent>
1828854d8:     	mov	x23, x0
1828854dc:     	tbnz	w0, #0x0, 0x1828854f4 <__ConnectionHoldsSingleRightOnWindow+0x13c>
1828854e0:     	cmp	x22, x21
1828854e4:     	add	x21, x21, #0x1
1828854e8:     	b.ne	0x1828854c0 <__ConnectionHoldsSingleRightOnWindow+0x108>
1828854ec:     	b	0x1828854f4 <__ConnectionHoldsSingleRightOnWindow+0x13c>
1828854f0:     	mov	w23, #0x0               ; =0
1828854f4:     	mov	x0, x23
1828854f8:     	ldp	x29, x30, [sp, #0x30]
1828854fc:     	ldp	x20, x19, [sp, #0x20]
182885500:     	ldp	x22, x21, [sp, #0x10]
182885504:     	ldp	x24, x23, [sp], #0x40
182885508:     	retab
