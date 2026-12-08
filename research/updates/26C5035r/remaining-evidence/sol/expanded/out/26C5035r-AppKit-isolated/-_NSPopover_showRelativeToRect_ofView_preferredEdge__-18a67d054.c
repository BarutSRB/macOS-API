
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__NSPopover_showRelativeToRect_ofView_preferredEdge___18a67d054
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
  
  uVar4 = func_0x00018b10b0e4();
  iVar3 = func_0x0001900f60c0(uVar4,2);
  if (iVar3 != 0) {
    uStack_a0 = (undefined4)_UNK_18b807bd8;
    lStack_9c = param_5;
    func_0x0001900f5b70(&MACH_HEADER,uVar4,2,"-showRelativeToRect:ofView:preferredEdge: %@",
                        &uStack_a0,0xc);
  }
  uVar4 = uRam00000001e0171e90;
  if (param_7 == 0) {
    func_0x0001901079d0(param_5,param_6);
    auVar14 = func_0x000190086310(uVar4,extraout_x1_23,0x1e28d20e0);
    func_0x000190052640(uRam00000001e0163918,auVar14._8_8_,*puRam00000001e01632a8,auVar14._0_8_,0);
    lVar10 = func_0x000190108de0();
    return *(undefined8 *)(lVar10 + iRam00000001ed98da30);
  }
  auVar14 = func_0x00019008eb40(param_7);
  uVar4 = uRam00000001e0163918;
  uVar13 = auVar14._8_8_;
  lVar10 = auVar14._0_8_;
  if (lVar10 == 0) {
    uVar13 = *puRam00000001e01632a8;
    func_0x0001901079d0(param_5,param_6);
    func_0x00019006ba40(uVar4,extraout_x1,uVar13,0x1e28d2100);
    uVar13 = extraout_x1_00;
  }
  if (*(long *)(param_5 + iRam00000001ed98da28) == 0) {
LAB_18a67d160:
    func_0x00019006ba40(uRam00000001e0163918,uVar13,*puRam00000001e01632a0,0x1e28d2120);
  }
  else {
    auVar14 = func_0x00019008d750();
    uVar13 = auVar14._8_8_;
    if (auVar14._0_8_ == 0) goto LAB_18a67d160;
  }
  uVar4 = param_2;
  uVar13 = param_3;
  uVar8 = param_4;
  iVar3 = func_0x000190104fa0(param_1);
  if (iVar3 != 0) {
    param_1 = func_0x0001900457e0(param_7);
    param_4 = uVar8;
    param_3 = uVar13;
    param_2 = uVar4;
  }
  iVar3 = func_0x00019005ff20(param_5);
  if ((iVar3 != 0) && ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 2 & 1) != 0)) {
    uVar13 = func_0x00018b10b0e4();
    iVar3 = func_0x0001900f60c0(uVar13,2);
    uVar4 = extraout_x1_01;
    if (iVar3 != 0) {
      uStack_a0 = (undefined4)_UNK_18b807ca0;
      lStack_9c = param_5;
      func_0x0001900f5b70(&MACH_HEADER,uVar13,2,"%p already shown and detached, reorder front",
                          &uStack_a0,0xc);
      uVar4 = extraout_x1_02;
    }
    uVar4 = func_0x000190063010(*(undefined8 *)
                                 (param_5 + __OBJC_IVAR___NSPopover__visualRepresentation),uVar4,
                                param_5);
    return uVar4;
  }
  uVar5 = func_0x0001900605a0(lVar10);
  if ((uVar5 & 1) == 0) {
    uVar4 = func_0x00018b10b0e4();
    uVar13 = func_0x0001900f60c0(uVar4,2);
    if ((int)uVar13 == 0) {
      return uVar13;
    }
    uStack_a0 = (undefined4)_UNK_18b807ca0;
    pcVar11 = s_Popover___p__positioning_view_s_w_18b956d33;
LAB_18a67d270:
    lStack_9c = param_5;
    uVar4 = func_0x0001900f5b70(&MACH_HEADER,uVar4,2,pcVar11,&uStack_a0,0xc);
    return uVar4;
  }
  func_0x00018b0f3670(param_7);
  func_0x000190104f70();
  iVar3 = func_0x000190104fa0();
  if (iVar3 != 0) {
    uVar4 = func_0x00018b10b0e4();
    uVar13 = func_0x0001900f60c0(uVar4,2);
    if ((int)uVar13 == 0) {
      return uVar13;
    }
    uStack_a0 = (undefined4)_UNK_18b807ca0;
    pcVar11 = s_Popover___p__positioning_rect_is_18b956d6c;
    goto LAB_18a67d270;
  }
  iVar3 = func_0x00019005ff20(param_5);
  if ((iVar3 != 0) && ((*(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 6 & 1) == 0)) {
    uVar13 = func_0x00018b10b0e4();
    iVar3 = func_0x0001900f60c0(uVar13,2);
    uVar4 = extraout_x1_03;
    if (iVar3 != 0) {
      uStack_88 = func_0x000190105230(param_1,param_2,param_3,param_4);
      uStack_a0 = (undefined4)_UNK_18b8089d0;
      uStack_94 = 0x840;
      uStack_8a = 0x840;
      lStack_9c = param_5;
      lStack_92 = param_7;
      func_0x0001900f5b70(&MACH_HEADER,uVar13,2,"%p already shown, reposition against %@ at %@",
                          &uStack_a0,0x20);
      uVar4 = extraout_x1_04;
    }
    uVar4 = func_0x000190028180(param_1,param_2,param_3,param_4,param_5,uVar4,param_7,param_8);
    return uVar4;
  }
  if ((*(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 6 & 1) != 0) {
    uVar13 = func_0x00018b10b0e4();
    iVar3 = func_0x0001900f60c0(uVar13,2);
    uVar4 = extraout_x1_05;
    if (iVar3 != 0) {
      uStack_a0 = (undefined4)_UNK_18b807ca0;
      lStack_9c = param_5;
      func_0x0001900f5b70(&MACH_HEADER,uVar13,2,"%p in the process of closing. Queued to reshow",
                          &uStack_a0,0xc);
      uVar4 = extraout_x1_06;
    }
    uStack_f8 = uRam00000001e01cbd48;
    uStack_f0 = _UNK_18b807bd0;
    puStack_e8 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke;
    puStack_e0 = &___block_descriptor_88_e8_32o40o_e5_v8__0l;
    lStack_d8 = param_7;
    lStack_d0 = param_5;
    uStack_c8 = param_1;
    uStack_c0 = param_2;
    uStack_b8 = param_3;
    uStack_b0 = param_4;
    uStack_a8 = param_8;
    uVar4 = func_0x000190025700(param_5,uVar4,&uStack_f8);
    return uVar4;
  }
  uVar4 = func_0x000190108eb0(uRam00000001e0770248);
  uVar5 = func_0x000190108ec0(param_7,uVar4);
  lVar6 = param_7;
  if ((uVar5 & 1) != 0) {
    func_0x000190027c50(param_7);
    iVar3 = func_0x00019005ee20(param_7);
    if (iVar3 != 0) {
      auVar14 = func_0x000190086840(param_7);
      lVar6 = auVar14._0_8_;
      param_1 = func_0x00019004af30(param_1,param_2,param_3,param_4,lVar6,auVar14._8_8_,param_7);
      uVar4 = func_0x000190108eb0(uRam00000001e076f2d8);
      uVar5 = func_0x000190108ec0(lVar6,uVar4);
      if ((uVar5 & 1) != 0) {
        lVar6 = func_0x000190086840(lVar6);
      }
    }
  }
  lVar7 = func_0x000190044fe0(param_5);
  if ((lVar7 == 1) || (lVar7 = func_0x000190044fe0(param_5), lVar7 == 2)) {
    uVar4 = func_0x00019008eb40(lVar6);
    func_0x00018a4e6d94(uVar4,0,0,0,1,1,1,2);
  }
  ___NSPopoverEventCounterShow = ___NSPopoverEventCounterShow + 1;
  func_0x000190108f20(param_5);
  func_0x00019007c400(param_5,extraout_x1_07,lVar6);
  func_0x00019007c410(param_5,extraout_x1_08,lVar10);
  uVar4 = func_0x000190013b50(param_5,extraout_x1_09,param_8,lVar6);
  *(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__preferredEdge) = uVar4;
  uVar4 = func_0x00019001e950(param_5);
  lVar7 = func_0x00019001d6c0();
  if (lVar7 != 0) {
    func_0x000190061b60(uVar4);
  }
  func_0x00019007c3f0(param_1,param_2,param_3,param_4,param_5);
  func_0x000190002050(param_5,extraout_x1_10,uVar4);
  iVar3 = func_0x000190049850(param_5,extraout_x1_11,
                              ___OBJC_PROTOCOL_REFERENCE___NSUserInterfaceItemIdentification);
  if (iVar3 != 0) {
    auVar14 = func_0x000190057910(param_5);
    if (auVar14._0_8_ != 0) {
      func_0x000190078d90(uVar4,auVar14._8_8_,auVar14._0_8_);
    }
  }
  func_0x000190038fa0(param_5);
  func_0x00018b0e0cb4(param_5);
  auVar14 = func_0x00019001d6c0(uVar4);
  uVar13 = auVar14._8_8_;
  if (auVar14._0_8_ != 0) {
    iVar3 = func_0x00019003c9e0(uVar4);
    uVar13 = extraout_x1_12;
    if (iVar3 != 0) {
      uVar2 = 0;
      do {
        uVar12 = uVar2;
        func_0x000190061b60(uVar4);
        iVar3 = func_0x00019003c9e0(uVar4);
        if (iVar3 == 0) break;
        uVar2 = uVar12 + 1;
      } while (uVar12 < 2);
      uVar13 = extraout_x1_13;
      if ((1 < uVar12) && ((_showRelativeToRect_ofView_preferredEdge__sWarned & 1) == 0)) {
        uVar8 = func_0x00018b10bbb8();
        iVar3 = func_0x0001900f60c0(uVar8,0x10);
        uVar13 = extraout_x1_14;
        if (iVar3 != 0) {
          func_0x000190108eb0(param_5);
          lStack_9c = func_0x0001901051f0();
          uStack_a0 = (undefined4)_UNK_18b807e08;
          uStack_94 = 0x800;
          lStack_92 = param_5;
          func_0x0001900f5b70(&MACH_HEADER,uVar8,0x10,
                              "WARNING: %{public}@ <%p> needed 3 or more *consecutive* layout passes to prepare to be shown. Verify that nothing in your view hierarchy is aggressively dirtying layout during layout, as this will likely cause problems elsewhere."
                              ,&uStack_a0,0x16);
          uVar13 = extraout_x1_15;
        }
        _showRelativeToRect_ofView_preferredEdge__sWarned = 1;
      }
    }
  }
  func_0x00019007e9f0(param_5,uVar13,1);
  lVar7 = (long)__OBJC_IVAR___NSPopover__positioningWindow;
  puVar1 = (undefined8 *)(param_5 + lVar7);
  auVar14 = func_0x000190046410(*puVar1);
  func_0x00019002f6d0(uVar4,auVar14._8_8_,auVar14._0_8_);
  auVar14 = func_0x00019001bc90(*puVar1);
  func_0x00019002e8d0(uVar4,auVar14._8_8_,auVar14._0_8_);
  uVar13 = *puVar1;
  uVar8 = func_0x000190108eb0(&_OBJC_CLASS___NSStatusBarWindow);
  uVar5 = func_0x000190108ec0(uVar13,uVar8);
  if ((uVar5 & 1) == 0) {
    uVar13 = 0;
  }
  lVar9 = func_0x000190085ba0(uVar13);
  if (lVar9 != 0) {
    func_0x000190108fd0(param_5 + iRam00000001ed98da3c,lVar9);
    uStack_120 = uRam00000001e01cbd48;
    uStack_118 = _UNK_18b807bd0;
    puStack_110 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke_208;
    puStack_108 = &___block_descriptor_40_e8_32o_e8_v12__0B8l;
    lStack_100 = param_5;
    func_0x00019003d710(lVar9,extraout_x1_16,param_5,&uStack_120);
    auVar14 = func_0x0001900528b0(lVar9);
    if (auVar14._0_8_ != 0) {
      func_0x0001900736b0(uVar4,auVar14._8_8_,0);
    }
  }
  auVar14 = func_0x0001900221f0(uVar4);
  uVar13 = auVar14._8_8_;
  if (auVar14._0_8_ != 2) {
    uStack_148 = uRam00000001e01cbd48;
    uStack_140 = _UNK_18b807bd0;
    puStack_138 = &___53__NSPopover_showRelativeToRect_ofView_preferredEdge___block_invoke_2;
    puStack_130 = &___block_descriptor_40_e8_32o_e18_v16__0__NSWindow_8l;
    lStack_128 = param_5;
    func_0x0001900302f0(uVar4,uVar13,&uStack_148);
    uVar13 = extraout_x1_17;
  }
  func_0x0001900403d0(*(undefined8 *)(param_5 + lVar7),uVar13,uVar4,1);
  func_0x00019003a1b0(param_5);
  uVar13 = func_0x000190108eb0(uRam00000001e0770340);
  uVar5 = func_0x000190108ec0(lVar10,uVar13);
  if ((uVar5 & 1) != 0) {
    func_0x00019003da80(lVar10);
    func_0x000190089ba0();
    func_0x00019000f4f0();
  }
  uVar5 = func_0x00019003bf60(param_5);
  if ((uVar5 & 1) == 0) {
    auVar15 = func_0x000190053ad0(uVar4);
    lVar10 = auVar15._0_8_;
    uVar5 = func_0x00019003bf50(param_5,auVar15._8_8_,lVar10);
    if ((uVar5 & 1) == 0) {
      lVar9 = func_0x00019005c990(uVar4);
      lVar10 = param_5;
      if (lVar9 != 0) {
        lVar10 = lVar9;
      }
    }
    auVar15 = func_0x00019003e9a0(lVar10);
    if ((auVar15._0_8_ & 1) != 0) {
      func_0x000190062fd0(uVar4,auVar15._8_8_,lVar10);
      uVar5 = func_0x000190046410(*(undefined8 *)(param_5 + lVar7));
      if ((uVar5 & 1) == 0) {
        func_0x000190063020(uVar4);
      }
      goto LAB_18a67d8c4;
    }
  }
  func_0x000190046410(*(undefined8 *)(param_5 + lVar7));
LAB_18a67d8c4:
  if (auVar14._0_8_ == 2) {
    func_0x00018a681d48(param_5);
  }
  func_0x00018b0edea8(param_5,1);
  func_0x00019002e170(param_5,extraout_x1_18,1);
  func_0x00019002e150(param_5,extraout_x1_19,1);
  func_0x000190021be0(param_5,extraout_x1_20,1);
  auVar14 = func_0x000190032160(param_5,extraout_x1_21,lVar6);
  if ((auVar14._0_8_ & 1) == 0) {
    func_0x00019002c3f0(param_5,auVar14._8_8_,0x10);
    func_0x000190068c20(param_5,extraout_x1_22,param_5);
  }
  auVar14 = func_0x000190042820(param_5);
  uVar4 = func_0x0001900736b0(uVar4,auVar14._8_8_,auVar14._0_8_);
  return uVar4;
}

