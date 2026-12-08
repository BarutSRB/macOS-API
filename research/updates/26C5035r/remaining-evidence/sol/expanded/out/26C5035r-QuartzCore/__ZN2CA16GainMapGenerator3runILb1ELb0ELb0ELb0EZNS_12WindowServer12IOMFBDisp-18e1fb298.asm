18e1fb298	pacibsp
18e1fb29c	sub sp,sp,#0xf0
18e1fb2a0	stp d15,d14,[sp, #0x50]
18e1fb2a4	stp d13,d12,[sp, #0x60]
18e1fb2a8	stp d11,d10,[sp, #0x70]
18e1fb2ac	stp d9,d8,[sp, #0x80]
18e1fb2b0	stp x28,x27,[sp, #0x90]
18e1fb2b4	stp x26,x25,[sp, #0xa0]
18e1fb2b8	stp x24,x23,[sp, #0xb0]
18e1fb2bc	stp x22,x21,[sp, #0xc0]
18e1fb2c0	stp x20,x19,[sp, #0xd0]
18e1fb2c4	stp x29,x30,[sp, #0xe0]
18e1fb2c8	add x29,sp,#0xe0
18e1fb2cc	adrp x8,0x1e01cb000
18e1fb2d0	ldr x8,[x8, #0xd68]
18e1fb2d4	ldr x8,[x8]
18e1fb2d8	str x8,[sp, #0x48]
18e1fb2dc	ldp w22,w8,[x0, #0x8]
18e1fb2e0	cmp w22,w8
18e1fb2e4	b.ge 0x18e1fbae0
18e1fb2e8	mov x19,x2
18e1fb2ec	mov x20,x1
18e1fb2f0	mov x21,x0
18e1fb2f4	movi d8,#0x0
18e1fb2f8	movi v9.2D,#0x0
18e1fb2fc	adrp x23,0x18e25f000
18e1fb300	fmov s10,0x3f800000
18e1fb304	mov w24,#0x40
18e1fb308	mov w25,#0x3c
18e1fb30c	mov w26,#0x7fffffff
18e1fb310	ldr x0,[x20]
18e1fb314	bl 0x190119d40
18e1fb318	ldp w27,w8,[x21]
18e1fb31c	cmp w27,w8
18e1fb320	b.ge 0x18e1fbaac
18e1fb324	mov w1,#0x0
18e1fb328	scvtf s0,w22
18e1fb32c	ldr x9,[x21, #0x20]
18e1fb330	ldr s1,[x9, #0x4]
18e1fb334	fadd s31,s1,s0
18e1fb338	ldr s1,[x9, #0xc]
18e1fb33c	fadd s14,s1,s0
18e1fb340	ldr s1,[x9, #0x14]
18e1fb344	fadd s15,s1,s0
18e1fb348	fmov s0,0xbf800000
18e1fb34c	fmov s1,0xbf800000
18e1fb350	fmov s2,0xbf800000
18e1fb354	stp q14,q31,[sp, #0x10]
18e1fb358	str q15,[sp]
18e1fb35c	sub w28,w8,w27
18e1fb360	ldr w9,[x21, #0x18]
18e1fb364	cbz w9,0x18e1fba30
18e1fb368	mov x10,#0x0
18e1fb36c	scvtf s5,w27
18e1fb370	ldr x11,[x21, #0x20]
18e1fb374	ldr s3,[x11]
18e1fb378	fadd s3,s3,s5
18e1fb37c	ldr s4,[x11, #0x8]
18e1fb380	fadd s4,s4,s5
18e1fb384	ldr s6,[x11, #0x10]
18e1fb388	fadd s5,s6,s5
18e1fb38c	ldr x11,[x21, #0x10]
18e1fb390	mov v6.16B,v4.16B
18e1fb394	mov v6.S[0x1],v14.S[0x0]
18e1fb398	mov v7.16B,v3.16B
18e1fb39c	mov v7.S[0x1],v31.S[0x0]
18e1fb3a0	mov v16.16B,v5.16B
18e1fb3a4	mov v16.S[0x1],v15.S[0x0]
18e1fb3a8	fmov s11,0x3f800000
18e1fb3ac	fmov s12,0x3f800000
18e1fb3b0	fmov s13,0x3f800000
18e1fb3b4	lsl x12,x10,#0x7
18e1fb3b8	sub x13,x12,x10, LSL #0x4
18e1fb3bc	add x12,x11,x13
18e1fb3c0	ldp d17,d18,[x12, #0x20]
18e1fb3c4	fabd v19.2S,v6.2S,v17.2S
18e1fb3c8	fsub v24.2S,v19.2S,v18.2S
18e1fb3cc	dup s23,v24.S[0x1]
18e1fb3d0	fcmp s23,#0.0
18e1fb3d4	b.ge 0x18e1fb428
18e1fb3d8	fcmp s24,#0.0
18e1fb3dc	b.ge 0x18e1fb430
18e1fb3e0	ldr s21,[x12, #0x30]
18e1fb3e4	dup v20.2S,v21.S[0x0]
18e1fb3e8	fadd v22.2S,v20.2S,v24.2S
18e1fb3ec	fmaxnm v20.2S,v22.2S,v8.2S
18e1fb3f0	dup s25,v22.S[0x1]
18e1fb3f4	fcmp s22,s25
18e1fb3f8	fcsel s22,s25,s22,mi
18e1fb3fc	fcmp s22,#0.0
18e1fb400	fcsel s22,s9,s22,gt
18e1fb404	fmul v25.2S,v20.2S,v20.2S
18e1fb408	faddp s25,v25.2S
18e1fb40c	fsqrt s25,s25
18e1fb410	fsub s25,s25,s21
18e1fb414	fadd s22,s25,s22
18e1fb418	fcmp s22,#0.0
18e1fb41c	b.le 0x18e1fb578
18e1fb420	fcmp s4,s17
18e1fb424	b.le 0x18e1fb698
18e1fb428	mov w13,#0x7fffffff
18e1fb42c	b 0x18e1fb43c
18e1fb430	fcvtzs w13,s24
18e1fb434	fcmp s4,s17
18e1fb438	csel w13,w13,w26,mi
18e1fb43c	fmov s19,0x3f800000
18e1fb440	fabd v21.2S,v7.2S,v17.2S
18e1fb444	fsub v26.2S,v21.2S,v18.2S
18e1fb448	dup s25,v26.S[0x1]
18e1fb44c	fmov s20,0x3f800000
18e1fb450	fcmp s25,#0.0
18e1fb454	b.ge 0x18e1fb4a8
18e1fb458	fcmp s26,#0.0
18e1fb45c	b.ge 0x18e1fb4b0
18e1fb460	ldr s23,[x12, #0x30]
18e1fb464	dup v22.2S,v23.S[0x0]
18e1fb468	fadd v24.2S,v22.2S,v26.2S
18e1fb46c	fmaxnm v22.2S,v24.2S,v8.2S
18e1fb470	dup s27,v24.S[0x1]
18e1fb474	fcmp s24,s27
18e1fb478	fcsel s24,s27,s24,mi
18e1fb47c	fcmp s24,#0.0
18e1fb480	fcsel s24,s9,s24,gt
18e1fb484	fmul v27.2S,v22.2S,v22.2S
18e1fb488	faddp s27,v27.2S
18e1fb48c	fsqrt s27,s27
18e1fb490	fsub s27,s27,s23
18e1fb494	fadd s24,s27,s24
18e1fb498	fcmp s24,#0.0
18e1fb49c	b.le 0x18e1fb5d8
18e1fb4a0	fcmp s3,s17
18e1fb4a4	b.le 0x18e1fb6e8
18e1fb4a8	mov w14,#0x7fffffff
18e1fb4ac	b 0x18e1fb4bc
18e1fb4b0	fcvtzs w14,s26
18e1fb4b4	fcmp s3,s17
18e1fb4b8	csel w14,w14,w26,mi
18e1fb4bc	fmov s21,0x3f800000
18e1fb4c0	fabd v22.2S,v16.2S,v17.2S
18e1fb4c4	fsub v27.2S,v22.2S,v18.2S
18e1fb4c8	dup s26,v27.S[0x1]
18e1fb4cc	fcmp s26,#0.0
18e1fb4d0	b.ge 0x18e1fb524
18e1fb4d4	fcmp s27,#0.0
18e1fb4d8	b.ge 0x18e1fb52c
18e1fb4dc	ldr s24,[x12, #0x30]
18e1fb4e0	dup v23.2S,v24.S[0x0]
18e1fb4e4	fadd v25.2S,v23.2S,v27.2S
18e1fb4e8	fmaxnm v23.2S,v25.2S,v8.2S
18e1fb4ec	dup s28,v25.S[0x1]
18e1fb4f0	fcmp s25,s28
18e1fb4f4	fcsel s25,s28,s25,mi
18e1fb4f8	fcmp s25,#0.0
18e1fb4fc	fcsel s25,s9,s25,gt
18e1fb500	fmul v28.2S,v23.2S,v23.2S
18e1fb504	faddp s28,v28.2S
18e1fb508	fsqrt s28,s28
18e1fb50c	fsub s28,s28,s24
18e1fb510	fadd s25,s28,s25
18e1fb514	fcmp s25,#0.0
18e1fb518	b.le 0x18e1fb638
18e1fb51c	fcmp s5,s17
18e1fb520	b.le 0x18e1fb738
18e1fb524	mov w15,#0x7fffffff
18e1fb528	b 0x18e1fb538
18e1fb52c	fcvtzs w12,s27
18e1fb530	fcmp s5,s17
18e1fb534	csel w15,w12,w26,mi
18e1fb538	fcmp s21,s13
18e1fb53c	fcsel s13,s21,s13,mi
18e1fb540	fcmp s19,s12
18e1fb544	fcsel s12,s19,s12,mi
18e1fb548	cmp w14,w28
18e1fb54c	csel w12,w14,w28,lt
18e1fb550	cmp w13,w12
18e1fb554	csel w12,w13,w12,lt
18e1fb558	fcmp s20,s11
18e1fb55c	fcsel s11,s20,s11,mi
18e1fb560	cmp w15,w12
18e1fb564	csel w28,w15,w12,lt
18e1fb568	add x10,x10,#0x1
18e1fb56c	subs x9,x9,#0x1
18e1fb570	b.ne 0x18e1fb3b4
18e1fb574	b 0x18e1fba3c
18e1fb578	ldr s26,[x12, #0x48]
18e1fb57c	ldr s21,[x12, #0x34]
18e1fb580	dup v25.2S,v21.S[0x0]
18e1fb584	fmla v25.2S,v24.2S,v26.S[0x0]
18e1fb588	fcmp s25,#0.0
18e1fb58c	b.ls 0x18e1fb6bc
18e1fb590	fmaxnm v25.2S,v25.2S,v8.2S
18e1fb594	fmul v23.2S,v25.2S,v25.2S
18e1fb598	faddp s23,v23.2S
18e1fb59c	fsqrt s24,s23
18e1fb5a0	ldr s23,[x23, #0xe4c]
18e1fb5a4	fadd s26,s21,s23
18e1fb5a8	fcmp s24,s26
18e1fb5ac	b.ls 0x18e1fb788
18e1fb5b0	ldrb w13,[x12, #0x6c]
18e1fb5b4	cmp w13,#0x1
18e1fb5b8	b.ne 0x18e1fb7ac
18e1fb5bc	dup s26,v25.S[0x1]
18e1fb5c0	fminnm s27,s25,s26
18e1fb5c4	fmaxnm s25,s25,s26
18e1fb5c8	fdiv s26,s27,s25
18e1fb5cc	fcmp s25,#0.0
18e1fb5d0	fcsel s25,s26,s9,ne
18e1fb5d4	b 0x18e1fb7c8
18e1fb5d8	ldr s28,[x12, #0x48]
18e1fb5dc	ldr s23,[x12, #0x34]
18e1fb5e0	dup v27.2S,v23.S[0x0]
18e1fb5e4	fmla v27.2S,v26.2S,v28.S[0x0]
18e1fb5e8	fcmp s27,#0.0
18e1fb5ec	b.ls 0x18e1fb70c
18e1fb5f0	fmaxnm v27.2S,v27.2S,v8.2S
18e1fb5f4	fmul v25.2S,v27.2S,v27.2S
18e1fb5f8	faddp s25,v25.2S
18e1fb5fc	fsqrt s26,s25
18e1fb600	ldr s25,[x23, #0xe4c]
18e1fb604	fadd s28,s23,s25
18e1fb608	fcmp s26,s28
18e1fb60c	b.ls 0x18e1fb794
18e1fb610	ldrb w14,[x12, #0x6c]
18e1fb614	cmp w14,#0x1
18e1fb618	b.ne 0x18e1fb858
18e1fb61c	dup s28,v27.S[0x1]
18e1fb620	fminnm s29,s27,s28
18e1fb624	fmaxnm s27,s27,s28
18e1fb628	fdiv s28,s29,s27
18e1fb62c	fcmp s27,#0.0
18e1fb630	fcsel s27,s28,s9,ne
18e1fb634	b 0x18e1fb874
18e1fb638	ldr s29,[x12, #0x48]
18e1fb63c	ldr s24,[x12, #0x34]
18e1fb640	dup v28.2S,v24.S[0x0]
18e1fb644	fmla v28.2S,v27.2S,v29.S[0x0]
18e1fb648	fcmp s28,#0.0
18e1fb64c	b.ls 0x18e1fb75c
18e1fb650	fmaxnm v27.2S,v28.2S,v8.2S
18e1fb654	fmul v18.2S,v27.2S,v27.2S
18e1fb658	faddp s18,v18.2S
18e1fb65c	fsqrt s26,s18
18e1fb660	ldr s18,[x23, #0xe4c]
18e1fb664	fadd s28,s24,s18
18e1fb668	fcmp s26,s28
18e1fb66c	b.ls 0x18e1fb7a0
18e1fb670	ldrb w15,[x12, #0x6c]
18e1fb674	cmp w15,#0x1
18e1fb678	b.ne 0x18e1fb904
18e1fb67c	dup s28,v27.S[0x1]
18e1fb680	fminnm s29,s27,s28
18e1fb684	fmaxnm s27,s27,s28
18e1fb688	fdiv s28,s29,s27
18e1fb68c	fcmp s27,#0.0
18e1fb690	fcsel s27,s28,s9,ne
18e1fb694	b 0x18e1fb920
18e1fb698	mov v19.16B,v20.16B
18e1fb69c	mov v19.S[0x0],v21.S[0x0]
18e1fb6a0	fmul v19.2S,v19.2S,v19.2S
18e1fb6a4	dup v21.2S,v19.S[0x1]
18e1fb6a8	fsub v19.2S,v19.2S,v21.2S
18e1fb6ac	fsqrt s19,s19
18e1fb6b0	fsub s19,s20,s19
18e1fb6b4	fcvtzs w13,s19
18e1fb6b8	b 0x18e1fb43c
18e1fb6bc	fadd s19,s23,s10
18e1fb6c0	fcmp s19,#0.0
18e1fb6c4	fcsel s19,s9,s19,mi
18e1fb6c8	fadd v20.2S,v17.2S,v18.2S
18e1fb6cc	fadd s21,s4,s21
18e1fb6d0	fsub s20,s20,s21
18e1fb6d4	fcvtzs w13,s20
18e1fb6d8	ldr s20,[x23, #0xe4c]
18e1fb6dc	fcmp s23,s20
18e1fb6e0	b.pl 0x18e1fb440
18e1fb6e4	b 0x18e1fb838
18e1fb6e8	mov v21.16B,v22.16B
18e1fb6ec	mov v21.S[0x0],v23.S[0x0]
18e1fb6f0	fmul v21.2S,v21.2S,v21.2S
18e1fb6f4	dup v23.2S,v21.S[0x1]
18e1fb6f8	fsub v21.2S,v21.2S,v23.2S
18e1fb6fc	fsqrt s21,s21
18e1fb700	fsub s21,s22,s21
18e1fb704	fcvtzs w14,s21
18e1fb708	b 0x18e1fb4bc
18e1fb70c	fadd s21,s25,s10
18e1fb710	fcmp s21,#0.0
18e1fb714	fcsel s21,s9,s21,mi
18e1fb718	fadd v22.2S,v17.2S,v18.2S
18e1fb71c	fadd s23,s3,s23
18e1fb720	fsub s22,s22,s23
18e1fb724	fcvtzs w14,s22
18e1fb728	ldr s22,[x23, #0xe4c]
18e1fb72c	fcmp s25,s22
18e1fb730	b.pl 0x18e1fb4c0
18e1fb734	b 0x18e1fb8e4
18e1fb738	mov v17.16B,v23.16B
18e1fb73c	mov v17.S[0x0],v24.S[0x0]
18e1fb740	fmul v17.2S,v17.2S,v17.2S
18e1fb744	dup v18.2S,v17.S[0x1]
18e1fb748	fsub v17.2S,v17.2S,v18.2S
18e1fb74c	fsqrt s17,s17
18e1fb750	fsub s17,s23,s17
18e1fb754	fcvtzs w15,s17
18e1fb758	b 0x18e1fb538
18e1fb75c	fadd s20,s26,s10
18e1fb760	fcmp s20,#0.0
18e1fb764	fcsel s20,s9,s20,mi
18e1fb768	fadd v17.2S,v17.2S,v18.2S
18e1fb76c	fadd s18,s5,s24
18e1fb770	fsub s17,s17,s18
18e1fb774	fcvtzs w15,s17
18e1fb778	ldr s17,[x23, #0xe4c]
18e1fb77c	fcmp s26,s17
18e1fb780	b.pl 0x18e1fb538
18e1fb784	b 0x18e1fb990
18e1fb788	fadd s18,s19,s19
18e1fb78c	fsub s19,s24,s21
18e1fb790	b 0x18e1fb82c
18e1fb794	fadd s18,s21,s21
18e1fb798	fsub s19,s26,s23
18e1fb79c	b 0x18e1fb8d8
18e1fb7a0	fadd s18,s22,s22
18e1fb7a4	fsub s19,s26,s24
18e1fb7a8	b 0x18e1fb984
18e1fb7ac	dup v26.2S,v25.S[0x1]
18e1fb7b0	fsub v25.2S,v26.2S,v25.2S
18e1fb7b4	fabs s25,s25
18e1fb7b8	ldr s26,[x12, #0x38]
18e1fb7bc	fmul s25,s26,s25
18e1fb7c0	fminnm s25,s25,s10
18e1fb7c4	fsub s25,s10,s25
18e1fb7c8	ldp s26,s27,[x12, #0x4c]
18e1fb7cc	fmadd s26,s26,s25,s27
18e1fb7d0	ldp s27,s28,[x12, #0x54]
18e1fb7d4	fmadd s26,s26,s25,s27
18e1fb7d8	fmadd s26,s26,s25,s28
18e1fb7dc	ldp s27,s28,[x12, #0x5c]
18e1fb7e0	fmadd s26,s26,s25,s27
18e1fb7e4	fmadd s26,s26,s25,s28
18e1fb7e8	ldp s27,s28,[x12, #0x64]
18e1fb7ec	fmul s25,s27,s25
18e1fb7f0	fmadd s25,s26,s25,s10
18e1fb7f4	fmsub s24,s25,s21,s24
18e1fb7f8	fmul s24,s24,s28
18e1fb7fc	dup v25.2S,v20.S[0x1]
18e1fb800	fcmgt v20.2S,v25.2S,v20.2S
18e1fb804	fmov w13,s20
18e1fb808	tst w13,#0x1
18e1fb80c	csel x13,x25,x24,ne
18e1fb810	ldr s20,[x12,x13]
18e1fb814	fsub s22,s22,s24
18e1fb818	fmadd s20,s22,s20,s24
18e1fb81c	fcmp s20,s23
18e1fb820	b.pl 0x18e1fb848
18e1fb824	fadd s18,s19,s19
18e1fb828	fsub s19,s20,s21
18e1fb82c	fcmp s4,s17
18e1fb830	fcsel s17,s18,s19,mi
18e1fb834	fcvtzs w13,s17
18e1fb838	ldr s17,[x12, #0x44]
18e1fb83c	cmp w13,w28
18e1fb840	csel w28,w13,w28,lt
18e1fb844	b 0x18e1fb99c
18e1fb848	fcmp s20,#0.0
18e1fb84c	b.le 0x18e1fb9e8
18e1fb850	fcvtzs w13,s20
18e1fb854	b 0x18e1fb434
18e1fb858	dup v28.2S,v27.S[0x1]
18e1fb85c	fsub v27.2S,v28.2S,v27.2S
18e1fb860	fabs s27,s27
18e1fb864	ldr s28,[x12, #0x38]
18e1fb868	fmul s27,s28,s27
18e1fb86c	fminnm s27,s27,s10
18e1fb870	fsub s27,s10,s27
18e1fb874	ldp s28,s29,[x12, #0x4c]
18e1fb878	fmadd s28,s28,s27,s29
18e1fb87c	ldp s29,s30,[x12, #0x54]
18e1fb880	fmadd s28,s28,s27,s29
18e1fb884	fmadd s28,s28,s27,s30
18e1fb888	ldp s29,s30,[x12, #0x5c]
18e1fb88c	fmadd s28,s28,s27,s29
18e1fb890	fmadd s28,s28,s27,s30
18e1fb894	ldp s29,s30,[x12, #0x64]
18e1fb898	fmul s27,s29,s27
18e1fb89c	fmadd s27,s28,s27,s10
18e1fb8a0	fmsub s26,s27,s23,s26
18e1fb8a4	fmul s26,s26,s30
18e1fb8a8	dup v27.2S,v22.S[0x1]
18e1fb8ac	fcmgt v22.2S,v27.2S,v22.2S
18e1fb8b0	fmov w14,s22
18e1fb8b4	tst w14,#0x1
18e1fb8b8	csel x14,x25,x24,ne
18e1fb8bc	ldr s22,[x12,x14]
18e1fb8c0	fsub s24,s24,s26
18e1fb8c4	fmadd s22,s24,s22,s26
18e1fb8c8	fcmp s22,s25
18e1fb8cc	b.pl 0x18e1fb8f4
18e1fb8d0	fadd s18,s21,s21
18e1fb8d4	fsub s19,s22,s23
18e1fb8d8	fcmp s3,s17
18e1fb8dc	fcsel s17,s18,s19,mi
18e1fb8e0	fcvtzs w14,s17
18e1fb8e4	ldr s17,[x12, #0x44]
18e1fb8e8	cmp w14,w28
18e1fb8ec	csel w28,w14,w28,lt
18e1fb8f0	b 0x18e1fb99c
18e1fb8f4	fcmp s22,#0.0
18e1fb8f8	b.le 0x18e1fba00
18e1fb8fc	fcvtzs w14,s22
18e1fb900	b 0x18e1fb4b4
18e1fb904	dup v28.2S,v27.S[0x1]
18e1fb908	fsub v27.2S,v28.2S,v27.2S
18e1fb90c	fabs s27,s27
18e1fb910	ldr s28,[x12, #0x38]
18e1fb914	fmul s27,s28,s27
18e1fb918	fminnm s27,s27,s10
18e1fb91c	fsub s27,s10,s27
18e1fb920	ldp s28,s29,[x12, #0x4c]
18e1fb924	fmadd s28,s28,s27,s29
18e1fb928	ldp s29,s30,[x12, #0x54]
18e1fb92c	fmadd s28,s28,s27,s29
18e1fb930	fmadd s28,s28,s27,s30
18e1fb934	ldp s29,s30,[x12, #0x5c]
18e1fb938	fmadd s28,s28,s27,s29
18e1fb93c	fmadd s28,s28,s27,s30
18e1fb940	ldp s29,s30,[x12, #0x64]
18e1fb944	fmul s27,s29,s27
18e1fb948	fmadd s27,s28,s27,s10
18e1fb94c	fmsub s26,s27,s24,s26
18e1fb950	fmul s26,s26,s30
18e1fb954	dup v27.2S,v23.S[0x1]
18e1fb958	fcmgt v23.2S,v27.2S,v23.2S
18e1fb95c	fmov w15,s23
18e1fb960	tst w15,#0x1
18e1fb964	csel x15,x25,x24,ne
18e1fb968	ldr s23,[x12,x15]
18e1fb96c	fsub s25,s25,s26
18e1fb970	fmadd s23,s25,s23,s26
18e1fb974	fcmp s23,s18
18e1fb978	b.pl 0x18e1fb9d8
18e1fb97c	fadd s18,s22,s22
18e1fb980	fsub s19,s23,s24
18e1fb984	fcmp s5,s17
18e1fb988	fcsel s17,s18,s19,mi
18e1fb98c	fcvtzs w15,s17
18e1fb990	ldr s17,[x12, #0x44]
18e1fb994	cmp w15,w28
18e1fb998	csel w28,w15,w28,lt
18e1fb99c	fcmp s17,s10
18e1fb9a0	b.ge 0x18e1fb568
18e1fb9a4	fcmp s17,s13
18e1fb9a8	fcsel s13,s17,s13,mi
18e1fb9ac	fcmp s17,s12
18e1fb9b0	fcsel s12,s17,s12,mi
18e1fb9b4	fcmp s17,s11
18e1fb9b8	fcsel s11,s17,s11,mi
18e1fb9bc	fcmp s13,#0.0
18e1fb9c0	b.ne 0x18e1fb568
18e1fb9c4	fcmp s12,#0.0
18e1fb9c8	b.ne 0x18e1fb568
18e1fb9cc	fcmp s11,#0.0
18e1fb9d0	b.eq 0x18e1fba3c
18e1fb9d4	b 0x18e1fb568
18e1fb9d8	fcmp s23,#0.0
18e1fb9dc	b.le 0x18e1fba18
18e1fb9e0	fcvtzs w12,s23
18e1fb9e4	b 0x18e1fb530
18e1fb9e8	fadd s19,s20,s10
18e1fb9ec	fcmp s19,#0.0
18e1fb9f0	b.pl 0x18e1fb9f8
18e1fb9f4	movi v19.2D,#0x0
18e1fb9f8	mov w13,#0x1
18e1fb9fc	b 0x18e1fb440
18e1fba00	fadd s21,s22,s10
18e1fba04	fcmp s21,#0.0
18e1fba08	b.pl 0x18e1fba10
18e1fba0c	movi v21.2D,#0x0
18e1fba10	mov w14,#0x1
18e1fba14	b 0x18e1fb4c0
18e1fba18	fadd s20,s23,s10
18e1fba1c	fcmp s20,#0.0
18e1fba20	b.pl 0x18e1fba28
18e1fba24	movi v20.2D,#0x0
18e1fba28	mov w15,#0x1
18e1fba2c	b 0x18e1fb538
18e1fba30	fmov s13,0x3f800000
18e1fba34	fmov s12,0x3f800000
18e1fba38	fmov s11,0x3f800000
18e1fba3c	fcmp s12,s1
18e1fba40	fccmp s13,s0,#0x0,eq
18e1fba44	fccmp s11,s2,#0x0,eq
18e1fba48	b.eq 0x18e1fba78
18e1fba4c	cbz w1,0x18e1fba84
18e1fba50	stp s0,s1,[sp, #0x3c]
18e1fba54	ldr x0,[x19]
18e1fba58	str s2,[sp, #0x44]
18e1fba5c	add x2,sp,#0x3c
18e1fba60	bl 0x190119d20
18e1fba64	ldp q15,q14,[sp]
18e1fba68	ldr q31,[sp, #0x20]
18e1fba6c	mov w1,#0x0
18e1fba70	ldr w8,[x21, #0x4]
18e1fba74	b 0x18e1fba84
18e1fba78	mov v11.16B,v2.16B
18e1fba7c	mov v12.16B,v1.16B
18e1fba80	mov v13.16B,v0.16B
18e1fba84	cmp w28,#0x1
18e1fba88	csinc w9,w28,wzr,gt
18e1fba8c	add w1,w1,w9
18e1fba90	add w27,w9,w27
18e1fba94	cmp w27,w8
18e1fba98	mov v0.16B,v13.16B
18e1fba9c	mov v1.16B,v12.16B
18e1fbaa0	mov v2.16B,v11.16B
18e1fbaa4	b.lt 0x18e1fb35c
18e1fbaa8	b 0x18e1fbabc
18e1fbaac	mov w1,#0x0
18e1fbab0	fmov s11,0xbf800000
18e1fbab4	fmov s12,0xbf800000
18e1fbab8	fmov s13,0xbf800000
18e1fbabc	stp s13,s12,[sp, #0x3c]
18e1fbac0	ldr x0,[x19]
18e1fbac4	str s11,[sp, #0x44]
18e1fbac8	add x2,sp,#0x3c
18e1fbacc	bl 0x190119d20
18e1fbad0	add w22,w22,#0x1
18e1fbad4	ldr w8,[x21, #0xc]
18e1fbad8	cmp w22,w8
18e1fbadc	b.lt 0x18e1fb310
18e1fbae0	ldr x8,[sp, #0x48]
18e1fbae4	adrp x9,0x1e01cb000
18e1fbae8	ldr x9,[x9, #0xd68]
18e1fbaec	ldr x9,[x9]
18e1fbaf0	cmp x9,x8
18e1fbaf4	b.ne 0x18e1fbb28
18e1fbaf8	ldp x29,x30,[sp, #0xe0]
18e1fbafc	ldp x20,x19,[sp, #0xd0]
18e1fbb00	ldp x22,x21,[sp, #0xc0]
18e1fbb04	ldp x24,x23,[sp, #0xb0]
18e1fbb08	ldp x26,x25,[sp, #0xa0]
18e1fbb0c	ldp x28,x27,[sp, #0x90]
18e1fbb10	ldp d9,d8,[sp, #0x80]
18e1fbb14	ldp d11,d10,[sp, #0x70]
18e1fbb18	ldp d13,d12,[sp, #0x60]
18e1fbb1c	ldp d15,d14,[sp, #0x50]
18e1fbb20	add sp,sp,#0xf0
18e1fbb24	retab
18e1fbb28	bl 0x1900f5ac0
