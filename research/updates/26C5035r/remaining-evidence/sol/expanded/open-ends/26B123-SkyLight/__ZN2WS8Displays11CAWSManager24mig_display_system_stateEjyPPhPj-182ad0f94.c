
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__ZN2WS8Displays11CAWSManager24mig_display_system_stateEjyPPhPj
          (long *param_1,undefined8 param_2,undefined1 **param_3,char *param_4,undefined4 *param_5,
          undefined4 *param_6)

{
  long lVar1;
  byte bVar2;
  undefined4 uVar3;
  int iVar4;
  undefined8 uVar5;
  long *plVar6;
  undefined8 *puVar7;
  long lVar8;
  undefined1 *puVar9;
  ulong uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  long lVar13;
  long *plVar14;
  undefined1 **ppuVar15;
  char *pcVar16;
  char *pcVar17;
  undefined4 *puVar18;
  undefined4 **ppuVar19;
  undefined4 *puVar20;
  undefined4 *puVar21;
  char *unaff_x20;
  undefined8 uVar22;
  undefined1 **unaff_x21;
  long lVar23;
  undefined1 **ppuVar24;
  undefined8 *puVar26;
  undefined8 *puVar25;
  long lVar27;
  undefined1 auVar28 [16];
  long *plStack_128;
  undefined1 *puStack_120;
  long lStack_118;
  long *plStack_110;
  undefined1 **ppuStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  long **pplStack_f0;
  code *pcStack_e8;
  long *plStack_e0;
  undefined1 *puStack_d8;
  long *plStack_d0;
  undefined1 *puStack_c8;
  long lStack_b8;
  long *plStack_b0;
  undefined1 **ppuStack_a8;
  char *pcStack_a0;
  undefined8 uStack_98;
  long *plStack_90;
  code *pcStack_88;
  undefined4 *local_80;
  undefined4 *local_78;
  undefined8 local_70;
  undefined1 *local_68;
  undefined1 *puStack_60;
  long local_58;
  
  ppuVar19 = &local_80;
  local_58 = *_DAT_1e01cc7f0;
  uVar5 = 1000;
  pcVar16 = param_4;
  puVar18 = param_5;
  if ((param_4 == (char *)0x0) || (param_5 == (undefined4 *)0x0)) {
LAB_182ad136c:
    if (*_DAT_1e01cc7f0 == local_58) {
      return uVar5;
    }
    func_0x00018806c140(uVar5);
    param_4 = unaff_x20;
  }
  else {
    ppuVar24 = (undefined1 **)param_1[0x73];
    unaff_x20 = param_4;
    if ((param_3 != (undefined1 **)0x0) && (param_3 == ppuVar24)) {
      uVar5 = 0;
      param_4[0] = '\0';
      param_4[1] = '\0';
      param_4[2] = '\0';
      param_4[3] = '\0';
      param_4[4] = '\0';
      param_4[5] = '\0';
      param_4[6] = '\0';
      param_4[7] = '\0';
      *param_5 = 0;
      goto LAB_182ad136c;
    }
    unaff_x21 = (undefined1 **)(**(code **)(*param_1 + 0x778))(param_1);
    if (ppuVar24 == (undefined1 **)unaff_x21[0x28]) {
LAB_182ad1308:
      param_1 = (long *)unaff_x21[0x29];
      unaff_x21 = (undefined1 **)unaff_x21[0x2a];
      pcVar16 = (char *)0x2a000001;
      param_3 = unaff_x21;
      iVar4 = func_0x000188076be0(*_DAT_1e01cca78,param_4);
      if (iVar4 == 0) {
        param_3 = unaff_x21;
        func_0x00018806c550(*(undefined8 *)param_4,param_1);
        uVar5 = 0;
        *param_5 = (int)unaff_x21;
      }
      else {
        _SLSLogBreak();
        uVar5 = _default_log;
        iVar4 = func_0x0001880770a0(_default_log,0x10);
        if (iVar4 != 0) {
          local_80 = (undefined4 *)((ulong)local_80 & 0xffffffffffff0000);
          pcVar16 = "Unable to allocate memory for display system state.";
          param_3 = (undefined1 **)&DAT_00000010;
          param_6 = (undefined4 *)0x2;
          func_0x000188075f50(&MACH_HEADER,uVar5);
          puVar18 = (undefined4 *)ppuVar19;
        }
        uVar5 = 1000;
      }
      goto LAB_182ad136c;
    }
    local_80 = (undefined4 *)0x0;
    local_78 = (undefined4 *)0x0;
    local_70 = 0;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,4);
    *local_80 = 0;
    lVar13 = param_1[0x73];
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 8);
    *(long *)((long)local_80 + lVar23) = lVar13;
    lVar13 = __ZNK2WS8Displays11CAWSManager19current_display_setEv(param_1);
    uVar3 = *(undefined4 *)(*(long *)(lVar13 + 0xf0) + 4);
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 4);
    *(undefined4 *)((long)local_80 + lVar23) = uVar3;
    uVar3 = *(undefined4 *)(*(long *)(lVar13 + 0xf0) + 8);
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 4);
    *(undefined4 *)((long)local_80 + lVar23) = uVar3;
    bVar2 = *(byte *)(*(long *)(lVar13 + 0xf0) + 0x14);
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 4);
    *(uint *)((long)local_80 + lVar23) = (uint)bVar2;
    if ((*(byte *)(*(long *)(lVar13 + 0xf0) + 0x16) & 1) == 0) {
      iVar4 = (uint)*(byte *)(*(long *)(lVar13 + 0xf0) + 0x15) << 1;
    }
    else {
      iVar4 = 1;
    }
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 4);
    *(int *)((long)local_80 + lVar23) = iVar4;
    uVar3 = *(undefined4 *)(*(long *)(lVar13 + 0xf0) + 0x18);
    lVar13 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar13 + 4);
    *(undefined4 *)((long)local_80 + lVar13) = uVar3;
    lVar13 = __ZN2WS8Displays11CAWSManager17sync_session_uuidEv(param_1);
    lVar23 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar23 + 1);
    *(bool *)((long)local_80 + lVar23) = lVar13 != 0;
    if (lVar13 != 0) {
      local_68 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_60 = &SUB_aaaaaaaaaaaaaaaa;
      param_3 = &local_68;
      func_0x00018800bf50(lVar13);
      __ZN10CGSEncoder6encodeERK11CFUUIDBytes(&local_80,&local_68);
    }
    plVar6 = (long *)(**(code **)(*param_1 + 0x58))(param_1);
    lVar13 = *plVar6;
    lVar8 = plVar6[1];
    plVar6 = (long *)(**(code **)(*param_1 + 0x98))(param_1);
    lVar23 = *plVar6;
    lVar1 = plVar6[1];
    lVar27 = (long)local_78 - (long)local_80;
    __ZNSt3__16vectorIhNS_9allocatorIhEEE6resizeEm(&local_80,lVar27 + 4);
    *(int *)((long)local_80 + lVar27) =
         (int)((ulong)(lVar1 - lVar23) >> 4) + (int)((ulong)(lVar8 - lVar13) >> 4);
    puVar7 = (undefined8 *)(**(code **)(*param_1 + 0x58))(param_1);
    puVar25 = (undefined8 *)puVar7[1];
    for (puVar7 = (undefined8 *)*puVar7; puVar7 != puVar25; puVar7 = puVar7 + 2) {
      __ZN2WS8Displays11CAWSManager14encode_displayER10CGSEncoderPKNS0_11SLCADisplayE
                (&local_80,*puVar7);
    }
    puVar7 = (undefined8 *)(**(code **)(*param_1 + 0x98))(param_1);
    plVar6 = (long *)puVar7[1];
    for (param_1 = (long *)*puVar7; puVar20 = local_80, param_1 != plVar6; param_1 = param_1 + 2) {
      __ZN2WS8Displays11CAWSManager14encode_displayER10CGSEncoderPKNS0_11SLCADisplayE
                (&local_80,*param_1);
    }
    lVar13 = (long)local_78 - (long)local_80;
    if (lVar13 == 0) {
      lVar8 = 0;
      lVar23 = 0;
LAB_182ad12b8:
      unaff_x21[0x2a] = (undefined1 *)(lVar23 - lVar8);
      puVar9 = (undefined1 *)
               func_0x00018806c510(unaff_x21[0x29],(undefined1 *)(lVar23 - lVar8),0x100004077774924)
      ;
      unaff_x21[0x29] = puVar9;
      func_0x00018806c550(puVar9,lVar8,unaff_x21[0x2a]);
      unaff_x21[0x28] = (undefined1 *)ppuVar24;
      if (lVar8 != 0) {
        func_0x000188080870(lVar8);
      }
      if (local_80 != (undefined4 *)0x0) {
        local_78 = local_80;
        func_0x000188080870();
      }
      goto LAB_182ad1308;
    }
    if (-1 < lVar13) {
      lVar8 = func_0x0001880808a0(lVar13,0x1000c0077774924);
      lVar23 = lVar8 + lVar13;
      func_0x00018806c560(lVar8,puVar20,lVar13);
      goto LAB_182ad12b8;
    }
  }
  uVar5 = __ZSt28__throw_bad_array_new_lengthB9nqn220106v();
  if (param_1 != (long *)0x0) {
    func_0x000188080870(param_1);
  }
  if (local_80 != (undefined4 *)0x0) {
    local_78 = local_80;
    func_0x000188080870();
  }
  ppuVar24 = (undefined1 **)func_0x00018806c090(uVar5);
  pcStack_88 = __ZN2WS8Displays11CAWSManager23mig_accelerator_for_hmdEjiPj;
  lStack_b8 = *_DAT_1e01cc7f0;
  plStack_b0 = param_1;
  ppuStack_a8 = unaff_x21;
  pcStack_a0 = param_4;
  uStack_98 = uVar5;
  plStack_90 = (long *)((long)register0x00000008 + -0x10);
  if (pcVar16 == (char *)0x0) {
    uVar5 = 0x3e9;
  }
  else {
    plStack_d0 = (long *)&SUB_aaaaaaaaaaaaaaaa;
    puStack_c8 = &SUB_aaaaaaaaaaaaaaaa;
    ppuVar15 = param_3;
    pcVar17 = pcVar16;
    __ZNK2WS8Displays7Manager13display_by_idEi(&plStack_d0,ppuVar24);
    if (plStack_d0 == (long *)0x0) {
      __ZNK2WS8Displays7Manager22hardware_display_by_idEi(&plStack_e0,ppuVar24);
      puVar9 = puStack_c8;
      puStack_c8 = puStack_d8;
      plStack_d0 = plStack_e0;
      plStack_e0 = (long *)0x0;
      puStack_d8 = (undefined1 *)0x0;
      ppuVar15 = param_3;
      if ((puVar9 != (undefined1 *)0x0) &&
         (__ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(), ppuVar15 = param_3,
         puStack_d8 != (undefined1 *)0x0)) {
        __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
        ppuVar15 = param_3;
      }
      if (plStack_d0 != (long *)0x0) goto LAB_182ad14a4;
      uVar5 = 0x3eb;
    }
    else {
LAB_182ad14a4:
      uVar10 = (**(code **)(*plStack_d0 + 0x208))();
      if (((uVar10 & 1) == 0) && (uVar10 = (**(code **)(*plStack_d0 + 0x7e0))(), (uVar10 & 1) == 0))
      {
        uVar5 = 0x3ec;
      }
      else {
        uVar3 = (**(code **)(*plStack_d0 + 0x60))();
        uVar5 = 0;
        *(undefined4 *)pcVar16 = uVar3;
      }
    }
    param_3 = ppuVar15;
    pcVar16 = pcVar17;
    unaff_x21 = ppuVar24;
    if (puStack_c8 != (undefined1 *)0x0) {
      __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
      param_3 = ppuVar15;
      pcVar16 = pcVar17;
    }
  }
  if (*_DAT_1e01cc7f0 == lStack_b8) {
    return uVar5;
  }
  uVar11 = func_0x00018806c140();
  if (puStack_c8 != (undefined1 *)0x0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  uVar12 = func_0x00018806c090(uVar11);
  pcStack_e8 = __ZN2WS8Displays11CAWSManager27mig_accelerator_for_displayEjiiPjPi;
  lStack_118 = *_DAT_1e01cc7f0;
  uVar22 = 0x3e9;
  plStack_110 = param_1;
  ppuStack_108 = unaff_x21;
  uStack_100 = uVar5;
  uStack_f8 = uVar11;
  pplStack_f0 = &plStack_90;
  if ((puVar18 != (undefined4 *)0x0) && (param_6 != (undefined4 *)0x0)) {
    plStack_128 = (long *)&SUB_aaaaaaaaaaaaaaaa;
    puStack_120 = &SUB_aaaaaaaaaaaaaaaa;
    puVar20 = puVar18;
    puVar21 = param_6;
    __ZNK2WS8Displays7Manager13display_by_idEi(&plStack_128,uVar12);
    plVar6 = plStack_128;
    if (plStack_128 == (long *)0x0) {
      uVar22 = 0x3ef;
      puVar18 = puVar20;
      param_6 = puVar21;
    }
    else {
      uVar3 = (**(code **)(*plStack_128 + 0x60))(plStack_128);
      uVar22 = 0;
      *puVar18 = uVar3;
      *param_6 = (int)plVar6[0x71];
      puVar18 = puVar20;
      param_6 = puVar21;
    }
    if (puStack_120 != (undefined1 *)0x0) {
      __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
    }
  }
  if (*_DAT_1e01cc7f0 == lStack_118) {
    return uVar22;
  }
  uVar5 = func_0x00018806c140();
  if (puStack_120 != (undefined1 *)0x0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  auVar28 = func_0x00018806c090(uVar5);
  plVar6 = auVar28._0_8_;
  if (pcVar16 == (char *)0x0) {
    return 0x3ef;
  }
  if ((int)puVar18 == 0) {
    return 0x3ef;
  }
  lVar13 = _CGXConnectionForPort(auVar28._8_8_);
  if (lVar13 == 0) {
    return 0x3e9;
  }
  if (((___sessionControlRef == 0) || (*(long *)(___sessionControlRef + 0x20) == 0)) ||
     (*(char *)(*(long *)(___sessionControlRef + 0x20) + 0x5d) != '\x01')) {
    return 0x3f2;
  }
  iVar4 = (**(code **)(*plVar6 + 0x1c0))(plVar6);
  if ((iVar4 == 0) || ((*(byte *)(lVar13 + 0x89) >> 1 & 1) != 0)) {
    plVar14 = (long *)(**(code **)(*plVar6 + 0x88))(plVar6);
    puVar7 = (undefined8 *)plVar14[1];
    puVar25 = (undefined8 *)*plVar14;
    if ((undefined8 *)*plVar14 != puVar7) {
      do {
        puVar26 = puVar25 + 2;
        uVar10 = (**(code **)(*(long *)*puVar25 + 0x378))();
        if ((uVar10 & 1) != 0) break;
        puVar25 = puVar26;
      } while (puVar26 != puVar7);
      if ((uVar10 & 1) != 0) goto LAB_182ad1788;
    }
    uVar5 = __ZN2WS8Displays20configuration_engine21config_via_client_apiEiP16CGSDisplayConfigjPb
                      (plVar6 + 0x77,param_3,pcVar16,puVar18,param_6);
    if ((int)param_3 == 0) {
      *(uint *)(lVar13 + 0x88) = *(uint *)(lVar13 + 0x88) | 0x10;
    }
  }
  else {
LAB_182ad1788:
    uVar5 = 0x3ec;
  }
  return uVar5;
}

