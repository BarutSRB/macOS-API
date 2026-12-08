
/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018288619c <__ConnectionHoldsExclusiveRightOnWindow>:
18288619c:     	pacibsp
1828861a0:     	stp	x22, x21, [sp, #-0x30]!
1828861a4:     	stp	x20, x19, [sp, #0x10]
1828861a8:     	stp	x29, x30, [sp, #0x20]
1828861ac:     	add	x29, sp, #0x20
1828861b0:     	mov	x21, x3
1828861b4:     	mov	x20, x2
1828861b8:     	mov	x2, x1
1828861bc:     	mov	x19, x0
1828861c0:     	mov	x0, x20
1828861c4:     	mov	x1, x19
1828861c8:     	bl	0x182886258 <_window_grant_masked_rights_for_connection>
1828861cc:     	add	x8, x20, #0x30
1828861d0:     	cmp	w0, #0x1
1828861d4:     	b.eq	0x182886204 <__ConnectionHoldsExclusiveRightOnWindow+0x68>
1828861d8:     	cmp	w0, #0x2
1828861dc:     	b.eq	0x1828861f0 <__ConnectionHoldsExclusiveRightOnWindow+0x54>
1828861e0:     	cmp	w0, #0x4
1828861e4:     	b.ne	0x182886244 <__ConnectionHoldsExclusiveRightOnWindow+0xa8>
1828861e8:     	mov	w9, #0x10               ; =16
1828861ec:     	b	0x1828861f4 <__ConnectionHoldsExclusiveRightOnWindow+0x58>
1828861f0:     	mov	w9, #0x8                ; =8
1828861f4:     	ldr	x1, [x8, x9]
1828861f8:     	cbnz	x1, 0x182886220 <__ConnectionHoldsExclusiveRightOnWindow+0x84>
1828861fc:     	tbz	w21, #0x0, 0x182886210 <__ConnectionHoldsExclusiveRightOnWindow+0x74>
182886200:     	b	0x182886220 <__ConnectionHoldsExclusiveRightOnWindow+0x84>
182886204:     	cbz	w21, 0x182886210 <__ConnectionHoldsExclusiveRightOnWindow+0x74>
182886208:     	ldr	x1, [x8]
18288620c:     	b	0x182886220 <__ConnectionHoldsExclusiveRightOnWindow+0x84>
182886210:     	ldr	x1, [x20, #0x30]
182886214:     	mov	x0, x20
182886218:     	bl	0x182a19958 <__ZNK9CGXWindow38resolve_activation_dependent_ownershipEP13CGXConnection>
18288621c:     	mov	x1, x0
182886220:     	mov	x0, x19
182886224:     	ldp	x29, x30, [sp, #0x20]
182886228:     	ldp	x20, x19, [sp, #0x10]
18288622c:     	ldp	x22, x21, [sp], #0x30
182886230:     	autibsp
182886234:     	eor	x16, x30, x30, lsl #1
182886238:     	tbz	x16, #0x3e, 0x182886240 <__ConnectionHoldsExclusiveRightOnWindow+0xa4>
18288623c:     	brk	#0xc471
182886240:     	b	0x182885e94 <__ConnectionsEquivalent>
182886244:     	mov	w0, #0x0                ; =0
182886248:     	ldp	x29, x30, [sp, #0x20]
18288624c:     	ldp	x20, x19, [sp, #0x10]
182886250:     	ldp	x22, x21, [sp], #0x30
182886254:     	retab
