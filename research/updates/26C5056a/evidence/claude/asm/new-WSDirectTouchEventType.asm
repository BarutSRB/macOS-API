; 27.3-26C5056a-arm64e SkyLight _WSDirectTouchEventType
; LC_FUNCTION_STARTS interval [0x182894e78,0x182894eec) size 116
182894e78: adrp	x8, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
182894e7c: add	x8, x8, #0xfa7
182894e80: ldarb	w8, [x8]
182894e84: cbz	w8, 0x182894ea4 <_WSDirectTouchEventType+0x2c>
182894e88: cmp	w8, #0x2
182894e8c: cset	w8, ne
182894e90: mov	w9, #0x1d               ; =29
182894e94: mov	w10, #0x12              ; =18
182894e98: cmp	w8, #0x0
182894e9c: csel	w0, w10, w9, ne
182894ea0: ret
182894ea4: pacibsp
182894ea8: stp	x29, x30, [sp, #-0x10]!
182894eac: mov	x29, sp
182894eb0: adrp	x0, 0x1e226d000 <_xpc_uint64_get_value+0x1e226d000>
182894eb4: add	x0, x0, #0x758
182894eb8: adrp	x2, 0x1eb1e6000 <__OBJC_PROTOCOL_$_WSSystemGestureWindowTerminationNotifying+0x788>
182894ebc: add	x2, x2, #0xfa7
182894ec0: adrp	x16, 0x1826ec000 <_CGSPrintVirtualMemoryToFile+0x38>
182894ec4: add	x16, x16, #0xf1c
182894ec8: paciza	x16
182894ecc: mov	x3, x16
182894ed0: mov	w1, #0x1                ; =1
182894ed4: bl	0x1826ecc2c <__WSFeatureAvailabilityComputeBool>
182894ed8: cmp	w0, #0x0
182894edc: cset	w8, ne
182894ee0: ldp	x29, x30, [sp], #0x10
182894ee4: autibsp
182894ee8: b	0x182894e90 <_WSDirectTouchEventType+0x18>
