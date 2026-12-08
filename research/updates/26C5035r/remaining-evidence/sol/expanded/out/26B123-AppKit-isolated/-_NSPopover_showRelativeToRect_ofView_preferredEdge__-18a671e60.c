
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__NSPopover_showRelativeToRect_ofView_preferredEdge___18a671e60
          (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,long param_5,
          undefined8 param_6,long param_7,undefined8 param_8)

{
  undefined8 *puVar1;
  uint uVar2;
  int iVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  long lVar7;
  undefined8 uVar8;
  long lVar9;
  long lVar10;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 extraout_x1_03;
  undefined8 extraout_x1_04;
  undefined8 extraout_x1_05;
  undefined8 extraout_x1_06;
  undefined8 extraout_x1_07;
  undefined8 extraout_x1_08;
  undefined8 extraout_x1_09;
  undefined8 extraout_x1_10;
  undefined8 extraout_x1_11;
  undefined8 extraout_x1_12;
  undefined8 extraout_x1_13;
  undefined8 extraout_x1_14;
  undefined8 extraout_x1_15;
  undefined8 extraout_x1_16;
  undefined8 extraout_x1_17;
  undefined8 extraout_x1_18;
  undefined8 extraout_x1_19;
  undefined8 extraout_x1_20;
  undefined8 extraout_x1_21;
  undefined8 extraout_x1_22;
  undefined8 extraout_x1_23;
  char *pcVar11;
  uint uVar12;
  undefined8 uVar13;
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined *puStack_138;
  undefined *puStack_130;
  long lStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined *puStack_110;
  undefined *puStack_108;
  long lStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined *puStack_e8;
  undefined *puStack_e0;
  long lStack_d8;
  long lStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined4 uStack_a0;
  long lStack_9c;
  undefined2 uStack_94;
  long lStack_92;
  undefined2 uStack_8a;
  undefined8 uStack_88;
  
  uVar4 = func_0x00018b012f20();
  iVar3 = func_0x0001900fa0c0(uVar4,2);
  if (iVar3 != 0) {
    uStack_a0 = (undefined4)_UNK_18b7ed578;
    lStack_9c = param_5;
    func_0x0001900f9b70(&MACH_HEADER,uVar4,2,"-showRelativeToRect:ofView:preferredEdge: %@",
                        &uStack_a0,0xc);
  }
  uVar4 = uRam00000001e0171e88;
  if (param_7 == 0) {
    func_0x00019010b990(param_5,param_6);
    auVar14 = func_0x000190085f00(uVar4,extraout_x1_23,0x1e28f1240);
    func_0x0001900523a0(uRam00000001e01639c0,auVar14._8_8_,*puRam00000001e0163368,auVar14._0_8_,0);
    lVar10 = func_0x00019010cda0();
    return *(undefined8 *)(lVar10 + iRam00000001ed8c1df0);
  }
  auVar14 = func_0x00019008e700(param_7);
  uVar4 = uRam00000001e01639c0;
  uVar13 = auVar14._8_8_;
  lVar10 = auVar14._0_8_;
  if (lVar10 == 0) {
    uVar13 = *puRam00000001e0163368;
    func_0x00019010b990(param_5,param_6);
    func_0x00019006b720(uVar4,extraout_x1,uVar13,0x1e28f1260);
    uVar13 = extraout_x1_00;
  }
  if (*(long *)(param_5 + iRam00000001ed8c1de8) == 0) {
LAB_18a671f6c:
    func_0x00019006b720(uRam00000001e01639c0,uVar13,*puRam00000001e0163358,0x1e28f1280);
  }
  else {
    auVar14 = func_0x00019008d340();
    uVar13 = auVar14._8_8_;
    if (auVar14._0_8_ == 0) goto LAB_18a671f6c;
  }
  uVar4 = param_2;
  uVar13 = param_3;
  uVar8 = param_4;
  iVar3 = func_0x000190108f70(param_1);
  if (iVar3 != 0) {
    param_1 = func_0x0001900455b0(param_7);
    param_4 = uVar8;
    param_3 = uVar13;
    param_2 = uVar4;
  }
  iVar3 = func_0x00019005fc40(param_5);
  if ((iVar3 != 0) && ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 2 & 1) != 0)) {
    uVar13 = func_0x00018b012f20();
    iVar3 = func_0x0001900fa0c0(uVar13,2);
    uVar4 = extraout_x1_01;
    if (iVar3 != 0) {
      uStack_a0 = (undefined4)_UNK_18b7ed640;
      lStack_9c = param_5;
      func_0x0001900f9b70(&MACH_HEADER,uVar13,2,"%p already shown and detached, reorder front",
                          &uStack_a0,0xc);
      uVar4 = extraout_x1_02;
    }
    uVar4 = func_0x000190062d20(*(undefined8 *)
                                 (param_5 + __OBJC_IVAR___NSPopover__visualRepresentation),uVar4,
                                param_5);
    return uVar4;
  }
  uVar5 = func_0x0001900602c0(lVar10);
  if ((uVar5 & 1) == 0) {
    uVar4 = func_0x00018b012f20();
    uVar13 = func_0x0001900fa0c0(uVar4,2);
    if ((int)uVar13 == 0) {
      return uVar13;
    }
    uStack_a0 = (undefined4)_UNK_18b7ed640;
    pcVar11 = s_Popover___p__positioning_view_s_w_18b93a812;
LAB_18a67207c:
    lStack_9c = param_5;
    uVar4 = func_0x0001900f9b70(&MACH_HEADER,uVar4,2,pcVar11,&uStack_a0,0xc);
    return uVar4;
  }
  func_0x00019003c970(param_7);
  func_0x000190108f40();
  iVar3 = func_0x000190108f70();
  if (iVar3 != 0) {
    uVar4 = func_0x00018b012f20();
    uVar13 = func_0x0001900fa0c0(uVar4,2);
    if ((int)uVar13 == 0) {
      return uVar13;
    }
    uStack_a0 = (undefined4)_UNK_18b7ed640;
    pcVar11 = s_Popover___p__positioning_rect_is_18b93a84b;
    goto LAB_18a67207c;
  }
  iVar3 = func_0x00019005fc40(param_5);
  if ((iVar3 != 0) && ((*(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 6 & 1) == 0)) {
    uVar13 = func_0x00018b012f20();
    iVar3 = func_0x0001900fa0c0(uVar13,2);
    uVar4 = extraout_x1_03;
    if (iVar3 != 0) {
      uStack_88 = func_0x000190109200(param_1,param_2,param_3,param_4);
      uStack_a0 = (undefined4)_UNK_18b7ee358;
      uStack_94 = 0x840;
      uStack_8a = 0x840;
      lStack_9c = param_5;
      lStack_92 = param_7;
      func_0x0001900f9b70(&MACH_HEADER,uVar13,2,"%p already shown, reposition against %@ at %@",
                          &uStack_a0,0x20);
      uVar4 = extraout_x1_04;
    }
    uVar4 = func_0x000190028050(param_1,param_2,param_3,param_4,param_5,uVar4,param_7,param_8);
    return uVar4;
  }
  if ((*(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 6 & 1) != 0) {
    uVar13 = func_0x00018b012f20();
    iVar3 = func_0x0001900fa0c0(uVar13,2);
    uVar4 = extraout_x1_05;
    if (iVar3 != 0) {
      uStack_a0 = (undefined4)_UNK_18b7ed640;
      lStack_9c = param_5;
      func_0x0001900f9b70(&MACH_HEADER,uVar13,2,"%p in the process of closing. Queued to reshow",
                          &uStack_a0,0xc);
      uVar4 = extraout_x1_06;
    }
    uStack_f8 = uRam00000001e01cc7d0;
    uStack_f0 = _UNK_18b7ed570;
    puStack_e8 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke;
    puStack_e0 = &___block_descriptor_88_e8_32o40o_e5_v8__0l;
    lStack_d8 = param_7;
    lStack_d0 = param_5;
    uStack_c8 = param_1;
    uStack_c0 = param_2;
    uStack_b8 = param_3;
    uStack_b0 = param_4;
    uStack_a8 = param_8;
    uVar4 = func_0x0001900255f0(param_5,uVar4,&uStack_f8);
    return uVar4;
  }
  uVar4 = func_0x00019010ce70(uRam00000001e07736d0);
  uVar5 = func_0x00019010ce80(param_7,uVar4);
  lVar6 = param_7;
  if ((uVar5 & 1) != 0) {
    func_0x000190027b30(param_7);
    iVar3 = func_0x00019005eb40(param_7);
    if (iVar3 != 0) {
      auVar14 = func_0x000190086430(param_7);
      lVar6 = auVar14._0_8_;
      param_1 = func_0x00019004acb0(param_1,param_2,param_3,param_4,lVar6,auVar14._8_8_,param_7);
      uVar4 = func_0x00019010ce70(uRam00000001e0772768);
      uVar5 = func_0x00019010ce80(lVar6,uVar4);
      if ((uVar5 & 1) != 0) {
        lVar6 = func_0x000190086430(lVar6);
      }
    }
  }
  lVar7 = func_0x000190044db0(param_5);
  if ((lVar7 == 1) || (lVar7 = func_0x000190044db0(param_5), lVar7 == 2)) {
    uVar4 = func_0x00019008e700(lVar6);
    func_0x00018a4dbc78(uVar4,0,0,0,1,1,1,2);
  }
  ___NSPopoverEventCounterShow = ___NSPopoverEventCounterShow + 1;
  func_0x00019010cee0(param_5);
  func_0x00019007c090(param_5,extraout_x1_07,lVar6);
  func_0x00019007c0a0(param_5,extraout_x1_08,lVar10);
  uVar4 = func_0x000190013ad0(param_5,extraout_x1_09,param_8,lVar6);
  *(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__preferredEdge) = uVar4;
  uVar4 = func_0x00019001e870(param_5);
  lVar7 = func_0x00019001d600();
  if (lVar7 != 0) {
    func_0x000190061890(uVar4);
  }
  func_0x00019007c080(param_1,param_2,param_3,param_4,param_5);
  func_0x000190002040(param_5,extraout_x1_10,uVar4);
  iVar3 = func_0x0001900495e0(param_5,extraout_x1_11,
                              ___OBJC_PROTOCOL_REFERENCE___NSUserInterfaceItemIdentification);
  if (iVar3 != 0) {
    auVar14 = func_0x000190057640(param_5);
    if (auVar14._0_8_ != 0) {
      func_0x000190078a40(uVar4,auVar14._8_8_,auVar14._0_8_);
    }
  }
  func_0x000190038d90(param_5);
  func_0x00018afe8ba0(param_5);
  auVar14 = func_0x00019001d600(uVar4);
  uVar13 = auVar14._8_8_;
  if (auVar14._0_8_ != 0) {
    iVar3 = func_0x00019003c7c0(uVar4);
    uVar13 = extraout_x1_12;
    if (iVar3 != 0) {
      uVar2 = 0;
      do {
        uVar12 = uVar2;
        func_0x000190061890(uVar4);
        iVar3 = func_0x00019003c7c0(uVar4);
        if (iVar3 == 0) break;
        uVar2 = uVar12 + 1;
      } while (uVar12 < 2);
      uVar13 = extraout_x1_13;
      if ((1 < uVar12) && ((_showRelativeToRect_ofView_preferredEdge__sWarned & 1) == 0)) {
        uVar8 = func_0x00018b0139f4();
        iVar3 = func_0x0001900fa0c0(uVar8,0x10);
        uVar13 = extraout_x1_14;
        if (iVar3 != 0) {
          func_0x00019010ce70(param_5);
          lStack_9c = func_0x0001901091c0();
          uStack_a0 = (undefined4)_UNK_18b7ed7a8;
          uStack_94 = 0x800;
          lStack_92 = param_5;
          func_0x0001900f9b70(&MACH_HEADER,uVar8,0x10,
                              "WARNING: %{public}@ <%p> needed 3 or more *consecutive* layout passes to prepare to be shown. Verify that nothing in your view hierarchy is aggressively dirtying layout during layout, as this will likely cause problems elsewhere."
                              ,&uStack_a0,0x16);
          uVar13 = extraout_x1_15;
        }
        _showRelativeToRect_ofView_preferredEdge__sWarned = 1;
      }
    }
  }
  func_0x00019007e680(param_5,uVar13,1);
  lVar7 = (long)__OBJC_IVAR___NSPopover__positioningWindow;
  puVar1 = (undefined8 *)(param_5 + lVar7);
  auVar14 = func_0x0001900461c0(*puVar1);
  func_0x00019002f560(uVar4,auVar14._8_8_,auVar14._0_8_);
  auVar14 = func_0x00019001bbd0(*puVar1);
  func_0x00019002e760(uVar4,auVar14._8_8_,auVar14._0_8_);
  uVar13 = *puVar1;
  uVar8 = func_0x00019010ce70(&_OBJC_CLASS___NSStatusBarWindow);
  uVar5 = func_0x00019010ce80(uVar13,uVar8);
  if ((uVar5 & 1) == 0) {
    uVar13 = 0;
  }
  lVar9 = func_0x0001900857a0(uVar13);
  if (lVar9 != 0) {
    func_0x00019010cf90(param_5 + iRam00000001ed8c1dfc,lVar9);
    uStack_120 = uRam00000001e01cc7d0;
    uStack_118 = _UNK_18b7ed570;
    puStack_110 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke_208;
    puStack_108 = &___block_descriptor_40_e8_32o_e8_v12__0B8l;
    lStack_100 = param_5;
    func_0x00019003d500(lVar9,extraout_x1_16,param_5,&uStack_120);
    auVar14 = func_0x000190052600(lVar9);
    if (auVar14._0_8_ != 0) {
      func_0x0001900733a0(uVar4,auVar14._8_8_,0);
    }
  }
  auVar14 = func_0x000190022100(uVar4);
  uVar13 = auVar14._8_8_;
  if (auVar14._0_8_ != 2) {
    uStack_148 = uRam00000001e01cc7d0;
    uStack_140 = _UNK_18b7ed570;
    puStack_138 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke_2;
    puStack_130 = &___block_descriptor_40_e8_32o_e18_v16__0__NSWindow_8l;
    lStack_128 = param_5;
    func_0x000190030170(uVar4,uVar13,&uStack_148);
    uVar13 = extraout_x1_17;
  }
  func_0x0001900401b0(*(undefined8 *)(param_5 + lVar7),uVar13,uVar4,1);
  func_0x000190039fa0(param_5);
  uVar13 = func_0x00019010ce70(uRam00000001e07737c8);
  uVar5 = func_0x00019010ce80(lVar10,uVar13);
  if ((uVar5 & 1) != 0) {
    func_0x00019003d870(lVar10);
    func_0x000190089780();
    func_0x00019000f480();
  }
  uVar5 = func_0x00019003bd40(param_5);
  if ((uVar5 & 1) == 0) {
    auVar15 = func_0x000190053820(uVar4);
    lVar10 = auVar15._0_8_;
    uVar5 = func_0x00019003bd30(param_5,auVar15._8_8_,lVar10);
    if ((uVar5 & 1) == 0) {
      lVar9 = func_0x00019005c6c0(uVar4);
      lVar10 = param_5;
      if (lVar9 != 0) {
        lVar10 = lVar9;
      }
    }
    auVar15 = func_0x00019003e780(lVar10);
    if ((auVar15._0_8_ & 1) != 0) {
      func_0x000190062ce0(uVar4,auVar15._8_8_,lVar10);
      uVar5 = func_0x0001900461c0(*(undefined8 *)(param_5 + lVar7));
      if ((uVar5 & 1) == 0) {
        func_0x000190062d30(uVar4);
      }
      goto LAB_18a6726d0;
    }
  }
  func_0x0001900461c0(*(undefined8 *)(param_5 + lVar7));
LAB_18a6726d0:
  if (auVar14._0_8_ == 2) {
    func_0x00018a676abc(param_5);
  }
  func_0x00018aff5d94(param_5,1);
  func_0x00019002e000(param_5,extraout_x1_18,1);
  func_0x00019002dfe0(param_5,extraout_x1_19,1);
  func_0x000190021af0(param_5,extraout_x1_20,1);
  auVar14 = func_0x000190031fc0(param_5,extraout_x1_21,lVar6);
  if ((auVar14._0_8_ & 1) == 0) {
    func_0x00019002c2b0(param_5,auVar14._8_8_,0x10);
    func_0x000190068920(param_5,extraout_x1_22,param_5);
  }
  auVar14 = func_0x0001900425f0(param_5);
  uVar4 = func_0x0001900733a0(uVar4,auVar14._8_8_,auVar14._0_8_);
  return uVar4;
}

