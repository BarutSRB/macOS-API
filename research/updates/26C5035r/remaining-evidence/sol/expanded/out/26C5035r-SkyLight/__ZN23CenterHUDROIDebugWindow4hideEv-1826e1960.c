
/* WARNING: Removing unreachable block (ram,0x0001826e1eac) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZN23CenterHUDROIDebugWindow4hideEv(int *param_1)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  bool bVar3;
  int iVar4;
  ulong uVar5;
  undefined8 uVar6;
  long *plVar7;
  undefined8 *puVar8;
  undefined8 uVar9;
  long lVar10;
  undefined4 *puVar11;
  undefined8 uVar12;
  undefined8 *puVar13;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 *puVar14;
  undefined8 *puVar15;
  undefined8 *puVar16;
  undefined1 auVar17 [16];
  undefined4 uStack_b8;
  undefined4 uStack_b4;
  undefined8 uStack_b0;
  long lStack_a8;
  undefined4 local_34;
  undefined4 local_30;
  int iStack_2c;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  if (*param_1 != 0) {
    local_30 = 0;
    local_34 = 0;
    iStack_2c = *param_1;
    __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
              (0,&iStack_2c,&local_30,&local_34,1,0);
    __ZL12window_by_idj(*param_1);
    _WSSystemWindowRelease();
    *param_1 = 0;
  }
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  if (*_DAT_1e01cbd68 == local_28) {
    return;
  }
  uVar5 = func_0x00018806c140();
  lStack_a8 = *_DAT_1e01cbd68;
  if ((uVar5 & 1) == 0) {
    puVar14 = __ZL23s_centerhud_roi_windows;
    if ((undefined8 **)__ZL23s_centerhud_roi_windows != &DAT_1eb1aecc0) {
      do {
        __ZN23CenterHUDROIDebugWindow4hideEv(puVar14[5]);
        puVar1 = (undefined8 *)puVar14[1];
        if ((undefined8 *)puVar14[1] == (undefined8 *)0x0) {
          do {
            puVar8 = (undefined8 *)puVar14[2];
            bVar3 = puVar14 != (undefined8 *)*puVar8;
            puVar14 = puVar8;
          } while (bVar3);
        }
        else {
          do {
            puVar8 = puVar1;
            puVar1 = (undefined8 *)*puVar8;
          } while ((undefined8 *)*puVar8 != (undefined8 *)0x0);
        }
        puVar14 = puVar8;
      } while ((undefined8 **)puVar8 != &DAT_1eb1aecc0);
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
    uVar6 = func_0x000188076e70();
    plVar7 = (long *)__ZN2WS8Displays9CAManagerEv();
    if (plVar7 != (long *)0x0) {
      plVar7 = (long *)(**(code **)(*plVar7 + 0x60))();
      puVar1 = (undefined8 *)plVar7[1];
      for (puVar14 = (undefined8 *)*plVar7; puVar14 != puVar1; puVar14 = puVar14 + 2) {
        puVar8 = (undefined8 *)func_0x0001880808c0(0x18,0x10a0c40fc6c5850);
        *puVar8 = 0;
        puVar8[1] = 0;
        puVar8[2] = 0;
        plVar7 = (long *)*puVar14;
        if ((plVar7 != (long *)0x0) &&
           (uVar5 = func_0x00018807eec0(__ZL22s_centerhud_roi_global,DAT_1eb1aecd8,DAT_1eb1aece0,
                                        DAT_1eb1aece8), (uVar5 & 1) == 0)) {
          uVar9 = func_0x000188076e70();
          puVar8[1] = plVar7;
          (**(code **)(*plVar7 + 0xa8))(plVar7);
          lVar10 = func_0x00018807f020();
          auVar17 = __ZN9CGXWindow10new_windowEP13CGXConnection14CGSBackingTypeP15CGSRegionObjecti
                              (0,5,lVar10,0x1000);
          uVar12 = auVar17._8_8_;
          puVar11 = auVar17._0_8_;
          if (lVar10 != 0) {
            func_0x000188073780(lVar10);
            uVar12 = extraout_x1;
          }
          if (puVar11 == (undefined4 *)0x0) {
            puVar8[1] = 0;
          }
          else {
            *(undefined4 *)puVar8 = *puVar11;
            uVar2 = _DAT_1e0179d18;
            if (__ZZ30WSCAContextServerOptionsNotifyE12options_init != -1) {
              func_0x000188076560(&__ZZ30WSCAContextServerOptionsNotifyE12options_init,
                                  &___block_literal_global_4_13591);
              uVar12 = extraout_x1_00;
            }
            func_0x00018801a2f0(uVar2,uVar12,__ZZ30WSCAContextServerOptionsNotifyE7options);
            uVar12 = func_0x00018806eae0();
            __ZN9CGXWindow28bind_local_ca_client_contextEP9CAContextbb(puVar11,uVar12,1,0);
            func_0x00018806ead0(uVar12);
            puVar8[2] = uVar12;
            __ZN9CGXWindow12set_propertyEPK10__CFStringPKv
                      (puVar11,&cfstringStruct_1e225ddb0,&cfstringStruct_1e224dd90);
            *(byte *)(puVar11 + 0xfb) = *(byte *)(puVar11 + 0xfb) & 0xfe;
            *(ulong *)(puVar11 + 0x25c) = *(ulong *)(puVar11 + 0x25c) | 0x1000000800000000;
            uStack_b0 = *(undefined8 *)(puVar11 + 0x20);
            *(undefined8 *)(puVar11 + 0x20) = 0x208;
            __ZN9CGXWindow23evaluate_tag_bit_changeERK18WSWindowTagBitMaskS2_(puVar11,&uStack_b0);
            if (puVar11[8] != 0x7fffffed) {
              __ZN9CGXWindow18set_level_internalEP13CGXConnectionis
                        (puVar11,0,0x7fffffed,(long)*(short *)(puVar11 + 10));
            }
            __ZN9CGXWindow9set_depthE8CGSDepth(puVar11,4);
            __ZN9CGXWindow27set_has_backing_store_alphaEb(puVar11,1);
            _CGXSetWindowMipmapping(puVar11);
            *(ulong *)(puVar11 + 0x25c) = *(ulong *)(puVar11 + 0x25c) | 0x400000000;
            __ZN9CGXWindow28set_is_trusted_for_obscuringEb(puVar11,1);
            _WSCursorWorkspaceAddWindow(puVar11);
            uStack_b4 = 1;
            uStack_b0 = CONCAT44(uStack_b0._4_4_,*puVar11);
            uStack_b8 = 0;
            __ZL36CGXOrderWindowListSpaceSwitchOptionsP13CGXConnectionPKjPK10CGSOrderOpS2_jb
                      (0,&uStack_b0,&uStack_b4,&uStack_b8,1,0);
            __ZN23CenterHUDROIDebugWindow14rebuild_layersEv(puVar8);
          }
          func_0x000188076e60(uVar9);
        }
        iVar4 = (**(code **)(*(long *)*puVar14 + 0x28))();
        puVar13 = DAT_1eb1aecc0;
        if (DAT_1eb1aecc0 == (undefined8 *)0x0) {
          puVar16 = &DAT_1eb1aecc0;
          puVar15 = &DAT_1eb1aecc0;
        }
        else {
          do {
            while( true ) {
              puVar16 = puVar13;
              if (iVar4 < *(int *)(puVar16 + 4)) break;
              if (iVar4 == *(int *)(puVar16 + 4)) goto LAB_1826e1d58;
              puVar13 = (undefined8 *)puVar16[1];
              if ((undefined8 *)puVar16[1] == (undefined8 *)0x0) {
                puVar15 = puVar16 + 1;
                goto LAB_1826e1cf8;
              }
            }
            puVar13 = (undefined8 *)*puVar16;
            puVar15 = puVar16;
          } while ((undefined8 *)*puVar16 != (undefined8 *)0x0);
        }
LAB_1826e1cf8:
        puVar13 = (undefined8 *)func_0x0001880808c0(0x30,0x1020c002c67df80);
        *(int *)(puVar13 + 4) = iVar4;
        puVar13[5] = 0;
        *puVar13 = 0;
        puVar13[1] = 0;
        puVar13[2] = puVar16;
        *puVar15 = puVar13;
        if ((undefined8 *)*__ZL23s_centerhud_roi_windows != (undefined8 *)0x0) {
          __ZL23s_centerhud_roi_windows = (undefined8 *)*__ZL23s_centerhud_roi_windows;
        }
        __ZNSt3__127__tree_balance_after_insertB9nqn220106IPNS_16__tree_node_baseIPvEEEEvT_S5_
                  (DAT_1eb1aecc0,puVar13);
        DAT_1eb1aecc8 = DAT_1eb1aecc8 + 1;
        puVar16 = puVar13;
LAB_1826e1d58:
        __ZNSt3__110unique_ptrI23CenterHUDROIDebugWindowNS_14default_deleteIS1_EEE5resetB9nqn220106EPS1_
                  (puVar16 + 5,puVar8);
      }
    }
    func_0x000188076e60(uVar6);
  }
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return;
  }
  uVar6 = func_0x00018806c140();
  auVar17 = func_0x00018806c090(uVar6);
  uVar6 = func_0x00018806c7b0(auVar17._8_8_);
  __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_externalEPKcm
            (auVar17._0_8_,auVar17._8_8_,uVar6);
  return;
}

