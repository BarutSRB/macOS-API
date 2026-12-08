
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong f000(double param_1,undefined8 param_2,undefined8 param_3,long param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  ulong uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  long lVar11;
  long lVar12;
  ulong uVar13;
  undefined8 uVar14;
  ulong uVar15;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined4 uVar16;
  double *pdVar17;
  undefined8 unaff_x22;
  undefined8 unaff_x23;
  long lVar18;
  double dVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  undefined1 auVar24 [16];
  undefined8 uStack_190;
  undefined8 uStack_188;
  ulong uStack_180;
  undefined2 uStack_178;
  undefined2 uStack_176;
  undefined2 uStack_174;
  undefined2 uStack_172;
  int iStack_170;
  undefined8 uStack_160;
  undefined8 uStack_158;
  double dStack_150;
  undefined8 uStack_148;
  double dStack_140;
  double dStack_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  float fStack_80;
  long lStack_78;
  
  lStack_78 = *plRam00000001e01eb5c8;
  uStack_188 = uRam00000001e0789390;
  uStack_190 = param_2;
  uVar8 = func_0x000190108f40(&uStack_190,uRam00000001e075dcc8);
  if (uVar8 != 0) {
    uVar7 = (undefined4)param_4;
    *(undefined4 *)(uVar8 + 0xc) = uVar7;
    uStack_180 = 0;
    iVar4 = func_0x000190102020(param_4,&uStack_180);
    if (iVar4 != 0) {
      func_0x00018b11a5a8();
      uVar9 = func_0x000190108df0();
      iVar5 = func_0x0001900f60d0(uVar9,0x10);
      if (iVar5 != 0) {
        dStack_150 = (double)CONCAT44(uVar7,(int)_UNK_18b825268);
        uStack_148._0_6_ = CONCAT42(iVar4,0x400);
        func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                            "_NSCGSDisplayCopyColorSpace: error getting color space for display %d: %d"
                            ,&dStack_150,0xe);
      }
      func_0x000190108fb0(uVar9);
    }
    *(ulong *)(uVar8 + 0x38) = uStack_180;
    uStack_180 = uStack_180 & 0xffffffff00000000;
    iVar4 = func_0x0001901022e0(param_4,&uStack_180);
    if (iVar4 == 0) {
      uVar16 = (undefined4)uStack_180;
    }
    else {
      func_0x00018b11a5a8();
      uVar9 = func_0x000190108df0();
      iVar5 = func_0x0001900f60d0(uVar9,0x10);
      if (iVar5 != 0) {
        dStack_150 = (double)CONCAT44(uVar7,(int)_UNK_18b825268);
        uStack_148._0_6_ = CONCAT42(iVar4,0x400);
        func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                            "_NSCGSDisplayGetDepth: error getting depth for display %d: %d",
                            &dStack_150,0xe);
      }
      func_0x000190108fb0(uVar9);
      uVar16 = 0;
    }
    *(undefined4 *)(uVar8 + 0x10) = uVar16;
    dVar22 = pdRam00000001e0184ac8[1];
    dVar19 = *pdRam00000001e0184ac8;
    dVar23 = pdRam00000001e0184ac8[3];
    dVar21 = pdRam00000001e0184ac8[2];
    dStack_150 = dVar19;
    uStack_148 = dVar22;
    dStack_140 = dVar21;
    dStack_138 = dVar23;
    iVar4 = func_0x0001901022d0(param_4,&dStack_150);
    if (iVar4 != 0) {
      func_0x00018b11a5a8();
      uVar9 = func_0x000190108df0();
      iVar5 = func_0x0001900f60d0(uVar9,0x10);
      if (iVar5 != 0) {
        uStack_180 = CONCAT44(uVar7,(int)_UNK_18b825268);
        uStack_178 = 0x400;
        uStack_176 = (undefined2)iVar4;
        uStack_174 = (undefined2)((uint)iVar4 >> 0x10);
        func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                            "_NSCGSDisplayGetCGBounds: error getting bounds for display %d: %d",
                            &uStack_180,0xe);
      }
      func_0x000190108fb0(uVar9);
      dStack_150 = dVar19;
      uStack_148 = dVar22;
      dStack_140 = dVar21;
      dStack_138 = dVar23;
    }
    *(double *)(uVar8 + 0x60) = dStack_150;
    *(double *)(uVar8 + 0x68) = param_1 - (uStack_148 + dStack_138);
    *(double *)(uVar8 + 0x78) = dStack_138;
    *(double *)(uVar8 + 0x70) = dStack_140;
    uStack_180 = 0;
    dVar19 = dStack_140;
    iVar4 = func_0x000190102040(param_4,&uStack_180);
    if ((iVar4 == 0) && (uStack_180 != 0)) {
      uVar10 = func_0x0001900ffc60(0);
      auVar24 = func_0x000190108d60(uRam00000001e0191b98);
      uVar9 = func_0x00019005c7d0(auVar24._0_8_,auVar24._8_8_,uVar10);
      func_0x0001900f4380(uStack_180);
      func_0x000190108fb0(uVar10);
    }
    else {
      func_0x00018b11a5a8();
      uVar9 = func_0x000190108df0();
      iVar5 = func_0x0001900f60d0(uVar9,0x10);
      if (iVar5 != 0) {
        dStack_150 = (double)CONCAT44(uVar7,(int)_UNK_18b825268);
        uStack_148._0_6_ = CONCAT42(iVar4,0x400);
        func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                            "_NSCGSDisplayCopyUUID: error getting UUID for display %d: %d",
                            &dStack_150,0xe);
      }
      func_0x000190108fb0(uVar9);
      if (uStack_180 != 0) {
        func_0x0001900f4380();
      }
      uVar9 = 0;
    }
    uVar10 = *(undefined8 *)(uVar8 + 0x30);
    *(undefined8 *)(uVar8 + 0x30) = uVar9;
    func_0x000190108fb0(uVar10);
    pdVar17 = pdRam00000001e0184ad8;
    uStack_148 = pdRam00000001e0184ad8[1];
    dStack_150 = *pdRam00000001e0184ad8;
    dStack_138 = pdRam00000001e0184ad8[3];
    dStack_140 = pdRam00000001e0184ad8[2];
    iVar4 = func_0x000190105cd0(param_4,&dStack_150);
    if ((iVar4 == 0) &&
       ((dStack_140 != *pdRam00000001e0184af0 || (dStack_138 != pdRam00000001e0184af0[1])))) {
      dVar23 = param_1 - (dStack_138 + uStack_148);
      pdVar17 = &dStack_150;
      dVar22 = dStack_138;
      dVar21 = dStack_140;
    }
    else {
      dVar23 = pdVar17[1];
      dVar22 = pdVar17[3];
      dVar21 = pdVar17[2];
    }
    dVar20 = *pdVar17;
    *(double *)(uVar8 + 0x80) = dVar20;
    *(double *)(uVar8 + 0x90) = dVar21;
    *(double *)(uVar8 + 0x88) = dVar23;
    *(double *)(uVar8 + 0x98) = dVar22;
    dStack_150 = (double)((ulong)dStack_150 & 0xffffffff00000000);
    iVar4 = func_0x000190105cf0(param_4,&dStack_150);
    uVar9 = NEON_ucvtf((ulong)dStack_150 & 0xffffffff);
    uVar10 = 0;
    if (iVar4 != 0) {
      uVar9 = 0;
    }
    *(undefined8 *)(uVar8 + 0x20) = uVar9;
    uVar9 = func_0x000190105c50(param_4);
    *(undefined8 *)(uVar8 + 0x40) = uVar9;
    uStack_180 = param_4 << 0x20;
    uStack_178 = 0;
    uStack_176 = 0;
    iVar4 = func_0x0001901022a0(param_4,&uStack_178);
    if (iVar4 == 0) {
      uStack_180 = CONCAT71(uStack_180._1_7_,1);
    }
    else {
      func_0x00018b11a5a8();
      uVar9 = func_0x000190108df0();
      iVar5 = func_0x0001900f60d0(uVar9,0x10);
      if (iVar5 != 0) {
        dStack_150 = (double)CONCAT44(uVar7,(int)_UNK_18b825268);
        uStack_148._0_6_ = CONCAT42(iVar4,0x400);
        func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                            "_NSCGSDisplayGetCurrentMode: error getting current mode for display %d: %d"
                            ,&dStack_150,0xe);
      }
      func_0x000190108fb0(uVar9);
    }
    uVar2 = uStack_176;
    uVar1 = uStack_178;
    uVar15 = uStack_180;
    dVar22 = 1.0;
    if ((uStack_180 & 1) != 0) {
      fStack_80 = 0.0;
      uStack_98 = 0;
      uStack_a0 = 0;
      uStack_88 = 0;
      uStack_90 = 0;
      uStack_b8 = 0;
      uStack_c0 = 0;
      uStack_a8 = 0;
      uStack_b0 = 0;
      uStack_d8 = 0;
      uStack_e0 = 0;
      uStack_c8 = 0;
      uStack_d0 = 0;
      uStack_f8 = 0;
      uStack_100 = 0;
      uStack_e8 = 0;
      uStack_f0 = 0;
      uStack_118 = 0;
      uStack_120 = 0;
      uStack_108 = 0;
      uStack_110 = 0;
      dStack_138 = 0.0;
      dStack_140 = 0.0;
      uStack_128 = 0;
      uStack_130 = 0;
      uStack_148 = 0.0;
      dStack_150 = 0.0;
      iVar4 = func_0x000190102300(uStack_180 >> 0x20,CONCAT22(uStack_176,uStack_178),&dStack_150,
                                  0xd4);
      if (iVar4 == 0) {
        dVar22 = (double)fStack_80;
      }
      else {
        func_0x00018b11a5a8();
        uVar9 = func_0x000190108df0();
        iVar5 = func_0x0001900f60d0(uVar9,0x10);
        if (iVar5 != 0) {
          uStack_180 = CONCAT44((int)(uVar15 >> 0x20),(int)_UNK_18b825630);
          uStack_178 = 0x400;
          uStack_176 = uVar1;
          uStack_174 = uVar2;
          uStack_172 = 0x400;
          iStack_170 = iVar4;
          func_0x0001900f5b80(&MACH_HEADER,uVar9,0x10,
                              "_NSCGSDisplayGetBackingPixelsPerPoint: error getting mode description for display %d mode %d: %d"
                              ,&uStack_180,0x14);
        }
        func_0x000190108fb0(uVar9);
      }
    }
    *(double *)(uVar8 + 0x18) = dVar22;
    dVar21 = *(double *)(uVar8 + 0x70);
    dVar23 = *(double *)(uVar8 + 0x78);
    lVar11 = func_0x000190100c90(param_4,0);
    dVar21 = dVar22 * dVar21;
    dVar22 = dVar22 * dVar23;
    if (lVar11 != 0) {
      lVar12 = func_0x0001900f4110(lVar11);
      if (0 < lVar12) {
        lVar18 = 0;
        do {
          uVar9 = func_0x0001900f4130(lVar11,lVar18);
          uVar6 = func_0x000190100dd0();
          if ((uVar6 >> 0x19 & 1) != 0) {
            uVar15 = func_0x000190100df0(uVar9);
            uVar13 = func_0x000190100de0(uVar9);
            dVar21 = (double)uVar15;
            dVar22 = (double)uVar13;
            break;
          }
          lVar18 = lVar18 + 1;
        } while (lVar12 != lVar18);
      }
      func_0x0001900f4380(lVar11);
    }
    *(double *)(uVar8 + 0x50) = dVar21;
    *(double *)(uVar8 + 0x58) = dVar22;
    if (__MergedGlobals == '\x01') {
      dVar22 = dRam00000001ed9cd640;
    }
    else {
      dVar22 = (double)func_0x00018a422b28(0,0x1e28f28d8,0x1ed9cd640,&__MergedGlobals,0);
    }
    if (dVar22 == 0.0) {
      uStack_158 = 0;
      dStack_150 = 0.0;
      uStack_180 = 0;
      uStack_160 = 0;
      if (lRam00000001ed9cd660 != -1) {
        func_0x000190108510(0x1ed9cd660,&___block_literal_global_112);
      }
      if (pcRam00000001ed9cd658 == (code *)0x0) {
        dVar22 = 0.0;
      }
      else {
        iVar4 = (*pcRam00000001ed9cd658)(param_4,&dStack_150,&uStack_180,&uStack_158,&uStack_160);
        dVar22 = (double)(long)dStack_150;
        uVar10 = 0;
        if (iVar4 != 0) {
          dVar22 = 0.0;
        }
      }
    }
    *(double *)(uVar8 + 0x28) = dVar22;
    if (lRam00000001ed9cd670 != -1) {
      func_0x000190108510(0x1ed9cd670,&___block_literal_global_115);
    }
    if (pcRam00000001ed9cd668 == (code *)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*pcRam00000001ed9cd668)(param_4);
    }
    *(undefined1 *)(uVar8 + 8) = uVar3;
    uVar9 = func_0x00018b0b05a4(param_1,param_4,4);
    *(undefined8 *)(uVar8 + 0xa0) = uVar9;
    *(undefined8 *)(uVar8 + 0xa8) = uVar10;
    *(double *)(uVar8 + 0xb0) = dVar20;
    *(double *)(uVar8 + 0xb8) = dVar19;
    uVar9 = func_0x00018b0b05a4(param_1,param_4,3);
    *(undefined8 *)(uVar8 + 0xc0) = uVar9;
    *(undefined8 *)(uVar8 + 200) = uVar10;
    *(double *)(uVar8 + 0xd0) = dVar20;
    *(double *)(uVar8 + 0xd8) = dVar19;
    uVar9 = func_0x00018b0b05a4(param_1,param_4,6);
    *(undefined8 *)(uVar8 + 0xe0) = uVar9;
    *(undefined8 *)(uVar8 + 0xe8) = uVar10;
    *(double *)(uVar8 + 0xf0) = dVar20;
    *(double *)(uVar8 + 0xf8) = dVar19;
    auVar24 = func_0x000190102030(param_4);
    uVar10 = auVar24._0_8_;
    func_0x000190066c50(uVar10,auVar24._8_8_,0x1e28f2918);
    uVar14 = func_0x000190108df0();
    uVar9 = func_0x000190108f50(uRam00000001e0191908);
    uVar15 = func_0x000190108f60(uVar14,uVar9);
    uVar9 = uVar14;
    if ((uVar15 & 1) == 0) {
      uVar9 = 0;
    }
    lVar11 = func_0x000190108fc0(uVar9);
    func_0x000190108fb0(uVar14);
    if (lVar11 == 0) {
      uVar15 = 0xffffffffffffffff;
    }
    else {
      uVar15 = func_0x00019005d910(uVar14);
      if (3 < uVar15) {
        uVar15 = 0xffffffffffffffff;
      }
    }
    func_0x000190108fb0(lVar11);
    *(ulong *)(uVar8 + 0x48) = uVar15;
    func_0x000190066c50(uVar10,extraout_x1,0x1e28f2938);
    uVar14 = func_0x000190108df0();
    uVar9 = func_0x000190108f50(uRam00000001e0191908);
    uVar15 = func_0x000190108f60(uVar14,uVar9);
    uVar9 = uVar14;
    if ((uVar15 & 1) == 0) {
      uVar9 = 0;
    }
    lVar11 = func_0x000190108fc0(uVar9);
    func_0x000190108fb0(uVar14);
    if (lVar11 == 0) {
      uVar7 = 0;
    }
    else {
      uVar7 = func_0x00019008ba30(uVar14);
    }
    func_0x000190108fb0(lVar11);
    *(undefined4 *)(uVar8 + 0x14) = uVar7;
    func_0x000190066c50(uVar10,extraout_x1_00,0x1e28f2958);
    unaff_x22 = func_0x000190108df0();
    uVar9 = func_0x000190108f50(uRam00000001e0191908);
    uVar15 = func_0x000190108f60(unaff_x22,uVar9);
    uVar9 = unaff_x22;
    if ((uVar15 & 1) == 0) {
      uVar9 = 0;
    }
    lVar11 = func_0x000190108fc0(uVar9);
    func_0x000190108fb0(unaff_x22);
    if (lVar11 == 0) {
      unaff_x23 = 0;
    }
    else {
      unaff_x23 = func_0x000190045800(unaff_x22);
    }
    func_0x000190108fb0(lVar11);
    *(char *)(uVar8 + 9) = (char)unaff_x23;
    func_0x000190108fb0(uVar10);
  }
  if (*plRam00000001e01eb5c8 == lStack_78) {
    return uVar8;
  }
  uVar9 = func_0x0001900f5ad0();
  func_0x000190108fb0(unaff_x23);
  func_0x000190108fb0(unaff_x22);
  func_0x000190108fb0(uVar8);
  func_0x0001900f44f0(uVar9);
  iVar4 = func_0x000190107120(0x4042000000000000,0x1e28b8398,10);
  if (iVar4 == 0) {
    iVar4 = func_0x000190107120(0xbff0000000000000,0x1e28b83b8,10);
    uVar8 = (ulong)(iVar4 != 0);
  }
  else {
    uVar8 = 1;
  }
  return uVar8;
}

