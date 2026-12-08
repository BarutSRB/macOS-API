
/* WARNING: Removing unreachable block (ram,0x000182b11918) */
/* WARNING: Removing unreachable block (ram,0x000182b11880) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _PKGDisplayGetCenterHUDDefaultRect(ulong param_1)

{
  code *pcVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  long *plVar6;
  ulong uVar7;
  undefined8 uVar8;
  undefined8 *puVar9;
  long lVar10;
  char *pcVar11;
  long *plVar12;
  undefined8 *extraout_x1;
  undefined8 *extraout_x1_00;
  undefined8 *extraout_x1_01;
  undefined8 *extraout_x1_02;
  undefined8 *extraout_x1_03;
  undefined8 *extraout_x1_04;
  undefined8 *extraout_x1_05;
  undefined8 *extraout_x1_06;
  uint uVar13;
  long *plVar14;
  long *plVar15;
  long *plVar16;
  long *plVar17;
  undefined8 *puVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  long *plVar21;
  undefined8 *puVar22;
  long *plVar23;
  long *plVar24;
  long *unaff_x25;
  long *unaff_x27;
  long lVar25;
  undefined8 *puVar26;
  undefined8 *puVar27;
  long lStack_460;
  long *plStack_450;
  long *plStack_420;
  long *plStack_418;
  undefined8 *puStack_400;
  undefined8 *puStack_3f8;
  undefined8 *puStack_3f0;
  undefined8 *puStack_3e8;
  undefined8 *puStack_3e0;
  long *plStack_3d0;
  long *plStack_3c8;
  long *plStack_3b0;
  long *plStack_3a8;
  long *plStack_3a0;
  long *plStack_390;
  long *plStack_388;
  long lStack_378;
  long lStack_370;
  long *plStack_360;
  long *plStack_358;
  long *plStack_348;
  long *plStack_340;
  long lStack_338;
  long *plStack_330;
  long *plStack_328;
  undefined4 uStack_320;
  undefined4 uStack_31c;
  undefined4 uStack_318;
  undefined4 uStack_314;
  undefined8 uStack_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined8 uStack_2f0;
  undefined8 uStack_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 *puStack_2d0;
  undefined8 uStack_2c8;
  undefined8 uStack_2c0;
  undefined1 *puStack_2b8;
  undefined8 *puStack_2b0;
  undefined8 uStack_2a8;
  undefined8 uStack_2a0;
  undefined1 *puStack_298;
  undefined8 uStack_290;
  long *plStack_280;
  long *plStack_278;
  undefined8 uStack_270;
  undefined8 uStack_268;
  undefined8 uStack_260;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 *puStack_230;
  undefined8 uStack_228;
  undefined8 uStack_220;
  undefined1 *puStack_218;
  undefined8 *puStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined1 *puStack_1f8;
  undefined8 uStack_1f0;
  long lStack_1e8;
  undefined8 uStack_168;
  undefined8 uStack_160;
  long *plStack_158;
  long lStack_150;
  long lStack_148;
  long *plStack_108;
  long lStack_100;
  long lStack_f8;
  undefined1 auStack_b8 [16];
  long lStack_a8;
  undefined1 **ppuStack_a0;
  code *pcStack_98;
  undefined1 *puStack_80;
  code *pcStack_78;
  undefined1 *puStack_70;
  code *pcStack_68;
  undefined1 *puStack_60;
  code *pcStack_58;
  undefined1 *puStack_50;
  code *pcStack_48;
  undefined1 **ppuStack_40;
  code *pcStack_38;
  undefined1 *puStack_20;
  undefined8 uStack_18;
  
  if (param_1 != 0) {
    return param_1;
  }
  lVar5 = func_0x00018806e460("PKGDisplayGetCenterHUDDefaultRect","PKGDisplay.mm",0xa09,
                              "display != nullptr");
  uStack_18 = _PKGDisplayCurrentModeHasCenterHUD;
  if (lVar5 != 0) {
    puStack_20 = (undefined1 *)((long)register0x00000008 + -0x10);
    iVar3 = __ZN2WS8Features20menu_bar_qfa_enabledEv();
    if (iVar3 == 0) {
      uVar13 = 0;
    }
    else {
      uVar13 = (uint)*(byte *)(lVar5 + 0x88);
    }
    return (ulong)(uVar13 & 1);
  }
  puStack_20 = (undefined1 *)((long)register0x00000008 + -0x10);
  plVar6 = (long *)func_0x00018806e460("PKGDisplayCurrentModeHasCenterHUD","PKGDisplay.mm",0xa14,
                                       "display != nullptr");
  pcStack_38 = _PKGDisplayGetSpaceData;
  ppuStack_40 = &puStack_20;
  if (plVar6 != (long *)0x0) {
    lVar5 = (**(code **)(*plVar6 + 0x18))();
    return *(ulong *)(lVar5 + 0x108);
  }
  plVar6 = (long *)func_0x00018806e460("PKGDisplayGetSpaceData","PKGDisplay.mm",0xa33,
                                       "display != nullptr");
  if (plVar6 != (long *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x000182b11888. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar7 = (**(code **)(*plVar6 + 0x20))();
    return uVar7;
  }
  pcStack_48 = _PKGDisplayGetDescription;
  puStack_50 = (undefined1 *)&ppuStack_40;
  plVar6 = (long *)func_0x00018806e460("PKGDisplayGetDescription","PKGDisplay.mm",0xa44,
                                       "display != nullptr");
  if (plVar6 != (long *)0x0) {
    if (*plVar6 == 0) {
      return 2;
    }
    return (ulong)(plVar6[1] == 0);
  }
  pcStack_58 = _PKGDisplayOperationGetType;
  puStack_60 = (undefined1 *)&puStack_50;
  lVar5 = func_0x00018806e460("PKGDisplayOperationGetType","PKGDisplay.mm",0xa5b,"op != nullptr");
  if (lVar5 != 0) {
    uVar7 = _x_list_copy(*(undefined8 *)(lVar5 + 0x90));
    return uVar7;
  }
  pcStack_68 = _PKGDisplayOperationGroupCopyOperationList;
  puStack_70 = (undefined1 *)&puStack_60;
  uVar8 = func_0x00018806e460("PKGDisplayOperationGroupCopyOperationList","PKGDisplay.mm",0xa72,
                              "op_group != nullptr");
  pcStack_78 = _PKGDisplayAddUpdateHandlerBlock;
  puStack_80 = (undefined1 *)&puStack_70;
  lVar5 = __ZN12_GLOBAL__N_128current_session_display_dataEv();
  if (lVar5 != 0) {
    if ((((ulong)pcStack_78 ^ (long)pcStack_78 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182b11984);
      (*pcVar1)();
    }
    uVar7 = __ZN21PKGSessionDisplayData24add_update_handler_blockEU13block_pointerFvPK24PKGDisplayOperationGroupS2_E
                      (lVar5,uVar8);
    return uVar7;
  }
  auStack_b8 = func_0x00018806e460("PKGDisplayAddUpdateHandlerBlock","PKGDisplay.mm",0xa98,
                                   "pkg_display_data != nullptr");
  pcStack_98 = _PKGDisplayRemoveUpdateHandlerBlock;
  lStack_a8 = *_DAT_1e01cbd68;
  ppuStack_a0 = &puStack_80;
  lVar5 = __ZN12_GLOBAL__N_128current_session_display_dataEv();
  uVar7 = 0;
  if (lVar5 != 0) {
    uVar7 = __ZN12_GLOBAL__N_121DisplayCallbackCenter15remove_callbackERK11CFUUIDBytes
                      (lVar5 + 8,auStack_b8);
  }
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return uVar7;
  }
  lVar5 = func_0x00018806c140();
  lStack_f8 = *_DAT_1e01cbd68;
  if (lVar5 == 0) {
    func_0x00018806e460("PKGDisplayGetUUIDBytes","PKGDisplay.mm",0x8c6,"display != nullptr");
  }
  else {
    uVar19 = *(undefined8 *)(lVar5 + 0x2c);
    uVar20 = *(undefined8 *)(lVar5 + 0x34);
    uVar8 = __ZN2WS8Displays9CAManagerEv();
    __ZNK2WS8Displays7Manager15display_by_uuidE11CFUUIDBytes(&plStack_108,uVar8,uVar19,uVar20);
    if (plStack_108 != (long *)0x0) {
      (**(code **)(*plStack_108 + 0x570))(plStack_108,0);
    }
    uVar7 = 0;
    if (lStack_100 != 0) {
      uVar7 = __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
    }
    if (*_DAT_1e01cbd68 == lStack_f8) {
      return uVar7;
    }
  }
  uVar8 = func_0x00018806c140();
  if (lStack_100 != 0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  lVar5 = func_0x00018806c090(uVar8);
  lStack_148 = *_DAT_1e01cbd68;
  if (lVar5 == 0) {
    func_0x00018806e460("PKGDisplayGetUUIDBytes","PKGDisplay.mm",0x8c6,"display != nullptr");
LAB_182b11c14:
    func_0x000188076560(&_timestamp_scale_predicate,&___block_literal_global_3);
  }
  else {
    uVar19 = *(undefined8 *)(lVar5 + 0x2c);
    uVar20 = *(undefined8 *)(lVar5 + 0x34);
    uVar8 = __ZN2WS8Displays9CAManagerEv();
    __ZNK2WS8Displays7Manager15display_by_uuidE11CFUUIDBytes(&plStack_158,uVar8,uVar19,uVar20);
    if (plStack_158 != (long *)0x0) {
      uStack_168 = 0;
      uStack_160 = 0;
      (**(code **)(*plStack_158 + 0x588))(plStack_158,&uStack_160,&uStack_168);
      if (_timestamp_scale_predicate != -1) goto LAB_182b11c14;
    }
  }
  uVar7 = 0;
  if (lStack_150 != 0) {
    uVar7 = __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  if (*_DAT_1e01cbd68 == lStack_148) {
    return uVar7;
  }
  uVar8 = func_0x00018806c140();
  if (lStack_150 != 0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  func_0x00018806c090(uVar8);
  lStack_1e8 = *_DAT_1e01cbd68;
  puVar9 = (undefined8 *)__ZN12_GLOBAL__N_128current_session_display_dataEv();
  uVar7 = 0;
  if (puVar9 != (undefined8 *)0x0) {
    plVar6 = (long *)*puVar9;
    uVar8 = __ZN12_GLOBAL__N_110DisplaySet6createEv();
    *puVar9 = uVar8;
    if ((*(byte *)(plVar6 + 10) & 1) == 0) {
      func_0x00018806e460("deactivate","PKGDisplay.mm",0x5fb,"_is_active");
LAB_182b12a30:
      func_0x00018806e460("LogicalOperationGroup","PKGDisplay.mm",0x6d0,"new_main != nullptr");
LAB_182b12a50:
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(1,0x182b12a54);
      (*pcVar1)();
    }
    *(undefined1 *)(plVar6 + 10) = 0;
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&plStack_280,plVar6);
    uVar8 = DAT_182c556f8;
    if (plStack_280 != plStack_278) {
      plVar24 = plStack_280;
      do {
        lVar5 = *plVar24;
        if ((*(byte *)(lVar5 + 0xc6) & 1) == 0) {
          lVar10 = __ZN10PKGDisplay11uuid_stringEv(lVar5);
          _SLSLogBreak();
          uVar19 = _default_log;
          iVar3 = func_0x0001880770b0(_default_log,0x10);
          if (iVar3 != 0) {
            pcVar11 = "<No UUID>";
            if (lVar10 != 0) {
              pcVar11 = (char *)func_0x000188073e40(lVar10,0x8000100);
            }
            uStack_320 = (undefined4)uVar8;
            uStack_31c = SUB84(pcVar11,0);
            uStack_318 = (undefined4)((ulong)pcVar11 >> 0x20);
            func_0x000188075f50(&MACH_HEADER,uVar19,0x10,"PKGDisplay %{public}s is already inactive"
                                ,&uStack_320,0xc);
          }
        }
        *(undefined1 *)(lVar5 + 0xc6) = 0;
        plVar24 = plVar24 + 1;
      } while (plVar24 != plStack_278);
    }
    if (plStack_280 != (long *)0x0) {
      func_0x000188080890(plStack_280);
    }
    uVar8 = *puVar9;
    uStack_240 = 0;
    uStack_248 = 0;
    uStack_250 = 0;
    uStack_258 = 0;
    uStack_260 = 0;
    uStack_268 = 0;
    uStack_270 = 0;
    plStack_278 = (long *)0x0;
    puStack_230 = &uStack_228;
    uStack_228 = 0;
    uStack_220 = 0;
    puStack_218 = &DAT_aaaaaaaaaaaaaa00;
    uStack_238 = 0;
    puStack_210 = &uStack_208;
    uStack_208 = 0;
    uStack_200 = 0;
    puStack_1f8 = &DAT_aaaaaaaaaaaaaa00;
    uStack_1f0 = 0;
    plStack_280 = (long *)&DAT_1e2238ba0;
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&uStack_320,plVar6);
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&plStack_348,uVar8);
    plVar17 = plStack_340;
    plVar12 = plStack_348;
    plVar21 = (long *)CONCAT44(uStack_31c,uStack_320);
    plVar24 = (long *)CONCAT44(uStack_314,uStack_318);
    if (plStack_348 != plStack_340) {
      plVar15 = plStack_348;
      do {
        lVar5 = *plVar15;
        plStack_358 = *(long **)(lVar5 + 0x34);
        plStack_360 = *(long **)(lVar5 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar6 + 6,&plStack_360);
        plVar14 = (long *)*extraout_x1;
        if (plVar14 == (long *)0x0 || plVar14 == plVar6 + 7) {
          lVar10 = 0;
        }
        else {
          lVar10 = plVar14[6];
          if ((lVar10 != 0) && (plVar21 != plVar24)) {
            plVar14 = plVar21;
            do {
              if (*plVar14 == lVar10) {
                lVar25 = (long)plVar24 - (long)(plVar14 + 1);
                func_0x00018806c560(plVar14,plVar14 + 1,lVar25);
                plVar24 = (long *)((long)plVar14 + lVar25);
                break;
              }
              plVar14 = plVar14 + 1;
            } while (plVar14 != plVar24);
          }
        }
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&plStack_280,lVar10,lVar5);
        plVar15 = plVar15 + 1;
      } while (plVar15 != plVar17);
      uStack_318 = SUB84(plVar24,0);
      uStack_314 = (undefined4)((ulong)plVar24 >> 0x20);
    }
    if (plVar21 != plVar24) {
      plVar17 = plVar21;
      do {
        plVar15 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&plStack_280,*plVar17,0);
        plVar17 = plVar15;
      } while (plVar15 != plVar24);
    }
    __ZN24PKGDisplayOperationGroup13build_op_listEv(&plStack_280);
    if (plVar12 != (long *)0x0) {
      func_0x000188080890();
    }
    if (plVar21 != (long *)0x0) {
      func_0x000188080890(plVar21);
    }
    plVar21 = (long *)*puVar9;
    uStack_2e0 = 0;
    uStack_2e8 = 0;
    uStack_2f0 = 0;
    uStack_2f8 = 0;
    uStack_300 = 0;
    uStack_308 = 0;
    uStack_310 = 0;
    uStack_318 = 0;
    uStack_314 = 0;
    uStack_2c8 = 0;
    uStack_2c0 = 0;
    puStack_2b8 = &DAT_aaaaaaaaaaaaaa00;
    uStack_2d8 = 0;
    uStack_2a8 = 0;
    uStack_2a0 = 0;
    puStack_298 = &DAT_aaaaaaaaaaaaaa00;
    uStack_290 = 0;
    uStack_320 = 0xe2238bc8;
    uStack_31c = 1;
    plVar24 = (long *)*plVar6;
    do {
      if (plVar24 == (long *)plVar6[1]) {
        lVar5 = 0;
        break;
      }
      lVar5 = *plVar24;
      plVar24 = plVar24 + 1;
    } while (*(char *)(lVar5 + 0xc0) != '\x01');
    plVar24 = (long *)*plVar21;
    do {
      puStack_2d0 = &uStack_2c8;
      puStack_2b0 = &uStack_2a8;
      if (plVar24 == (long *)plVar21[1]) goto LAB_182b12a30;
      lVar10 = *plVar24;
      plVar24 = plVar24 + 1;
    } while ((*(byte *)(lVar10 + 0xc0) & 1) == 0);
    __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,lVar5,lVar10);
    __ZNK12_GLOBAL__N_110DisplaySet7mastersEv(&plStack_348,*plVar6,plVar6[1]);
    unaff_x27 = plStack_348;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_360,plStack_348,plStack_340);
    plVar12 = plStack_360;
    for (plVar24 = plStack_360; plVar24 != plStack_358; plVar24 = plVar24 + 1) {
      if (*plVar24 == lVar5) {
        lVar25 = (long)plStack_358 - (long)(plVar24 + 1);
        func_0x00018806c560(plVar24,plVar24 + 1,lVar25);
        plStack_358 = (long *)((long)plVar24 + lVar25);
        break;
      }
    }
    plVar17 = plStack_358;
    __ZNK12_GLOBAL__N_110DisplaySet7mastersEv(&lStack_378,*plVar21,plVar21[1]);
    lStack_460 = lStack_378;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_390,lStack_378,lStack_370);
    plStack_450 = plStack_390;
    for (plVar24 = plStack_390; plVar24 != plStack_388; plVar24 = plVar24 + 1) {
      if (*plVar24 == lVar10) {
        lVar25 = (long)plStack_388 - (long)(plVar24 + 1);
        func_0x00018806c560(plVar24,plVar24 + 1,lVar25);
        plStack_388 = (long *)((long)plVar24 + lVar25);
        break;
      }
    }
    plVar24 = plStack_388;
    if ((long)plStack_340 - (long)plStack_348 == lStack_370 - lStack_378) {
      if (plStack_348 != plStack_340) {
        plVar15 = plStack_348;
        do {
          plVar14 = plVar15 + 1;
          plStack_3a8 = *(long **)(*plVar15 + 0x34);
          plStack_3b0 = *(long **)(*plVar15 + 0x2c);
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar21 + 6,&plStack_3b0);
          plVar15 = (long *)*extraout_x1_00;
          if ((plVar15 == (long *)0x0 || plVar15 == plVar21 + 7) ||
             ((long *)plVar15[6] == (long *)0x0)) goto LAB_182b1225c;
          uVar7 = (**(code **)(*(long *)plVar15[6] + 0x10))();
          if ((uVar7 & 1) == 0) goto LAB_182b1225c;
          plVar15 = plVar14;
        } while (plVar14 != plStack_340);
      }
      if (lVar5 != 0) {
        plVar15 = *(long **)(lVar5 + 0x2c);
        lVar5 = *(long *)(lVar5 + 0x34);
        plStack_3b0 = *(long **)(lVar10 + 0x2c);
        plStack_3a8 = *(long **)(lVar10 + 0x34);
        if (!(plVar15 == plStack_3b0 && (long *)lVar5 == plStack_3a8)) {
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar6 + 6,&plStack_3b0);
          plVar23 = (long *)0x0;
          plVar14 = (long *)*extraout_x1_01;
          if ((plVar14 != (long *)0x0) && (plVar14 != plVar6 + 7)) {
            plVar23 = (long *)plVar14[6];
          }
          plStack_3b0 = plVar15;
          plStack_3a8 = (long *)lVar5;
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar21 + 6,&plStack_3b0);
          plVar14 = (long *)0x0;
          plVar15 = (long *)*extraout_x1_02;
          if ((plVar15 != (long *)0x0) && (plVar15 != plVar21 + 7)) {
            plVar14 = (long *)plVar15[6];
          }
          if (plVar23 != (long *)0x0) {
            iVar4 = (**(code **)(*plVar23 + 0x10))(plVar23);
            iVar3 = 0;
            if (plVar14 != (long *)0x0) {
              iVar3 = iVar4;
            }
            if (iVar3 == 1) {
              iVar3 = (**(code **)(*plVar14 + 0x10))(plVar14);
              if (iVar3 != 0) {
                __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_
                          (&uStack_320,plVar23,plVar14);
                if (plVar12 != plVar17) {
                  plVar15 = plVar12;
                  do {
                    if ((long *)*plVar15 == plVar23) {
                      lVar5 = (long)plVar17 - (long)(plVar15 + 1);
                      func_0x00018806c560(plVar15,plVar15 + 1,lVar5);
                      plVar17 = (long *)((long)plVar15 + lVar5);
                      plStack_358 = plVar17;
                      break;
                    }
                    plVar15 = plVar15 + 1;
                  } while (plVar15 != plVar17);
                }
                for (plVar15 = plStack_390; plVar15 != plVar24; plVar15 = plVar15 + 1) {
                  if ((long *)*plVar15 == plVar14) {
                    lVar5 = (long)plVar24 - (long)(plVar15 + 1);
                    func_0x00018806c560(plVar15,plVar15 + 1,lVar5);
                    plVar24 = (long *)((long)plVar15 + lVar5);
                    plStack_388 = plVar24;
                    break;
                  }
                }
              }
            }
          }
        }
      }
    }
LAB_182b1225c:
    plStack_3b0 = (long *)0x0;
    plStack_3a8 = (long *)0x0;
    plStack_3a0 = (long *)0x0;
    if (plStack_390 == plVar24) {
      plVar15 = (long *)0x0;
    }
    else {
      plVar15 = (long *)0x0;
      plVar14 = plStack_390;
      do {
        lVar5 = *plVar14;
        plStack_3c8 = *(long **)(lVar5 + 0x34);
        plStack_3d0 = *(long **)(lVar5 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar6 + 6,&plStack_3d0);
        plVar23 = (long *)*extraout_x1_03;
        if ((plVar23 != (long *)0x0 && plVar23 != plVar6 + 7) &&
           (plVar23 = (long *)plVar23[6], plVar23 != (long *)0x0)) {
          iVar3 = (**(code **)(*plVar23 + 0x10))(plVar23);
          if (iVar3 != 0 && plVar12 != plVar17) {
            plVar16 = plVar12;
            do {
              if ((long *)*plVar16 == plVar23) {
                lVar10 = (long)plVar17 - (long)(plVar16 + 1);
                func_0x00018806c560(plVar16,plVar16 + 1,lVar10);
                plVar17 = (long *)((long)plVar16 + lVar10);
                __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_
                          (&uStack_320,plVar23,lVar5);
                goto LAB_182b122e8;
              }
              plVar16 = plVar16 + 1;
            } while (plVar16 != plVar17);
          }
        }
        if (plVar15 < plStack_3a0) {
          plStack_3a8 = plVar15 + 1;
          *plVar15 = lVar5;
        }
        else {
          plStack_3a8 = (long *)__ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                          (&plStack_3b0,lVar5);
        }
        plVar15 = plStack_3a8;
LAB_182b122e8:
        plVar14 = plVar14 + 1;
      } while (plVar14 != plVar24);
      plStack_358 = plVar17;
    }
    if (plVar12 != plVar17) {
      plVar24 = plVar12;
      do {
        plVar14 = plVar24 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,*plVar24,0);
        plVar24 = plVar14;
      } while (plVar14 != plVar17);
    }
    plVar24 = plStack_3b0;
    if (plStack_3b0 != plVar15) {
      plVar17 = plStack_3b0;
      do {
        plVar14 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,0,*plVar17);
        plVar17 = plVar14;
      } while (plVar14 != plVar15);
    }
    __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
              (&puStack_3e8,plVar6 + 3);
    puVar22 = puStack_3e8;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_3d0,puStack_3e8,puStack_3e0);
    if (puVar22 != (undefined8 *)0x0) {
      func_0x000188080890(puVar22);
    }
    __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
              (&puStack_400,plVar21 + 3);
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&puStack_3e8,puStack_400,puStack_3f8);
    if (puStack_400 != (undefined8 *)0x0) {
      func_0x000188080890(puStack_400);
    }
    plVar21 = plStack_3d0;
    puStack_400 = (undefined8 *)0x0;
    puStack_3f8 = (undefined8 *)0x0;
    puStack_3f0 = (undefined8 *)0x0;
    unaff_x25 = plStack_3c8;
    if (puStack_3e8 == puStack_3e0) {
      puVar27 = (undefined8 *)0x0;
    }
    else {
      puVar26 = (undefined8 *)0x0;
      puVar22 = puStack_3e8;
      do {
        plVar15 = (long *)*puVar22;
        plStack_418 = *(long **)((long)plVar15 + 0x34);
        plStack_420 = *(long **)((long)plVar15 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar6 + 6,&plStack_420);
        plVar17 = (long *)*extraout_x1_04;
        if ((plVar17 == (long *)0x0 || plVar17 == plVar6 + 7) ||
           (plVar17 = (long *)plVar17[6], plVar17 == (long *)0x0)) {
LAB_182b1250c:
          if (puVar26 < puStack_3f0) {
            puStack_3f8 = puVar26 + 1;
            *puVar26 = plVar15;
          }
          else {
            puStack_3f8 = (undefined8 *)
                          __ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                    (&puStack_400,plVar15);
          }
          puVar26 = puStack_3f8;
        }
        else {
          uVar7 = (**(code **)(*plVar17 + 0x10))(plVar17);
          if ((uVar7 & 1) != 0) goto LAB_182b1250c;
          lVar5 = (**(code **)(*plVar17 + 0x18))(plVar17);
          lVar10 = (**(code **)(*plVar15 + 0x18))(plVar15);
          if (lVar5 == 0 || lVar10 == 0) goto LAB_182b1250c;
          plStack_418 = *(long **)(lVar5 + 0x34);
          plStack_420 = *(long **)(lVar5 + 0x2c);
          plStack_328 = *(long **)(lVar10 + 0x34);
          plStack_330 = *(long **)(lVar10 + 0x2c);
          if (plStack_420 != plStack_330 || plStack_418 != plStack_328) goto LAB_182b1250c;
          if (plVar21 != unaff_x25) {
            plVar14 = plVar21;
            do {
              if ((long *)*plVar14 == plVar17) {
                lVar5 = (long)unaff_x25 - (long)(plVar14 + 1);
                func_0x00018806c560(plVar14,plVar14 + 1,lVar5);
                unaff_x25 = (long *)((long)plVar14 + lVar5);
                break;
              }
              plVar14 = plVar14 + 1;
            } while (plVar14 != unaff_x25);
          }
          __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,plVar17,plVar15);
        }
        puVar27 = puStack_400;
        puVar22 = puVar22 + 1;
      } while (puVar22 != puStack_3e0);
      plStack_3c8 = unaff_x25;
      if (puStack_400 != puVar26) {
        puVar22 = puStack_400;
        do {
          plVar21 = (long *)*puVar22;
          lVar5 = (**(code **)(*plVar21 + 0x18))(plVar21);
          if (lVar5 == 0) {
            func_0x00018806e460("op_with_new_display","PKGDisplay.mm",0x674,"display != nullptr");
            goto LAB_182b12a50;
          }
          plStack_418 = *(long **)(lVar5 + 0x34);
          plStack_420 = *(long **)(lVar5 + 0x2c);
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (&puStack_2b0,&plStack_420);
          puVar18 = (undefined8 *)*extraout_x1_05;
          if (((puVar18 == (undefined8 *)0x0 || puVar18 == &uStack_2a8) ||
              ((long *)puVar18[6] == (long *)0x0)) ||
             (plVar17 = *(long **)puVar18[6], plVar17 == (long *)0x0)) {
LAB_182b126bc:
            __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,0,plVar21);
          }
          else {
            lVar5 = (**(code **)(*plVar17 + 0x18))();
            if (lVar5 == 0) goto LAB_182b126bc;
            __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
                      (&plStack_420,lVar5 + 0xe0);
            plVar14 = plStack_418;
            plVar15 = plStack_420;
            plVar17 = plStack_420;
            do {
              if (plVar17 == plVar14) {
                bVar2 = true;
                goto joined_r0x000182b126ac;
              }
              lVar5 = *plVar17;
              if (lVar5 == 0) {
                func_0x00018806e460("op_with_old_display","PKGDisplay.mm",0x66d,"display != nullptr"
                                   );
                goto LAB_182b12a50;
              }
              plStack_328 = *(long **)(lVar5 + 0x34);
              plStack_330 = *(long **)(lVar5 + 0x2c);
              __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                        (&puStack_2d0,&plStack_330);
              puVar18 = (undefined8 *)*extraout_x1_06;
            } while ((puVar18 != (undefined8 *)0x0 && puVar18 != &uStack_2c8) &&
                    (plVar17 = plVar17 + 1, puVar18[6] != 0));
            if (plStack_3d0 != unaff_x25) {
              plVar17 = plStack_3d0;
              do {
                if (*plVar17 == lVar5) {
                  lVar10 = (long)unaff_x25 - (long)(plVar17 + 1);
                  func_0x00018806c560(plVar17,plVar17 + 1,lVar10);
                  unaff_x25 = (long *)((long)plVar17 + lVar10);
                  plStack_3c8 = unaff_x25;
                  break;
                }
                plVar17 = plVar17 + 1;
              } while (plVar17 != unaff_x25);
            }
            __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,lVar5,plVar21);
            bVar2 = false;
joined_r0x000182b126ac:
            if (plVar15 != (long *)0x0) {
              func_0x000188080890(plVar15);
            }
            if (bVar2) goto LAB_182b126bc;
          }
          puVar22 = puVar22 + 1;
        } while (puVar22 != puVar26);
      }
    }
    plVar21 = plStack_3d0;
    if (plStack_3d0 != unaff_x25) {
      plVar17 = plStack_3d0;
      do {
        plVar15 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_320,*plVar17,0);
        plVar17 = plVar15;
      } while (plVar15 != unaff_x25);
    }
    __ZN24PKGDisplayOperationGroup13build_op_listEv(&uStack_320);
    if (puVar27 != (undefined8 *)0x0) {
      func_0x000188080890(puVar27);
    }
    if (puStack_3e8 != (undefined8 *)0x0) {
      func_0x000188080890(puStack_3e8);
    }
    if (plVar21 != (long *)0x0) {
      func_0x000188080890(plVar21);
    }
    if (plVar24 != (long *)0x0) {
      func_0x000188080890(plVar24);
    }
    if (plStack_390 != (long *)0x0) {
      func_0x000188080890(plStack_390);
    }
    if (lStack_378 != 0) {
      func_0x000188080890(lStack_378);
    }
    if (plVar12 != (long *)0x0) {
      func_0x000188080890(plVar12);
    }
    if (plStack_348 != (long *)0x0) {
      func_0x000188080890(plStack_348);
    }
    plVar24 = (long *)puVar9[1];
    plVar21 = (long *)puVar9[2];
    plStack_340 = (long *)0x0;
    lStack_338 = 0;
    plStack_348 = (long *)0x0;
    lVar5 = (long)plVar21 - (long)plVar24;
    if (lVar5 != 0) {
      if (lVar5 < 0) goto LAB_182b12a58;
      plVar12 = (long *)func_0x0001880808c0(lVar5,0x20c00a4a59cd2);
      lStack_338 = (long)plVar12 + lVar5;
      plStack_340 = plVar12;
      do {
        plVar17 = plStack_340;
        lVar5 = plVar24[1];
        lVar10 = *plVar24;
        plVar17[1] = plVar24[1];
        *plVar17 = lVar10;
        if (lVar5 != 0) {
          plVar15 = (long *)(lVar5 + 0x10);
          *plVar15 = *plVar15 + 1;
        }
        plVar24 = plVar24 + 2;
        plStack_340 = plVar17 + 2;
      } while (plVar24 != plVar21);
      unaff_x25 = (long *)0x1;
      plStack_348 = plVar12;
      do {
        lVar5 = plVar12[1];
        if (lVar5 != 0) {
          plVar24 = (long *)*plVar12;
          lVar10 = *(long *)(lVar5 + 0x10);
          *(long *)(lVar5 + 0x10) = lVar10 + 1;
          lVar10 = func_0x00018807b120(lVar10,lVar5);
          if (lVar10 != 0) {
            if (plVar24 != (long *)0x0) {
              (**(code **)(*plVar24 + 8))(plVar24,&plStack_280,&uStack_320);
            }
            __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(lVar10);
          }
          func_0x00018807b110(lVar5);
        }
        bVar2 = plVar12 != plVar17;
        plVar12 = plVar12 + 2;
      } while (bVar2);
    }
    __ZNSt3__16vectorINS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEENS_9allocatorIS4_EEED1B9nqn220106Ev
              (&plStack_348);
    __ZN12_GLOBAL__N_110DisplaySetD1Ev(plVar6);
    func_0x000188080890();
    __ZN24PKGDisplayOperationGroupD2Ev(&uStack_320);
    uVar7 = __ZN24PKGDisplayOperationGroupD2Ev(&plStack_280);
  }
  if (*_DAT_1e01cbd68 == lStack_1e8) {
    return uVar7;
  }
  func_0x00018806c140();
LAB_182b12a58:
  uVar8 = __ZSt28__throw_bad_array_new_lengthB9nqn220106v();
  do {
    if (plStack_450 != (long *)0x0) {
      func_0x000188080890(plStack_450);
    }
    if (lStack_460 != 0) {
      func_0x000188080890(lStack_460);
    }
    if (unaff_x25 != (long *)0x0) {
      func_0x000188080890(unaff_x25);
    }
    if (unaff_x27 != (long *)0x0) {
      func_0x000188080890(unaff_x27);
    }
    __ZN24PKGDisplayOperationGroupD2Ev(&uStack_320);
    __ZN24PKGDisplayOperationGroupD2Ev(&plStack_280);
    func_0x00018806c090(uVar8);
    func_0x000188080890();
  } while( true );
}

