1d2a117b4	mov w8,#0x7865
1d2a117b8	movk w8,#0x7469, LSL #16
1d2a117bc	ldrb w9,[x20]
1d2a117c0	cmp w9,#0x1
1d2a117c4	mov x9,#0x6e65
1d2a117c8	movk x9,#0x6574, LSL #16
1d2a117cc	movk x9,#0x72, LSL #32
1d2a117d0	csel x0,x8,x9,eq
1d2a117d4	mov x8,#-0x1b00000000000000
1d2a117d8	mov x9,#-0x1c00000000000000
1d2a117dc	csel x1,x9,x8,eq
1d2a117e0	ret
