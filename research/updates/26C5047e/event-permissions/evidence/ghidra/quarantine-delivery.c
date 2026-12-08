
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSEventQuarantineDecideDelivery
                (undefined8 *param_1,undefined8 param_2,mach_header *param_3,mach_header *param_4,
                undefined8 *param_5,mach_header *param_6)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  long lVar7;
  ulong uVar8;
  mach_header *pmVar9;
  long lVar10;
  char *pcVar11;
  long *plVar12;
  long lVar13;
  undefined1 *puVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  mach_header *pmVar17;
  undefined1 uVar18;
  uint uVar19;
  long lVar20;
  code *extraout_x8;
  long extraout_x9;
  mach_header *pmVar21;
  mach_header *pmVar22;
  undefined1 auVar23 [16];
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined4 uStack_108;
  undefined2 uStack_104;
  undefined2 uStack_102;
  undefined2 uStack_100;
  undefined2 uStack_fe;
  undefined4 uStack_fc;
  undefined8 uStack_f8;
  long lStack_e8;
  mach_header *pmStack_e0;
  mach_header *pmStack_d8;
  mach_header *pmStack_d0;
  ulong uStack_c8;
  undefined8 *puStack_c0;
  undefined8 *puStack_b8;
  long lStack_b0;
  code *pcStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined4 local_80;
  undefined4 uStack_7c;
  undefined4 uStack_78;
  undefined2 uStack_74;
  undefined2 uStack_72;
  undefined2 uStack_70;
  undefined2 local_6e;
  undefined4 local_6c;
  undefined8 local_68;
  undefined8 local_58;
  
  local_58 = *_DAT_1e01eb5c8;
  *(undefined1 *)param_5 = 1;
  pmVar17 = param_3;
  iVar3 = _WSEventIsQuarantined();
  if (iVar3 == 0) {
    uVar8 = 0;
    goto LAB_18286ba1c;
  }
  lVar7 = _CGXConnectionForConnectionID(param_2);
  if ((int)param_4 != 0) {
    param_4 = (mach_header *)_WSEventIsPerTargetPostableInteraction(param_1);
  }
  if (lVar7 == 0) {
    pmVar9 = (mach_header *)_CGXConnectionForConnectionID(param_3);
    param_3 = pmVar9;
    if (pmVar9 == (mach_header *)0x0) goto LAB_18286ba00;
LAB_18286b950:
    uVar15 = param_1[0x1f];
    local_68 = param_1[0x21];
    uVar16 = param_1[0x20];
    uStack_78 = (undefined4)uVar15;
    uStack_74 = (undefined2)((ulong)uVar15 >> 0x20);
    uStack_72 = (undefined2)((ulong)uVar15 >> 0x30);
    local_80 = (undefined4)param_1[0x1e];
    uStack_7c = (undefined4)((ulong)param_1[0x1e] >> 0x20);
    uStack_70 = (undefined2)uVar16;
    local_6e = (undefined2)((ulong)uVar16 >> 0x10);
    local_6c = (undefined4)((ulong)uVar16 >> 0x20);
    lVar10._0_4_ = pmVar9[0x13].ncmds;
    lVar10._4_4_ = pmVar9[0x13].sizeofcmds;
    if (lVar10 == 0) {
      uStack_98 = 0;
      local_a0 = 0;
      uStack_88 = 0;
      uStack_90 = 0;
    }
    else {
      func_0x00018801b250(&local_a0);
    }
    pmVar17 = (mach_header *)0x0;
    uVar8 = _WSAuditTokenCanPostEventsToTargetToken(&local_80,&local_a0);
    pmVar22 = _eventquarantine_log;
    param_3 = pmVar9;
    if ((uVar8 & 1) != 0) goto LAB_18286ba00;
    iVar3 = func_0x0001880770b0(_eventquarantine_log,0);
    uVar18 = 0;
    if (iVar3 != 0) {
      uVar6 = *(undefined4 *)(param_1 + 1);
      uVar15 = param_1[0x1f];
      local_68 = param_1[0x21];
      uVar16 = param_1[0x20];
      uStack_78 = (undefined4)uVar15;
      uStack_74 = (undefined2)((ulong)uVar15 >> 0x20);
      uStack_72 = (undefined2)((ulong)uVar15 >> 0x30);
      local_80 = (undefined4)param_1[0x1e];
      uStack_7c = (undefined4)((ulong)param_1[0x1e] >> 0x20);
      uStack_70 = (undefined2)uVar16;
      local_6e = (undefined2)((ulong)uVar16 >> 0x10);
      local_6c = (undefined4)((ulong)uVar16 >> 0x20);
      uVar4 = func_0x000188080a80(&local_80);
      lVar13._0_4_ = pmVar9[0x13].ncmds;
      lVar13._4_4_ = pmVar9[0x13].sizeofcmds;
      if (lVar13 == 0) {
        uStack_78 = 0;
        uStack_74 = 0;
        uStack_72 = 0;
        local_80 = 0;
        uStack_7c = 0;
        local_68 = 0;
        uStack_70 = 0;
        local_6e = 0;
        local_6c = 0;
      }
      else {
        func_0x00018801b250(&local_80);
      }
      uVar5 = func_0x000188080a80(&local_80);
      local_80 = (undefined4)DAT_182c5d988;
      uStack_7c = SUB84(param_6,0);
      uStack_78 = (undefined4)((ulong)param_6 >> 0x20);
      uStack_74 = 0x400;
      uStack_72 = (undefined2)uVar6;
      uStack_70 = (undefined2)((uint)uVar6 >> 0x10);
      local_6e = 0x400;
      local_68._0_6_ = CONCAT42(uVar5,0x400);
      pmVar17 = (mach_header *)0x0;
      local_6c = uVar4;
      func_0x000188075f70(&MACH_HEADER,pmVar22,0,
                          "EventQuarantine: skip filter at %{public}s type %u src=%d recipient=%d",
                          &local_80,0x1e);
      uVar18 = 0;
    }
  }
  else {
    uVar15 = param_1[0x1f];
    local_68 = param_1[0x21];
    uVar16 = param_1[0x20];
    uStack_78 = (undefined4)uVar15;
    uStack_74 = (undefined2)((ulong)uVar15 >> 0x20);
    uStack_72 = (undefined2)((ulong)uVar15 >> 0x30);
    local_80 = (undefined4)param_1[0x1e];
    uStack_7c = (undefined4)((ulong)param_1[0x1e] >> 0x20);
    uStack_70 = (undefined2)uVar16;
    local_6e = (undefined2)((ulong)uVar16 >> 0x10);
    local_6c = (undefined4)((ulong)uVar16 >> 0x20);
    if (*(long *)(lVar7 + 0x270) == 0) {
      uStack_98 = 0;
      local_a0 = 0;
      uStack_88 = 0;
      uStack_90 = 0;
    }
    else {
      func_0x00018801b250(&local_a0);
    }
    pmVar17 = param_4;
    uVar8 = _WSAuditTokenCanPostEventsToTargetToken(&local_80,&local_a0);
    if ((uVar8 & 1) == 0) {
      _WSEventQuarantineLogDrop(param_1,lVar7);
      *(undefined1 *)param_5 = 0;
      pmVar9 = ___tls_guard;
      param_5 = &___tls_guard;
      pcVar11 = (char *)(*(code *)___tls_guard)(&___tls_guard);
      param_1 = &__ZN12_GLOBAL__N_123sQuarantineContextStackE;
      pmVar17 = param_6;
      if (*pcVar11 == '\0') {
        puVar14 = (undefined1 *)(*(code *)pmVar9)(&___tls_guard);
        *puVar14 = 1;
        uVar15 = (*__ZN12_GLOBAL__N_123sQuarantineContextStackE)
                           (&__ZN12_GLOBAL__N_123sQuarantineContextStackE);
        pmVar17 = &MACH_HEADER;
        func_0x000188080a00(__ZNSt3__16vectorIN12_GLOBAL__N_124WSEventQuarantineContextENS_9allocatorIS2_EEED1B9nqn220106Ev
                            ,uVar15);
      }
      plVar12 = (long *)(*__ZN12_GLOBAL__N_123sQuarantineContextStackE)
                                  (&__ZN12_GLOBAL__N_123sQuarantineContextStackE);
      if (*plVar12 != plVar12[1]) {
        pcVar11 = (char *)(*(code *)pmVar9)(&___tls_guard);
        lVar7 = extraout_x9;
        if (*pcVar11 == '\0') {
          puVar14 = (undefined1 *)(*(code *)pmVar9)(&___tls_guard);
          *puVar14 = 1;
          uVar15 = (*extraout_x8)(&__ZN12_GLOBAL__N_123sQuarantineContextStackE);
          pmVar17 = &MACH_HEADER;
          func_0x000188080a00(__ZNSt3__16vectorIN12_GLOBAL__N_124WSEventQuarantineContextENS_9allocatorIS2_EEED1B9nqn220106Ev
                              ,uVar15);
          lVar7 = plVar12[1];
        }
        *(undefined1 *)(lVar7 + -8) = 1;
      }
      _WSEventQuarantineContextApply();
      uVar8 = 2;
      param_6 = pmVar9;
      goto LAB_18286ba1c;
    }
    pmVar9 = (mach_header *)_CGXConnectionForConnectionID(param_3);
    if ((pmVar9 != (mach_header *)0x0) &&
       (lVar20._0_4_ = pmVar9[0x13].cpusubtype, lVar20._4_4_ = pmVar9[0x13].filetype,
       param_3 = pmVar9, lVar20 != *(long *)(lVar7 + 0x268))) goto LAB_18286b950;
LAB_18286ba00:
    uVar18 = 1;
    pmVar9 = param_3;
    pmVar22 = param_4;
  }
  uVar8 = (ulong)(lVar7 == 0);
  *(undefined1 *)param_5 = uVar18;
  _WSEventQuarantineContextApply();
  param_1[0x1f] = 0;
  param_1[0x1e] = 0;
  param_1[0x21] = 0;
  param_1[0x20] = 0;
  param_3 = pmVar9;
  param_4 = pmVar22;
LAB_18286ba1c:
  if (*_DAT_1e01eb5c8 == local_58) {
    return uVar8;
  }
  auVar23 = func_0x00018806c140();
  lVar7 = auVar23._0_8_;
  pcStack_a8 = _WSEventQuarantineLogDrop;
  lStack_e8 = *_DAT_1e01eb5c8;
  pmVar9 = pmVar17;
  pmStack_e0 = param_4;
  pmStack_d8 = param_3;
  pmStack_d0 = param_6;
  uStack_c8 = uVar8;
  puStack_c0 = param_1;
  puStack_b8 = param_5;
  lStack_b0 = (long)register0x00000008 + -0x10;
  uVar8 = _WSEventIsQuarantined();
  if ((int)uVar8 != 0) {
    uVar6 = 0;
    if (auVar23._8_8_ != 0) {
      if (*(long *)(auVar23._8_8_ + 0x270) == 0) {
        uStack_108 = 0;
        uStack_104 = 0;
        uStack_102 = 0;
        uStack_110 = 0;
        uStack_10c = 0;
        uStack_f8 = 0;
        uStack_100 = 0;
        uStack_fe = 0;
        uStack_fc = 0;
      }
      else {
        func_0x00018801b250(&uStack_110);
      }
      uVar6 = func_0x000188080a80(&uStack_110);
    }
    pmVar22 = _eventquarantine_log;
    uVar2 = *(uint *)(lVar7 + 8);
    uVar19 = 2;
    if (uVar2 != 0x17) {
      uVar19 = 0;
    }
    uVar1 = 2;
    if (9 < uVar2 || (1 << (ulong)(uVar2 & 0x1f) & 800U) == 0) {
      uVar1 = uVar19;
    }
    pmVar21 = (mach_header *)(ulong)uVar1;
    uVar8 = func_0x0001880770b0(_eventquarantine_log,pmVar21);
    if ((int)uVar8 != 0) {
      uVar15 = *(undefined8 *)(lVar7 + 0xf8);
      uStack_f8 = *(undefined8 *)(lVar7 + 0x108);
      uVar16 = *(undefined8 *)(lVar7 + 0x100);
      uStack_108 = (undefined4)uVar15;
      uStack_104 = (undefined2)((ulong)uVar15 >> 0x20);
      uStack_102 = (undefined2)((ulong)uVar15 >> 0x30);
      uStack_110 = (undefined4)*(undefined8 *)(lVar7 + 0xf0);
      uStack_10c = (undefined4)((ulong)*(undefined8 *)(lVar7 + 0xf0) >> 0x20);
      uStack_100 = (undefined2)uVar16;
      uStack_fe = (undefined2)((ulong)uVar16 >> 0x10);
      uStack_fc = (undefined4)((ulong)uVar16 >> 0x20);
      uStack_fc = func_0x000188080a80(&uStack_110);
      uStack_110 = (undefined4)DAT_182c5d988;
      uStack_10c = SUB84(pmVar17,0);
      uStack_108 = (undefined4)((ulong)pmVar17 >> 0x20);
      uStack_104 = 0x400;
      uStack_102 = (undefined2)uVar2;
      uStack_100 = (undefined2)(uVar2 >> 0x10);
      uStack_fe = 0x400;
      uStack_f8._0_6_ = CONCAT42(uVar6,0x400);
      uVar8 = func_0x000188075f70(&MACH_HEADER,pmVar22,pmVar21,
                                  "EventQuarantine: drop at %{public}s type %u src=%d target=%d",
                                  &uStack_110,0x1e);
      pmVar9 = pmVar21;
    }
  }
  if (*_DAT_1e01eb5c8 == lStack_e8) {
    return uVar8;
  }
  auVar23 = func_0x00018806c140();
  lVar7 = auVar23._0_8_;
  iVar3 = _WSEventIsQuarantined();
  if (iVar3 != 0) {
    uVar15 = _CGXConnectionForConnectionID(auVar23._8_8_);
    uVar16 = _WSEventIsPerTargetPostableInteraction(lVar7);
    uVar8 = _WSEventQuarantineCheck(lVar7,uVar15,uVar16);
    if ((uVar8 & 1) == 0) {
      _WSEventQuarantineLogDrop(lVar7,uVar15,pmVar9);
      return 0;
    }
    *(undefined8 *)(lVar7 + 0xf8) = 0;
    *(undefined8 *)(lVar7 + 0xf0) = 0;
    *(undefined8 *)(lVar7 + 0x108) = 0;
    *(undefined8 *)(lVar7 + 0x100) = 0;
  }
  return 1;
}

