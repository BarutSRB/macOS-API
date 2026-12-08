
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001827cc56c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _window_list_set_locked_bounds
                (ulong param_1,long param_2,int *param_3,int *param_4,int param_5,undefined8 param_6
                )

{
  long lVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  double dVar7;
  undefined1 auVar8 [16];
  bool bVar9;
  bool bVar10;
  bool bVar11;
  uint uVar12;
  int iVar13;
  long lVar14;
  ulong uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  int *extraout_x1;
  int *piVar19;
  int *piVar20;
  double dVar21;
  ulong unaff_x19;
  undefined8 unaff_x20;
  long lVar22;
  ulong uVar23;
  long lVar24;
  double dVar25;
  double dVar26;
  double dVar27;
  double dVar28;
  double dVar29;
  double dVar30;
  double dVar31;
  double dVar32;
  undefined1 auVar33 [16];
  double dVar34;
  double dVar35;
  double dVar36;
  double dVar37;
  undefined1 auVar38 [16];
  double dVar41;
  undefined1 auVar39 [16];
  undefined1 auVar40 [16];
  double dVar42;
  undefined1 auVar43 [16];
  double dVar44;
  undefined1 auVar45 [16];
  undefined8 uStack_730;
  undefined8 uStack_728;
  undefined8 uStack_720;
  undefined8 uStack_718;
  undefined8 uStack_710;
  undefined8 uStack_708;
  double dStack_700;
  double dStack_6f8;
  double dStack_6f0;
  double dStack_6e8;
  double dStack_6e0;
  double dStack_6d8;
  double dStack_6d0;
  double dStack_6c8;
  double dStack_6c0;
  double dStack_6b8;
  double dStack_6b0;
  double dStack_6a8;
  double dStack_6a0;
  double dStack_698;
  double dStack_690;
  undefined8 uStack_688;
  undefined8 uStack_680;
  double dStack_678;
  double dStack_670;
  double dStack_668;
  double dStack_660;
  double dStack_658;
  double dStack_650;
  double dStack_648;
  double dStack_640;
  double dStack_638;
  double dStack_630;
  double dStack_628;
  double dStack_620;
  double dStack_618;
  double dStack_610;
  double dStack_608;
  long lStack_278;
  ulong uStack_200;
  long lStack_1f8;
  long *plStack_1f0;
  code *pcStack_1e8;
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  undefined1 auStack_1c0 [16];
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined8 uStack_138;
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
  long lStack_d8;
  undefined8 uStack_d0;
  ulong uStack_c8;
  long lStack_c0;
  code *pcStack_b8;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined *puStack_90;
  int *local_88;
  ulong uStack_80;
  undefined4 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined4 local_60;
  undefined4 uStack_5c;
  undefined8 local_58;
  
  local_58 = *_DAT_1e01cc7f0;
  uVar15 = param_1;
  piVar20 = param_4;
  uStack_c8 = unaff_x19;
  uStack_d0 = unaff_x20;
  if ((((param_5 == (int)param_3) && (param_4 != (int *)0x0)) && (param_2 != 0)) &&
     (((int)param_3 != 0 && (param_5 != 0)))) {
    lVar22 = 0;
    uVar23 = (ulong)param_3 & 0xffffffff;
    local_68 = 0;
    uVar15 = uVar23;
    if (0x7fff < uVar23) {
      uVar15 = 0x8000;
    }
    local_70 = 0;
    _local_60 = CONCAT44(0xaaaaaaaa,(int)uVar15);
    lVar24 = **(long **)(*(long *)(___sessionControlRef + 0x20) + 0x100);
    do {
      lVar14 = __ZL12window_by_idj(*(undefined4 *)(param_2 + lVar22 * 4));
      lVar1 = 0;
      if (lVar14 != lVar24 || param_1 == 0) {
        lVar1 = lVar14;
      }
      _CGXWindowArrayAppend(&local_70,lVar1);
      lVar22 = lVar22 + 1;
      uVar23 = uVar23 - 1;
    } while (uVar23 != 0);
    local_a8 = _DAT_1e01cc7d0;
    local_a0 = DAT_182c2b0f8;
    local_98 = 0x1827cd4f8;
    puStack_90 = &___block_descriptor_tmp_17;
    local_78 = (undefined4)param_6;
    param_3 = (int *)&local_a8;
    local_88 = param_4;
    uStack_80 = param_1;
    _accumulate_window_display_updates(param_1,&local_70);
    uVar15 = func_0x00018806c3d0(local_70);
    uStack_c8 = param_1;
    uStack_d0 = param_6;
  }
  if (*_DAT_1e01cc7f0 == local_58) {
    return uVar15;
  }
  uVar16 = func_0x00018806c140();
  pcStack_b8 = _CGXIsTransformedWindow;
  lStack_d8 = *_DAT_1e01cc7f0;
  lStack_c0 = (long)register0x00000008 + -0x10;
  uVar15 = _WSWindowHasMesh();
  if ((uVar15 & 1) == 0) {
    _WSWindowGetTransform(&uStack_1e0,uVar16);
    uStack_180 = 0;
    uStack_178 = 0;
    uStack_170 = 0;
    uStack_118 = uStack_198;
    uStack_120 = uStack_1a0;
    uStack_108 = uStack_188;
    uStack_110 = uStack_190;
    uStack_f8 = 0;
    uStack_100 = 0;
    uStack_e8 = uStack_168;
    uStack_f0 = 0;
    uStack_158 = uStack_1d8;
    uStack_160 = uStack_1e0;
    uStack_148 = uStack_1c8;
    uStack_150 = uStack_1d0;
    uStack_138 = auStack_1c0._8_8_;
    uStack_140 = auStack_1c0._0_8_;
    uStack_128 = uStack_1a8;
    uStack_130 = uStack_1b0;
    uVar12 = func_0x00018807e200(&uStack_160);
    uVar15 = (ulong)(uVar12 ^ 1);
  }
  else {
    uVar15 = 1;
  }
  if (*_DAT_1e01cc7f0 == lStack_d8) {
    return uVar15;
  }
  uVar15 = func_0x00018806c140(uVar15);
  pcStack_1e8 = _create_transform_placement_string_for_value;
  lStack_1f8 = *_DAT_1e01cc7f0;
  iVar13 = (int)uVar15;
  plStack_1f0 = &lStack_c0;
  if (iVar13 < 0x1ffffffd) {
    if (iVar13 < 0x10000010) {
      if (iVar13 == -0x7fffff00) {
        lVar22 = *_DAT_1e01cc7f0;
      }
      else if (iVar13 == 0) {
        lVar22 = *_DAT_1e01cc7f0;
      }
      else {
        if (iVar13 != 0x10000000) goto LAB_1827cc574;
        lVar22 = *_DAT_1e01cc7f0;
      }
    }
    else if (iVar13 == 0x10000010) {
      lVar22 = *_DAT_1e01cc7f0;
    }
    else if (iVar13 == 0x1ffffff0) {
      lVar22 = *_DAT_1e01cc7f0;
    }
    else {
      if (iVar13 != 0x1ffffff1) goto LAB_1827cc574;
      lVar22 = *_DAT_1e01cc7f0;
    }
  }
  else if (iVar13 < 0x20000000) {
    if (iVar13 == 0x1ffffffd) {
      lVar22 = *_DAT_1e01cc7f0;
    }
    else if (iVar13 == 0x1ffffffe) {
      lVar22 = *_DAT_1e01cc7f0;
    }
    else {
      if (iVar13 != 0x1fffffff) goto LAB_1827cc574;
      lVar22 = *_DAT_1e01cc7f0;
    }
  }
  else if (iVar13 < 0x7ffffeff) {
    if (iVar13 == 0x20000000) {
      lVar22 = *_DAT_1e01cc7f0;
    }
    else {
      if (iVar13 != 0x30000000) {
LAB_1827cc574:
        uStack_200 = 0;
        func_0x00018806c2b0(&uStack_200,"Unknown (0x%x, %d)");
        uVar15 = uStack_200;
        if (*_DAT_1e01cc7f0 == lStack_1f8) {
          return uStack_200;
        }
        goto LAB_1827cc5b4;
      }
      lVar22 = *_DAT_1e01cc7f0;
    }
  }
  else if (iVar13 == 0x7ffffeff) {
    lVar22 = *_DAT_1e01cc7f0;
  }
  else {
    if (iVar13 != 0x7fffff00) goto LAB_1827cc574;
    lVar22 = *_DAT_1e01cc7f0;
  }
  if (lVar22 == lStack_1f8) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
LAB_1827cc5b4:
  auVar45 = func_0x00018806c140(uVar15);
  auVar45._8_8_ = auVar45._8_8_;
  uVar16 = auVar45._0_8_;
  lStack_278 = *_DAT_1e01cc7f0;
  dStack_640 = auVar45._8_8_[8];
  dStack_638 = auVar45._8_8_[9];
  dStack_628 = auVar45._8_8_[0xb];
  dStack_630 = auVar45._8_8_[10];
  dStack_620 = auVar45._8_8_[0xc];
  dStack_618 = auVar45._8_8_[0xd];
  dStack_608 = auVar45._8_8_[0xf];
  dStack_610 = auVar45._8_8_[0xe];
  uStack_680 = *auVar45._8_8_;
  dStack_678 = auVar45._8_8_[1];
  dStack_668 = auVar45._8_8_[3];
  dStack_670 = auVar45._8_8_[2];
  dStack_648 = auVar45._8_8_[7];
  dStack_650 = auVar45._8_8_[6];
  dStack_658 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),8);
  dStack_660 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),0);
  piVar19 = param_3;
  iVar13 = func_0x00018807e200(&uStack_680);
  if (iVar13 == 0) {
    dVar25 = *auVar45._8_8_;
    dVar4 = auVar45._8_8_[4];
    dVar2 = *(double *)*(undefined1 (*) [16])(auVar45._8_8_ + 3);
    auVar43 = *(undefined1 (*) [16])(auVar45._8_8_ + 3);
    dVar36 = auVar45._8_8_[2];
    dVar35 = auVar45._8_8_[1];
    dVar26 = auVar45._8_8_[5];
    dVar6 = *(double *)*(undefined1 (*) [16])(auVar45._8_8_ + 6);
    dVar7 = auVar45._8_8_[7];
    auVar45 = *(undefined1 (*) [16])(auVar45._8_8_ + 6);
    dVar27 = auVar45._8_8_[8];
    dVar28 = auVar45._8_8_[9];
    dVar29 = auVar45._8_8_[10];
    dVar30 = auVar45._8_8_[0xb];
    dVar5 = auVar45._8_8_[0xd];
    dVar3 = *(double *)*(undefined1 (*) [16])(auVar45._8_8_ + 0xc);
    auVar8 = *(undefined1 (*) [16])(auVar45._8_8_ + 0xc);
    dVar31 = auVar45._8_8_[0xe];
    dVar32 = auVar45._8_8_[0xf];
    func_0x00018806c570((long)&uStack_680 + 1,0xaa,0x3ff);
    uStack_680 = (double)((ulong)uStack_680 & 0xffffffffffffff00);
    dStack_6b8 = auVar45._8_8_[9];
    dStack_6c0 = auVar45._8_8_[8];
    dStack_6a8 = auVar45._8_8_[0xb];
    dStack_6b0 = auVar45._8_8_[10];
    dStack_6a0 = auVar45._8_8_[0xc];
    dStack_698 = auVar45._8_8_[0xd];
    uStack_688 = auVar45._8_8_[0xf];
    dStack_690 = auVar45._8_8_[0xe];
    dStack_700 = *auVar45._8_8_;
    dStack_6f8 = auVar45._8_8_[1];
    dStack_6e8 = auVar45._8_8_[3];
    dStack_6f0 = auVar45._8_8_[2];
    dStack_6c8 = auVar45._8_8_[7];
    dStack_6d0 = auVar45._8_8_[6];
    dStack_6d8 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),8);
    dStack_6e0 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),0);
    iVar13 = func_0x00018807e1f0(&dStack_700);
    if (iVar13 != 0) {
      func_0x000188075ce0(&uStack_680,"affine ",0x400,0x400);
    }
    dVar21 = (double)(long)dVar5;
    bVar9 = false;
    bVar10 = false;
    bVar11 = false;
    if (dVar3 <= (double)(long)dVar3) {
      bVar9 = false;
      bVar10 = false;
      bVar11 = true;
      if (!NAN(dVar5) && !NAN(dVar21)) {
        bVar9 = dVar5 < dVar21;
        bVar10 = dVar5 == dVar21;
        bVar11 = false;
      }
    }
    if (!bVar10 && bVar9 == bVar11) {
      func_0x000188075ce0(&uStack_680,"fractional-translate ",0x400,0x400);
    }
    if (((0.0 < dVar25) &&
        ((byte)(((byte)_DAT_182c2ce30 & ~-(dVar35 == 0.0)) +
                ((byte)((ulong)_DAT_182c2ce30 >> 0x10) & ~-(dVar36 == 0.0)) +
                ((byte)((ulong)_DAT_182c2ce30 >> 0x20) & ~-(dVar2 == 0.0)) +
                ((byte)((ulong)_DAT_182c2ce30 >> 0x30) & ~-(dVar4 == 0.0)) +
                ((byte)_UNK_182c2ce38 & ~-(dVar6 == 0.0)) +
                ((byte)((ulong)_UNK_182c2ce38 >> 0x10) & ~-(dVar7 == 0.0)) +
                ((byte)((ulong)_UNK_182c2ce38 >> 0x20) & ~-(dVar27 == 0.0)) +
               ((byte)((ulong)_UNK_182c2ce38 >> 0x30) & ~-(dVar28 == 0.0))) == '\0')) &&
       ((0.0 < dVar26 && ((0.0 < dVar29 && (dVar30 == 0.0)))))) {
      func_0x000188075ce0(&uStack_680,"+axis-aligned ",0x400,0x400);
    }
    dStack_700 = dVar25;
    dStack_6f8 = dVar35;
    dStack_6f0 = dVar36;
    dStack_6e8 = dVar2;
    dStack_6e0 = dVar4;
    dStack_6d8 = dVar26;
    dStack_6d0 = dVar6;
    dStack_6c8 = dVar7;
    dStack_6c0 = dVar27;
    dStack_6b8 = dVar28;
    dStack_6b0 = dVar29;
    dStack_6a8 = dVar30;
    dStack_6a0 = dVar3;
    dStack_698 = dVar5;
    dStack_690 = dVar31;
    uStack_688 = dVar32;
    iVar13 = _WSWindowTransformIsRectilinear(&dStack_700);
    if (iVar13 != 0) {
      func_0x000188075ce0(&uStack_680,"rectilinear ",0x400,0x400);
    }
    if (0.0 < (float)(ABS(dVar35) + ABS(dVar4) + ABS(dVar36) + ABS(dVar27) + ABS(dVar6) +
                     ABS(dVar28))) {
      func_0x000188075ce0(&uStack_680,"rotation ",0x400,0x400);
    }
    auVar33._8_8_ = dVar36;
    auVar33._0_8_ = dVar36;
    auVar38._8_8_ = 0;
    auVar38._0_8_ = dVar30;
    auVar38 = NEON_ext(auVar45,auVar38,8,1);
    auVar40._8_8_ = dVar32;
    auVar40._0_8_ = dVar30;
    auVar43 = NEON_ext(auVar40,auVar43,8,1);
    auVar45._8_8_ = dVar31;
    auVar45._0_8_ = dVar29;
    auVar45 = NEON_ext(auVar45,auVar33,8,1);
    dVar21 = auVar45._0_8_;
    dVar34 = auVar45._8_8_;
    dVar42 = auVar43._0_8_;
    dVar44 = auVar43._8_8_;
    dVar37 = auVar38._0_8_;
    dVar41 = auVar38._8_8_;
    auVar43._8_8_ = dVar26;
    auVar43._0_8_ = dVar35;
    auVar39._8_8_ = dVar4;
    auVar39._0_8_ = dVar28;
    auVar40 = NEON_ext(auVar43,auVar39,8,1);
    auVar45 = NEON_ext(auVar8,auVar43,8,1);
    dVar21 = ABS((dVar25 * (dVar28 * (dVar6 * -dVar42 + dVar37 * dVar21) +
                            (dVar21 * -dVar30 + dVar42 * dVar29) * auVar40._0_8_ +
                           (dVar29 * -dVar37 + dVar30 * dVar6) * auVar45._0_8_) -
                 dVar4 * (dVar5 * (dVar29 * -dVar44 + dVar41 * dVar34) +
                          (dVar34 * -dVar32 + dVar44 * dVar31) * auVar40._8_8_ +
                         (dVar31 * -dVar41 + dVar32 * dVar29) * auVar45._8_8_)) +
                 (dVar27 * (dVar35 * (dVar21 * -dVar37 + dVar42 * dVar6) +
                            (dVar6 * -dVar2 + dVar37 * dVar36) * auVar45._0_8_ +
                           (dVar36 * -dVar42 + dVar2 * dVar21) * auVar40._0_8_) -
                 dVar3 * (dVar26 * (dVar34 * -dVar41 + dVar44 * dVar29) +
                          (dVar29 * -dVar7 + dVar41 * dVar6) * auVar45._8_8_ +
                         (dVar6 * -dVar44 + dVar7 * dVar34) * auVar40._8_8_)));
    if ((0x7fefffffffffffff < (ulong)dVar21 || dVar21 == 0.0) ||
        0x7fefffffffffffff < (ulong)ABS(dVar3 + dVar5 + dVar31)) {
      func_0x000188075ce0(&uStack_680,"singular ",0x400,0x400);
    }
    dStack_698 = 0.0;
    dStack_690 = 0.0;
    dStack_6a0 = 0.0;
    dStack_700 = dVar25;
    dStack_6f8 = dVar35;
    dStack_6f0 = dVar36;
    dStack_6e8 = dVar2;
    dStack_6e0 = dVar4;
    dStack_6d8 = dVar26;
    dStack_6d0 = dVar6;
    dStack_6c8 = dVar7;
    dStack_6c0 = dVar27;
    dStack_6b8 = dVar28;
    dStack_6b0 = dVar29;
    dStack_6a8 = dVar30;
    uStack_688 = dVar32;
    iVar13 = func_0x00018807e200(&dStack_700);
    if (iVar13 != 0) {
      func_0x000188075ce0(&uStack_680,"translate-only ",0x400,0x400);
    }
    dStack_700 = dVar25;
    dStack_6f8 = dVar35;
    dStack_6f0 = dVar36;
    dStack_6e8 = dVar2;
    dStack_6e0 = dVar4;
    dStack_6d8 = dVar26;
    dStack_6d0 = dVar6;
    dStack_6c8 = dVar7;
    dStack_6c0 = dVar27;
    dStack_6b8 = dVar28;
    dStack_6b0 = dVar29;
    dStack_6a8 = dVar30;
    dStack_6a0 = dVar3;
    dStack_698 = dVar5;
    dStack_690 = dVar31;
    uStack_688 = dVar32;
    iVar13 = _WSWindowTransformIsOpaqueShapeSafe(&dStack_700);
    if (iVar13 != 0) {
      func_0x000188075ce0(&uStack_680,"opaque-shape-safe ",0x400,0x400);
    }
    if ((char)uStack_680 == '\0') {
      uVar17 = 0;
    }
    else {
      lVar22 = func_0x000188077780(&uStack_680,0x3ff);
      *(undefined1 *)((long)&uStack_688 + lVar22 + 7) = 0;
      uVar17 = func_0x00018807b9c0(&uStack_680,0x3ff);
    }
    dStack_640 = auVar45._8_8_[8];
    dStack_638 = auVar45._8_8_[9];
    dStack_628 = auVar45._8_8_[0xb];
    dStack_630 = auVar45._8_8_[10];
    dStack_620 = auVar45._8_8_[0xc];
    dStack_618 = auVar45._8_8_[0xd];
    dStack_608 = auVar45._8_8_[0xf];
    dStack_610 = auVar45._8_8_[0xe];
    uStack_680 = *auVar45._8_8_;
    dStack_678 = auVar45._8_8_[1];
    dStack_668 = auVar45._8_8_[3];
    dStack_670 = auVar45._8_8_[2];
    dStack_648 = auVar45._8_8_[7];
    dStack_650 = auVar45._8_8_[6];
    dStack_658 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),8);
    dStack_660 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),0);
    iVar13 = func_0x00018807e1f0(&uStack_680);
    if (iVar13 == 0) {
      dStack_640 = auVar45._8_8_[8];
      dStack_638 = auVar45._8_8_[9];
      dStack_628 = auVar45._8_8_[0xb];
      dStack_630 = auVar45._8_8_[10];
      dStack_620 = auVar45._8_8_[0xc];
      dStack_618 = auVar45._8_8_[0xd];
      dStack_608 = auVar45._8_8_[0xf];
      dStack_610 = auVar45._8_8_[0xe];
      uStack_680 = *auVar45._8_8_;
      dStack_678 = auVar45._8_8_[1];
      dStack_668 = auVar45._8_8_[3];
      dStack_670 = auVar45._8_8_[2];
      dStack_648 = auVar45._8_8_[7];
      dStack_650 = auVar45._8_8_[6];
      dStack_658 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),8);
      dStack_660 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),0);
      _dump_placement_and_options_and_details(uVar16,param_3,piVar20,uVar17);
      uVar18 = _WSWindowTransformCreateLoggingString(&uStack_680,4);
      func_0x00018806e7a0(uVar16,"    %s\n");
      func_0x00018806c3d0(uVar18);
      piVar19 = piVar20;
    }
    else {
      dStack_6b8 = auVar45._8_8_[9];
      dStack_6c0 = auVar45._8_8_[8];
      dStack_6a8 = auVar45._8_8_[0xb];
      dStack_6b0 = auVar45._8_8_[10];
      dStack_6a0 = auVar45._8_8_[0xc];
      dStack_698 = auVar45._8_8_[0xd];
      uStack_688 = auVar45._8_8_[0xf];
      dStack_690 = auVar45._8_8_[0xe];
      dStack_700 = *auVar45._8_8_;
      dStack_6f8 = auVar45._8_8_[1];
      dStack_6e8 = auVar45._8_8_[3];
      dStack_6f0 = auVar45._8_8_[2];
      dStack_6c8 = auVar45._8_8_[7];
      dStack_6d0 = auVar45._8_8_[6];
      dStack_6d8 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),8);
      dStack_6e0 = SUB168(*(undefined1 (*) [16])(auVar45._8_8_ + 4),0);
      _dump_placement_and_options_and_details(uVar16,param_3,piVar20,uVar17);
      uStack_718 = 0xffffffffffffffff;
      uStack_720 = 0xffffffffffffffff;
      uStack_708 = 0xffffffffffffffff;
      uStack_710 = 0xffffffffffffffff;
      uStack_728 = 0xffffffffffffffff;
      uStack_730 = 0xffffffffffffffff;
      dStack_638 = dStack_6b8;
      dStack_640 = dStack_6c0;
      dStack_628 = dStack_6a8;
      dStack_630 = dStack_6b0;
      dStack_618 = dStack_698;
      dStack_620 = dStack_6a0;
      dStack_608 = uStack_688;
      dStack_610 = dStack_690;
      dStack_678 = dStack_6f8;
      uStack_680 = dStack_700;
      dStack_668 = dStack_6e8;
      dStack_670 = dStack_6f0;
      dStack_658 = dStack_6d8;
      dStack_660 = dStack_6e0;
      dStack_648 = dStack_6c8;
      dStack_650 = dStack_6d0;
      func_0x00018807e1f0(&uStack_680);
      dStack_638 = dStack_6b8;
      dStack_640 = dStack_6c0;
      dStack_628 = dStack_6a8;
      dStack_630 = dStack_6b0;
      dStack_618 = dStack_698;
      dStack_620 = dStack_6a0;
      dStack_608 = uStack_688;
      dStack_610 = dStack_690;
      dStack_678 = dStack_6f8;
      uStack_680 = dStack_700;
      dStack_668 = dStack_6e8;
      dStack_670 = dStack_6f0;
      dStack_658 = dStack_6d8;
      dStack_660 = dStack_6e0;
      dStack_648 = dStack_6c8;
      dStack_650 = dStack_6d0;
      func_0x00018807e1d0(&uStack_730,&uStack_680);
      func_0x00018806e7a0(uVar16,"    [a = %g, b = %g, c = %g, d = %g, tx = %g, ty = %g]");
      func_0x00018806e7b0(10,uVar16);
      piVar19 = piVar20;
    }
    uVar15 = func_0x00018806c3d0(uVar17);
  }
  else if ((param_3 == (int *)0x0) || (piVar20 == (int *)0x0)) {
    piVar19 = (int *)0x1;
    uVar15 = func_0x00018806e810(" [Identity]\n",0xc,1,uVar16);
  }
  else {
    uVar15 = func_0x00018806e7a0(uVar16,"  Placement = %s, Options = %s [Identity]\n");
  }
  if (*_DAT_1e01cc7f0 == lStack_278) {
    return uVar15;
  }
  func_0x00018806c140();
  return (ulong)(uint)(*extraout_x1 - *piVar19);
}

