; 27.3-26C5056a-arm64e SkyLight __ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel
; LC_FUNCTION_STARTS interval [0x1829efd6c,0x1829eff14) size 424
1829efd6c: pacibsp
1829efd70: sub	sp, sp, #0x80
1829efd74: stp	x22, x21, [sp, #0x50]
1829efd78: stp	x20, x19, [sp, #0x60]
1829efd7c: stp	x29, x30, [sp, #0x70]
1829efd80: add	x29, sp, #0x70
1829efd84: mov	x19, x2
1829efd88: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829efd8c: ldr	x8, [x8, #0x5f0]
1829efd90: ldr	x8, [x8]
1829efd94: stur	x8, [x29, #-0x28]
1829efd98: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
1829efd9c: ldr	x8, [x8, #0x438]
1829efda0: cbz	x8, 0x1829efdb0 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x44>
1829efda4: ldr	w9, [x8, #0x4]
1829efda8: cmp	w9, #0x34
1829efdac: csel	x8, xzr, x8, lo
1829efdb0: cbz	w0, 0x1829efe18 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xac>
1829efdb4: cmp	w0, #0x2
1829efdb8: b.eq	0x1829efdfc <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x90>
1829efdbc: cmp	w0, #0x1
1829efdc0: b.ne	0x1829efe48 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xdc>
1829efdc4: mov	w0, #0x0                ; =0
1829efdc8: cmp	w19, #0x4
1829efdcc: b.eq	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efdd0: cmp	w19, #0x2
1829efdd4: b.eq	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efdd8: cmp	w19, #0x1
1829efddc: b.ne	0x1829efe58 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xec>
1829efde0: cmp	w1, #0x2
1829efde4: mov	w8, #0x3                ; =3
1829efde8: csinc	w8, w8, wzr, eq
1829efdec: mov	w9, #0x2                ; =2
1829efdf0: cmp	w1, #0x1
1829efdf4: csel	w0, w9, w8, eq
1829efdf8: b	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efdfc: sub	w8, w19, #0x1
1829efe00: cmp	w8, #0x4
1829efe04: b.hs	0x1829efe58 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xec>
1829efe08: adrp	x9, 0x182c60000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x2848>
1829efe0c: add	x9, x9, #0x30
1829efe10: ldr	w0, [x9, w8, uxtw #2]
1829efe14: b	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efe18: adrp	x9, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
1829efe1c: ldr	x21, [x9, #0x208]
1829efe20: cbz	x21, 0x1829efe38 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xcc>
1829efe24: ldr	w9, [x21, #0x20]
1829efe28: cmp	w9, w1
1829efe2c: b.eq	0x1829efe60 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xf4>
1829efe30: ldr	x21, [x21, #0x8]
1829efe34: cbnz	x21, 0x1829efe24 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0xb8>
1829efe38: mov	w8, #0x0                ; =0
1829efe3c: mov	w10, #0x0               ; =0
1829efe40: mov	w9, #0x0                ; =0
1829efe44: b	0x1829efeac <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x140>
1829efe48: cmp	w19, #0x2
1829efe4c: ccmp	w19, #0x4, #0x4, ne
1829efe50: cset	w0, ne
1829efe54: b	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efe58: mov	w0, #0x1                ; =1
1829efe5c: b	0x1829efee4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x178>
1829efe60: cbz	x8, 0x1829efea4 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x138>
1829efe64: ldr	x22, [x21, #0x98]
1829efe68: ldur	q0, [x8, #0x14]
1829efe6c: ldur	q1, [x8, #0x24]
1829efe70: stp	q0, q1, [sp]
1829efe74: ldur	q0, [x8, #0x14]
1829efe78: ldur	q1, [x8, #0x24]
1829efe7c: stp	q0, q1, [sp, #0x20]
1829efe80: add	x0, sp, #0x20
1829efe84: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
1829efe88: mov	x20, x0
1829efe8c: mov	x0, sp
1829efe90: bl	0x188080a90 <_objc_msgSend$zeroingContainer+0x534d290>
1829efe94: mov	w8, w20
1829efe98: orr	x8, x8, x0, lsl #32
1829efe9c: cmp	x22, x8
1829efea0: cset	w8, eq
1829efea4: ldr	w9, [x21, #0x24]
1829efea8: mov	w10, #0x1               ; =1
1829efeac: mov	w11, #0x1               ; =1
1829efeb0: and	w8, w10, w8
1829efeb4: mov	w10, #0x1               ; =1
1829efeb8: sub	w12, w9, #0x1
1829efebc: cmp	w12, #0x3
1829efec0: csinc	w9, w10, w9, hs
1829efec4: cmp	w8, #0x1
1829efec8: csel	w8, w10, w9, ne
1829efecc: cmp	w19, #0x1
1829efed0: csel	w8, w11, w8, ne
1829efed4: cmp	w19, #0x2
1829efed8: csel	w8, wzr, w8, eq
1829efedc: cmp	w19, #0x4
1829efee0: csel	w0, wzr, w8, eq
1829efee4: ldur	x8, [x29, #-0x28]
1829efee8: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829efeec: ldr	x9, [x9, #0x5f0]
1829efef0: ldr	x9, [x9]
1829efef4: cmp	x9, x8
1829efef8: b.ne	0x1829eff10 <__ZL22classify_tap_path_post17CGSPostEventStylej29WSInterprocessPermissionLevel+0x1a4>
1829efefc: ldp	x29, x30, [sp, #0x70]
1829eff00: ldp	x20, x19, [sp, #0x60]
1829eff04: ldp	x22, x21, [sp, #0x50]
1829eff08: add	sp, sp, #0x80
1829eff0c: retab
1829eff10: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
