
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 *
_CGXSetWindowListSystemLevel
          (undefined4 *param_1,int param_2,long *param_3,uint param_4,ulong param_5,
          undefined8 param_6,undefined8 param_7,undefined8 param_8)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  long *plVar5;
  undefined8 uVar6;
  long lVar7;
  long *plVar8;
  undefined4 *puVar9;
  undefined8 uVar10;
  char *pcVar11;
  undefined4 *puVar12;
  undefined8 uVar13;
  undefined4 *puVar14;
  long lVar15;
  undefined4 *puVar16;
  ulong uVar17;
  ulong uVar18;
  long *unaff_x20;
  ulong uVar19;
  ulong unaff_x21;
  long *unaff_x22;
  long *unaff_x23;
  long *unaff_x24;
  uint *puVar20;
  long lVar21;
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
  long ****pppplVar24;
  code *pcVar25;
  undefined4 uStack_3a0;
  undefined4 uStack_39c;
  undefined4 uStack_398;
  undefined2 uStack_394;
  undefined2 uStack_392;
  undefined2 uStack_390;
  undefined2 uStack_38e;
  undefined4 uStack_38c;
  long alStack_388 [3];
  long *plStack_370;
  undefined4 *puStack_368;
  undefined1 auStack_360 [16];
  undefined1 ****ppppuStack_350;
  code *pcStack_348;
  undefined4 uStack_340;
  undefined4 uStack_33c;
  undefined4 uStack_334;
  undefined8 uStack_330;
  long lStack_328;
  long *plStack_320;
  long *plStack_318;
  long *plStack_310;
  undefined4 *puStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined1 ***pppuStack_2f0;
  code *pcStack_2e8;
  long lStack_2d8;
  undefined4 uStack_2cc;
  long lStack_2c8;
  long *plStack_2c0;
  long *plStack_2b8;
  long *plStack_2b0;
  ulong uStack_2a8;
  long *plStack_2a0;
  undefined8 uStack_298;
  undefined1 **ppuStack_290;
  code *pcStack_288;
  undefined4 uStack_274;
  long lStack_270;
  long lStack_268;
  long *plStack_260;
  undefined8 uStack_258;
  undefined1 *puStack_250;
  code *pcStack_248;
  undefined1 **local_238;
  undefined1 **local_230;
  undefined1 **ppuStack_228;
  ulong local_220;
  undefined8 uStack_218;
  ulong local_210;
  undefined8 uStack_208;
  undefined4 *local_200;
  long *local_1f8;
  ulong local_1f0;
  uint local_1e8;
  undefined4 uStack_1e4;
  long *local_1e0;
  ulong local_1d8;
  uint local_1d0;
  undefined4 uStack_1cc;
  long local_1c8;
  long lStack_1c0;
  undefined8 local_1b8;
  undefined4 uStack_1b0;
  undefined4 uStack_1ac;
  ulong local_1a8;
  long *local_1a0;
  long *local_198;
  undefined8 local_190;
  undefined1 *local_188;
  undefined1 *puStack_180;
  undefined1 *local_178;
  undefined1 *puStack_170;
  undefined1 *local_168;
  undefined1 *puStack_160;
  undefined1 *local_158;
  undefined1 *puStack_150;
  undefined1 *local_148;
  undefined1 *puStack_140;
  undefined1 *local_138;
  undefined1 *puStack_130;
  undefined1 *local_128;
  undefined1 *puStack_120;
  undefined1 *local_118;
  undefined1 *puStack_110;
  undefined1 *local_108;
  undefined1 *puStack_100;
  undefined1 *local_f8;
  undefined1 *puStack_f0;
  undefined1 *local_e8;
  undefined1 *puStack_e0;
  undefined1 *local_d8;
  undefined1 *puStack_d0;
  undefined1 **local_c8;
  undefined1 **ppuStack_c0;
  undefined1 **local_b8;
  uint local_b0;
  uint uStack_ac;
  undefined4 uStack_a8;
  undefined4 uStack_a4;
  undefined8 local_a0;
  undefined *puStack_98;
  long local_90;
  long local_88;
  undefined1 auStack_80 [16];
  
  local_88 = *_DAT_1e01cc7f0;
  local_210 = param_5;
  if (0x16 < (int)param_5 + 0x80000011U) {
    local_1f8 = (long *)0x0;
    uVar18 = 0;
    local_1d8 = 0;
    local_1e0 = (long *)0x0;
    _local_1d0 = CONCAT44(0xaaaaaaaa,param_4);
    local_1f0 = 0;
    _local_1e8 = CONCAT44(0xaaaaaaaa,param_4);
    local_200 = param_1;
    do {
      plVar5 = (long *)__ZL12window_by_idj(*(undefined4 *)((long)param_3 + uVar18 * 4));
      if (((plVar5 != (long *)0x0) &&
          (unaff_x24 = plVar5, (*(byte *)((long)plVar5 + 0x963) >> 4 & 1) == 0)) &&
         ((param_2 != 1 || (plVar5[0x125] != 0)))) {
        _CGXWindowArrayAppend(&local_1e0,plVar5);
        _CGXWindowArrayAppend(&local_1f8,plVar5);
        uVar6 = func_0x000188072940();
        __ZNK9CGXWindow12get_propertyEPK10__CFStringPPKvm
                  (plVar5,&cfstringStruct_1e226b2d0,&local_190,uVar6);
        uVar17 = local_190;
        if ((local_190 != 0) && (lVar7 = func_0x000188072920(local_190), 0 < lVar7)) {
          lVar21 = 0;
          do {
            local_190 = local_190 & 0xffffffff00000000;
            uVar6 = func_0x000188072950(uVar17,lVar21);
            func_0x000188073550(uVar6,3,&local_190);
            plVar8 = (long *)__ZL12window_by_idj(local_190 & 0xffffffff);
            if (plVar8 != (long *)0x0 && plVar8 != plVar5) {
              _CGXWindowArrayAppend(&local_1f8,plVar8);
            }
            lVar21 = lVar21 + 1;
          } while (lVar7 != lVar21);
        }
      }
      uVar18 = uVar18 + 1;
    } while (uVar18 != param_4);
    iVar4 = (int)local_1d8;
    uVar18 = local_1d8 & 0xffffffff;
    if (1 < (int)local_1d8) {
      func_0x000188077520(local_1e0,uVar18,8,__ZL11zWinComparePKvS0_);
    }
    iVar1 = (int)local_1f0;
    unaff_x21 = local_1f0 & 0xffffffff;
    if (1 < (int)local_1f0) {
      func_0x000188077520(local_1f8,unaff_x21,8,__ZL11zWinComparePKvS0_);
    }
    plVar5 = local_1e0;
    unaff_x23 = local_1f8;
    uVar17 = DAT_182c2bd88;
    uVar6 = DAT_182c2b410;
    if (param_2 == 1) {
      puStack_d0 = &SUB_aaaaaaaaaaaaaaaa;
      local_d8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_e0 = &SUB_aaaaaaaaaaaaaaaa;
      local_e8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_f0 = &SUB_aaaaaaaaaaaaaaaa;
      local_f8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_100 = &SUB_aaaaaaaaaaaaaaaa;
      local_108 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_110 = &SUB_aaaaaaaaaaaaaaaa;
      local_118 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_120 = &SUB_aaaaaaaaaaaaaaaa;
      local_128 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_130 = &SUB_aaaaaaaaaaaaaaaa;
      local_138 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_140 = &SUB_aaaaaaaaaaaaaaaa;
      local_148 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_150 = &SUB_aaaaaaaaaaaaaaaa;
      local_158 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_160 = &SUB_aaaaaaaaaaaaaaaa;
      local_168 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_170 = &SUB_aaaaaaaaaaaaaaaa;
      local_178 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_180 = &SUB_aaaaaaaaaaaaaaaa;
      local_188 = &SUB_aaaaaaaaaaaaaaaa;
      if (iVar1 == 0) {
        uVar17 = 0;
      }
      else {
        param_3 = (long *)0x0;
        uVar17 = unaff_x21;
        do {
          lVar7 = unaff_x23[(long)param_3];
          if (((lVar7 != 0) && (*(long *)(lVar7 + 0x260) != 0)) &&
             (*(int *)(*(long *)(lVar7 + 0x260) + 0x1c) != *(int *)(lVar7 + 0xbc))) {
            __ZL24_PKGWindowSetPlaceholderP9CGXWindowS0_(lVar7,0);
          }
          param_3 = (long *)((long)param_3 + 1);
          uVar17 = uVar17 - 1;
        } while (uVar17 != 0);
        unaff_x22 = (long *)0x0;
        uVar17 = unaff_x21;
      }
      __ZN9CGXWindow30clear_window_list_system_levelEP13CGXConnectionPPS_j
                (local_200,unaff_x23,uVar17);
      plVar5 = local_1e0;
      local_c8 = &local_188;
      local_190 = DAT_182c2bd88;
      ppuStack_c0 = &local_148;
      local_b8 = &local_108;
      if (iVar4 != 0) {
        param_3 = (long *)0x0;
        uStack_208 = 0;
        local_210 = DAT_182c2b138;
        unaff_x24 = (long *)&
                            __ZGVZN2WS8Displays20configuration_engine30aed_displays_reconfig_completeEvE21sel_reconfig_complete
        ;
        do {
          uVar6 = _default_log;
          lVar7 = plVar5[(long)param_3];
          if (lVar7 == 0) {
            iVar4 = func_0x0001880770a0(_default_log,0);
            if (iVar4 != 0) {
              local_b0 = (uint)local_210;
              uStack_ac = 0x82c7c358;
              uStack_a8 = 1;
              func_0x000188075f70(&MACH_HEADER,uVar6,0,"%s tripped null check.",&local_b0,0xc);
            }
            if (__ZZL24logging_null_check_breakvE4once != -1) {
              func_0x000188076550(&__ZZL24logging_null_check_breakvE4once,
                                  &___block_literal_global_225);
            }
          }
          else if ((*(byte *)(lVar7 + 0x966) & 1) != 0) {
            if (*(long *)(lVar7 + 0x260) == 0) {
              uVar3 = 0;
            }
            else {
              uVar3 = *(undefined4 *)(*(long *)(lVar7 + 0x260) + 0x14);
            }
            puVar9 = (undefined4 *)__ZL12window_by_idj(uVar3);
            lVar21 = __ZL33window_copy_sorted_ordering_groupP9CGXWindow(lVar7);
            if (((puVar9 != (undefined4 *)0x0) && ((*(byte *)((long)puVar9 + 0x966) & 1) != 0)) &&
               (*(int *)(lVar7 + 0x20) == puVar9[8])) {
              uVar3 = *puVar9;
              uVar6 = __ZL32highest_window_in_ordering_groupP9CGXWindowPK9__CFArrayb(lVar7,lVar21,0)
              ;
              __ZL20ordering_list_appendP16_CGXOrderingListj10CGSOrderOpj
                        (&local_190,uVar6,0xffffffff,uVar3);
            }
            __ZL40ordering_list_append_group_below_highestP16_CGXOrderingListPK9__CFArray
                      (&local_190,lVar21);
            if (lVar21 != 0) {
              func_0x000188073780(lVar21);
            }
          }
          param_3 = (long *)((long)param_3 + 1);
          uVar18 = uVar18 - 1;
        } while (uVar18 != 0);
        unaff_x22 = plVar5;
        if (local_190._4_4_ != 0) {
          __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
                    (local_200,local_c8,ppuStack_c0,local_b8,local_190._4_4_,0);
        }
      }
      __ZL18ordering_list_freeP16_CGXOrderingList(&local_190);
      if (iVar1 != 0) {
        lVar7 = 0;
        do {
          __ZL24_PKGWindowSetPlaceholderP9CGXWindowS0_(unaff_x23[lVar7],0);
          lVar7 = lVar7 + 1;
          unaff_x21 = unaff_x21 - 1;
        } while (unaff_x21 != 0);
        unaff_x21 = 0;
      }
    }
    else {
      ppuStack_228 = &local_188;
      puStack_d0 = &SUB_aaaaaaaaaaaaaaaa;
      local_d8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_e0 = &SUB_aaaaaaaaaaaaaaaa;
      local_e8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_f0 = &SUB_aaaaaaaaaaaaaaaa;
      local_f8 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_100 = &SUB_aaaaaaaaaaaaaaaa;
      local_108 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_110 = &SUB_aaaaaaaaaaaaaaaa;
      local_118 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_120 = &SUB_aaaaaaaaaaaaaaaa;
      local_128 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_130 = &SUB_aaaaaaaaaaaaaaaa;
      local_138 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_140 = &SUB_aaaaaaaaaaaaaaaa;
      local_148 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_150 = &SUB_aaaaaaaaaaaaaaaa;
      local_158 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_160 = &SUB_aaaaaaaaaaaaaaaa;
      local_168 = &SUB_aaaaaaaaaaaaaaaa;
      unaff_x22 = &local_190;
      puStack_170 = &SUB_aaaaaaaaaaaaaaaa;
      local_178 = &SUB_aaaaaaaaaaaaaaaa;
      puStack_180 = &SUB_aaaaaaaaaaaaaaaa;
      local_188 = &SUB_aaaaaaaaaaaaaaaa;
      local_190 = DAT_182c2bd88;
      local_230 = &local_148;
      local_238 = &local_108;
      local_c8 = ppuStack_228;
      ppuStack_c0 = local_230;
      local_b8 = local_238;
      if (iVar4 != 0) {
        unaff_x24 = (long *)0x0;
        uStack_218 = 0;
        local_220 = DAT_182c2b138;
        uVar19 = uVar18;
        do {
          uVar10 = _default_log;
          lVar7 = plVar5[(long)unaff_x24];
          if (lVar7 == 0) {
            iVar2 = func_0x0001880770a0(_default_log,0);
            if (iVar2 != 0) {
              local_b0 = (uint)local_220;
              uStack_ac = 0x82c7c1ec;
              uStack_a8 = 1;
              func_0x000188075f70(&MACH_HEADER,uVar10,0,"%s tripped null check.",&local_b0,0xc);
            }
            if (__ZZL24logging_null_check_breakvE4once != -1) {
              func_0x000188076550(&__ZZL24logging_null_check_breakvE4once,
                                  &___block_literal_global_225);
            }
            uVar10 = _default_log;
            iVar2 = func_0x0001880770a0(_default_log,0);
            if (iVar2 != 0) {
              local_b0 = (uint)local_220;
              uStack_ac = 0x82c7c358;
              uStack_a8 = 1;
              func_0x000188075f70(&MACH_HEADER,uVar10,0,"%s tripped null check.",&local_b0,0xc);
              if (__ZZL24logging_null_check_breakvE4once != -1) {
                func_0x000188076550(&__ZZL24logging_null_check_breakvE4once,
                                    &___block_literal_global_225);
              }
            }
          }
          else if ((*(long *)(lVar7 + 0x928) == 0) && ((*(byte *)(lVar7 + 0x966) & 1) != 0)) {
            if (*(long *)(lVar7 + 0x260) == 0) {
              uVar3 = 0;
            }
            else {
              uVar3 = *(undefined4 *)(*(long *)(lVar7 + 0x260) + 0x14);
            }
            lVar21 = __ZL12window_by_idj(uVar3);
            if (lVar21 == 0) {
              lVar21 = func_0x00018807f000(uVar6,uVar6,0x3ff0000000000000,0x3ff0000000000000);
              puVar9 = (undefined4 *)
                       __ZN9CGXWindow10new_windowEP13CGXConnection14CGSBackingTypeP15CGSRegionObjecti
                                 (local_200,3,lVar21,0);
              if (lVar21 != 0) {
                func_0x000188073780(lVar21);
              }
              if (puVar9 != (undefined4 *)0x0) {
                __ZN9CGXWindow20set_color_profile_idEj(puVar9,0);
                if (puVar9[8] != *(int *)(lVar7 + 0x20)) {
                  __ZN9CGXWindow18set_level_internalEP13CGXConnectionis
                            (puVar9,0,*(int *)(lVar7 + 0x20),(long)*(short *)(puVar9 + 10));
                }
                _PKGWindowSetAbsoluteSubLevel(0,puVar9,(long)*(short *)(lVar7 + 0x28));
                puVar20 = puVar9 + 0x20;
                local_b0 = (uint)*(undefined8 *)puVar20;
                uStack_ac = (uint)((ulong)*(undefined8 *)puVar20 >> 0x20);
                *puVar20 = local_b0 | 0x200;
                __ZN9CGXWindow23evaluate_tag_bit_changeERK18WSWindowTagBitMaskS2_
                          (puVar9,&local_b0,puVar20);
                uStack_ac = (uint)((ulong)*(undefined8 *)puVar20 >> 0x20);
                local_b0 = (uint)*(undefined8 *)puVar20;
                puVar9[0x21] = uStack_ac | 0x40;
                __ZN9CGXWindow23evaluate_tag_bit_changeERK18WSWindowTagBitMaskS2_
                          (puVar9,&local_b0,puVar20);
                __ZL24_PKGWindowSetPlaceholderP9CGXWindowS0_(lVar7,puVar9);
                lVar21 = __ZL33window_copy_sorted_ordering_groupP9CGXWindow(lVar7);
                uVar3 = *puVar9;
                uVar10 = __ZL32highest_window_in_ordering_groupP9CGXWindowPK9__CFArrayb
                                   (lVar7,lVar21,1);
                __ZL20ordering_list_appendP16_CGXOrderingListj10CGSOrderOpj
                          (&local_190,uVar3,1,uVar10);
                if (lVar21 != 0) {
                  func_0x000188073780(lVar21);
                }
              }
            }
          }
          unaff_x24 = (long *)((long)unaff_x24 + 1);
          uVar19 = uVar19 - 1;
        } while (uVar19 != 0);
        param_3 = (long *)0x0;
        if (local_190._4_4_ != 0) {
          __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
                    (local_200,local_c8,ppuStack_c0,local_b8,local_190._4_4_,0);
        }
      }
      __ZL18ordering_list_freeP16_CGXOrderingList(&local_190);
      unaff_x23 = local_1f8;
      uVar6 = DAT_182c2b108;
      local_1a8 = 0;
      local_1a0 = (long *)0x0;
      local_198 = (long *)0x0;
      if (iVar1 != 0) {
        param_3 = (long *)0x0;
        local_220 = (long)(int)local_210 << 0x10 | 0x8000;
        unaff_x22 = (long *)&___block_descriptor_40_e5_v8__0l;
        uVar19 = unaff_x21;
        plVar5 = (long *)0x0;
        do {
          lVar7 = unaff_x23[(long)param_3];
          if ((*(byte *)(lVar7 + 0x966) & 1) == 0) {
            unaff_x24 = plVar5;
            puVar9 = local_200;
          }
          else {
            local_1c8 = lVar7;
            lStack_1c0 = __ZL33highest_window_at_effective_levelx(local_220);
            local_1b8 = 0;
            uStack_1b0 = 1;
            if (plVar5 < local_198) {
              unaff_x24 = plVar5 + 4;
              plVar5[1] = lStack_1c0;
              *plVar5 = local_1c8;
              plVar5[3] = CONCAT44(uStack_1ac,1);
              plVar5[2] = 0;
            }
            else {
              unaff_x24 = (long *)__ZNSt3__16vectorI19CGXOrderWindowStateNS_9allocatorIS1_EEE24__emplace_back_slow_pathIJS1_EEEPS1_DpOT_
                                            (&local_1a8,&local_1c8);
            }
            puVar9 = local_200;
            local_1a0 = unaff_x24;
            __ZL18start_order_windowP13CGXConnectionP19CGXOrderWindowState(local_200,unaff_x24 + -4)
            ;
          }
          local_b0 = (uint)_DAT_1e01cc7d0;
          uStack_ac = (uint)((ulong)_DAT_1e01cc7d0 >> 0x20);
          uStack_a8 = (undefined4)uVar6;
          uStack_a4 = (undefined4)((ulong)uVar6 >> 0x20);
          local_a0 = 0x1829eed6c;
          puStack_98 = &___block_descriptor_40_e5_v8__0l;
          local_90 = lVar7;
          _WSConnectionTrackOverrideImpl
                    (&local_b0,puVar9,&local_b0,lVar7 + 0x928,"set_window_list_system_level");
          unaff_x21 = local_1a8;
          *(int *)(lVar7 + 0x24) = (int)local_210;
          param_3 = (long *)((long)param_3 + 1);
          uVar19 = uVar19 - 1;
          plVar5 = unaff_x24;
        } while (uVar19 != 0);
        if ((long)unaff_x24 - local_1a8 == 0) {
          if (local_1a8 == 0) goto LAB_182938fac;
        }
        else {
          __ZL20finish_order_windowsP13CGXConnectionP19CGXOrderWindowStatemb
                    (local_200,local_1a8,(long)((long)unaff_x24 - local_1a8) >> 5,0);
        }
        func_0x000188080870(unaff_x21);
      }
LAB_182938fac:
      plVar5 = local_1e0;
      local_190 = uVar17;
      local_c8 = ppuStack_228;
      ppuStack_c0 = local_230;
      local_b8 = local_238;
      if (iVar4 == 0) {
        __ZL18ordering_list_freeP16_CGXOrderingList(&local_190);
      }
      else {
        unaff_x22 = (long *)0x0;
        uVar17 = uVar18;
        do {
          unaff_x21 = plVar5[(long)unaff_x22];
          iVar4 = _CGXWindowIsOrderedIn(unaff_x21);
          if (iVar4 != 0) {
            unaff_x21 = __ZL33window_copy_sorted_ordering_groupP9CGXWindow(unaff_x21);
            __ZL39ordering_list_append_group_above_lowestP16_CGXOrderingListPK9__CFArray
                      (&local_190,unaff_x21);
            if (unaff_x21 != 0) {
              func_0x000188073780(unaff_x21);
            }
          }
          unaff_x22 = (long *)((long)unaff_x22 + 1);
          uVar17 = uVar17 - 1;
        } while (uVar17 != 0);
        if (local_190._4_4_ != 0) {
          __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
                    (local_200,local_c8,ppuStack_c0,local_b8,local_190._4_4_,0);
        }
        __ZL18ordering_list_freeP16_CGXOrderingList(&local_190);
        lVar7 = 0;
        do {
          lVar21 = plVar5[lVar7];
          if ((lVar21 != 0) && (*(long *)(lVar21 + 0x260) != 0)) {
            *(undefined4 *)(*(long *)(lVar21 + 0x260) + 0x1c) = *(undefined4 *)(lVar21 + 0xbc);
          }
          lVar7 = lVar7 + 1;
          uVar18 = uVar18 - 1;
        } while (uVar18 != 0);
        unaff_x24 = (long *)0x0;
        param_3 = plVar5;
      }
    }
    func_0x00018806c3d0(local_1e0);
    param_1 = (undefined4 *)func_0x00018806c3d0(unaff_x23);
    unaff_x20 = param_3;
  }
  if (*_DAT_1e01cc7f0 == local_88) {
    return param_1;
  }
  uVar6 = func_0x00018806c140();
  if (local_1a8 != 0) {
    func_0x000188080870();
  }
  uVar10 = func_0x00018806c090(uVar6);
  pcStack_248 = _PKGWindowGetMovementParent;
  lStack_268 = *_DAT_1e01cc7f0;
  lStack_270 = 0;
  plStack_260 = unaff_x20;
  uStack_258 = uVar6;
  puStack_250 = auStack_80 + 0x70;
  uVar6 = func_0x000188073540();
  _WSWindowGetProperty(uVar10,&cfstringStruct_1e2270a10,&lStack_270,uVar6);
  puVar9 = (undefined4 *)0x0;
  if (lStack_270 != 0) {
    uStack_274 = 0xaaaaaaaa;
    iVar4 = func_0x000188073550(lStack_270,3,&uStack_274);
    if (iVar4 == 0) {
      puVar9 = (undefined4 *)0x0;
    }
    else {
      puVar9 = (undefined4 *)__ZL12window_by_idj(uStack_274);
    }
  }
  if (*_DAT_1e01cc7f0 == lStack_268) {
    return puVar9;
  }
  auVar22 = func_0x00018806c140(puVar9);
  uVar13 = auVar22._8_8_;
  uVar6 = auVar22._0_8_;
  pcStack_288 = __ZL27PKGWindowClearMovementGroupP9CGXWindowb;
  lStack_2c8 = *_DAT_1e01cc7f0;
  lStack_2d8 = 0;
  plStack_2c0 = unaff_x24;
  plStack_2b8 = unaff_x23;
  plStack_2b0 = unaff_x22;
  uStack_2a8 = unaff_x21;
  plStack_2a0 = unaff_x20;
  uStack_298 = uVar10;
  ppuStack_290 = &puStack_250;
  pcVar11 = (char *)func_0x000188072940();
  plVar5 = &lStack_2d8;
  puVar12 = (undefined4 *)_WSWindowGetProperty(uVar6,&cfstringStruct_1e22709f0,plVar5);
  lVar7 = lStack_2d8;
  puVar9 = (undefined4 *)0x0;
  if (lStack_2d8 != 0) {
    if (auVar22._8_4_ == 0) {
      uVar13 = 0;
    }
    else {
      uVar13 = _PKGWindowGetMovementParent(uVar6);
    }
    puVar9 = (undefined4 *)func_0x00018807a310(0,lVar7);
    plVar5 = (long *)func_0x000188072920();
    if (0 < (long)plVar5) {
      unaff_x23 = (long *)0x0;
      do {
        uStack_2cc = 0;
        uVar10 = func_0x000188072950(puVar9,unaff_x23);
        func_0x000188073550(uVar10,3,&uStack_2cc);
        lVar7 = __ZL12window_by_idj(uStack_2cc);
        if (lVar7 != 0) {
          __ZL26PKGWindowSetMovementParentP9CGXWindowS0_(lVar7,uVar13);
        }
        unaff_x23 = (long *)((long)unaff_x23 + 1);
        unaff_x22 = plVar5;
      } while (plVar5 != unaff_x23);
    }
    func_0x000188073780(puVar9);
    plVar5 = (long *)0x0;
    puVar12 = (undefined4 *)_WSWindowSetProperty(uVar6,&cfstringStruct_1e22709f0,0);
  }
  if (*_DAT_1e01cc7f0 == lStack_2c8) {
    return puVar12;
  }
  auVar22 = func_0x00018806c140();
  puVar16 = auVar22._8_8_;
  uVar10 = auVar22._0_8_;
  pcStack_2e8 = __ZL26PKGWindowSetMovementParentP9CGXWindowS0_;
  lStack_328 = *_DAT_1e01cc7f0;
  uStack_330 = uVar10;
  plStack_320 = unaff_x24;
  plStack_318 = unaff_x23;
  plStack_310 = unaff_x22;
  puStack_308 = puVar9;
  uStack_300 = uVar13;
  uStack_2f8 = uVar6;
  pppuStack_2f0 = &ppuStack_290;
  puVar14 = (undefined4 *)_PKGWindowGetMovementParent();
  puVar12 = puVar14;
  puStack_368 = puVar9;
  if (puVar16 == puVar14) goto LAB_182939480;
  uStack_334 = _WSWindowGetID(uVar10);
  unaff_x22 = (long *)func_0x000188073490(0,3,&uStack_334);
  if (puVar16 != (undefined4 *)0x0) {
    pcVar11 = (char *)func_0x000188072940();
    __ZNK9CGXWindow12get_propertyEPK10__CFStringPPKvm(puVar16,&cfstringStruct_1e22709f0,&uStack_340)
    ;
    lVar7 = CONCAT44(uStack_33c,uStack_340);
    if (lVar7 == 0) {
      lVar7 = func_0x000188072910(0,0,&__ZL22oldStyleArrayCallbacks);
      __ZN9CGXWindow12set_propertyEPK10__CFStringPKv(puVar16,&cfstringStruct_1e22709f0,lVar7);
      func_0x000188073780(lVar7);
    }
    func_0x0001880728e0(lVar7,unaff_x22);
  }
  if (puVar14 != (undefined4 *)0x0) {
    pcVar11 = (char *)func_0x000188072940();
    __ZNK9CGXWindow12get_propertyEPK10__CFStringPPKvm(puVar14,&cfstringStruct_1e22709f0,&uStack_340)
    ;
    lVar7 = CONCAT44(uStack_33c,uStack_340);
    if (lVar7 != 0) {
      lVar21 = func_0x000188072920(lVar7);
      pcVar11 = (char *)unaff_x22;
      lVar15 = func_0x000188072930(lVar7,0,lVar21);
      if ((lVar15 != -1) && (func_0x000188072980(lVar7,lVar15), lVar21 == 1)) {
        __ZN9CGXWindow12set_propertyEPK10__CFStringPKv(puVar14,&cfstringStruct_1e22709f0,0);
      }
    }
  }
  if (unaff_x22 != (long *)0x0) {
    func_0x000188073780(unaff_x22);
  }
  if (puVar16 == (undefined4 *)0x0) {
    _WSWindowSetProperty(uVar10,&cfstringStruct_1e2270a10,0);
LAB_18293945c:
    pcVar11 = (char *)(ulong)(puVar16 == (undefined4 *)0x0);
    plVar5 = (long *)0x80;
    __ZN9CGXWindow20set_window_list_tagsEP13CGXConnectionPKPS_m18WSWindowTagBitMaskb
              (0,&uStack_330,0x80);
  }
  else {
    uStack_340 = *puVar16;
    unaff_x22 = (long *)func_0x000188073490(0,3,&uStack_340);
    plVar5 = unaff_x22;
    _WSWindowSetProperty(uVar10,&cfstringStruct_1e2270a10,unaff_x22);
    if (unaff_x22 != (long *)0x0) {
      func_0x000188073780(unaff_x22);
    }
    if (puVar14 == (undefined4 *)0x0) goto LAB_18293945c;
  }
  puVar12 = (undefined4 *)_WSWindowSetParent(uVar10,puVar16);
  puStack_368 = puVar14;
LAB_182939480:
  if (*_DAT_1e01cc7f0 == lStack_328) {
    return puVar12;
  }
  auVar23 = func_0x00018806c140();
  lVar15 = auVar23._8_8_;
  lVar7 = auVar23._0_8_;
  pcStack_348 = _PKGWindowRemoveWindowFromMovementGroup;
  pppplVar24 = (long ****)&ppppuStack_350;
  alStack_388[2] = *_DAT_1e01cc7f0;
  plStack_370 = unaff_x22;
  ppppuStack_350 = &pppuStack_2f0;
  auStack_360 = auVar22;
  lVar21 = _PKGWindowGetMovementParent(lVar15);
  uVar6 = _default_log;
  if (lVar21 == lVar7) {
    puVar9 = (undefined4 *)__ZL26PKGWindowSetMovementParentP9CGXWindowS0_(lVar15,0);
    if ((lVar15 != 0) &&
       (lVar21 = *(long *)(*(long *)(*(long *)(___sessionControlRef + 0x20) + 0xd8) + 0x248),
       lVar21 != 0)) {
      uStack_3a0 = (undefined4)lVar21;
      uStack_39c = (undefined4)((ulong)lVar21 >> 0x20);
      uStack_398 = 0;
      uStack_394 = 0;
      uStack_392 = 0;
      alStack_388[1] = 0;
      plVar5 = (long *)0x0;
      alStack_388[0] = lVar15;
      puVar9 = (undefined4 *)_PKGSpacesRemoveWindowsWithConnection(&uStack_3a0,alStack_388,0);
    }
  }
  else {
    puVar9 = (undefined4 *)func_0x0001880770a0(_default_log,2);
    uVar10 = uVar6;
    if ((int)puVar9 != 0) {
      lVar15 = _WSWindowGetID(lVar15);
      uStack_38c = _WSWindowGetID(lVar7);
      uStack_3a0 = (undefined4)DAT_182c2b148;
      uStack_39c = 0x82c72bce;
      uStack_398 = 1;
      uStack_394 = 0x400;
      uStack_392 = (undefined2)lVar15;
      uStack_390 = (undefined2)((ulong)lVar15 >> 0x10);
      uStack_38e = 0x400;
      pcVar11 = "%s: window 0x%x is not attached to window 0x%x";
      plVar5 = (long *)0x2;
      puVar9 = (undefined4 *)
               func_0x000188075f40(&MACH_HEADER,uVar6,2,
                                   "%s: window 0x%x is not attached to window 0x%x",&uStack_3a0,0x18
                                  );
    }
  }
  if (*_DAT_1e01cc7f0 == alStack_388[2]) {
    return puVar9;
  }
  auVar22 = func_0x00018806c140();
  pcVar25 = __ZL31validate_movement_rights_windowP13CGXConnectionPKcjPP9CGXWindow;
  lVar21 = __ZL12window_by_idj(plVar5);
  if (lVar21 == 0) {
    puVar9 = (undefined4 *)0x3e9;
  }
  else {
    puVar9 = (undefined4 *)
             _WSCheckWindowRights
                       (auVar22._0_8_,lVar21,5,auVar22._8_8_,0,0x19,param_7,param_8,unaff_x22,lVar7,
                        uVar10,lVar15,pppplVar24,pcVar25);
    if ((int)puVar9 == 0) {
      *(long *)pcVar11 = lVar21;
    }
  }
  return puVar9;
}

