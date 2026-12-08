
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _SLSDisplaySupportsNonCompositingGainMapMode
                (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
                ulong param_5)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  int iVar5;
  long lVar6;
  long lVar7;
  ulong uVar8;
  undefined4 *extraout_x1;
  undefined8 *puVar9;
  long lVar10;
  char *pcVar11;
  undefined8 *in_x4;
  undefined4 uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined1 auVar17 [16];
  undefined2 auStack_1e0 [8];
  undefined *puStack_1d0;
  undefined8 uStack_1c8;
  undefined *puStack_1c0;
  undefined *puStack_1b8;
  undefined *puStack_1b0;
  undefined4 *puStack_1a8;
  long ******pppppplStack_1a0;
  code *pcStack_198;
  undefined *puStack_190;
  undefined *puStack_188;
  undefined1 auStack_180 [16];
  long *****ppppplStack_170;
  code *pcStack_168;
  long ****pppplStack_120;
  code *pcStack_118;
  long ***ppplStack_d0;
  code *pcStack_c8;
  undefined4 uStack_c0;
  undefined4 uStack_bc;
  long **pplStack_70;
  code *pcStack_68;
  long *plStack_40;
  code *pcStack_38;
  
  if ((_CGSRunningInServer_didInit & 1) == 0) {
    lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
    if (lVar6 != 0) {
      _CGSRunningInServer_runningInServer = '\x01';
    }
    _CGSRunningInServer_didInit = 1;
  }
  if (_CGSRunningInServer_runningInServer == '\x01') {
    auVar17 = func_0x00018806e460("SLSDisplaySupportsNonCompositingGainMapMode","CGSDisplay.cc",
                                  0x624,s__CGSRunningInServer___182ca5302);
    pcStack_38 = _SLSGetDisplayMenubarHeight;
    plStack_40 = (long *)((long)register0x00000008 + -0x10);
    if ((_CGSRunningInServer_didInit & 1) == 0) {
      lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
      if (lVar6 != 0) {
        _CGSRunningInServer_runningInServer = '\x01';
      }
      _CGSRunningInServer_didInit = 1;
    }
    if (_CGSRunningInServer_runningInServer == '\x01') {
      pcVar11 = s__CGSRunningInServer___182ca5302;
      puVar9 = (undefined8 *)&DAT_0000063d;
      auVar17 = func_0x00018806e460("SLSGetDisplayMenubarHeight","CGSDisplay.cc");
      uVar13 = auVar17._0_8_;
      pcStack_68 = _SLSDisplayGetCornerRadii;
      pplStack_70 = &plStack_40;
      if ((_CGSRunningInServer_didInit & 1) == 0) {
        lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
        if (lVar6 != 0) {
          _CGSRunningInServer_runningInServer = '\x01';
        }
        _CGSRunningInServer_didInit = 1;
      }
      if (_CGSRunningInServer_runningInServer != '\x01') {
        func_0x000188080980(&__ZL25display_system_state_lock);
        lVar6 = __ZL32get_current_display_system_statev();
        if (lVar6 != 0) {
          lVar6 = __ZNK21CGSDisplaySystemState18displayByDisplayIDEi(lVar6,uVar13);
          iVar5 = 0;
          if (*(int *)(lVar6 + 0x18) != *(int *)(lVar6 + 0x20)) {
            iVar5 = 0x7fffffff;
          }
          if (iVar5 != *(int *)(lVar6 + 4)) {
            uVar13 = *(undefined8 *)(lVar6 + 0xe0);
            uVar14 = *(undefined8 *)(lVar6 + 0xe8);
            uVar15 = *(undefined8 *)(lVar6 + 0xd0);
            if (pcVar11 != (char *)0x0) {
              *(undefined8 *)pcVar11 = *(undefined8 *)(lVar6 + 0xd8);
            }
            if (in_x4 != (undefined8 *)0x0) {
              *in_x4 = uVar15;
            }
            if (auVar17._8_8_ != (undefined8 *)0x0) {
              *auVar17._8_8_ = uVar14;
            }
            if (puVar9 != (undefined8 *)0x0) {
              *puVar9 = uVar13;
            }
            func_0x0001880809a0(&__ZL25display_system_state_lock);
            return 0;
          }
        }
        _SLSLogBreak();
        uVar13 = _default_log;
        iVar5 = func_0x0001880770b0(_default_log,0x10);
        if (iVar5 != 0) {
          uStack_c0 = (undefined4)DAT_182c55280;
          uStack_bc = 1000;
          func_0x000188075f50(&MACH_HEADER,uVar13,0x10,"error requesting preset uuid (0x%x)",
                              &uStack_c0,8);
        }
        func_0x0001880809a0(&__ZL25display_system_state_lock);
        return 1000;
      }
      auVar17 = func_0x00018806e460("SLSDisplayGetCornerRadii","CGSDisplay.cc",0x662,
                                    s__CGSRunningInServer___182ca5302);
      puVar9 = auVar17._8_8_;
      pcStack_c8 = _SLSGetDisplayHardwareBounds;
      ppplStack_d0 = &pplStack_70;
      if ((_CGSRunningInServer_didInit & 1) == 0) {
        lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
        if (lVar6 != 0) {
          _CGSRunningInServer_runningInServer = '\x01';
        }
        _CGSRunningInServer_didInit = 1;
      }
      puVar4 = _DAT_1e0164d90;
      if (_CGSRunningInServer_runningInServer != '\x01') {
        uVar13 = *_DAT_1e0164d90;
        uVar15 = _DAT_1e0164d90[3];
        uVar14 = _DAT_1e0164d90[2];
        puVar9[1] = _DAT_1e0164d90[1];
        *puVar9 = uVar13;
        puVar9[3] = uVar15;
        puVar9[2] = uVar14;
        uVar16 = *puVar4;
        uVar15 = puVar4[1];
        uVar14 = puVar4[2];
        uVar13 = puVar4[3];
        func_0x000188080980(&__ZL25display_system_state_lock);
        lVar6 = __ZL32get_current_display_system_statev();
        if (lVar6 != 0) {
          lVar6 = __ZNK21CGSDisplaySystemState18displayByDisplayIDEi(lVar6,auVar17._0_8_);
          iVar5 = 0;
          if (*(int *)(lVar6 + 0x18) != *(int *)(lVar6 + 0x20)) {
            iVar5 = 0x7fffffff;
          }
          puVar1 = puVar4 + 3;
          puVar2 = puVar4 + 2;
          puVar3 = puVar4 + 1;
          if (iVar5 != *(int *)(lVar6 + 4)) {
            puVar1 = (undefined8 *)(lVar6 + 0x90);
            puVar2 = (undefined8 *)(lVar6 + 0x88);
            puVar3 = (undefined8 *)(lVar6 + 0x80);
            puVar4 = (undefined8 *)(lVar6 + 0x78);
          }
          uVar13 = *puVar1;
          uVar14 = *puVar2;
          uVar15 = *puVar3;
          uVar16 = *puVar4;
        }
        func_0x0001880809a0(&__ZL25display_system_state_lock);
        *puVar9 = uVar16;
        puVar9[1] = uVar15;
        puVar9[2] = uVar14;
        puVar9[3] = uVar13;
        return 0;
      }
      auVar17 = func_0x00018806e460("SLSGetDisplayHardwareBounds","CGSDisplay.cc",0x67f,
                                    s__CGSRunningInServer___182ca5302);
      pcStack_118 = _SLSCopyDisplayRegion;
      pppplStack_120 = &ppplStack_d0;
      if ((_CGSRunningInServer_didInit & 1) == 0) {
        lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
        if (lVar6 != 0) {
          _CGSRunningInServer_runningInServer = '\x01';
        }
        _CGSRunningInServer_didInit = 1;
      }
      if (_CGSRunningInServer_runningInServer != '\x01') {
        *auVar17._8_8_ = 0;
        uVar16 = *_DAT_1e0164d90;
        uVar13 = _DAT_1e0164d90[1];
        uVar14 = _DAT_1e0164d90[2];
        uVar15 = _DAT_1e0164d90[3];
        func_0x000188080980(&__ZL25display_system_state_lock);
        lVar6 = __ZL32get_current_display_system_statev();
        if (lVar6 != 0) {
          uVar16 = _CGSDisplaySystemStateGetBounds(lVar6,auVar17._0_8_);
          uVar13 = param_2;
          uVar14 = param_3;
          uVar15 = param_4;
        }
        func_0x0001880809a0(&__ZL25display_system_state_lock);
        uVar13 = func_0x00018807f020(uVar16,uVar13,uVar14,uVar15);
        *auVar17._8_8_ = uVar13;
        return 0;
      }
      func_0x00018806e460("SLSCopyDisplayRegion","CGSDisplay.cc",0x691,
                          s__CGSRunningInServer___182ca5302);
      puStack_190 = &DAT_1eb1b6000;
      puStack_188 = &DAT_1ed948000;
      pcStack_168 = _SLSGetDisplayDepth;
      ppppplStack_170 = &pppplStack_120;
      auStack_180 = auVar17;
      if ((_CGSRunningInServer_didInit & 1) == 0) {
        lVar6 = func_0x000188080be0("__SLSERVER","__slserver");
        if (lVar6 != 0) {
          _CGSRunningInServer_runningInServer = '\x01';
        }
        _CGSRunningInServer_didInit = 1;
      }
      if (_CGSRunningInServer_runningInServer != '\x01') {
        *extraout_x1 = 4;
        return 0;
      }
      lVar10 = 0x6a2;
      auVar17 = func_0x00018806e460("SLSGetDisplayDepth","CGSDisplay.cc",0x6a2,
                                    s__CGSRunningInServer___182ca5302);
      lVar6 = auVar17._8_8_;
      puStack_1d0 = &DAT_1ed948000;
      puStack_1c0 = &DAT_1eb1b6000;
      puStack_1b8 = &DAT_1eb1b6000;
      puStack_1b0 = &DAT_1ed948000;
      pcStack_198 = _SLSGetDisplayPixelEncodingOfLength;
      uStack_1c8 = uVar13;
      puStack_1a8 = extraout_x1;
      pppppplStack_1a0 = &ppppplStack_170;
      if ((_CGSRunningInServer_didInit & 1) == 0) {
        lVar7 = func_0x000188080be0("__SLSERVER","__slserver");
        if (lVar7 != 0) {
          _CGSRunningInServer_runningInServer = '\x01';
        }
        _CGSRunningInServer_didInit = 1;
      }
      if (_CGSRunningInServer_runningInServer == '\x01') {
        lVar6 = func_0x00018806e460("SLSGetDisplayPixelEncodingOfLength","CGSDisplay.cc",0x6d9,
                                    s__CGSRunningInServer___182ca5302);
        if ((lVar6 == 0) || (*(long *)(lVar6 + 0x10) == 0)) {
          uVar8 = 0;
        }
        else {
          uVar8 = func_0x000188073100(*(long *)(lVar6 + 0x10),&cfstringStruct_1e2252030);
          if (uVar8 != 0) {
            func_0x000188073790(uVar8);
          }
        }
        return uVar8;
      }
      if ((lVar6 == 0) || (lVar10 == 0)) {
        _SLSLogBreak();
        uVar13 = _default_log;
        iVar5 = func_0x0001880770b0(_default_log,0x10);
        if (iVar5 != 0) {
          auStack_1e0[0] = 0;
          func_0x000188075f50(&MACH_HEADER,uVar13,0x10,"Null encoding pointer",auStack_1e0,2);
        }
        return 0x3e9;
      }
      func_0x00018806c2f0(lVar6,lVar10);
      func_0x000188080980(&__ZL25display_system_state_lock);
      lVar7 = __ZL32get_current_display_system_statev();
      if (lVar7 != 0) {
        lVar7 = __ZNK21CGSDisplaySystemState18displayByDisplayIDEi(lVar7,auVar17._0_8_);
        iVar5 = 0;
        if (*(int *)(lVar7 + 0x18) != *(int *)(lVar7 + 0x20)) {
          iVar5 = 0x7fffffff;
        }
        if (iVar5 != *(int *)(lVar7 + 4)) {
          if ((ulong)(long)*(int *)(lVar7 + 0x1f0) <
              (ulong)((*(long *)(lVar7 + 0x1e0) - *(long *)(lVar7 + 0x1d8) >> 4) *
                     -0x71c71c71c71c71c7)) {
            lVar7 = *(long *)(lVar7 + 0x1d8) + (long)*(int *)(lVar7 + 0x1f0) * 0x90;
          }
          else {
            lVar7 = __Z21CGSGetDisplayModeNullv();
          }
          uVar8 = *(ulong *)(lVar7 + 0x48);
          if (-1 < (char)*(byte *)(lVar7 + 0x57)) {
            uVar8 = (ulong)*(byte *)(lVar7 + 0x57);
          }
          uVar13 = func_0x0001880808a0(uVar8 + 1,0x1000c8077774924);
          func_0x00018806c2f0(uVar13,uVar8 + 1);
          puVar9 = *(undefined8 **)(lVar7 + 0x40);
          if (-1 < *(char *)(lVar7 + 0x57)) {
            puVar9 = (undefined8 *)(lVar7 + 0x40);
          }
          func_0x00018806c7d0(uVar13,puVar9,uVar8 + 1);
          func_0x0001880809a0(&__ZL25display_system_state_lock);
          func_0x00018806c7d0(lVar6,uVar13,lVar10);
          func_0x000188080880(uVar13);
          return 0;
        }
      }
      func_0x0001880809a0(&__ZL25display_system_state_lock);
      return 0;
    }
    *auVar17._8_8_ = 0;
    func_0x000188080980(&__ZL25display_system_state_lock);
    lVar6 = __ZL32get_current_display_system_statev();
    if (lVar6 != 0) {
      lVar6 = __ZNK21CGSDisplaySystemState18displayByDisplayIDEi(lVar6,auVar17._0_8_);
      iVar5 = 0;
      if (*(int *)(lVar6 + 0x18) != *(int *)(lVar6 + 0x20)) {
        iVar5 = 0x7fffffff;
      }
      if (iVar5 != *(int *)(lVar6 + 4)) {
        uVar12 = *(undefined4 *)(lVar6 + 200);
        goto LAB_18284d31c;
      }
    }
    uVar12 = 0;
LAB_18284d31c:
    func_0x0001880809a0(&__ZL25display_system_state_lock);
    *auVar17._8_8_ = uVar12;
    return 0;
  }
  if ((int)param_5 == 0) goto LAB_18284d238;
  func_0x000188080980(&__ZL25display_system_state_lock);
  lVar6 = __ZL32get_current_display_system_statev();
  if (lVar6 == 0) {
LAB_18284d220:
    param_5 = 0;
  }
  else {
    lVar6 = __ZNK21CGSDisplaySystemState18displayByDisplayIDEi(lVar6,param_5);
    iVar5 = 0;
    if (*(int *)(lVar6 + 0x18) != *(int *)(lVar6 + 0x20)) {
      iVar5 = 0x7fffffff;
    }
    if (iVar5 == *(int *)(lVar6 + 4)) goto LAB_18284d220;
    param_5 = (ulong)*(byte *)(lVar6 + 0x1c2);
  }
  func_0x0001880809a0(&__ZL25display_system_state_lock);
LAB_18284d238:
  return (ulong)((uint)param_5 & 1);
}

