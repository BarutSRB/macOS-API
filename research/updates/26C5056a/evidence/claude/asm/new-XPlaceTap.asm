; 27.3-26C5056a-arm64e SkyLight __XPlaceTap
; LC_FUNCTION_STARTS interval [0x182b546a4,0x182b54ad8) size 1076
182b546a4: pacibsp
182b546a8: sub	sp, sp, #0xc0
182b546ac: stp	d9, d8, [sp, #0x50]
182b546b0: stp	x28, x27, [sp, #0x60]
182b546b4: stp	x26, x25, [sp, #0x70]
182b546b8: stp	x24, x23, [sp, #0x80]
182b546bc: stp	x22, x21, [sp, #0x90]
182b546c0: stp	x20, x19, [sp, #0xa0]
182b546c4: stp	x29, x30, [sp, #0xb0]
182b546c8: add	x29, sp, #0xb0
182b546cc: mov	x19, x1
182b546d0: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
182b546d4: ldr	x8, [x8, #0x5f0]
182b546d8: ldr	x8, [x8]
182b546dc: str	x8, [sp, #0x48]
182b546e0: ldr	w8, [x0]
182b546e4: tbz	w8, #0x1f, 0x182b54724 <__XPlaceTap+0x80>
182b546e8: ldr	w8, [x0, #0x18]
182b546ec: cmp	w8, #0x1
182b546f0: b.ne	0x182b54724 <__XPlaceTap+0x80>
182b546f4: ldr	w8, [x0, #0x4]
182b546f8: cmp	w8, #0x44
182b546fc: b.ne	0x182b54724 <__XPlaceTap+0x80>
182b54700: ldrh	w8, [x0, #0x26]
182b54704: lsl	w8, w8, #16
182b54708: cmp	w8, #0x110, lsl #12     ; =0x110000
182b5470c: b.ne	0x182b54778 <__XPlaceTap+0xd4>
182b54710: ldr	w22, [x0, #0x30]
182b54714: cmp	w22, #0x2
182b54718: b.ls	0x182b54780 <__XPlaceTap+0xdc>
182b5471c: mov	w8, #0x3ef              ; =1007
182b54720: b	0x182b54728 <__XPlaceTap+0x84>
182b54724: mov	w8, #-0x130             ; =-304
182b54728: str	w8, [x19, #0x20]
182b5472c: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
182b54730: ldr	x8, [x8, #0x7f8]
182b54734: ldr	x8, [x8]
182b54738: str	x8, [x19, #0x18]
182b5473c: ldr	x8, [sp, #0x48]
182b54740: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
182b54744: ldr	x9, [x9, #0x5f0]
182b54748: ldr	x9, [x9]
182b5474c: cmp	x9, x8
182b54750: b.ne	0x182b54ad4 <__XPlaceTap+0x430>
182b54754: ldp	x29, x30, [sp, #0xb0]
182b54758: ldp	x20, x19, [sp, #0xa0]
182b5475c: ldp	x22, x21, [sp, #0x90]
182b54760: ldp	x24, x23, [sp, #0x80]
182b54764: ldp	x26, x25, [sp, #0x70]
182b54768: ldp	x28, x27, [sp, #0x60]
182b5476c: ldp	d9, d8, [sp, #0x50]
182b54770: add	sp, sp, #0xc0
182b54774: retab
182b54778: mov	w8, #-0x12c             ; =-300
182b5477c: b	0x182b54728 <__XPlaceTap+0x84>
182b54780: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
182b54784: ldr	x8, [x8, #0x438]
182b54788: cbz	x8, 0x182b54830 <__XPlaceTap+0x18c>
182b5478c: ldr	w9, [x8, #0x4]
182b54790: cmp	w9, #0x34
182b54794: b.lo	0x182b54830 <__XPlaceTap+0x18c>
182b54798: ldr	w21, [x0, #0x1c]
182b5479c: ldur	d8, [x0, #0x34]
182b547a0: ldp	w26, w27, [x0, #0x3c]
182b547a4: ldur	q0, [x8, #0x24]
182b547a8: ldur	q1, [x8, #0x14]
182b547ac: stp	q0, q1, [sp]
182b547b0: stp	q1, q0, [sp, #0x20]
182b547b4: add	x0, sp, #0x20
182b547b8: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
182b547bc: mov	x20, x0
182b547c0: ldp	q0, q1, [sp]
182b547c4: stp	q1, q0, [sp, #0x20]
182b547c8: add	x0, sp, #0x20
182b547cc: bl	0x188080a90 <_objc_msgSend$zeroingContainer+0x534d290>
182b547d0: cbz	w20, 0x182b54830 <__XPlaceTap+0x18c>
182b547d4: mov	x23, x0
182b547d8: tbz	w26, #0x0, 0x182b54838 <__XPlaceTap+0x194>
182b547dc: ldp	q0, q1, [sp]
182b547e0: stp	q1, q0, [sp, #0x20]
182b547e4: add	x0, sp, #0x20
182b547e8: bl	0x1827386c0 <_WSAuditTokenGetMonitorEventsPermissionLevel>
182b547ec: mov	x24, x0
182b547f0: cmp	w22, #0x2
182b547f4: b.eq	0x182b54854 <__XPlaceTap+0x1b0>
182b547f8: cmp	w24, #0x1
182b547fc: b.ne	0x182b54854 <__XPlaceTap+0x1b0>
182b54800: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
182b54804: ldr	x20, [x8, #0xf68]
182b54808: mov	x0, x20
182b5480c: mov	w1, #0x0                ; =0
182b54810: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
182b54814: cbz	w0, 0x182b54910 <__XPlaceTap+0x26c>
182b54818: strh	wzr, [sp, #0x20]
182b5481c: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b54820: add	x0, x0, #0x0
182b54824: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b54828: add	x3, x3, #0xc86
182b5482c: b	0x182b548fc <__XPlaceTap+0x258>
182b54830: mov	w8, #0x3e8              ; =1000
182b54834: b	0x182b54728 <__XPlaceTap+0x84>
182b54838: ldp	q0, q1, [sp]
182b5483c: stp	q1, q0, [sp, #0x20]
182b54840: add	x0, sp, #0x20
182b54844: bl	0x182738484 <_WSAuditTokenGetPostEventsPermissionLevel>
182b54848: cbz	w0, 0x182b548d0 <__XPlaceTap+0x22c>
182b5484c: mov	x24, x0
182b54850: cbz	w22, 0x182b548c0 <__XPlaceTap+0x21c>
182b54854: bl	0x1829ee194 <__ZL21fetch_tap_owner_flagsv>
182b54858: mov	x25, x0
182b5485c: and	w8, w27, #0xfffff3ff
182b54860: mov	w9, #0x17               ; =23
182b54864: tst	w0, w9
182b54868: csel	w8, w8, w27, eq
182b5486c: and	w9, w8, #0xfffbffff
182b54870: tst	w0, #0x8
182b54874: csel	w28, w9, w8, eq
182b54878: cbz	w27, 0x182b54880 <__XPlaceTap+0x1dc>
182b5487c: cbz	w28, 0x182b5471c <__XPlaceTap+0x78>
182b54880: mov	w8, w20
182b54884: orr	x27, x8, x23, lsl #32
182b54888: mov	x2, #0xba12             ; =47634
182b5488c: movk	x2, #0x379d, lsl #16
182b54890: movk	x2, #0x40, lsl #32
182b54894: movk	x2, #0x10a, lsl #48
182b54898: mov	w0, #0x1                ; =1
182b5489c: mov	w1, #0x108              ; =264
182b548a0: bl	0x18806c4e0 <_objc_msgSend$zeroingContainer+0x5338ce0>
182b548a4: mov	x23, x0
182b548a8: adrp	x8, 0x1eb1ef000 <__ZZZ20SLSDFRSetDimmingStepEUb_E6handle>
182b548ac: cbz	w22, 0x182b54918 <__XPlaceTap+0x274>
182b548b0: ldr	x8, [x8, #0x8d0]
182b548b4: cbz	x8, 0x182b5491c <__XPlaceTap+0x278>
182b548b8: ldr	x8, [x8, #0x20]
182b548bc: b	0x182b5491c <__XPlaceTap+0x278>
182b548c0: cmp	w24, #0x2
182b548c4: b.eq	0x182b54854 <__XPlaceTap+0x1b0>
182b548c8: cmp	w24, #0x4
182b548cc: b.eq	0x182b54854 <__XPlaceTap+0x1b0>
182b548d0: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
182b548d4: ldr	x20, [x8, #0xf68]
182b548d8: mov	x0, x20
182b548dc: mov	w1, #0x0                ; =0
182b548e0: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
182b548e4: cbz	w0, 0x182b54910 <__XPlaceTap+0x26c>
182b548e8: strh	wzr, [sp, #0x20]
182b548ec: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b548f0: add	x0, x0, #0x0
182b548f4: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b548f8: add	x3, x3, #0xc4c
182b548fc: add	x4, sp, #0x20
182b54900: mov	x1, x20
182b54904: mov	w2, #0x0                ; =0
182b54908: mov	w5, #0x2                ; =2
182b5490c: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342770>
182b54910: mov	w8, #0x3ea              ; =1002
182b54914: b	0x182b54728 <__XPlaceTap+0x84>
182b54918: mov	x8, #0x0                ; =0
182b5491c: str	x8, [x23, #0x10]
182b54920: str	d8, [x23, #0x18]
182b54924: bl	0x1829ee2f0 <__ZL19generate_new_tap_idv>
182b54928: cmp	w24, #0x0
182b5492c: cset	w8, eq
182b54930: and	w8, w26, w8
182b54934: stp	w0, w22, [x23, #0x20]
182b54938: str	w26, [x23, #0x28]
182b5493c: str	x28, [x23, #0x30]
182b54940: str	w25, [x23, #0x100]
182b54944: str	w28, [x19, #0x28]
182b54948: str	w21, [x23, #0x38]
182b5494c: str	x27, [x23, #0x98]
182b54950: strb	w8, [x23, #0xa0]
182b54954: ldp	q1, q0, [sp]
182b54958: stur	q1, [x23, #0xb4]
182b5495c: stur	q0, [x23, #0xa4]
182b54960: str	w24, [x23, #0xc4]
182b54964: str	wzr, [x23, #0xf4]
182b54968: adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b5496c: ldrb	w8, [x8, #0x240]
182b54970: strb	w8, [x23, #0x104]
182b54974: adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b54978: ldr	x9, [x8, #0x208]
182b5497c: str	x9, [x23, #0x8]
182b54980: str	x23, [x8, #0x208]
182b54984: mov	x0, x22
182b54988: bl	0x1829ecf34 <__ZL25head_pointer_for_tap_type18CGEventTapLocation>
182b5498c: ldr	x8, [x0]
182b54990: cbz	x8, 0x182b549d8 <__XPlaceTap+0x334>
182b54994: ldr	w9, [x23, #0x18]
182b54998: ldr	w11, [x8, #0x18]
182b5499c: cmp	w9, w11
182b549a0: b.hi	0x182b549d8 <__XPlaceTap+0x334>
182b549a4: mov	x10, x8
182b549a8: cmp	w9, w11
182b549ac: b.ne	0x182b549b8 <__XPlaceTap+0x314>
182b549b0: ldr	w8, [x23, #0x1c]
182b549b4: cbz	w8, 0x182b549d4 <__XPlaceTap+0x330>
182b549b8: ldr	x8, [x10]
182b549bc: cbz	x8, 0x182b549cc <__XPlaceTap+0x328>
182b549c0: ldr	w11, [x8, #0x18]
182b549c4: mov	x0, x10
182b549c8: b	0x182b5499c <__XPlaceTap+0x2f8>
182b549cc: mov	x0, x10
182b549d0: b	0x182b549d8 <__XPlaceTap+0x334>
182b549d4: mov	x8, x10
182b549d8: str	x8, [x23]
182b549dc: str	x23, [x0]
182b549e0: ldr	w2, [x23, #0x20]
182b549e4: str	w2, [x19, #0x24]
182b549e8: cbz	w22, 0x182b54a00 <__XPlaceTap+0x35c>
182b549ec: adrp	x8, 0x1eb1ef000 <__ZZZ20SLSDFRSetDimmingStepEUb_E6handle>
182b549f0: ldr	x8, [x8, #0x8d0]
182b549f4: ldr	x8, [x8, #0x20]
182b549f8: ldr	w3, [x8]
182b549fc: b	0x182b54a04 <__XPlaceTap+0x360>
182b54a00: mov	w3, #0x0                ; =0
182b54a04: adrp	x16, 0x1829ee000 <__ZL28post_filtered_event_tap_dataj17CGSPostEventStylejjjPhj+0x970>
182b54a08: add	x16, x16, #0x334
182b54a0c: paciza	x16
182b54a10: mov	x1, x16
182b54a14: mov	x0, x21
182b54a18: bl	0x1827780a8 <_register_for_port_notification_in_session>
182b54a1c: add	x0, sp, #0x20
182b54a20: bl	0x1829ee3b4 <__ZL34foreground_versioned_pid_token_setv>
182b54a24: add	x1, sp, #0x20
182b54a28: mov	x0, x23
182b54a2c: bl	0x1829ee338 <__ZL27tap_update_foreground_stateP11CGXEventTapRKNSt3__113unordered_setImNS1_4hashImEENS1_8equal_toImEENS1_9allocatorImEEEE>
182b54a30: add	x0, sp, #0x20
182b54a34: bl	0x1826e7130 <__ZNSt3__112__hash_tableImNS_4hashImEENS_8equal_toImEENS_9allocatorImEEED2Ev>
182b54a38: ldrb	w8, [x23, #0x104]
182b54a3c: cmp	w8, #0x1
182b54a40: b.ne	0x182b54a60 <__XPlaceTap+0x3bc>
182b54a44: bl	0x182956810 <_SLSLogBreak>
182b54a48: adrp	x8, 0x1ed973000 <_xpc_uint64_get_value+0x1ed973000>
182b54a4c: ldr	x21, [x8, #0xf68]
182b54a50: mov	x0, x21
182b54a54: mov	w1, #0x10               ; =16
182b54a58: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
182b54a5c: cbnz	w0, 0x182b54a8c <__XPlaceTap+0x3e8>
182b54a60: adrp	x0, 0x182cad000 <__ZL26hid_usb_apple_2_adb_keymap+0x2d490>
182b54a64: add	x0, x0, #0xc63
182b54a68: bl	0x188080ea0 <_objc_msgSend$zeroingContainer+0x534d6a0>
182b54a6c: str	wzr, [x19, #0x20]
182b54a70: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
182b54a74: ldr	x8, [x8, #0x7f8]
182b54a78: ldr	x8, [x8]
182b54a7c: str	x8, [x19, #0x18]
182b54a80: mov	w8, #0x2c               ; =44
182b54a84: str	w8, [x19, #0x4]
182b54a88: b	0x182b5473c <__XPlaceTap+0x98>
182b54a8c: ldr	w8, [x23, #0x20]
182b54a90: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC15ActivationStateV+0xf8>
182b54a94: ldr	d0, [x9, #0x9b0]
182b54a98: str	s0, [sp, #0x20]
182b54a9c: str	w8, [sp, #0x24]
182b54aa0: mov	w8, #0x400              ; =1024
182b54aa4: strh	w8, [sp, #0x28]
182b54aa8: stur	w20, [sp, #0x2a]
182b54aac: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b54ab0: add	x0, x0, #0x0
182b54ab4: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b54ab8: add	x3, x3, #0xcd7
182b54abc: add	x4, sp, #0x20
182b54ac0: mov	x1, x21
182b54ac4: mov	w2, #0x10               ; =16
182b54ac8: mov	w5, #0xe                ; =14
182b54acc: bl	0x188075f50 <_objc_msgSend$zeroingContainer+0x5342750>
182b54ad0: b	0x182b54a60 <__XPlaceTap+0x3bc>
182b54ad4: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
