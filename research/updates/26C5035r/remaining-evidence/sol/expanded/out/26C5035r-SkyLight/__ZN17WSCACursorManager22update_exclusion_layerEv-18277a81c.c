
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __ZN17WSCACursorManager22update_exclusion_layerEv
                (undefined1 param_1 [16],double param_2,double param_3,double param_4)

{
  undefined8 uVar1;
  code *pcVar2;
  long lVar3;
  ulong uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  int extraout_w1;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 extraout_x1_03;
  undefined8 extraout_x1_04;
  undefined8 extraout_x1_05;
  undefined8 extraout_x1_06;
  undefined8 extraout_x1_07;
  undefined8 extraout_x1_08;
  undefined8 extraout_x1_09;
  undefined8 extraout_x1_10;
  undefined8 extraout_x1_11;
  undefined8 extraout_x1_12;
  cfstringStruct *pcVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  ulong unaff_x30;
  float fVar12;
  double extraout_d0;
  double dVar13;
  double dVar14;
  double dVar15;
  double dVar16;
  float fVar17;
  double dVar18;
  double dVar19;
  double dVar20;
  undefined8 uVar21;
  double dVar22;
  double dVar23;
  undefined1 auVar24 [16];
  double adStack_21d0 [4];
  undefined8 uStack_21b0;
  undefined8 uStack_21a8;
  undefined8 uStack_21a0;
  undefined8 uStack_2198;
  undefined8 uStack_2190;
  undefined8 uStack_2188;
  undefined8 uStack_2180;
  double dStack_2178;
  double dStack_2170;
  double dStack_2168;
  double dStack_2160;
  double dStack_2158;
  double dStack_2150;
  double dStack_2148;
  long lStack_2138;
  long local_2098;
  long lStack_2090;
  long local_2088;
  long lStack_2080;
  undefined1 *local_2078;
  undefined1 *puStack_2070;
  undefined1 *local_2068;
  long *plStack_2060;
  long local_2058 [255];
  ulong local_1860;
  undefined1 auStack_1858 [2048];
  undefined1 auStack_1058 [2048];
  undefined1 auStack_858 [2048];
  long local_58;
  
  lVar3 = (*_DAT_1e2111118)();
  local_58 = *_DAT_1e01cbd68;
  lVar9 = *(long *)(lVar3 + 0x110);
  if (__ZN7cgdebugL26enable_gain_map_exclusionsE == '\x01') {
    if (*_DAT_1e01cbd68 == local_58) {
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18277a8c0);
        (*pcVar2)();
      }
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
    goto LAB_18277ac64;
  }
  if (lVar9 == 0) {
    lVar9 = func_0x0001880802a0(&cfstringStruct_1e22514b0);
    uVar4 = 0;
    if (lVar9 == 0) {
LAB_18277aadc:
      *(undefined8 *)(lVar3 + 0x110) = 0;
    }
    else {
      func_0x00018801a230();
      lVar9 = func_0x00018806eae0();
      uVar4 = func_0x00018806eaa0(lVar9,0x1f58a42c7);
      if ((((uVar4 & 1) == 0) || (uVar4 = func_0x00018806eaa0(lVar9,0x1f58a3d82), (uVar4 & 1) == 0))
         || (uVar4 = func_0x00018806eaa0(lVar9,0x1f58a42af), (uVar4 & 1) == 0)) {
        uVar4 = func_0x00018806ead0(lVar9);
        goto LAB_18277aadc;
      }
      __ZL10init_layerP7CALayer(lVar9);
      func_0x000188014610(lVar9,extraout_x1_02,&cfstringStruct_1e22513f0);
      func_0x00018801c150(lVar9,extraout_x1_03,&cfstringStruct_1e2251430);
      uVar4 = func_0x00018801bad0(DAT_182c554f0,lVar9);
      *(long *)(lVar3 + 0x110) = lVar9;
      if (lVar9 != 0) goto LAB_18277a8cc;
    }
    if (*_DAT_1e01cbd68 == local_58) {
      return uVar4;
    }
    goto LAB_18277ac64;
  }
LAB_18277a8cc:
  auVar24 = func_0x00018801d4d0(lVar9);
  if (auVar24._0_8_ == 0) {
    func_0x000188017ba0(*(undefined8 *)(lVar3 + 8),auVar24._8_8_,*(undefined8 *)(lVar3 + 0x110));
  }
  func_0x0001880180f0(*(undefined8 *)(lVar3 + 8));
  func_0x00018801bb50(*(undefined8 *)(lVar3 + 0x110));
  auVar24 = func_0x000188018590(*(undefined8 *)(lVar3 + 8));
  func_0x00018801bd30(*(undefined8 *)(lVar3 + 0x110),auVar24._8_8_,auVar24._0_8_);
  func_0x00018801bd80((double)*(float *)(lVar3 + 0x3c),*(undefined8 *)(lVar3 + 0x110));
  func_0x00018801bd50(*(undefined8 *)(lVar3 + 0x110),extraout_x1,*_DAT_1e017a888);
  func_0x00018801bd40(*(undefined8 *)(lVar3 + 0x110));
  uVar21 = extraout_x1_00;
  if ((__ZN7cgdebugL37cursor_transparency_histogram_enabledE & 1) == 0) {
    if ((*(int *)(lVar3 + 0x78) != 0) && (*(int *)(lVar3 + 0x78) == *(int *)(lVar3 + 0x40))) {
      if ((*(byte *)(lVar3 + 0x7c) & 1) != 0) goto LAB_18277aa58;
      goto LAB_18277a940;
    }
    *(undefined1 *)(lVar3 + 0x7c) = 0;
    *(int *)(lVar3 + 0x78) = *(int *)(lVar3 + 0x40);
    lVar9 = *(long *)(lVar3 + 0x50);
    if (lVar9 == 0) goto LAB_18277a940;
    if (*(long *)(lVar9 + 0x48) != 0) {
      auVar24 = func_0x000188073dd0(*(long *)(lVar9 + 0x48),&cfstringStruct_1e2251490,1);
      uVar21 = auVar24._8_8_;
      if (auVar24._0_8_ != -1) goto LAB_18277a940;
    }
    lVar10 = *(long *)(lVar9 + 0x38);
    pcVar8 = &cfstringStruct_1e2251430;
    if ((lVar10 != 0) && (lVar11 = *(long *)(lVar9 + 0x40), lVar11 != 0)) {
      lStack_2080 = lVar10 * 4;
      if ((*(ulong *)(lVar9 + 0x30) == 0) ||
         (uVar4 = *(ulong *)(lVar3 + 0x48), *(ulong *)(lVar9 + 0x30) <= uVar4)) {
        uVar4 = 0;
      }
      local_2098 = lVar9 + 100 + lStack_2080 * lVar11 * uVar4;
      lStack_2090 = lVar11;
      local_2088 = lVar10;
      func_0x00018806c2f0(auStack_858,0x800,&cfstringStruct_1e2251430);
      func_0x00018806c2f0(auStack_1058,0x800);
      func_0x00018806c2f0(auStack_1858,0x800);
      func_0x00018806c2f0(local_2058,0x800);
      local_2078 = auStack_858;
      puStack_2070 = auStack_1058;
      local_2068 = auStack_1858;
      plStack_2060 = local_2058;
      auVar24 = func_0x0001880812e0(&local_2098,&local_2078,0);
      uVar21 = auVar24._8_8_;
      if ((auVar24._0_8_ != 0) || (lVar11 * lVar10 == 0)) goto LAB_18277a940;
      uVar4 = lVar11 * lVar10 - local_2058[0];
      if (uVar4 == 0) {
        *(undefined1 *)(lVar3 + 0x7c) = 1;
      }
      else {
        fVar12 = (float)local_1860 / (float)uVar4;
        fVar17 = __ZN7cgdebugL32cursor_opaque_threshold_overrideE_0;
        if (__ZN7cgdebugL32cursor_opaque_threshold_overrideE_1 == '\0') {
          fVar17 = DAT_182c57a68;
        }
        *(bool *)(lVar3 + 0x7c) = fVar17 > fVar12 || fVar12 == fVar17;
        if (fVar17 <= fVar12 && fVar12 != fVar17) goto LAB_18277a940;
      }
LAB_18277aa58:
      pcVar8 = &cfstringStruct_1e2251410;
    }
  }
  else {
LAB_18277a940:
    pcVar8 = &cfstringStruct_1e2251430;
  }
  func_0x0001880151f0(*(undefined8 *)(lVar3 + 0x110),uVar21,pcVar8,&cfstringStruct_1e2251450);
  uVar21 = *(undefined8 *)(lVar3 + 0x110);
  auVar24 = func_0x000188010760(_DAT_1e0171d00,extraout_x1_01,*(undefined4 *)(lVar3 + 0x40));
  func_0x0001880151f0(uVar21,auVar24._8_8_,auVar24._0_8_,&cfstringStruct_1e2251470);
  if (__ZN7cgdebugL25color_gain_map_exclusionsE == '\x01') {
    uVar21 = 0x3ff0000000000000;
    param_4 = 0.5;
  }
  else {
    uVar21 = 0;
    param_4 = 0.0;
  }
  param_3 = 0.0;
  param_2 = 0.0;
  auVar24 = func_0x00018807e610(uVar21);
  func_0x00018801bab0(*(undefined8 *)(lVar3 + 0x110),auVar24._8_8_,auVar24._0_8_);
  if (*_DAT_1e01cbd68 == local_58) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18277aad0);
      (*pcVar2)();
    }
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
LAB_18277ac64:
  lVar3 = func_0x00018806c140();
  lStack_2138 = *_DAT_1e01cbd68;
  uVar4 = 0;
  if (lVar3 != 0) {
    dVar18 = 0.0;
    uVar21 = __ZN7cgdebugL39cursor_animation_spring_bounce_overrideE_0;
    if (__ZN7cgdebugL39cursor_animation_spring_bounce_overrideE_1 == '\0') {
      uVar21 = 0;
    }
    func_0x0001880180f0();
    dVar13 = (double)func_0x0001880185a0(lVar3);
    dVar14 = (double)func_0x000188017cb0(lVar3);
    dVar16 = dVar18;
    dVar15 = (double)func_0x0001880115f0(lVar3);
    dStack_2178 = dVar13 * param_4;
    uStack_2198 = 0;
    uStack_2190 = 0;
    uStack_21a8 = 0;
    uStack_21a0 = 0x3ff0000000000000;
    uStack_2180 = _UNK_182c56c58;
    uStack_2188 = _DAT_182c56c50;
    adStack_21d0[0] = 1.0 / (dVar13 * param_3);
    adStack_21d0[3] = 1.0 / dStack_2178;
    adStack_21d0[1] = 0.0;
    adStack_21d0[2] = 0.0;
    uStack_21b0 = 0;
    func_0x00018807e420(&dStack_2170,&uStack_21a0,adStack_21d0);
    dVar19 = dStack_2150 + dStack_2160 * param_2 + dStack_2170 * extraout_d0;
    dVar20 = dStack_2148 + dStack_2158 * param_2 + dStack_2168 * extraout_d0;
    dVar22 = dVar15 + param_3 * (dVar19 - dVar14);
    dVar23 = dVar16 + param_4 * (dVar20 - dVar18);
    func_0x000188014960(dVar22,dVar23,lVar3);
    dVar13 = dVar20;
    func_0x00018801ba40(dVar19,dVar20,lVar3);
    if (extraout_w1 == 0) {
      lVar9 = func_0x00018801ae70(lVar3);
      if (lVar9 != 0) {
        dVar14 = (double)func_0x000188017cb0();
        dVar16 = dVar13;
        dVar15 = (double)func_0x0001880115f0(lVar9);
        dVar18 = dVar13;
      }
      uVar5 = func_0x000188016ea0(dVar14,dVar18,_DAT_1e01720b0);
      uVar6 = func_0x000188016ea0(dVar19,dVar20,_DAT_1e01720b0);
      func_0x000188076e30(_DAT_1e0179ef8);
      uVar1 = DAT_182c55780;
      auVar24 = func_0x0001880199d0(DAT_182c55780,uVar21);
      uVar7 = auVar24._0_8_;
      func_0x00018801c4c0(uVar7,auVar24._8_8_,&cfstringStruct_1e22513b0);
      func_0x00018801c2b0(uVar7,extraout_x1_06,uVar5);
      func_0x00018801cdb0(uVar7,extraout_x1_07,uVar6);
      uVar5 = func_0x000188016ea0(dVar15,dVar16,_DAT_1e01720b0);
      uVar6 = func_0x000188016ea0(dVar22,dVar23,_DAT_1e01720b0);
      func_0x000188076e30(_DAT_1e0179ef8);
      auVar24 = func_0x0001880199d0(uVar1,uVar21);
      uVar21 = auVar24._0_8_;
      func_0x00018801c4c0(uVar21,auVar24._8_8_,&cfstringStruct_1e22513d0);
      func_0x00018801c2b0(uVar21,extraout_x1_08,uVar5);
      func_0x00018801cdb0(uVar21,extraout_x1_09,uVar6);
      func_0x000188017a90(lVar3,extraout_x1_10,uVar7,&cfstringStruct_1e22513b0);
      func_0x000188017a90(lVar3,extraout_x1_11,uVar21,&cfstringStruct_1e22513d0);
      func_0x00018806ead0(uVar7);
      uVar4 = func_0x00018806ead0(uVar21);
    }
    else {
      func_0x00018801b310(lVar3,extraout_x1_04,&cfstringStruct_1e22513b0);
      uVar4 = func_0x00018801b310(lVar3,extraout_x1_05,&cfstringStruct_1e22513d0);
    }
  }
  if (*_DAT_1e01cbd68 == lStack_2138) {
    return uVar4;
  }
  auVar24 = func_0x00018806c140();
  lVar3 = func_0x000188017cc0(auVar24._0_8_,auVar24._8_8_,&cfstringStruct_1e2251370);
  if (lVar3 != 0) {
    func_0x00018807da30();
    dVar18 = (double)func_0x000188018680(auVar24._0_8_,extraout_x1_12,0);
    dVar16 = (double)func_0x000188018020(lVar3);
    *auVar24._8_8_ = dVar18 - dVar16;
  }
  return (ulong)(lVar3 != 0);
}

