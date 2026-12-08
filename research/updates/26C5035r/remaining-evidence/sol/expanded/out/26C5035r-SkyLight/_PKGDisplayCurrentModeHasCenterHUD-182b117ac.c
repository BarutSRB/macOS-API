
/* WARNING: Removing unreachable block (ram,0x000182b11918) */
/* WARNING: Removing unreachable block (ram,0x000182b11880) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _PKGDisplayCurrentModeHasCenterHUD(long param_1)

{
  code *pcVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  long *plVar5;
  long lVar6;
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
  long lStack_450;
  long *plStack_440;
  long *plStack_410;
  long *plStack_408;
  undefined8 *puStack_3f0;
  undefined8 *puStack_3e8;
  undefined8 *puStack_3e0;
  undefined8 *puStack_3d8;
  undefined8 *puStack_3d0;
  long *plStack_3c0;
  long *plStack_3b8;
  long *plStack_3a0;
  long *plStack_398;
  long *plStack_390;
  long *plStack_380;
  long *plStack_378;
  long lStack_368;
  long lStack_360;
  long *plStack_350;
  long *plStack_348;
  long *plStack_338;
  long *plStack_330;
  long lStack_328;
  long *plStack_320;
  long *plStack_318;
  undefined4 uStack_310;
  undefined4 uStack_30c;
  undefined4 uStack_308;
  undefined4 uStack_304;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined8 uStack_2f0;
  undefined8 uStack_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 uStack_2d0;
  undefined8 uStack_2c8;
  undefined8 *puStack_2c0;
  undefined8 uStack_2b8;
  undefined8 uStack_2b0;
  undefined1 *puStack_2a8;
  undefined8 *puStack_2a0;
  undefined8 uStack_298;
  undefined8 uStack_290;
  undefined1 *puStack_288;
  undefined8 uStack_280;
  long *plStack_270;
  long *plStack_268;
  undefined8 uStack_260;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 uStack_228;
  undefined8 *puStack_220;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined1 *puStack_208;
  undefined8 *puStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined1 *puStack_1e8;
  undefined8 uStack_1e0;
  long lStack_1d8;
  undefined8 uStack_158;
  undefined8 uStack_150;
  long *plStack_148;
  long lStack_140;
  long lStack_138;
  long *plStack_f8;
  long lStack_f0;
  long lStack_e8;
  undefined1 auStack_a8 [16];
  long lStack_98;
  undefined1 **ppuStack_90;
  code *pcStack_88;
  undefined1 *puStack_70;
  code *pcStack_68;
  undefined1 *puStack_60;
  code *pcStack_58;
  undefined1 *puStack_50;
  code *pcStack_48;
  undefined1 *puStack_40;
  code *pcStack_38;
  long lStack_30;
  undefined8 uStack_28;
  
  if (param_1 != 0) {
    iVar3 = __ZN2WS8Features20menu_bar_qfa_enabledEv();
    if (iVar3 == 0) {
      uVar13 = 0;
    }
    else {
      uVar13 = (uint)*(byte *)(param_1 + 0x88);
    }
    return (ulong)(uVar13 & 1);
  }
  plVar5 = (long *)func_0x00018806e460("PKGDisplayCurrentModeHasCenterHUD","PKGDisplay.mm",0xa14,
                                       "display != nullptr");
  uStack_28 = _PKGDisplayGetSpaceData;
  lStack_30 = (long)register0x00000008 + -0x10;
  if (plVar5 != (long *)0x0) {
    lVar6 = (**(code **)(*plVar5 + 0x18))();
    return *(ulong *)(lVar6 + 0x108);
  }
  plVar5 = (long *)func_0x00018806e460("PKGDisplayGetSpaceData","PKGDisplay.mm",0xa33,
                                       "display != nullptr");
  if (plVar5 != (long *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x000182b11888. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar7 = (**(code **)(*plVar5 + 0x20))();
    return uVar7;
  }
  pcStack_38 = _PKGDisplayGetDescription;
  puStack_40 = (undefined1 *)&lStack_30;
  plVar5 = (long *)func_0x00018806e460("PKGDisplayGetDescription","PKGDisplay.mm",0xa44,
                                       "display != nullptr");
  if (plVar5 != (long *)0x0) {
    if (*plVar5 == 0) {
      return 2;
    }
    return (ulong)(plVar5[1] == 0);
  }
  pcStack_48 = _PKGDisplayOperationGetType;
  puStack_50 = (undefined1 *)&puStack_40;
  lVar6 = func_0x00018806e460("PKGDisplayOperationGetType","PKGDisplay.mm",0xa5b,"op != nullptr");
  if (lVar6 != 0) {
    uVar7 = _x_list_copy(*(undefined8 *)(lVar6 + 0x90));
    return uVar7;
  }
  pcStack_58 = _PKGDisplayOperationGroupCopyOperationList;
  puStack_60 = (undefined1 *)&puStack_50;
  uVar8 = func_0x00018806e460("PKGDisplayOperationGroupCopyOperationList","PKGDisplay.mm",0xa72,
                              "op_group != nullptr");
  pcStack_68 = _PKGDisplayAddUpdateHandlerBlock;
  puStack_70 = (undefined1 *)&puStack_60;
  lVar6 = __ZN12_GLOBAL__N_128current_session_display_dataEv();
  if (lVar6 != 0) {
    if ((((ulong)pcStack_68 ^ (long)pcStack_68 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182b11984);
      (*pcVar1)();
    }
    uVar7 = __ZN21PKGSessionDisplayData24add_update_handler_blockEU13block_pointerFvPK24PKGDisplayOperationGroupS2_E
                      (lVar6,uVar8);
    return uVar7;
  }
  auStack_a8 = func_0x00018806e460("PKGDisplayAddUpdateHandlerBlock","PKGDisplay.mm",0xa98,
                                   "pkg_display_data != nullptr");
  pcStack_88 = _PKGDisplayRemoveUpdateHandlerBlock;
  lStack_98 = *_DAT_1e01cbd68;
  ppuStack_90 = &puStack_70;
  lVar6 = __ZN12_GLOBAL__N_128current_session_display_dataEv();
  uVar7 = 0;
  if (lVar6 != 0) {
    uVar7 = __ZN12_GLOBAL__N_121DisplayCallbackCenter15remove_callbackERK11CFUUIDBytes
                      (lVar6 + 8,auStack_a8);
  }
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar7;
  }
  lVar6 = func_0x00018806c140();
  lStack_e8 = *_DAT_1e01cbd68;
  if (lVar6 == 0) {
    func_0x00018806e460("PKGDisplayGetUUIDBytes","PKGDisplay.mm",0x8c6,"display != nullptr");
  }
  else {
    uVar19 = *(undefined8 *)(lVar6 + 0x2c);
    uVar20 = *(undefined8 *)(lVar6 + 0x34);
    uVar8 = __ZN2WS8Displays9CAManagerEv();
    __ZNK2WS8Displays7Manager15display_by_uuidE11CFUUIDBytes(&plStack_f8,uVar8,uVar19,uVar20);
    if (plStack_f8 != (long *)0x0) {
      (**(code **)(*plStack_f8 + 0x570))(plStack_f8,0);
    }
    uVar7 = 0;
    if (lStack_f0 != 0) {
      uVar7 = __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
    }
    if (*_DAT_1e01cbd68 == lStack_e8) {
      return uVar7;
    }
  }
  uVar8 = func_0x00018806c140();
  if (lStack_f0 != 0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  lVar6 = func_0x00018806c090(uVar8);
  lStack_138 = *_DAT_1e01cbd68;
  if (lVar6 == 0) {
    func_0x00018806e460("PKGDisplayGetUUIDBytes","PKGDisplay.mm",0x8c6,"display != nullptr");
LAB_182b11c14:
    func_0x000188076560(&_timestamp_scale_predicate,&___block_literal_global_3);
  }
  else {
    uVar19 = *(undefined8 *)(lVar6 + 0x2c);
    uVar20 = *(undefined8 *)(lVar6 + 0x34);
    uVar8 = __ZN2WS8Displays9CAManagerEv();
    __ZNK2WS8Displays7Manager15display_by_uuidE11CFUUIDBytes(&plStack_148,uVar8,uVar19,uVar20);
    if (plStack_148 != (long *)0x0) {
      uStack_158 = 0;
      uStack_150 = 0;
      (**(code **)(*plStack_148 + 0x588))(plStack_148,&uStack_150,&uStack_158);
      if (_timestamp_scale_predicate != -1) goto LAB_182b11c14;
    }
  }
  uVar7 = 0;
  if (lStack_140 != 0) {
    uVar7 = __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar7;
  }
  uVar8 = func_0x00018806c140();
  if (lStack_140 != 0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  func_0x00018806c090(uVar8);
  lStack_1d8 = *_DAT_1e01cbd68;
  puVar9 = (undefined8 *)__ZN12_GLOBAL__N_128current_session_display_dataEv();
  uVar7 = 0;
  if (puVar9 != (undefined8 *)0x0) {
    plVar5 = (long *)*puVar9;
    uVar8 = __ZN12_GLOBAL__N_110DisplaySet6createEv();
    *puVar9 = uVar8;
    if ((*(byte *)(plVar5 + 10) & 1) == 0) {
      func_0x00018806e460("deactivate","PKGDisplay.mm",0x5fb,"_is_active");
LAB_182b12a30:
      func_0x00018806e460("LogicalOperationGroup","PKGDisplay.mm",0x6d0,"new_main != nullptr");
LAB_182b12a50:
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(1,0x182b12a54);
      (*pcVar1)();
    }
    *(undefined1 *)(plVar5 + 10) = 0;
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&plStack_270,plVar5);
    uVar8 = DAT_182c556f8;
    if (plStack_270 != plStack_268) {
      plVar24 = plStack_270;
      do {
        lVar6 = *plVar24;
        if ((*(byte *)(lVar6 + 0xc6) & 1) == 0) {
          lVar10 = __ZN10PKGDisplay11uuid_stringEv(lVar6);
          _SLSLogBreak();
          uVar19 = _default_log;
          iVar3 = func_0x0001880770b0(_default_log,0x10);
          if (iVar3 != 0) {
            pcVar11 = "<No UUID>";
            if (lVar10 != 0) {
              pcVar11 = (char *)func_0x000188073e40(lVar10,0x8000100);
            }
            uStack_310 = (undefined4)uVar8;
            uStack_30c = SUB84(pcVar11,0);
            uStack_308 = (undefined4)((ulong)pcVar11 >> 0x20);
            func_0x000188075f50(&MACH_HEADER,uVar19,0x10,"PKGDisplay %{public}s is already inactive"
                                ,&uStack_310,0xc);
          }
        }
        *(undefined1 *)(lVar6 + 0xc6) = 0;
        plVar24 = plVar24 + 1;
      } while (plVar24 != plStack_268);
    }
    if (plStack_270 != (long *)0x0) {
      func_0x000188080890(plStack_270);
    }
    uVar8 = *puVar9;
    uStack_230 = 0;
    uStack_238 = 0;
    uStack_240 = 0;
    uStack_248 = 0;
    uStack_250 = 0;
    uStack_258 = 0;
    uStack_260 = 0;
    plStack_268 = (long *)0x0;
    puStack_220 = &uStack_218;
    uStack_218 = 0;
    uStack_210 = 0;
    puStack_208 = &DAT_aaaaaaaaaaaaaa00;
    uStack_228 = 0;
    puStack_200 = &uStack_1f8;
    uStack_1f8 = 0;
    uStack_1f0 = 0;
    puStack_1e8 = &DAT_aaaaaaaaaaaaaa00;
    uStack_1e0 = 0;
    plStack_270 = (long *)&DAT_1e2238ba0;
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&uStack_310,plVar5);
    __ZNK12_GLOBAL__N_110DisplaySet8displaysEv(&plStack_338,uVar8);
    plVar17 = plStack_330;
    plVar12 = plStack_338;
    plVar21 = (long *)CONCAT44(uStack_30c,uStack_310);
    plVar24 = (long *)CONCAT44(uStack_304,uStack_308);
    if (plStack_338 != plStack_330) {
      plVar15 = plStack_338;
      do {
        lVar6 = *plVar15;
        plStack_348 = *(long **)(lVar6 + 0x34);
        plStack_350 = *(long **)(lVar6 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar5 + 6,&plStack_350);
        plVar14 = (long *)*extraout_x1;
        if (plVar14 == (long *)0x0 || plVar14 == plVar5 + 7) {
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
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&plStack_270,lVar10,lVar6);
        plVar15 = plVar15 + 1;
      } while (plVar15 != plVar17);
      uStack_308 = SUB84(plVar24,0);
      uStack_304 = (undefined4)((ulong)plVar24 >> 0x20);
    }
    if (plVar21 != plVar24) {
      plVar17 = plVar21;
      do {
        plVar15 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&plStack_270,*plVar17,0);
        plVar17 = plVar15;
      } while (plVar15 != plVar24);
    }
    __ZN24PKGDisplayOperationGroup13build_op_listEv(&plStack_270);
    if (plVar12 != (long *)0x0) {
      func_0x000188080890();
    }
    if (plVar21 != (long *)0x0) {
      func_0x000188080890(plVar21);
    }
    plVar21 = (long *)*puVar9;
    uStack_2d0 = 0;
    uStack_2d8 = 0;
    uStack_2e0 = 0;
    uStack_2e8 = 0;
    uStack_2f0 = 0;
    uStack_2f8 = 0;
    uStack_300 = 0;
    uStack_308 = 0;
    uStack_304 = 0;
    uStack_2b8 = 0;
    uStack_2b0 = 0;
    puStack_2a8 = &DAT_aaaaaaaaaaaaaa00;
    uStack_2c8 = 0;
    uStack_298 = 0;
    uStack_290 = 0;
    puStack_288 = &DAT_aaaaaaaaaaaaaa00;
    uStack_280 = 0;
    uStack_310 = 0xe2238bc8;
    uStack_30c = 1;
    plVar24 = (long *)*plVar5;
    do {
      if (plVar24 == (long *)plVar5[1]) {
        lVar6 = 0;
        break;
      }
      lVar6 = *plVar24;
      plVar24 = plVar24 + 1;
    } while (*(char *)(lVar6 + 0xc0) != '\x01');
    plVar24 = (long *)*plVar21;
    do {
      puStack_2c0 = &uStack_2b8;
      puStack_2a0 = &uStack_298;
      if (plVar24 == (long *)plVar21[1]) goto LAB_182b12a30;
      lVar10 = *plVar24;
      plVar24 = plVar24 + 1;
    } while ((*(byte *)(lVar10 + 0xc0) & 1) == 0);
    __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,lVar6,lVar10);
    __ZNK12_GLOBAL__N_110DisplaySet7mastersEv(&plStack_338,*plVar5,plVar5[1]);
    unaff_x27 = plStack_338;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_350,plStack_338,plStack_330);
    plVar12 = plStack_350;
    for (plVar24 = plStack_350; plVar24 != plStack_348; plVar24 = plVar24 + 1) {
      if (*plVar24 == lVar6) {
        lVar25 = (long)plStack_348 - (long)(plVar24 + 1);
        func_0x00018806c560(plVar24,plVar24 + 1,lVar25);
        plStack_348 = (long *)((long)plVar24 + lVar25);
        break;
      }
    }
    plVar17 = plStack_348;
    __ZNK12_GLOBAL__N_110DisplaySet7mastersEv(&lStack_368,*plVar21,plVar21[1]);
    lStack_450 = lStack_368;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_380,lStack_368,lStack_360);
    plStack_440 = plStack_380;
    for (plVar24 = plStack_380; plVar24 != plStack_378; plVar24 = plVar24 + 1) {
      if (*plVar24 == lVar10) {
        lVar25 = (long)plStack_378 - (long)(plVar24 + 1);
        func_0x00018806c560(plVar24,plVar24 + 1,lVar25);
        plStack_378 = (long *)((long)plVar24 + lVar25);
        break;
      }
    }
    plVar24 = plStack_378;
    if ((long)plStack_330 - (long)plStack_338 == lStack_360 - lStack_368) {
      if (plStack_338 != plStack_330) {
        plVar15 = plStack_338;
        do {
          plVar14 = plVar15 + 1;
          plStack_398 = *(long **)(*plVar15 + 0x34);
          plStack_3a0 = *(long **)(*plVar15 + 0x2c);
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar21 + 6,&plStack_3a0);
          plVar15 = (long *)*extraout_x1_00;
          if ((plVar15 == (long *)0x0 || plVar15 == plVar21 + 7) ||
             ((long *)plVar15[6] == (long *)0x0)) goto LAB_182b1225c;
          uVar7 = (**(code **)(*(long *)plVar15[6] + 0x10))();
          if ((uVar7 & 1) == 0) goto LAB_182b1225c;
          plVar15 = plVar14;
        } while (plVar14 != plStack_330);
      }
      if (lVar6 != 0) {
        plVar15 = *(long **)(lVar6 + 0x2c);
        lVar6 = *(long *)(lVar6 + 0x34);
        plStack_3a0 = *(long **)(lVar10 + 0x2c);
        plStack_398 = *(long **)(lVar10 + 0x34);
        if (!(plVar15 == plStack_3a0 && (long *)lVar6 == plStack_398)) {
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar5 + 6,&plStack_3a0);
          plVar23 = (long *)0x0;
          plVar14 = (long *)*extraout_x1_01;
          if ((plVar14 != (long *)0x0) && (plVar14 != plVar5 + 7)) {
            plVar23 = (long *)plVar14[6];
          }
          plStack_3a0 = plVar15;
          plStack_398 = (long *)lVar6;
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (plVar21 + 6,&plStack_3a0);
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
                          (&uStack_310,plVar23,plVar14);
                if (plVar12 != plVar17) {
                  plVar15 = plVar12;
                  do {
                    if ((long *)*plVar15 == plVar23) {
                      lVar6 = (long)plVar17 - (long)(plVar15 + 1);
                      func_0x00018806c560(plVar15,plVar15 + 1,lVar6);
                      plVar17 = (long *)((long)plVar15 + lVar6);
                      plStack_348 = plVar17;
                      break;
                    }
                    plVar15 = plVar15 + 1;
                  } while (plVar15 != plVar17);
                }
                for (plVar15 = plStack_380; plVar15 != plVar24; plVar15 = plVar15 + 1) {
                  if ((long *)*plVar15 == plVar14) {
                    lVar6 = (long)plVar24 - (long)(plVar15 + 1);
                    func_0x00018806c560(plVar15,plVar15 + 1,lVar6);
                    plVar24 = (long *)((long)plVar15 + lVar6);
                    plStack_378 = plVar24;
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
    plStack_3a0 = (long *)0x0;
    plStack_398 = (long *)0x0;
    plStack_390 = (long *)0x0;
    if (plStack_380 == plVar24) {
      plVar15 = (long *)0x0;
    }
    else {
      plVar15 = (long *)0x0;
      plVar14 = plStack_380;
      do {
        lVar6 = *plVar14;
        plStack_3b8 = *(long **)(lVar6 + 0x34);
        plStack_3c0 = *(long **)(lVar6 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar5 + 6,&plStack_3c0);
        plVar23 = (long *)*extraout_x1_03;
        if ((plVar23 != (long *)0x0 && plVar23 != plVar5 + 7) &&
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
                          (&uStack_310,plVar23,lVar6);
                goto LAB_182b122e8;
              }
              plVar16 = plVar16 + 1;
            } while (plVar16 != plVar17);
          }
        }
        if (plVar15 < plStack_390) {
          plStack_398 = plVar15 + 1;
          *plVar15 = lVar6;
        }
        else {
          plStack_398 = (long *)__ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                          (&plStack_3a0,lVar6);
        }
        plVar15 = plStack_398;
LAB_182b122e8:
        plVar14 = plVar14 + 1;
      } while (plVar14 != plVar24);
      plStack_348 = plVar17;
    }
    if (plVar12 != plVar17) {
      plVar24 = plVar12;
      do {
        plVar14 = plVar24 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,*plVar24,0);
        plVar24 = plVar14;
      } while (plVar14 != plVar17);
    }
    plVar24 = plStack_3a0;
    if (plStack_3a0 != plVar15) {
      plVar17 = plStack_3a0;
      do {
        plVar14 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,0,*plVar17);
        plVar17 = plVar14;
      } while (plVar14 != plVar15);
    }
    __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
              (&puStack_3d8,plVar5 + 3);
    puVar22 = puStack_3d8;
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&plStack_3c0,puStack_3d8,puStack_3d0);
    if (puVar22 != (undefined8 *)0x0) {
      func_0x000188080890(puVar22);
    }
    __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
              (&puStack_3f0,plVar21 + 3);
    __ZN12_GLOBAL__N_114vector_convertIP10PKGDisplayPNS_13MirrorDisplayEEENSt3__16vectorIT_NS5_9allocatorIS7_EEEERKNS6_IT0_NS8_ISB_EEEE
              (&puStack_3d8,puStack_3f0,puStack_3e8);
    if (puStack_3f0 != (undefined8 *)0x0) {
      func_0x000188080890(puStack_3f0);
    }
    plVar21 = plStack_3c0;
    puStack_3f0 = (undefined8 *)0x0;
    puStack_3e8 = (undefined8 *)0x0;
    puStack_3e0 = (undefined8 *)0x0;
    unaff_x25 = plStack_3b8;
    if (puStack_3d8 == puStack_3d0) {
      puVar27 = (undefined8 *)0x0;
    }
    else {
      puVar26 = (undefined8 *)0x0;
      puVar22 = puStack_3d8;
      do {
        plVar15 = (long *)*puVar22;
        plStack_408 = *(long **)((long)plVar15 + 0x34);
        plStack_410 = *(long **)((long)plVar15 + 0x2c);
        __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                  (plVar5 + 6,&plStack_410);
        plVar17 = (long *)*extraout_x1_04;
        if ((plVar17 == (long *)0x0 || plVar17 == plVar5 + 7) ||
           (plVar17 = (long *)plVar17[6], plVar17 == (long *)0x0)) {
LAB_182b1250c:
          if (puVar26 < puStack_3e0) {
            puStack_3e8 = puVar26 + 1;
            *puVar26 = plVar15;
          }
          else {
            puStack_3e8 = (undefined8 *)
                          __ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                    (&puStack_3f0,plVar15);
          }
          puVar26 = puStack_3e8;
        }
        else {
          uVar7 = (**(code **)(*plVar17 + 0x10))(plVar17);
          if ((uVar7 & 1) != 0) goto LAB_182b1250c;
          lVar6 = (**(code **)(*plVar17 + 0x18))(plVar17);
          lVar10 = (**(code **)(*plVar15 + 0x18))(plVar15);
          if (lVar6 == 0 || lVar10 == 0) goto LAB_182b1250c;
          plStack_408 = *(long **)(lVar6 + 0x34);
          plStack_410 = *(long **)(lVar6 + 0x2c);
          plStack_318 = *(long **)(lVar10 + 0x34);
          plStack_320 = *(long **)(lVar10 + 0x2c);
          if (plStack_410 != plStack_320 || plStack_408 != plStack_318) goto LAB_182b1250c;
          if (plVar21 != unaff_x25) {
            plVar14 = plVar21;
            do {
              if ((long *)*plVar14 == plVar17) {
                lVar6 = (long)unaff_x25 - (long)(plVar14 + 1);
                func_0x00018806c560(plVar14,plVar14 + 1,lVar6);
                unaff_x25 = (long *)((long)plVar14 + lVar6);
                break;
              }
              plVar14 = plVar14 + 1;
            } while (plVar14 != unaff_x25);
          }
          __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,plVar17,plVar15);
        }
        puVar27 = puStack_3f0;
        puVar22 = puVar22 + 1;
      } while (puVar22 != puStack_3d0);
      plStack_3b8 = unaff_x25;
      if (puStack_3f0 != puVar26) {
        puVar22 = puStack_3f0;
        do {
          plVar21 = (long *)*puVar22;
          lVar6 = (**(code **)(*plVar21 + 0x18))(plVar21);
          if (lVar6 == 0) {
            func_0x00018806e460("op_with_new_display","PKGDisplay.mm",0x674,"display != nullptr");
            goto LAB_182b12a50;
          }
          plStack_408 = *(long **)(lVar6 + 0x34);
          plStack_410 = *(long **)(lVar6 + 0x2c);
          __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                    (&puStack_2a0,&plStack_410);
          puVar18 = (undefined8 *)*extraout_x1_05;
          if (((puVar18 == (undefined8 *)0x0 || puVar18 == &uStack_298) ||
              ((long *)puVar18[6] == (long *)0x0)) ||
             (plVar17 = *(long **)puVar18[6], plVar17 == (long *)0x0)) {
LAB_182b126bc:
            __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,0,plVar21);
          }
          else {
            lVar6 = (**(code **)(*plVar17 + 0x18))();
            if (lVar6 == 0) goto LAB_182b126bc;
            __ZNSt3__16vectorIPN12_GLOBAL__N_113MirrorDisplayENS_9allocatorIS3_EEEC1B9nqn220106ERKS6_
                      (&plStack_410,lVar6 + 0xe0);
            plVar14 = plStack_408;
            plVar15 = plStack_410;
            plVar17 = plStack_410;
            do {
              if (plVar17 == plVar14) {
                bVar2 = true;
                goto joined_r0x000182b126ac;
              }
              lVar6 = *plVar17;
              if (lVar6 == 0) {
                func_0x00018806e460("op_with_old_display","PKGDisplay.mm",0x66d,"display != nullptr"
                                   );
                goto LAB_182b12a50;
              }
              plStack_318 = *(long **)(lVar6 + 0x34);
              plStack_320 = *(long **)(lVar6 + 0x2c);
              __ZNSt3__16__treeINS_12__value_typeI11CFUUIDBytesNS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEEEENS_19__map_value_compareIS2_NS_4pairIKS2_S6_EENS4_17DisplayComparatorEEENS_9allocatorISB_EEE12__find_equalB9nqn220106IS2_EENS9_IPNS_15__tree_end_nodeIPNS_16__tree_node_baseIPvEEEERSM_EERKT_
                        (&puStack_2c0,&plStack_320);
              puVar18 = (undefined8 *)*extraout_x1_06;
            } while ((puVar18 != (undefined8 *)0x0 && puVar18 != &uStack_2b8) &&
                    (plVar17 = plVar17 + 1, puVar18[6] != 0));
            if (plStack_3c0 != unaff_x25) {
              plVar17 = plStack_3c0;
              do {
                if (*plVar17 == lVar6) {
                  lVar10 = (long)unaff_x25 - (long)(plVar17 + 1);
                  func_0x00018806c560(plVar17,plVar17 + 1,lVar10);
                  unaff_x25 = (long *)((long)plVar17 + lVar10);
                  plStack_3b8 = unaff_x25;
                  break;
                }
                plVar17 = plVar17 + 1;
              } while (plVar17 != unaff_x25);
            }
            __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,lVar6,plVar21);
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
    plVar21 = plStack_3c0;
    if (plStack_3c0 != unaff_x25) {
      plVar17 = plStack_3c0;
      do {
        plVar15 = plVar17 + 1;
        __ZN24PKGDisplayOperationGroup10add_changeEP10PKGDisplayS1_(&uStack_310,*plVar17,0);
        plVar17 = plVar15;
      } while (plVar15 != unaff_x25);
    }
    __ZN24PKGDisplayOperationGroup13build_op_listEv(&uStack_310);
    if (puVar27 != (undefined8 *)0x0) {
      func_0x000188080890(puVar27);
    }
    if (puStack_3d8 != (undefined8 *)0x0) {
      func_0x000188080890(puStack_3d8);
    }
    if (plVar21 != (long *)0x0) {
      func_0x000188080890(plVar21);
    }
    if (plVar24 != (long *)0x0) {
      func_0x000188080890(plVar24);
    }
    if (plStack_380 != (long *)0x0) {
      func_0x000188080890(plStack_380);
    }
    if (lStack_368 != 0) {
      func_0x000188080890(lStack_368);
    }
    if (plVar12 != (long *)0x0) {
      func_0x000188080890(plVar12);
    }
    if (plStack_338 != (long *)0x0) {
      func_0x000188080890(plStack_338);
    }
    plVar24 = (long *)puVar9[1];
    plVar21 = (long *)puVar9[2];
    plStack_330 = (long *)0x0;
    lStack_328 = 0;
    plStack_338 = (long *)0x0;
    lVar6 = (long)plVar21 - (long)plVar24;
    if (lVar6 != 0) {
      if (lVar6 < 0) goto LAB_182b12a58;
      plVar12 = (long *)func_0x0001880808c0(lVar6,0x20c00a4a59cd2);
      lStack_328 = (long)plVar12 + lVar6;
      plStack_330 = plVar12;
      do {
        plVar17 = plStack_330;
        lVar6 = plVar24[1];
        lVar10 = *plVar24;
        plVar17[1] = plVar24[1];
        *plVar17 = lVar10;
        if (lVar6 != 0) {
          plVar15 = (long *)(lVar6 + 0x10);
          *plVar15 = *plVar15 + 1;
        }
        plVar24 = plVar24 + 2;
        plStack_330 = plVar17 + 2;
      } while (plVar24 != plVar21);
      unaff_x25 = (long *)0x1;
      plStack_338 = plVar12;
      do {
        lVar6 = plVar12[1];
        if (lVar6 != 0) {
          plVar24 = (long *)*plVar12;
          lVar10 = *(long *)(lVar6 + 0x10);
          *(long *)(lVar6 + 0x10) = lVar10 + 1;
          lVar10 = func_0x00018807b120(lVar10,lVar6);
          if (lVar10 != 0) {
            if (plVar24 != (long *)0x0) {
              (**(code **)(*plVar24 + 8))(plVar24,&plStack_270,&uStack_310);
            }
            __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(lVar10);
          }
          func_0x00018807b110(lVar6);
        }
        bVar2 = plVar12 != plVar17;
        plVar12 = plVar12 + 2;
      } while (bVar2);
    }
    __ZNSt3__16vectorINS_8weak_ptrIN12_GLOBAL__N_115DisplayCallbackEEENS_9allocatorIS4_EEED1B9nqn220106Ev
              (&plStack_338);
    __ZN12_GLOBAL__N_110DisplaySetD1Ev(plVar5);
    func_0x000188080890();
    __ZN24PKGDisplayOperationGroupD2Ev(&uStack_310);
    uVar7 = __ZN24PKGDisplayOperationGroupD2Ev(&plStack_270);
  }
  if (*_DAT_1e01cbd68 == lStack_1d8) {
    return uVar7;
  }
  func_0x00018806c140();
LAB_182b12a58:
  uVar8 = __ZSt28__throw_bad_array_new_lengthB9nqn220106v();
  do {
    if (plStack_440 != (long *)0x0) {
      func_0x000188080890(plStack_440);
    }
    if (lStack_450 != 0) {
      func_0x000188080890(lStack_450);
    }
    if (unaff_x25 != (long *)0x0) {
      func_0x000188080890(unaff_x25);
    }
    if (unaff_x27 != (long *)0x0) {
      func_0x000188080890(unaff_x27);
    }
    __ZN24PKGDisplayOperationGroupD2Ev(&uStack_310);
    __ZN24PKGDisplayOperationGroupD2Ev(&plStack_270);
    func_0x00018806c090(uVar8);
    func_0x000188080890();
  } while( true );
}

