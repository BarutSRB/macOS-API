
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _SLSMoveWindow(undefined8 param_1,undefined8 param_2,double *param_3,char *param_4,
                    long *param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  ulong uVar7;
  ulong uVar8;
  long lVar9;
  undefined4 *extraout_x1;
  undefined4 *extraout_x1_00;
  undefined8 extraout_x1_01;
  uint uVar10;
  double *pdVar11;
  undefined4 *puVar12;
  undefined4 *puVar13;
  char *pcVar14;
  uint *puVar15;
  uint uVar16;
  long *plVar17;
  uint *puVar18;
  long unaff_x24;
  undefined8 unaff_x25;
  ulong uVar19;
  ulong unaff_x26;
  double dVar20;
  double dVar21;
  undefined1 auVar22 [16];
  undefined1 auVar23 [12];
  int iStack_4264;
  int iStack_4260;
  int iStack_425c;
  undefined4 uStack_4258;
  undefined8 uStack_4254;
  undefined8 uStack_424c;
  uint uStack_4244;
  int aiStack_4240 [1026];
  long lStack_3238;
  ulong uStack_3230;
  undefined8 uStack_3228;
  long lStack_3220;
  ulong uStack_3218;
  long *plStack_3210;
  undefined4 *puStack_3208;
  undefined4 *puStack_3200;
  uint *puStack_31f8;
  long ***ppplStack_31f0;
  code *pcStack_31e8;
  undefined4 uStack_31d4;
  uint uStack_31d0;
  undefined4 uStack_31cc;
  long lStack_31c8;
  long ***ppplStack_31c0;
  code *pcStack_31b8;
  int iStack_31a4;
  int iStack_31a0;
  int iStack_319c;
  undefined4 uStack_3198;
  undefined8 uStack_3194;
  undefined8 uStack_318c;
  uint uStack_3184;
  uint uStack_3180;
  uint auStack_317c [2049];
  undefined1 auStack_1178 [4096];
  long lStack_178;
  long **pplStack_120;
  code *pcStack_118;
  long lStack_110;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  undefined8 uStack_f8;
  undefined4 uStack_f0;
  undefined8 uStack_ec;
  undefined4 uStack_e4;
  long lStack_d8;
  long *plStack_90;
  code *pcStack_88;
  long local_80;
  undefined4 local_78;
  undefined4 uStack_74;
  undefined4 local_70;
  undefined4 uStack_6c;
  undefined8 local_68;
  undefined4 local_60;
  int iStack_5c;
  int local_58;
  long local_48;
  
  plVar17 = &local_80;
  local_48 = *_DAT_1e01cc7f0;
  uVar4 = func_0x000188076e60();
  uVar5 = _SLSMainConnection();
  pdVar11 = (double *)0x1;
  lVar6 = _CGSWindowGetMappedImpl(uVar5,param_2);
  if (lVar6 == 0) {
    _SLSLogBreak();
    uVar5 = _default_log;
    iVar1 = func_0x0001880770a0(_default_log,0x10);
    if (iVar1 != 0) {
      local_80 = CONCAT44((int)param_2,(int)DAT_182c2b120);
      param_4 = "Invalid window 0x%x";
      pdVar11 = (double *)&DAT_00000010;
      func_0x000188075f50(&MACH_HEADER,uVar5);
      param_5 = plVar17;
    }
    uVar7 = 1000;
  }
  else {
    dVar20 = *param_3;
    dVar21 = param_3[1];
    _window_set_cached_origin((double)(int)dVar20,(double)(int)dVar21,lVar6,0,1);
    local_78 = _CGSGetConnectionPortById(param_1);
    local_68 = *_DAT_1e01cc9f8;
    local_80 = DAT_182c2b328;
    local_70 = 0;
    uStack_6c = 0x7536;
    uStack_74 = 0;
    local_60 = (int)param_2;
    iStack_5c = (int)dVar20;
    local_58 = (int)dVar21;
    func_0x000188078e50(&local_80);
    pdVar11 = (double *)&SUB_0000002c;
    param_4 = (char *)0x0;
    param_5 = (long *)0x0;
    uVar7 = func_0x000188076b60(&local_80,1);
  }
  func_0x000188076e50(uVar4);
  if (*_DAT_1e01cc7f0 == local_48) {
    return uVar7;
  }
  auVar22 = func_0x00018806c140();
  plVar17 = &lStack_110;
  pcStack_88 = _SLSMoveWindowOnMatchingDisplayChangedSeed;
  lStack_d8 = *_DAT_1e01cc7f0;
  pcVar14 = param_4;
  plStack_90 = (long *)((long)register0x00000008 + -0x10);
  uVar4 = func_0x000188076e60();
  uVar5 = _SLSMainConnection();
  puVar12 = (undefined4 *)0x1;
  lVar6 = _CGSWindowGetMappedImpl(uVar5,auVar22._8_8_);
  if (lVar6 == 0) {
    _SLSLogBreak();
    uVar5 = _default_log;
    iVar1 = func_0x0001880770a0(_default_log,0x10);
    if (iVar1 != 0) {
      lStack_110 = CONCAT44(auVar22._8_4_,(int)DAT_182c2b120);
      pcVar14 = "Invalid window 0x%x";
      puVar12 = (undefined4 *)&DAT_00000010;
      func_0x000188075f50(&MACH_HEADER,uVar5);
      param_5 = plVar17;
    }
    uVar7 = 1000;
  }
  else {
    dVar21 = pdVar11[1];
    dVar20 = *pdVar11;
    func_0x0001880773c0(&_cgs_window_mutex);
    _window_invalidate_cache_unlocked(lVar6);
    func_0x0001880773e0(&_cgs_window_mutex);
    uStack_108 = _CGSGetConnectionPortById(auVar22._0_8_);
    uStack_f8 = *_DAT_1e01cc9f8;
    uStack_e4 = SUB84(param_4,0);
    lStack_110 = DAT_182c2b328;
    uStack_100 = 0;
    uStack_fc = 0x7537;
    uStack_104 = 0;
    uStack_f0 = auVar22._8_4_;
    uStack_ec = CONCAT44((int)(long)dVar21,(int)(long)dVar20);
    func_0x000188078e50(&lStack_110);
    puVar12 = (undefined4 *)&DAT_00000030;
    pcVar14 = (char *)0x0;
    param_5 = (long *)0x0;
    uVar7 = func_0x000188076b60(&lStack_110,1);
    unaff_x24 = lVar6;
  }
  func_0x000188076e50(uVar4);
  if (*_DAT_1e01cc7f0 == lStack_d8) {
    return uVar7;
  }
  func_0x00018806c140();
  pcStack_118 = _SLSOrderWindowList;
  pplStack_120 = &plStack_90;
  (*_DAT_1e2125200)();
  lStack_178 = *_DAT_1e01cc7f0;
  uVar16 = (uint)param_5;
  if (uVar16 != 0) {
    lVar6 = 0;
    uVar7 = (ulong)param_5 & 0xffffffff;
    do {
      if (puVar12[lVar6] == 2) {
        puVar12[lVar6] = 1;
        *(uint *)((long)pcVar14 + lVar6 * 4) = 0;
      }
      lVar6 = lVar6 + 1;
      uVar7 = uVar7 - 1;
    } while (uVar7 != 0);
  }
  puVar13 = puVar12;
  puVar15 = (uint *)pcVar14;
  uVar4 = _CGSGetConnectionPortById();
  uStack_31d4 = SUB84(puVar15,0);
  uVar10 = (uint)puVar13;
  uVar7 = 1000;
  if ((((extraout_x1 != (undefined4 *)0x0) && (puVar12 != (undefined4 *)0x0)) &&
      ((uint *)pcVar14 != (uint *)0x0)) && (uVar16 != 0)) {
    if (uVar16 == 1) {
      puVar15 = (uint *)(ulong)*(uint *)pcVar14;
      uVar7 = __CGSOrderWindow(uVar4,*extraout_x1,*puVar12);
    }
    else {
      func_0x00018806c570(&iStack_31a4,0xaa,0x302c);
      uStack_318c = *_DAT_1e01cc9f8;
      if (uVar16 < 0x401) {
        uVar7 = (ulong)(uVar16 << 2);
        func_0x000188075ca0(&uStack_3180,extraout_x1,uVar7,0x3008);
        lVar6 = (uVar7 - 0x1000) * 2;
        uStack_3184 = uVar16;
        func_0x00018806c550((long)auStack_317c + uVar7,puVar12,uVar7);
        *(uint *)((long)auStack_317c + (uVar7 - 4)) = uVar16;
        unaff_x26 = (ulong)(uVar16 * 0xc);
        func_0x00018806c550(auStack_1178 + lVar6,pcVar14,uVar7);
        *(uint *)((long)auStack_317c + lVar6 + 0x2000) = uVar16;
        uStack_3198 = func_0x000188080d70();
        iStack_319c = (int)uVar4;
        iStack_31a4 = 0x1513;
        uStack_3194 = DAT_182c2c008;
        func_0x000188078e50(&iStack_31a4);
        puVar15 = (uint *)&SUB_0000002c;
        uVar7 = func_0x000188076b60(&iStack_31a4,0x304003,uVar16 * 0xc + 0x2c,0x2c,uStack_3198,0,0);
        iVar2 = (int)uVar7;
        iVar1 = -0x134;
        if (uStack_3194._4_4_ != 0x47) {
          iVar1 = iVar2;
        }
        _SLSServerPortCheckError("OrderWindowList",iVar1);
        if ((0xe < iVar2 + 0xeffffffeU) ||
           ((1 << (ulong)(iVar2 + 0xeffffffeU & 0x1f) & 0x4003U) == 0)) {
          if (iVar2 == 0) {
            if (uStack_3194._4_4_ == 0x47) {
              uVar7 = 0xfffffecc;
            }
            else if (uStack_3194._4_4_ == 0x759f) {
              uVar7 = 0xfffffed4;
              if (((-1 < iStack_31a4) && (iStack_31a0 == 0x24)) &&
                 ((iStack_319c == 0 && (uVar7 = (ulong)uStack_3184, uStack_3184 == 0))))
              goto LAB_1829a7768;
            }
            else {
              uVar7 = 0xfffffed3;
            }
            func_0x000188076b70(&iStack_31a4);
          }
          else {
            func_0x000188080d50(uStack_3198);
          }
        }
      }
      else {
        uVar7 = 0xfffffecd;
      }
    }
LAB_1829a7768:
    unaff_x24 = 0;
    uVar19 = (ulong)param_5 & 0xffffffff;
    do {
      param_5 = (long *)func_0x000188076e60();
      uVar4 = _SLSMainConnection();
      uVar10 = 0;
      lVar6 = _CGSWindowGetMappedImpl(uVar4,extraout_x1[unaff_x24]);
      if (lVar6 != 0) {
        uVar10 = *(uint *)((long)pcVar14 + unaff_x24 * 4);
        puVar15 = (uint *)0x0;
        _SLSWindowBridgedOrder(lVar6,puVar12[unaff_x24]);
      }
      func_0x000188076e50(param_5);
      uStack_31d4 = SUB84(puVar15,0);
      unaff_x24 = unaff_x24 + 1;
      uVar19 = uVar19 - 1;
      unaff_x25 = 0;
    } while (uVar19 != 0);
  }
  if (*_DAT_1e01cc7f0 == lStack_178) {
    return uVar7;
  }
  auVar23 = func_0x00018806c140();
  uStack_31cc = auVar23._8_4_;
  pcStack_31b8 = _SLSOrderWindow;
  lStack_31c8 = *_DAT_1e01cc7f0;
  puVar15 = &uStack_31d0;
  uVar16 = (uint)&uStack_31d4;
  uVar19 = 1;
  uStack_31d0 = uVar10;
  ppplStack_31c0 = &pplStack_120;
  uVar8 = _SLSOrderWindowList(auVar23._0_8_,&uStack_31cc);
  if (*_DAT_1e01cc7f0 == lStack_31c8) {
    return uVar8;
  }
  func_0x00018806c140();
  pcStack_31e8 = _SLSOrderWindowListWithOperation;
  uStack_3230 = unaff_x26;
  uStack_3228 = unaff_x25;
  lStack_3220 = unaff_x24;
  uStack_3218 = uVar7;
  plStack_3210 = param_5;
  puStack_3208 = extraout_x1;
  puStack_3200 = puVar12;
  puStack_31f8 = (uint *)pcVar14;
  ppplStack_31f0 = (long ***)&ppplStack_31c0;
  (*_DAT_1e2125200)();
  lStack_3238 = *_DAT_1e01cc7f0;
  iVar1 = (int)puVar15;
  uVar10 = 0;
  if (iVar1 != 2) {
    uVar10 = uVar16;
  }
  puVar18 = (uint *)(ulong)uVar10;
  if (iVar1 == 2) {
    iVar1 = 1;
  }
  uVar4 = _CGSGetConnectionPortById();
  uVar7 = 1000;
  if ((extraout_x1_00 == (undefined4 *)0x0) || (uVar16 = (uint)uVar19, uVar16 == 0))
  goto LAB_1829a7a84;
  if (uVar16 == 1) {
    uVar7 = __CGSOrderWindow(uVar4,*extraout_x1_00,iVar1,puVar18);
  }
  else {
    func_0x00018806c570(&iStack_4264,0xaa,&DAT_0000102c);
    uStack_424c = *_DAT_1e01cc9f8;
    if (uVar16 < 0x401) {
      uVar7 = (ulong)(uVar16 * 4);
      func_0x000188075ca0(aiStack_4240,extraout_x1_00,uVar7,0x1008);
      *(int *)((long)aiStack_4240 + uVar7) = iVar1;
      *(uint *)((long)aiStack_4240 + uVar7 + 4) = uVar10;
      uStack_4244 = uVar16;
      uStack_4258 = func_0x000188080d70();
      iStack_425c = (int)uVar4;
      iStack_4264 = 0x1513;
      uStack_4254 = DAT_182c2c010;
      func_0x000188078e50(&iStack_4264);
      uVar7 = func_0x000188076b60(&iStack_4264,0x304003,uVar16 * 4 + 0x2c,0x2c,uStack_4258,0,0);
      iVar3 = (int)uVar7;
      iVar2 = -0x134;
      if (uStack_4254._4_4_ != 0x47) {
        iVar2 = iVar3;
      }
      _SLSServerPortCheckError("OrderWindowListWithOperation",iVar2);
      if ((0xe < iVar3 + 0xeffffffeU) || ((1 << (ulong)(iVar3 + 0xeffffffeU & 0x1f) & 0x4003U) == 0)
         ) {
        if (iVar3 == 0) {
          if (uStack_4254._4_4_ == 0x47) {
            uVar7 = 0xfffffecc;
          }
          else if (uStack_4254._4_4_ == 0x767d) {
            uVar7 = 0xfffffed4;
            if ((((-1 < iStack_4264) && (iStack_4260 == 0x24)) && (iStack_425c == 0)) &&
               (uVar7 = (ulong)uStack_4244, uStack_4244 == 0)) goto LAB_1829a7a3c;
          }
          else {
            uVar7 = 0xfffffed3;
          }
          func_0x000188076b70(&iStack_4264);
        }
        else {
          func_0x000188080d50(uStack_4258);
        }
      }
    }
    else {
      uVar7 = 0xfffffecd;
    }
  }
LAB_1829a7a3c:
  lVar6 = 0;
  uVar19 = uVar19 & 0xffffffff;
  do {
    uVar4 = func_0x000188076e60();
    uVar5 = _SLSMainConnection();
    puVar15 = (uint *)0x0;
    lVar9 = _CGSWindowGetMappedImpl(uVar5,extraout_x1_00[lVar6],0);
    if (lVar9 != 0) {
      puVar15 = puVar18;
      _SLSWindowBridgedOrder(lVar9,iVar1,puVar18,0);
    }
    func_0x000188076e50(uVar4);
    lVar6 = lVar6 + 1;
    uVar19 = uVar19 - 1;
  } while (uVar19 != 0);
LAB_1829a7a84:
  if (*_DAT_1e01cc7f0 == lStack_3238) {
    return uVar7;
  }
  func_0x00018806c140();
  uVar4 = func_0x000188076e60();
  uVar5 = _SLSMainConnection();
  lVar6 = _CGSWindowGetMappedImpl(uVar5,extraout_x1_01,1);
  if (lVar6 != 0) {
    _CGSWindowFlushRegion(lVar6,puVar15,0);
  }
  func_0x000188076e50(uVar4);
  return 0;
}

