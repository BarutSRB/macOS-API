
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001828c85ac) */
/* WARNING: Removing unreachable block (ram,0x0001828c846c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __WSEventDeliveryManager_validateTokenAndEnvironmentForEvent_processManager_outReason__
                (long param_1,undefined8 param_2,ulong param_3,undefined8 *param_4,
                undefined8 *param_5)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  undefined8 *puVar4;
  long lVar5;
  ulong uVar6;
  ulong uVar7;
  undefined8 uVar8;
  long lVar9;
  long lVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  ulong uVar13;
  cfstringStruct *pcVar14;
  long unaff_x24;
  undefined8 unaff_x26;
  undefined1 auVar15 [16];
  uint uStack_130;
  long lStack_12c;
  undefined8 uStack_120;
  long lStack_118;
  undefined4 local_b0;
  undefined8 local_ac;
  undefined2 local_a4;
  undefined8 local_a2;
  undefined2 local_9a;
  long local_98;
  undefined2 local_90;
  cfstringStruct *local_8e;
  undefined2 local_86;
  undefined4 local_84;
  undefined2 local_80;
  undefined8 local_7e;
  undefined8 local_70;
  long local_68;
  
  local_68 = *_DAT_1e01eb5c8;
  uVar13 = param_3;
  auVar15 = func_0x00018806eae0(param_4);
  uVar12 = auVar15._0_8_;
  if (param_5 == (undefined8 *)0x0) {
    func_0x000188015f80(_DAT_1e0191a90,auVar15._8_8_,&cfstringStruct_1e226f8d8);
    uVar12 = func_0x00018806e980();
    iVar2 = func_0x0001880770b0(_DAT_1e01eba98,0x10);
    if (iVar2 != 0) {
      func_0x000188080330(param_2);
      func_0x00018806e980();
      uVar8 = func_0x00018806eae0();
      func_0x00018806ea70(param_1);
      func_0x00018807ab00();
      uVar11 = func_0x00018806e980();
      local_b0 = (undefined4)DAT_182c5d408;
      local_a4 = 0x842;
      local_9a = 0x800;
      local_90 = 0x842;
      local_8e = &cfstringStruct_1e226f8f8;
      local_86 = 0x400;
      local_84 = 0x79;
      local_80 = 0x842;
      local_ac = uVar8;
      local_a2 = uVar11;
      local_98 = param_1;
      local_7e = uVar12;
      func_0x000188075f50(&MACH_HEADER,_DAT_1e01eba98,0x10,
                          "failure in %{public}@ of <%{public}@:%p> (%{public}@:%i) : %{public}@",
                          &local_b0,0x3a);
      func_0x00018806ead0(uVar8);
      func_0x00018806ead0(uVar11);
      func_0x00018806ead0(uVar8);
    }
    func_0x000188076f80(uVar12);
    func_0x0001880013b0(uVar12);
    func_0x000188080920();
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0,0x1828c816c);
    (*pcVar1)();
  }
  *param_5 = 0;
  _SLSEventRecordGetBaseAttributes(param_3);
  func_0x0001880166c0();
  lVar3 = func_0x00018806e980();
  _SLSEventRecordGetBaseAttributes(param_3);
  func_0x00018800af40();
  auVar15 = func_0x00018806e980();
  puVar4 = auVar15._0_8_;
  if (lVar3 == 0 && puVar4 == (undefined8 *)0x0) {
    uVar7 = 1;
    goto LAB_1828c8018;
  }
  if (puVar4 == (undefined8 *)0x0) {
    uVar7 = 0;
    *param_5 = &cfstringStruct_1e226f998;
    goto LAB_1828c8018;
  }
  local_70 = 0;
  param_4 = &local_70;
  uVar13 = param_3;
  unaff_x26 = func_0x000188019510(*(undefined8 *)(param_1 + 0x18),auVar15._8_8_,param_3,param_4);
  unaff_x24 = func_0x00018806eae0(local_70);
  if (unaff_x24 == 0) {
    pcVar14 = &cfstringStruct_1e226f978;
LAB_1828c800c:
    uVar7 = 0;
    *param_5 = pcVar14;
  }
  else {
    uVar13 = (ulong)*(uint *)(param_3 + 0x40);
    if (*(uint *)(param_3 + 0x40) == 0) {
      pcVar14 = &cfstringStruct_1e226f958;
      goto LAB_1828c800c;
    }
    lVar5 = func_0x00018801b170(uVar12);
    if ((lVar5 == 0) || (*(int *)(lVar5 + 0xc) < 1)) {
      pcVar14 = &cfstringStruct_1e226f938;
      goto LAB_1828c800c;
    }
    auVar15 = func_0x00018806e950(_DAT_1e01add48);
    uVar6 = auVar15._0_8_;
    func_0x00018801ca10(uVar6,auVar15._8_8_,*(undefined4 *)(lVar5 + 0xc));
    func_0x000188015080(uVar6,extraout_x1,lVar3);
    uVar13 = uVar6;
    param_4 = puVar4;
    uVar7 = func_0x00018801db80(*(undefined8 *)(param_1 + 8),extraout_x1_00,uVar6,puVar4,unaff_x26,
                                unaff_x24);
    if ((uVar7 & 1) == 0) {
      *param_5 = &cfstringStruct_1e226f918;
    }
    func_0x00018806ead0(uVar6);
  }
  func_0x00018806ead0(unaff_x24);
LAB_1828c8018:
  func_0x00018806ead0(puVar4);
  func_0x00018806ead0(lVar3);
  func_0x00018806ead0(uVar12);
  if (*_DAT_1e01eb5c8 == local_68) {
    return uVar7;
  }
  uVar8 = func_0x00018806c140();
  func_0x00018806ead0(lVar3);
  func_0x00018806ead0(uVar12);
  lVar3 = func_0x00018806c090(uVar8);
  lStack_118 = *_DAT_1e01eb5c8;
  _SLSEventRecordGetBaseAttributes(uVar13);
  func_0x00018800af40();
  lVar5 = func_0x00018806e980();
  _SLSEventRecordGetBaseAttributes(uVar13);
  func_0x0001880166c0();
  auVar15 = func_0x00018806e980();
  lVar9 = auVar15._0_8_;
  if ((lVar9 == 0) || (lVar5 != 0)) {
    uStack_120 = 0;
    uVar12 = func_0x000188019510(*(undefined8 *)(lVar3 + 0x18),auVar15._8_8_,uVar13,&uStack_120);
    lVar10 = func_0x00018806eae0(uStack_120);
    if (lVar10 == 0) {
      _SLSLogBreak();
      uVar8 = func_0x00018806eae0(_eventdelivery_log);
      iVar2 = func_0x0001880770b0(uVar8,0x10);
      if (iVar2 != 0) {
        uStack_130 = uStack_130 & 0xffff0000;
        func_0x000188075f50(&MACH_HEADER,uVar8,0x10,
                            "failed to lookup destinations for event - could not find sender for event"
                            ,&uStack_130,2);
      }
      func_0x00018806ead0(uVar8);
      func_0x0001880137e0(_DAT_1e0183730);
      func_0x00018806e980();
    }
    else {
      __WSEventDeliveryManager__hidEventDisplayFromEvent__(lVar3,uVar13);
      uVar8 = func_0x00018806e980();
      func_0x000188017e80(lVar10);
      uVar11 = func_0x00018806e980();
      uVar13 = func_0x00018807d990(uVar8,uVar11);
      func_0x00018806ead0(uVar11);
      if ((uVar13 & 1) == 0) {
        auVar15 = func_0x0001880101a0(lVar10);
        unaff_x24 = auVar15._0_8_;
        func_0x00018801bc20(unaff_x24,auVar15._8_8_,uVar8);
        func_0x00018806ead0(lVar10);
      }
      else {
        unaff_x24 = lVar10;
      }
      auVar15 = func_0x00018806e950(_DAT_1e01add38);
      unaff_x26 = auVar15._0_8_;
      if (lVar5 != 0) {
        func_0x00018801c2b0(unaff_x26,auVar15._8_8_,lVar5);
      }
      func_0x000188017e80(unaff_x24);
      auVar15 = func_0x00018806e980();
      func_0x00018801c190(unaff_x26,auVar15._8_8_,auVar15._0_8_);
      func_0x00018806ead0(auVar15._0_8_);
      func_0x000188015080(unaff_x26,extraout_x1_01,lVar9);
      func_0x00018801b770(*(undefined8 *)(lVar3 + 8),extraout_x1_02,uVar12,param_4,unaff_x26,
                          unaff_x24);
      func_0x00018806e980();
      func_0x00018806ead0(unaff_x26);
      func_0x00018806ead0(uVar8);
      func_0x00018806ead0(unaff_x24);
    }
  }
  else {
    _SLSLogBreak();
    uVar8 = func_0x00018806eae0(_eventdelivery_log);
    iVar2 = func_0x0001880770b0(uVar8,0x10);
    if (iVar2 != 0) {
      uStack_130 = (uint)DAT_182c5d030;
      lStack_12c = lVar9;
      func_0x000188075f50(&MACH_HEADER,uVar8,0x10,
                          "failed to lookup destinations for event - event has token %{public}@ but no environment set"
                          ,&uStack_130,0xc);
    }
    func_0x00018806ead0(uVar8);
    func_0x0001880137e0(_DAT_1e0183730);
    func_0x00018806e980();
  }
  func_0x00018806ead0(lVar9);
  func_0x00018806ead0(lVar5);
  if (*_DAT_1e01eb5c8 != lStack_118) {
    uVar12 = func_0x00018806c140();
    func_0x00018806ead0(unaff_x24);
    func_0x00018806ead0(uVar8);
    func_0x00018806ead0(unaff_x26);
    func_0x00018806ead0(lVar9);
    func_0x00018806ead0(lVar5);
    lVar3 = func_0x00018806c090(uVar12);
    func_0x00018801d8f0(*(undefined8 *)(lVar3 + 8));
    func_0x00018806e980();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

