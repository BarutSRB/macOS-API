186e96e58  60 02 00 b4  cbz	x0, #0x186e96ea4
186e96e5c  7f 23 03 d5  pacibsp	
186e96e60  f4 4f be a9  stp	x20, x19, [sp, #-0x20]!
186e96e64  fd 7b 01 a9  stp	x29, x30, [sp, #0x10]
186e96e68  fd 43 00 91  add	x29, sp, #0x10
186e96e6c  f3 03 00 aa  mov	x19, x0
186e96e70  e6 f3 ff 97  bl	#0x186e93e08
186e96e74  20 01 00 b4  cbz	x0, #0x186e96e98
186e96e78  68 26 40 a9  ldp	x8, x9, [x19]
186e96e7c  0a 2c 40 a9  ldp	x10, x11, [x0]
186e96e80  6c 12 40 b9  ldr	w12, [x19, #0x10]
186e96e84  0d 10 40 b9  ldr	w13, [x0, #0x10]
186e96e88  1f 01 0a eb  cmp	x8, x10
186e96e8c  20 01 4b fa  ccmp	x9, x11, #0, eq
186e96e90  80 01 4d fa  ccmp	x12, x13, #0, eq
186e96e94  e0 17 9f 1a  cset	w0, eq
186e96e98  fd 7b 41 a9  ldp	x29, x30, [sp, #0x10]
186e96e9c  f4 4f c2 a8  ldp	x20, x19, [sp], #0x20
186e96ea0  ff 23 03 d5  autibsp	
186e96ea4  c0 03 5f d6  ret	
