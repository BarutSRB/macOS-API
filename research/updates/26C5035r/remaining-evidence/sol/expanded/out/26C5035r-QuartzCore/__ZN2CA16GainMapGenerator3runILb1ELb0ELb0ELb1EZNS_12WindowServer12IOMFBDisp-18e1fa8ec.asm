18e1fa8ec	pacibsp
18e1fa8f0	sub sp,sp,#0x110
18e1fa8f4	stp d15,d14,[sp, #0x70]
18e1fa8f8	stp d13,d12,[sp, #0x80]
18e1fa8fc	stp d11,d10,[sp, #0x90]
18e1fa900	stp d9,d8,[sp, #0xa0]
18e1fa904	stp x28,x27,[sp, #0xb0]
18e1fa908	stp x26,x25,[sp, #0xc0]
18e1fa90c	stp x24,x23,[sp, #0xd0]
18e1fa910	stp x22,x21,[sp, #0xe0]
18e1fa914	stp x20,x19,[sp, #0xf0]
18e1fa918	stp x29,x30,[sp, #0x100]
18e1fa91c	add x29,sp,#0x100
18e1fa920	str x1,[sp, #0x10]
18e1fa924	adrp x8,0x1e01cb000
18e1fa928	ldr x8,[x8, #0xd68]
18e1fa92c	ldr x8,[x8]
18e1fa930	str x8,[sp, #0x60]
18e1fa934	ldp w20,w8,[x0, #0x8]
18e1fa938	cmp w20,w8
18e1fa93c	b.ge 0x18e1fb24c
18e1fa940	mov x19,x2
18e1fa944	mov x21,x0
18e1fa948	ldr w8,[x0, #0x48]
18e1fa94c	str w8,[sp, #0xc]
18e1fa950	ldp s8,s0,[x0, #0x54]
18e1fa954	fmov s1,0x3f000000
18e1fa958	fmul s9,s0,s1
18e1fa95c	fmov s10,0x3f800000
18e1fa960	movi d11,#0x0
18e1fa964	movi v12.2D,#0x0
18e1fa968	adrp x24,0x18e25f000
18e1fa96c	mov w27,#0x7fffffff
18e1fa970	ldr x8,[sp, #0x10]
18e1fa974	ldr x0,[x8]
18e1fa978	bl 0x190119d40
18e1fa97c	scvtf s0,w20
18e1fa980	ldr s1,[x21, #0x50]
18e1fa984	fmaxnm s2,s1,s0
18e1fa988	fadd s3,s0,s10
18e1fa98c	fminnm s2,s2,s3
18e1fa990	fsub s1,s2,s1
18e1fa994	ldr w8,[sp, #0xc]
18e1fa998	cmp w8,#0x2
18e1fa99c	str w20,[sp, #0x1c]
18e1fa9a0	b.ne 0x18e1fa9b8
18e1fa9a4	fabs s1,s1
18e1fa9a8	fcmp s1,s9
18e1fa9ac	mov v1.16B,v9.16B
18e1fa9b0	b.hi 0x18e1fa9c4
18e1fa9b4	b 0x18e1fa9d8
18e1fa9b8	fmsub s1,s1,s1,s8
18e1fa9bc	fcmp s1,#0.0
18e1fa9c0	b.ge 0x18e1fa9d4
18e1fa9c4	mov w28,#0x0
18e1fa9c8	mov w20,#0x0
18e1fa9cc	mov w23,#0x1
18e1fa9d0	b 0x18e1fa9f0
18e1fa9d4	fsqrt s1,s1
18e1fa9d8	mov w23,#0x0
18e1fa9dc	ldr s2,[x21, #0x4c]
18e1fa9e0	fsub s3,s2,s1
18e1fa9e4	fcvtms w28,s3
18e1fa9e8	fadd s1,s2,s1
18e1fa9ec	fcvtps w20,s1
18e1fa9f0	ldp w25,w8,[x21]
18e1fa9f4	cmp w25,w8
18e1fa9f8	b.ge 0x18e1fb214
18e1fa9fc	mov w1,#0x0
18e1faa00	eor w26,w23,#0x1
18e1faa04	ldr x9,[x21, #0x20]
18e1faa08	ldr s1,[x9, #0x4]
18e1faa0c	fadd s1,s1,s0
18e1faa10	str q1,[sp, #0x40]
18e1faa14	ldr s1,[x9, #0xc]
18e1faa18	fadd s1,s1,s0
18e1faa1c	str q1,[sp, #0x30]
18e1faa20	ldr s1,[x9, #0x14]
18e1faa24	fadd s0,s1,s0
18e1faa28	str q0,[sp, #0x20]
18e1faa2c	fmov s0,0xbf800000
18e1faa30	fmov s1,0xbf800000
18e1faa34	fmov s2,0xbf800000
18e1faa38	cmp w28,w25
18e1faa3c	csel w9,wzr,w26,gt
18e1faa40	cmp w9,#0x1
18e1faa44	ccmp w20,w25,#0x8,eq
18e1faa48	b.ge 0x18e1fb140
18e1faa4c	sub w8,w8,w25
18e1faa50	ldr w9,[x21, #0x18]
18e1faa54	cbz w9,0x18e1fb174
18e1faa58	mov x10,#0x0
18e1faa5c	scvtf s5,w25
18e1faa60	ldr x11,[x21, #0x20]
18e1faa64	ldr s3,[x11]
18e1faa68	fadd s3,s3,s5
18e1faa6c	ldr s4,[x11, #0x8]
18e1faa70	fadd s4,s4,s5
18e1faa74	ldr s6,[x11, #0x10]
18e1faa78	fadd s5,s6,s5
18e1faa7c	ldr x11,[x21, #0x10]
18e1faa80	mov v6.16B,v4.16B
18e1faa84	ldp q7,q16,[sp, #0x30]
18e1faa88	mov v6.S[0x1],v7.S[0x0]
18e1faa8c	mov v7.16B,v3.16B
18e1faa90	mov v7.S[0x1],v16.S[0x0]
18e1faa94	mov v16.16B,v5.16B
18e1faa98	ldr q17,[sp, #0x20]
18e1faa9c	mov v16.S[0x1],v17.S[0x0]
18e1faaa0	fmov s13,0x3f800000
18e1faaa4	fmov s15,0x3f800000
18e1faaa8	fmov s14,0x3f800000
18e1faaac	lsl x12,x10,#0x7
18e1faab0	sub x13,x12,x10, LSL #0x4
18e1faab4	add x12,x11,x13
18e1faab8	ldp d17,d18,[x12, #0x20]
18e1faabc	fabd v19.2S,v6.2S,v17.2S
18e1faac0	fsub v24.2S,v19.2S,v18.2S
18e1faac4	dup s23,v24.S[0x1]
18e1faac8	fcmp s23,#0.0
18e1faacc	b.ge 0x18e1fab20
18e1faad0	fcmp s24,#0.0
18e1faad4	b.ge 0x18e1fab28
18e1faad8	ldr s21,[x12, #0x30]
18e1faadc	dup v20.2S,v21.S[0x0]
18e1faae0	fadd v22.2S,v20.2S,v24.2S
18e1faae4	fmaxnm v20.2S,v22.2S,v11.2S
18e1faae8	dup s25,v22.S[0x1]
18e1faaec	fcmp s22,s25
18e1faaf0	fcsel s22,s25,s22,mi
18e1faaf4	fcmp s22,#0.0
18e1faaf8	fcsel s22,s12,s22,gt
18e1faafc	fmul v25.2S,v20.2S,v20.2S
18e1fab00	faddp s25,v25.2S
18e1fab04	fsqrt s25,s25
18e1fab08	fsub s25,s25,s21
18e1fab0c	fadd s22,s25,s22
18e1fab10	fcmp s22,#0.0
18e1fab14	b.le 0x18e1fac70
18e1fab18	fcmp s4,s17
18e1fab1c	b.le 0x18e1fad90
18e1fab20	mov w13,#0x7fffffff
18e1fab24	b 0x18e1fab34
18e1fab28	fcvtzs w13,s24
18e1fab2c	fcmp s4,s17
18e1fab30	csel w13,w13,w27,mi
18e1fab34	fmov s19,0x3f800000
18e1fab38	fabd v21.2S,v7.2S,v17.2S
18e1fab3c	fsub v26.2S,v21.2S,v18.2S
18e1fab40	dup s25,v26.S[0x1]
18e1fab44	fmov s20,0x3f800000
18e1fab48	fcmp s25,#0.0
18e1fab4c	b.ge 0x18e1faba0
18e1fab50	fcmp s26,#0.0
18e1fab54	b.ge 0x18e1faba8
18e1fab58	ldr s23,[x12, #0x30]
18e1fab5c	dup v22.2S,v23.S[0x0]
18e1fab60	fadd v24.2S,v22.2S,v26.2S
18e1fab64	fmaxnm v22.2S,v24.2S,v11.2S
18e1fab68	dup s27,v24.S[0x1]
18e1fab6c	fcmp s24,s27
18e1fab70	fcsel s24,s27,s24,mi
18e1fab74	fcmp s24,#0.0
18e1fab78	fcsel s24,s12,s24,gt
18e1fab7c	fmul v27.2S,v22.2S,v22.2S
18e1fab80	faddp s27,v27.2S
18e1fab84	fsqrt s27,s27
18e1fab88	fsub s27,s27,s23
18e1fab8c	fadd s24,s27,s24
18e1fab90	fcmp s24,#0.0
18e1fab94	b.le 0x18e1facd0
18e1fab98	fcmp s3,s17
18e1fab9c	b.le 0x18e1fade0
18e1faba0	mov w14,#0x7fffffff
18e1faba4	b 0x18e1fabb4
18e1faba8	fcvtzs w14,s26
18e1fabac	fcmp s3,s17
18e1fabb0	csel w14,w14,w27,mi
18e1fabb4	fmov s21,0x3f800000
18e1fabb8	fabd v22.2S,v16.2S,v17.2S
18e1fabbc	fsub v27.2S,v22.2S,v18.2S
18e1fabc0	dup s26,v27.S[0x1]
18e1fabc4	fcmp s26,#0.0
18e1fabc8	b.ge 0x18e1fac1c
18e1fabcc	fcmp s27,#0.0
18e1fabd0	b.ge 0x18e1fac24
18e1fabd4	ldr s24,[x12, #0x30]
18e1fabd8	dup v23.2S,v24.S[0x0]
18e1fabdc	fadd v25.2S,v23.2S,v27.2S
18e1fabe0	fmaxnm v23.2S,v25.2S,v11.2S
18e1fabe4	dup s28,v25.S[0x1]
18e1fabe8	fcmp s25,s28
18e1fabec	fcsel s25,s28,s25,mi
18e1fabf0	fcmp s25,#0.0
18e1fabf4	fcsel s25,s12,s25,gt
18e1fabf8	fmul v28.2S,v23.2S,v23.2S
18e1fabfc	faddp s28,v28.2S
18e1fac00	fsqrt s28,s28
18e1fac04	fsub s28,s28,s24
18e1fac08	fadd s25,s28,s25
18e1fac0c	fcmp s25,#0.0
18e1fac10	b.le 0x18e1fad30
18e1fac14	fcmp s5,s17
18e1fac18	b.le 0x18e1fae30
18e1fac1c	mov w15,#0x7fffffff
18e1fac20	b 0x18e1fac30
18e1fac24	fcvtzs w12,s27
18e1fac28	fcmp s5,s17
18e1fac2c	csel w15,w12,w27,mi
18e1fac30	fcmp s21,s14
18e1fac34	fcsel s14,s21,s14,mi
18e1fac38	fcmp s19,s15
18e1fac3c	fcsel s15,s19,s15,mi
18e1fac40	cmp w14,w8
18e1fac44	csel w8,w14,w8,lt
18e1fac48	cmp w13,w8
18e1fac4c	csel w8,w13,w8,lt
18e1fac50	fcmp s20,s13
18e1fac54	fcsel s13,s20,s13,mi
18e1fac58	cmp w15,w8
18e1fac5c	csel w8,w15,w8,lt
18e1fac60	add x10,x10,#0x1
18e1fac64	subs x9,x9,#0x1
18e1fac68	b.ne 0x18e1faaac
18e1fac6c	b 0x18e1fb180
18e1fac70	ldr s26,[x12, #0x48]
18e1fac74	ldr s21,[x12, #0x34]
18e1fac78	dup v25.2S,v21.S[0x0]
18e1fac7c	fmla v25.2S,v24.2S,v26.S[0x0]
18e1fac80	fcmp s25,#0.0
18e1fac84	b.ls 0x18e1fadb4
18e1fac88	fmaxnm v25.2S,v25.2S,v11.2S
18e1fac8c	fmul v23.2S,v25.2S,v25.2S
18e1fac90	faddp s23,v23.2S
18e1fac94	fsqrt s24,s23
18e1fac98	ldr s23,[x24, #0xe4c]
18e1fac9c	fadd s26,s21,s23
18e1faca0	fcmp s24,s26
18e1faca4	b.ls 0x18e1fae80
18e1faca8	ldrb w13,[x12, #0x6c]
18e1facac	cmp w13,#0x1
18e1facb0	b.ne 0x18e1faea4
18e1facb4	dup s26,v25.S[0x1]
18e1facb8	fminnm s27,s25,s26
18e1facbc	fmaxnm s25,s25,s26
18e1facc0	fdiv s26,s27,s25
18e1facc4	fcmp s25,#0.0
18e1facc8	fcsel s25,s26,s12,ne
18e1faccc	b 0x18e1faec0
18e1facd0	ldr s28,[x12, #0x48]
18e1facd4	ldr s23,[x12, #0x34]
18e1facd8	dup v27.2S,v23.S[0x0]
18e1facdc	fmla v27.2S,v26.2S,v28.S[0x0]
18e1face0	fcmp s27,#0.0
18e1face4	b.ls 0x18e1fae04
18e1face8	fmaxnm v27.2S,v27.2S,v11.2S
18e1facec	fmul v25.2S,v27.2S,v27.2S
18e1facf0	faddp s25,v25.2S
18e1facf4	fsqrt s26,s25
18e1facf8	ldr s25,[x24, #0xe4c]
18e1facfc	fadd s28,s23,s25
18e1fad00	fcmp s26,s28
18e1fad04	b.ls 0x18e1fae8c
18e1fad08	ldrb w14,[x12, #0x6c]
18e1fad0c	cmp w14,#0x1
18e1fad10	b.ne 0x18e1faf58
18e1fad14	dup s28,v27.S[0x1]
18e1fad18	fminnm s29,s27,s28
18e1fad1c	fmaxnm s27,s27,s28
18e1fad20	fdiv s28,s29,s27
18e1fad24	fcmp s27,#0.0
18e1fad28	fcsel s27,s28,s12,ne
18e1fad2c	b 0x18e1faf74
18e1fad30	ldr s29,[x12, #0x48]
18e1fad34	ldr s24,[x12, #0x34]
18e1fad38	dup v28.2S,v24.S[0x0]
18e1fad3c	fmla v28.2S,v27.2S,v29.S[0x0]
18e1fad40	fcmp s28,#0.0
18e1fad44	b.ls 0x18e1fae54
18e1fad48	fmaxnm v27.2S,v28.2S,v11.2S
18e1fad4c	fmul v18.2S,v27.2S,v27.2S
18e1fad50	faddp s18,v18.2S
18e1fad54	fsqrt s26,s18
18e1fad58	ldr s18,[x24, #0xe4c]
18e1fad5c	fadd s28,s24,s18
18e1fad60	fcmp s26,s28
18e1fad64	b.ls 0x18e1fae98
18e1fad68	ldrb w15,[x12, #0x6c]
18e1fad6c	cmp w15,#0x1
18e1fad70	b.ne 0x18e1fb00c
18e1fad74	dup s28,v27.S[0x1]
18e1fad78	fminnm s29,s27,s28
18e1fad7c	fmaxnm s27,s27,s28
18e1fad80	fdiv s28,s29,s27
18e1fad84	fcmp s27,#0.0
18e1fad88	fcsel s27,s28,s12,ne
18e1fad8c	b 0x18e1fb028
18e1fad90	mov v19.16B,v20.16B
18e1fad94	mov v19.S[0x0],v21.S[0x0]
18e1fad98	fmul v19.2S,v19.2S,v19.2S
18e1fad9c	dup v21.2S,v19.S[0x1]
18e1fada0	fsub v19.2S,v19.2S,v21.2S
18e1fada4	fsqrt s19,s19
18e1fada8	fsub s19,s20,s19
18e1fadac	fcvtzs w13,s19
18e1fadb0	b 0x18e1fab34
18e1fadb4	fadd s19,s23,s10
18e1fadb8	fcmp s19,#0.0
18e1fadbc	fcsel s19,s12,s19,mi
18e1fadc0	fadd v20.2S,v17.2S,v18.2S
18e1fadc4	fadd s21,s4,s21
18e1fadc8	fsub s20,s20,s21
18e1fadcc	fcvtzs w13,s20
18e1fadd0	ldr s20,[x24, #0xe4c]
18e1fadd4	fcmp s23,s20
18e1fadd8	b.pl 0x18e1fab38
18e1faddc	b 0x18e1faf38
18e1fade0	mov v21.16B,v22.16B
18e1fade4	mov v21.S[0x0],v23.S[0x0]
18e1fade8	fmul v21.2S,v21.2S,v21.2S
18e1fadec	dup v23.2S,v21.S[0x1]
18e1fadf0	fsub v21.2S,v21.2S,v23.2S
18e1fadf4	fsqrt s21,s21
18e1fadf8	fsub s21,s22,s21
18e1fadfc	fcvtzs w14,s21
18e1fae00	b 0x18e1fabb4
18e1fae04	fadd s21,s25,s10
18e1fae08	fcmp s21,#0.0
18e1fae0c	fcsel s21,s12,s21,mi
18e1fae10	fadd v22.2S,v17.2S,v18.2S
18e1fae14	fadd s23,s3,s23
18e1fae18	fsub s22,s22,s23
18e1fae1c	fcvtzs w14,s22
18e1fae20	ldr s22,[x24, #0xe4c]
18e1fae24	fcmp s25,s22
18e1fae28	b.pl 0x18e1fabb8
18e1fae2c	b 0x18e1fafec
18e1fae30	mov v17.16B,v23.16B
18e1fae34	mov v17.S[0x0],v24.S[0x0]
18e1fae38	fmul v17.2S,v17.2S,v17.2S
18e1fae3c	dup v18.2S,v17.S[0x1]
18e1fae40	fsub v17.2S,v17.2S,v18.2S
18e1fae44	fsqrt s17,s17
18e1fae48	fsub s17,s23,s17
18e1fae4c	fcvtzs w15,s17
18e1fae50	b 0x18e1fac30
18e1fae54	fadd s20,s26,s10
18e1fae58	fcmp s20,#0.0
18e1fae5c	fcsel s20,s12,s20,mi
18e1fae60	fadd v17.2S,v17.2S,v18.2S
18e1fae64	fadd s18,s5,s24
18e1fae68	fsub s17,s17,s18
18e1fae6c	fcvtzs w15,s17
18e1fae70	ldr s17,[x24, #0xe4c]
18e1fae74	fcmp s26,s17
18e1fae78	b.pl 0x18e1fac30
18e1fae7c	b 0x18e1fb0a0
18e1fae80	fadd s18,s19,s19
18e1fae84	fsub s19,s24,s21
18e1fae88	b 0x18e1faf2c
18e1fae8c	fadd s18,s21,s21
18e1fae90	fsub s19,s26,s23
18e1fae94	b 0x18e1fafe0
18e1fae98	fadd s18,s22,s22
18e1fae9c	fsub s19,s26,s24
18e1faea0	b 0x18e1fb094
18e1faea4	dup v26.2S,v25.S[0x1]
18e1faea8	fsub v25.2S,v26.2S,v25.2S
18e1faeac	fabs s25,s25
18e1faeb0	ldr s26,[x12, #0x38]
18e1faeb4	fmul s25,s26,s25
18e1faeb8	fminnm s25,s25,s10
18e1faebc	fsub s25,s10,s25
18e1faec0	ldp s26,s27,[x12, #0x4c]
18e1faec4	fmadd s26,s26,s25,s27
18e1faec8	ldp s27,s28,[x12, #0x54]
18e1faecc	fmadd s26,s26,s25,s27
18e1faed0	fmadd s26,s26,s25,s28
18e1faed4	ldp s27,s28,[x12, #0x5c]
18e1faed8	fmadd s26,s26,s25,s27
18e1faedc	fmadd s26,s26,s25,s28
18e1faee0	ldp s27,s28,[x12, #0x64]
18e1faee4	fmul s25,s27,s25
18e1faee8	fmadd s25,s26,s25,s10
18e1faeec	fmsub s24,s25,s21,s24
18e1faef0	fmul s24,s24,s28
18e1faef4	dup v25.2S,v20.S[0x1]
18e1faef8	fcmgt v20.2S,v25.2S,v20.2S
18e1faefc	fmov w13,s20
18e1faf00	tst w13,#0x1
18e1faf04	mov w13,#0x40
18e1faf08	mov w14,#0x3c
18e1faf0c	csel x13,x14,x13,ne
18e1faf10	ldr s20,[x12,x13]
18e1faf14	fsub s22,s22,s24
18e1faf18	fmadd s20,s22,s20,s24
18e1faf1c	fcmp s20,s23
18e1faf20	b.pl 0x18e1faf48
18e1faf24	fadd s18,s19,s19
18e1faf28	fsub s19,s20,s21
18e1faf2c	fcmp s4,s17
18e1faf30	fcsel s17,s18,s19,mi
18e1faf34	fcvtzs w13,s17
18e1faf38	ldr s17,[x12, #0x44]
18e1faf3c	cmp w13,w8
18e1faf40	csel w8,w13,w8,lt
18e1faf44	b 0x18e1fb0ac
18e1faf48	fcmp s20,#0.0
18e1faf4c	b.le 0x18e1fb0f8
18e1faf50	fcvtzs w13,s20
18e1faf54	b 0x18e1fab2c
18e1faf58	dup v28.2S,v27.S[0x1]
18e1faf5c	fsub v27.2S,v28.2S,v27.2S
18e1faf60	fabs s27,s27
18e1faf64	ldr s28,[x12, #0x38]
18e1faf68	fmul s27,s28,s27
18e1faf6c	fminnm s27,s27,s10
18e1faf70	fsub s27,s10,s27
18e1faf74	ldp s28,s29,[x12, #0x4c]
18e1faf78	fmadd s28,s28,s27,s29
18e1faf7c	ldp s29,s30,[x12, #0x54]
18e1faf80	fmadd s28,s28,s27,s29
18e1faf84	fmadd s28,s28,s27,s30
18e1faf88	ldp s29,s30,[x12, #0x5c]
18e1faf8c	fmadd s28,s28,s27,s29
18e1faf90	fmadd s28,s28,s27,s30
18e1faf94	ldp s29,s30,[x12, #0x64]
18e1faf98	fmul s27,s29,s27
18e1faf9c	fmadd s27,s28,s27,s10
18e1fafa0	fmsub s26,s27,s23,s26
18e1fafa4	fmul s26,s26,s30
18e1fafa8	dup v27.2S,v22.S[0x1]
18e1fafac	fcmgt v22.2S,v27.2S,v22.2S
18e1fafb0	fmov w14,s22
18e1fafb4	tst w14,#0x1
18e1fafb8	mov w14,#0x40
18e1fafbc	mov w15,#0x3c
18e1fafc0	csel x14,x15,x14,ne
18e1fafc4	ldr s22,[x12,x14]
18e1fafc8	fsub s24,s24,s26
18e1fafcc	fmadd s22,s24,s22,s26
18e1fafd0	fcmp s22,s25
18e1fafd4	b.pl 0x18e1faffc
18e1fafd8	fadd s18,s21,s21
18e1fafdc	fsub s19,s22,s23
18e1fafe0	fcmp s3,s17
18e1fafe4	fcsel s17,s18,s19,mi
18e1fafe8	fcvtzs w14,s17
18e1fafec	ldr s17,[x12, #0x44]
18e1faff0	cmp w14,w8
18e1faff4	csel w8,w14,w8,lt
18e1faff8	b 0x18e1fb0ac
18e1faffc	fcmp s22,#0.0
18e1fb000	b.le 0x18e1fb110
18e1fb004	fcvtzs w14,s22
18e1fb008	b 0x18e1fabac
18e1fb00c	dup v28.2S,v27.S[0x1]
18e1fb010	fsub v27.2S,v28.2S,v27.2S
18e1fb014	fabs s27,s27
18e1fb018	ldr s28,[x12, #0x38]
18e1fb01c	fmul s27,s28,s27
18e1fb020	fminnm s27,s27,s10
18e1fb024	fsub s27,s10,s27
18e1fb028	ldp s28,s29,[x12, #0x4c]
18e1fb02c	fmadd s28,s28,s27,s29
18e1fb030	ldp s29,s30,[x12, #0x54]
18e1fb034	fmadd s28,s28,s27,s29
18e1fb038	fmadd s28,s28,s27,s30
18e1fb03c	ldp s29,s30,[x12, #0x5c]
18e1fb040	fmadd s28,s28,s27,s29
18e1fb044	fmadd s28,s28,s27,s30
18e1fb048	ldp s29,s30,[x12, #0x64]
18e1fb04c	fmul s27,s29,s27
18e1fb050	fmadd s27,s28,s27,s10
18e1fb054	fmsub s26,s27,s24,s26
18e1fb058	fmul s26,s26,s30
18e1fb05c	dup v27.2S,v23.S[0x1]
18e1fb060	fcmgt v23.2S,v27.2S,v23.2S
18e1fb064	fmov w15,s23
18e1fb068	tst w15,#0x1
18e1fb06c	mov w15,#0x40
18e1fb070	mov w16,#0x3c
18e1fb074	csel x15,x16,x15,ne
18e1fb078	ldr s23,[x12,x15]
18e1fb07c	fsub s25,s25,s26
18e1fb080	fmadd s23,s25,s23,s26
18e1fb084	fcmp s23,s18
18e1fb088	b.pl 0x18e1fb0e8
18e1fb08c	fadd s18,s22,s22
18e1fb090	fsub s19,s23,s24
18e1fb094	fcmp s5,s17
18e1fb098	fcsel s17,s18,s19,mi
18e1fb09c	fcvtzs w15,s17
18e1fb0a0	ldr s17,[x12, #0x44]
18e1fb0a4	cmp w15,w8
18e1fb0a8	csel w8,w15,w8,lt
18e1fb0ac	fcmp s17,s10
18e1fb0b0	b.ge 0x18e1fac60
18e1fb0b4	fcmp s17,s14
18e1fb0b8	fcsel s14,s17,s14,mi
18e1fb0bc	fcmp s17,s15
18e1fb0c0	fcsel s15,s17,s15,mi
18e1fb0c4	fcmp s17,s13
18e1fb0c8	fcsel s13,s17,s13,mi
18e1fb0cc	fcmp s14,#0.0
18e1fb0d0	b.ne 0x18e1fac60
18e1fb0d4	fcmp s15,#0.0
18e1fb0d8	b.ne 0x18e1fac60
18e1fb0dc	fcmp s13,#0.0
18e1fb0e0	b.eq 0x18e1fb180
18e1fb0e4	b 0x18e1fac60
18e1fb0e8	fcmp s23,#0.0
18e1fb0ec	b.le 0x18e1fb128
18e1fb0f0	fcvtzs w12,s23
18e1fb0f4	b 0x18e1fac28
18e1fb0f8	fadd s19,s20,s10
18e1fb0fc	fcmp s19,#0.0
18e1fb100	b.pl 0x18e1fb108
18e1fb104	movi v19.2D,#0x0
18e1fb108	mov w13,#0x1
18e1fb10c	b 0x18e1fab38
18e1fb110	fadd s21,s22,s10
18e1fb114	fcmp s21,#0.0
18e1fb118	b.pl 0x18e1fb120
18e1fb11c	movi v21.2D,#0x0
18e1fb120	mov w14,#0x1
18e1fb124	b 0x18e1fabb8
18e1fb128	fadd s20,s23,s10
18e1fb12c	fcmp s20,#0.0
18e1fb130	b.pl 0x18e1fb138
18e1fb134	movi v20.2D,#0x0
18e1fb138	mov w15,#0x1
18e1fb13c	b 0x18e1fac30
18e1fb140	cmp w1,#0x1
18e1fb144	b.lt 0x18e1fb15c
18e1fb148	stp s0,s1,[sp, #0x54]
18e1fb14c	ldr x0,[x19]
18e1fb150	str s2,[sp, #0x5c]
18e1fb154	add x2,sp,#0x54
18e1fb158	bl 0x190119d20
18e1fb15c	mov w1,#0x0
18e1fb160	sub w8,w20,w25
18e1fb164	add w8,w8,#0x1
18e1fb168	fmov s0,0x3f800000
18e1fb16c	fmov s1,0x3f800000
18e1fb170	fmov s2,0x3f800000
18e1fb174	fmov s14,0x3f800000
18e1fb178	fmov s15,0x3f800000
18e1fb17c	fmov s13,0x3f800000
18e1fb180	fcmp s15,s1
18e1fb184	cset w9,ne
18e1fb188	fcmp s14,s0
18e1fb18c	csinc w9,w9,wzr,eq
18e1fb190	fcmp s13,s2
18e1fb194	csinc w9,w9,wzr,eq
18e1fb198	subs w10,w28,w25
18e1fb19c	csinc w11,w23,wzr,ge
18e1fb1a0	cmp w10,#0x1
18e1fb1a4	csinc w10,w10,wzr,gt
18e1fb1a8	cmp w8,w10
18e1fb1ac	csel w10,w8,w10,lt
18e1fb1b0	tst w11,#0x1
18e1fb1b4	csel w22,w8,w10,ne
18e1fb1b8	cbz w9,0x18e1fb1dc
18e1fb1bc	cbz w1,0x18e1fb1e8
18e1fb1c0	stp s0,s1,[sp, #0x54]
18e1fb1c4	ldr x0,[x19]
18e1fb1c8	str s2,[sp, #0x5c]
18e1fb1cc	add x2,sp,#0x54
18e1fb1d0	bl 0x190119d20
18e1fb1d4	mov w1,#0x0
18e1fb1d8	b 0x18e1fb1e8
18e1fb1dc	mov v13.16B,v2.16B
18e1fb1e0	mov v15.16B,v1.16B
18e1fb1e4	mov v14.16B,v0.16B
18e1fb1e8	cmp w22,#0x1
18e1fb1ec	csinc w9,w22,wzr,gt
18e1fb1f0	add w1,w1,w9
18e1fb1f4	ldr w8,[x21, #0x4]
18e1fb1f8	add w25,w9,w25
18e1fb1fc	cmp w25,w8
18e1fb200	mov v0.16B,v14.16B
18e1fb204	mov v1.16B,v15.16B
18e1fb208	mov v2.16B,v13.16B
18e1fb20c	b.ge 0x18e1fb224
18e1fb210	b 0x18e1faa38
18e1fb214	mov w1,#0x0
18e1fb218	fmov s13,0xbf800000
18e1fb21c	fmov s15,0xbf800000
18e1fb220	fmov s14,0xbf800000
18e1fb224	stp s14,s15,[sp, #0x54]
18e1fb228	ldr x0,[x19]
18e1fb22c	str s13,[sp, #0x5c]
18e1fb230	add x2,sp,#0x54
18e1fb234	bl 0x190119d20
18e1fb238	ldr w20,[sp, #0x1c]
18e1fb23c	add w20,w20,#0x1
18e1fb240	ldr w8,[x21, #0xc]
18e1fb244	cmp w20,w8
18e1fb248	b.lt 0x18e1fa970
18e1fb24c	ldr x8,[sp, #0x60]
18e1fb250	adrp x9,0x1e01cb000
18e1fb254	ldr x9,[x9, #0xd68]
18e1fb258	ldr x9,[x9]
18e1fb25c	cmp x9,x8
18e1fb260	b.ne 0x18e1fb294
18e1fb264	ldp x29,x30,[sp, #0x100]
18e1fb268	ldp x20,x19,[sp, #0xf0]
18e1fb26c	ldp x22,x21,[sp, #0xe0]
18e1fb270	ldp x24,x23,[sp, #0xd0]
18e1fb274	ldp x26,x25,[sp, #0xc0]
18e1fb278	ldp x28,x27,[sp, #0xb0]
18e1fb27c	ldp d9,d8,[sp, #0xa0]
18e1fb280	ldp d11,d10,[sp, #0x90]
18e1fb284	ldp d13,d12,[sp, #0x80]
18e1fb288	ldp d15,d14,[sp, #0x70]
18e1fb28c	add sp,sp,#0x110
18e1fb290	retab
18e1fb294	bl 0x1900f5ac0
