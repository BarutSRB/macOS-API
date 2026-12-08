
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018286485c <_connection_holds_rights_on_window>:
18286485c: d503237f    	pacibsp
182864860: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
182864864: a90157f6    	stp	x22, x21, [sp, #0x10]
182864868: a9024ff4    	stp	x20, x19, [sp, #0x20]
18286486c: a9037bfd    	stp	x29, x30, [sp, #0x30]
182864870: 9100c3fd    	add	x29, sp, #0x30
182864874: aa0003f6    	mov	x22, x0
182864878: 52800000    	mov	w0, #0x0                ; =0
18286487c: b40001f6    	cbz	x22, 0x1828648b8 <_connection_holds_rights_on_window+0x5c>
182864880: aa0203f4    	mov	x20, x2
182864884: b40001a2    	cbz	x2, 0x1828648b8 <_connection_holds_rights_on_window+0x5c>
182864888: 39659a88    	ldrb	w8, [x20, #0x966]
18286488c: 37100148    	tbnz	w8, #0x2, 0x1828648b4 <_connection_holds_rights_on_window+0x58>
182864890: aa0403f7    	mov	x23, x4
182864894: aa0303f3    	mov	x19, x3
182864898: aa0103f5    	mov	x21, x1
18286489c: aa1603e0    	mov	x0, x22
1828648a0: aa0403e1    	mov	x1, x4
1828648a4: 94000339    	bl	0x182865588 <__ConnectionCheckUniversalOwnerAccess>
1828648a8: 36000120    	tbz	w0, #0x0, 0x1828648cc <_connection_holds_rights_on_window+0x70>
1828648ac: 52800020    	mov	w0, #0x1                ; =1
1828648b0: 14000002    	b	0x1828648b8 <_connection_holds_rights_on_window+0x5c>
1828648b4: 52800000    	mov	w0, #0x0                ; =0
1828648b8: a9437bfd    	ldp	x29, x30, [sp, #0x30]
1828648bc: a9424ff4    	ldp	x20, x19, [sp, #0x20]
1828648c0: a94157f6    	ldp	x22, x21, [sp, #0x10]
1828648c4: a8c45ff8    	ldp	x24, x23, [sp], #0x40
1828648c8: d65f0fff    	retab
1828648cc: 52800000    	mov	w0, #0x0                ; =0
1828648d0: 528000e8    	mov	w8, #0x7                ; =7
1828648d4: 72a00068    	movk	w8, #0x3, lsl #16
1828648d8: 6a0802bf    	tst	w21, w8
1828648dc: 54fffee0    	b.eq	0x1828648b8 <_connection_holds_rights_on_window+0x5c>
1828648e0: 121d72a8    	and	w8, w21, #0xfffffff8
1828648e4: 120e7508    	and	w8, w8, #0xfffcffff
1828648e8: 35fffe88    	cbnz	w8, 0x1828648b8 <_connection_holds_rights_on_window+0x5c>
1828648ec: 361000d7    	tbz	w23, #0x2, 0x182864904 <_connection_holds_rights_on_window+0xa8>
1828648f0: b948de88    	ldr	w8, [x20, #0x8dc]
1828648f4: 7100091f    	cmp	w8, #0x2
1828648f8: 54000061    	b.ne	0x182864904 <_connection_holds_rights_on_window+0xa8>
1828648fc: f9401a88    	ldr	x8, [x20, #0x30]
182864900: b4fffd68    	cbz	x8, 0x1828648ac <_connection_holds_rights_on_window+0x50>
182864904: aa1603e0    	mov	x0, x22
182864908: aa1503e1    	mov	x1, x21
18286490c: aa1403e2    	mov	x2, x20
182864910: aa1303e3    	mov	x3, x19
182864914: a9437bfd    	ldp	x29, x30, [sp, #0x30]
182864918: a9424ff4    	ldp	x20, x19, [sp, #0x20]
18286491c: a94157f6    	ldp	x22, x21, [sp, #0x10]
182864920: a8c45ff8    	ldp	x24, x23, [sp], #0x40
182864924: d50323ff    	autibsp
182864928: ca1e07d0    	eor	x16, x30, x30, lsl #1
18286492c: b6f00050    	tbz	x16, #0x3e, 0x182864934 <_connection_holds_rights_on_window+0xd8>
182864930: d4388e20    	brk	#0xc471
182864934: 14000322    	b	0x1828655bc <__ConnectionHoldsRightsOnWindow>
