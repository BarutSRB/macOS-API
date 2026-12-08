
/* WARNING: Removing unreachable block (ram,0x0001826e1eac) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZN23CenterHUDROIDebugWindow14rebuild_layersEv(int *param_1)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  double dVar3;
  double dVar4;
  char cVar5;
  bool bVar6;
  int iVar7;
  undefined8 uVar8;
  ulong uVar9;
  undefined8 uVar10;
  int *piVar11;
  long *plVar12;
  undefined8 *puVar13;
  long lVar14;
  undefined4 *puVar15;
  undefined8 uVar16;
  undefined8 *puVar17;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 unaff_x20;
  undefined8 *puVar18;
  undefined8 *puVar19;
  undefined8 *puVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  undefined1 auVar24 [16];
  undefined4 uStack_168;
  undefined4 uStack_164;
  undefined8 uStack_160;
  long lStack_158;
  undefined4 uStack_e4;
  undefined4 uStack_e0;
  int iStack_dc;
  long lStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  long lStack_c0;
  code *pcStack_b8;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  double local_88;
  double dStack_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  
  local_68 = *_DAT_1e01cbd68;
  if (((*param_1 != 0) && (*(long *)(param_1 + 4) != 0)) && (*(long *)(param_1 + 2) != 0)) {
    unaff_x20 = func_0x000188076e70();
    local_78 = 0;
    local_70 = 0xaaaaaaaaaaaaaa01;
    func_0x000188017fd0(_DAT_1e0179f60);
    func_0x00018801bfa0(_DAT_1e0179f60,extraout_x1,1);
    func_0x00018801bfb0(_DAT_1e0179f60,extraout_x1_00,1);
    local_70._0_2_ = CONCAT11(1,(undefined1)local_70);
    __ZN27WSCAContextScopeTransaction18addContextToCommitEP9CAContext
              (&local_78,*(undefined8 *)(param_1 + 4));
    uVar8 = func_0x00018806ea90(_DAT_1e0179d88);
    dVar4 = DAT_1eb1aece8;
    uVar16 = DAT_1eb1aece0;
    dVar3 = DAT_1eb1aecd8;
    uVar10 = __ZL22s_centerhud_roi_global;
    uVar9 = func_0x00018807eec0(__ZL22s_centerhud_roi_global,DAT_1eb1aecd8,DAT_1eb1aece0,
                                DAT_1eb1aece8);
    if ((uVar9 & 1) == 0) {
      dVar21 = dVar3;
      dVar23 = dVar4;
      uVar9 = func_0x00018807eea0(uVar10,dVar3,uVar16);
      if ((uVar9 & 1) == 0) {
        local_88 = (double)(**(code **)(**(long **)(param_1 + 2) + 0xa8))();
        cVar5 = __ZN7cgdebugL36cursor_roi_padding_hw_to_sw_overrideE_1;
        dVar22 = __ZN7cgdebugL36cursor_roi_padding_hw_to_sw_overrideE_0;
        local_a8 = 0x3ff0000000000000;
        uStack_a0 = 0;
        local_98 = 0;
        uStack_90 = 0xbff0000000000000;
        local_88 = -local_88;
        dStack_80 = dVar21 + dVar23;
        dVar21 = -__ZN7cgdebugL36cursor_roi_padding_sw_to_hw_overrideE_0;
        if (__ZN7cgdebugL36cursor_roi_padding_sw_to_hw_overrideE_1 == '\0') {
          dVar21 = -64.0;
        }
        func_0x00018807ee60(uVar10,dVar3,uVar16,dVar4,dVar21,dVar21);
        auVar24 = __ZL19create_rect_overlay6CGRectRK17CGAffineTransformdddP8NSString(&local_a8);
        func_0x000188017ba0(uVar8,auVar24._8_8_,auVar24._0_8_);
        dVar22 = -dVar22;
        if (cVar5 == '\0') {
          dVar22 = -0.0;
        }
        func_0x00018807ee60(uVar10,dVar3,uVar16,dVar4,dVar22,dVar22);
        auVar24 = __ZL19create_rect_overlay6CGRectRK17CGAffineTransformdddP8NSString(&local_a8);
        func_0x000188017ba0(uVar8,auVar24._8_8_,auVar24._0_8_);
        auVar24 = __ZL19create_rect_overlay6CGRectRK17CGAffineTransformdddP8NSString
                            (uVar10,dVar3,uVar16,dVar4,0,DAT_182c55348,DAT_182c55348,&local_a8);
        func_0x000188017ba0(uVar8,auVar24._8_8_,auVar24._0_8_);
      }
    }
    auVar24 = func_0x00018806e960(uVar8);
    func_0x00018801c510(*(undefined8 *)(param_1 + 4),auVar24._8_8_,auVar24._0_8_);
    __ZN27WSCAContextScopeTransactionD1Ev(&local_78);
    func_0x000188076e60(unaff_x20);
  }
  if (*_DAT_1e01cbd68 == local_68) {
    return;
  }
  uVar10 = func_0x00018806c140();
  __ZN27WSCAContextScopeTransactionD1Ev(&local_78);
  piVar11 = (int *)func_0x00018806c090(uVar10);
  pcStack_b8 = __ZN23CenterHUDROIDebugWindow4hideEv;
  lStack_d8 = *_DAT_1e01cbd68;
  uStack_d0 = unaff_x20;
  uStack_c8 = uVar10;
  lStack_c0 = (long)register0x00000008 + -0x10;
  if (*piVar11 != 0) {
    uStack_e0 = 0;
    uStack_e4 = 0;
    iStack_dc = *piVar11;
    __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
              (0,&iStack_dc,&uStack_e0,&uStack_e4,1,0);
    __ZL12window_by_idj(*piVar11);
    _WSSystemWindowRelease();
    *piVar11 = 0;
  }
  piVar11[2] = 0;
  piVar11[3] = 0;
  piVar11[4] = 0;
  piVar11[5] = 0;
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return;
  }
  uVar9 = func_0x00018806c140();
  lStack_158 = *_DAT_1e01cbd68;
  if ((uVar9 & 1) == 0) {
    puVar18 = __ZL23s_centerhud_roi_windows;
    if ((undefined8 **)__ZL23s_centerhud_roi_windows != &DAT_1eb1aecc0) {
      do {
        __ZN23CenterHUDROIDebugWindow4hideEv(puVar18[5]);
        puVar1 = (undefined8 *)puVar18[1];
        if ((undefined8 *)puVar18[1] == (undefined8 *)0x0) {
          do {
            puVar13 = (undefined8 *)puVar18[2];
            bVar6 = puVar18 != (undefined8 *)*puVar13;
            puVar18 = puVar13;
          } while (bVar6);
        }
        else {
          do {
            puVar13 = puVar1;
            puVar1 = (undefined8 *)*puVar13;
          } while ((undefined8 *)*puVar13 != (undefined8 *)0x0);
        }
        puVar18 = puVar13;
      } while ((undefined8 **)puVar13 != &DAT_1eb1aecc0);
    }
    __ZNSt3__16__treeINS_12__value_typeIiNS_10unique_ptrI23CenterHUDROIDebugWindowNS_14default_deleteIS3_EEEEEENS_19__map_value_compareIiNS_4pairIKiS6_EENS_4lessIiEEEENS_9allocatorISB_EEE14__tree_deleterclB9nqn220106EPNS_11__tree_nodeIS7_PvEE
              (DAT_1eb1aecc0);
    __ZL23s_centerhud_roi_windows = &DAT_1eb1aecc0;
    DAT_1eb1aecc8 = 0;
    DAT_1eb1aecc0 = (undefined8 *)0x0;
  }
  else {
    __ZNSt3__16__treeINS_12__value_typeIiNS_10unique_ptrI23CenterHUDROIDebugWindowNS_14default_deleteIS3_EEEEEENS_19__map_value_compareIiNS_4pairIKiS6_EENS_4lessIiEEEENS_9allocatorISB_EEE14__tree_deleterclB9nqn220106EPNS_11__tree_nodeIS7_PvEE
              (DAT_1eb1aecc0);
    __ZL23s_centerhud_roi_windows = &DAT_1eb1aecc0;
    DAT_1eb1aecc8 = 0;
    DAT_1eb1aecc0 = (undefined8 *)0x0;
    uVar10 = func_0x000188076e70();
    plVar12 = (long *)__ZN2WS8Displays9CAManagerEv();
    if (plVar12 != (long *)0x0) {
      plVar12 = (long *)(**(code **)(*plVar12 + 0x60))();
      puVar1 = (undefined8 *)plVar12[1];
      for (puVar18 = (undefined8 *)*plVar12; puVar18 != puVar1; puVar18 = puVar18 + 2) {
        puVar13 = (undefined8 *)func_0x0001880808c0(0x18,0x10a0c40fc6c5850);
        *puVar13 = 0;
        puVar13[1] = 0;
        puVar13[2] = 0;
        plVar12 = (long *)*puVar18;
        if ((plVar12 != (long *)0x0) &&
           (uVar9 = func_0x00018807eec0(__ZL22s_centerhud_roi_global,DAT_1eb1aecd8,DAT_1eb1aece0,
                                        DAT_1eb1aece8), (uVar9 & 1) == 0)) {
          uVar8 = func_0x000188076e70();
          puVar13[1] = plVar12;
          (**(code **)(*plVar12 + 0xa8))(plVar12);
          lVar14 = func_0x00018807f020();
          auVar24 = __ZN9CGXWindow10new_windowEP13CGXConnection14CGSBackingTypeP15CGSRegionObjecti
                              (0,5,lVar14,0x1000);
          uVar16 = auVar24._8_8_;
          puVar15 = auVar24._0_8_;
          if (lVar14 != 0) {
            func_0x000188073780(lVar14);
            uVar16 = extraout_x1_01;
          }
          if (puVar15 == (undefined4 *)0x0) {
            puVar13[1] = 0;
          }
          else {
            *(undefined4 *)puVar13 = *puVar15;
            uVar2 = _DAT_1e0179d18;
            if (__ZZ30WSCAContextServerOptionsNotifyE12options_init != -1) {
              func_0x000188076560(&__ZZ30WSCAContextServerOptionsNotifyE12options_init,
                                  &___block_literal_global_4_13591);
              uVar16 = extraout_x1_02;
            }
            func_0x00018801a2f0(uVar2,uVar16,__ZZ30WSCAContextServerOptionsNotifyE7options);
            uVar16 = func_0x00018806eae0();
            __ZN9CGXWindow28bind_local_ca_client_contextEP9CAContextbb(puVar15,uVar16,1,0);
            func_0x00018806ead0(uVar16);
            puVar13[2] = uVar16;
            __ZN9CGXWindow12set_propertyEPK10__CFStringPKv
                      (puVar15,&cfstringStruct_1e225ddb0,&cfstringStruct_1e224dd90);
            *(byte *)(puVar15 + 0xfb) = *(byte *)(puVar15 + 0xfb) & 0xfe;
            *(ulong *)(puVar15 + 0x25c) = *(ulong *)(puVar15 + 0x25c) | 0x1000000800000000;
            uStack_160 = *(undefined8 *)(puVar15 + 0x20);
            *(undefined8 *)(puVar15 + 0x20) = 0x208;
            __ZN9CGXWindow23evaluate_tag_bit_changeERK18WSWindowTagBitMaskS2_(puVar15,&uStack_160);
            if (puVar15[8] != 0x7fffffed) {
              __ZN9CGXWindow18set_level_internalEP13CGXConnectionis
                        (puVar15,0,0x7fffffed,(long)*(short *)(puVar15 + 10));
            }
            __ZN9CGXWindow9set_depthE8CGSDepth(puVar15,4);
            __ZN9CGXWindow27set_has_backing_store_alphaEb(puVar15,1);
            _CGXSetWindowMipmapping(puVar15);
            *(ulong *)(puVar15 + 0x25c) = *(ulong *)(puVar15 + 0x25c) | 0x400000000;
            __ZN9CGXWindow28set_is_trusted_for_obscuringEb(puVar15,1);
            _WSCursorWorkspaceAddWindow(puVar15);
            uStack_164 = 1;
            uStack_160 = CONCAT44(uStack_160._4_4_,*puVar15);
            uStack_168 = 0;
            __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
                      (0,&uStack_160,&uStack_164,&uStack_168,1,0);
            __ZN23CenterHUDROIDebugWindow14rebuild_layersEv(puVar13);
          }
          func_0x000188076e60(uVar8);
        }
        iVar7 = (**(code **)(*(long *)*puVar18 + 0x28))();
        puVar17 = DAT_1eb1aecc0;
        if (DAT_1eb1aecc0 == (undefined8 *)0x0) {
          puVar20 = &DAT_1eb1aecc0;
          puVar19 = &DAT_1eb1aecc0;
        }
        else {
          do {
            while( true ) {
              puVar20 = puVar17;
              if (iVar7 < *(int *)(puVar20 + 4)) break;
              if (iVar7 == *(int *)(puVar20 + 4)) goto LAB_1826e1d58;
              puVar17 = (undefined8 *)puVar20[1];
              if ((undefined8 *)puVar20[1] == (undefined8 *)0x0) {
                puVar19 = puVar20 + 1;
                goto LAB_1826e1cf8;
              }
            }
            puVar17 = (undefined8 *)*puVar20;
            puVar19 = puVar20;
          } while ((undefined8 *)*puVar20 != (undefined8 *)0x0);
        }
LAB_1826e1cf8:
        puVar17 = (undefined8 *)func_0x0001880808c0(0x30,0x1020c002c67df80);
        *(int *)(puVar17 + 4) = iVar7;
        puVar17[5] = 0;
        *puVar17 = 0;
        puVar17[1] = 0;
        puVar17[2] = puVar20;
        *puVar19 = puVar17;
        if ((undefined8 *)*__ZL23s_centerhud_roi_windows != (undefined8 *)0x0) {
          __ZL23s_centerhud_roi_windows = (undefined8 *)*__ZL23s_centerhud_roi_windows;
        }
        __ZNSt3__127__tree_balance_after_insertB9nqn220106IPNS_16__tree_node_baseIPvEEEEvT_S5_
                  (DAT_1eb1aecc0,puVar17);
        DAT_1eb1aecc8 = DAT_1eb1aecc8 + 1;
        puVar20 = puVar17;
LAB_1826e1d58:
        __ZNSt3__110unique_ptrI23CenterHUDROIDebugWindowNS_14default_deleteIS1_EEE5resetB9nqn220106EPS1_
                  (puVar20 + 5,puVar13);
      }
    }
    func_0x000188076e60(uVar10);
  }
  if (*_DAT_1e01cbd68 == lStack_158) {
    return;
  }
  uVar10 = func_0x00018806c140();
  auVar24 = func_0x00018806c090(uVar10);
  uVar10 = func_0x00018806c7b0(auVar24._8_8_);
  __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_externalEPKcm
            (auVar24._0_8_,auVar24._8_8_,uVar10);
  return;
}

