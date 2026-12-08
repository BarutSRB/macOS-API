
/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000182886258 <_window_grant_masked_rights_for_connection>:
182886258:     	pacibsp
18288625c:     	stp	x22, x21, [sp, #-0x30]!
182886260:     	stp	x20, x19, [sp, #0x10]
182886264:     	stp	x29, x30, [sp, #0x20]
182886268:     	add	x29, sp, #0x20
18288626c:     	mov	x19, x2
182886270:     	ldr	x8, [x0, #0x58]
182886274:     	cbz	x8, 0x1828862a4 <_window_grant_masked_rights_for_connection+0x4c>
182886278:     	mov	x21, x1
18288627c:     	mov	x20, x0
182886280:     	ldr	x1, [x0, #0x30]
182886284:     	bl	0x182a19958 <__ZNK9CGXWindow38resolve_activation_dependent_ownershipEP13CGXConnection>
182886288:     	mov	x1, x0
18288628c:     	mov	x0, x21
182886290:     	bl	0x182885e94 <__ConnectionsEquivalent>
182886294:     	cbz	w0, 0x1828862a4 <_window_grant_masked_rights_for_connection+0x4c>
182886298:     	ldp	w8, w9, [x20, #0x60]
18288629c:     	orn	w8, w9, w8
1828862a0:     	and	w19, w8, w19
1828862a4:     	mov	x0, x19
1828862a8:     	ldp	x29, x30, [sp, #0x20]
1828862ac:     	ldp	x20, x19, [sp, #0x10]
1828862b0:     	ldp	x22, x21, [sp], #0x30
1828862b4:     	retab
