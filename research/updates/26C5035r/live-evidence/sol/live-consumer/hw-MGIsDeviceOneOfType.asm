186e96ea8  7f 23 03 d5  pacibsp	
186e96eac  ff c3 00 d1  sub	sp, sp, #0x30
186e96eb0  f4 4f 01 a9  stp	x20, x19, [sp, #0x10]
186e96eb4  fd 7b 02 a9  stp	x29, x30, [sp, #0x20]
186e96eb8  fd 83 00 91  add	x29, sp, #0x20
186e96ebc  a0 00 00 b4  cbz	x0, #0x186e96ed0
186e96ec0  e6 ff ff 97  bl	#0x186e96e58
186e96ec4  a0 00 00 36  tbz	w0, #0, #0x186e96ed8
186e96ec8  33 00 80 52  mov	w19, #1
186e96ecc  0e 00 00 14  b	#0x186e96f04
186e96ed0  13 00 80 52  mov	w19, #0
186e96ed4  0c 00 00 14  b	#0x186e96f04
186e96ed8  a8 43 00 91  add	x8, x29, #0x10
186e96edc  e8 07 00 f9  str	x8, [sp, #8]
186e96ee0  e8 07 40 f9  ldr	x8, [sp, #8]
186e96ee4  09 21 00 91  add	x9, x8, #8
186e96ee8  e9 07 00 f9  str	x9, [sp, #8]
186e96eec  00 01 40 f9  ldr	x0, [x8]
186e96ef0  1f 00 00 f1  cmp	x0, #0
186e96ef4  f3 07 9f 1a  cset	w19, ne
186e96ef8  60 00 00 b4  cbz	x0, #0x186e96f04
186e96efc  d7 ff ff 97  bl	#0x186e96e58
186e96f00  00 ff ff 34  cbz	w0, #0x186e96ee0
186e96f04  e0 03 13 aa  mov	x0, x19
186e96f08  fd 7b 42 a9  ldp	x29, x30, [sp, #0x20]
186e96f0c  f4 4f 41 a9  ldp	x20, x19, [sp, #0x10]
186e96f10  ff c3 00 91  add	sp, sp, #0x30
186e96f14  ff 0f 5f d6  retab	
