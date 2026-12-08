
undefined8
__sSo26NSStoplightZoomInteractionC6AppKitE28gestureRecognizerShouldBeginySb_18b52bd74
          (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
          undefined8 param_5)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  ulong uVar4;
  long lVar5;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 extraout_x1_03;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined1 auVar9 [16];
  undefined1 auStack_88 [24];
  
  func_0x00019001e500();
  lVar2 = func_0x000190108f50();
  if (lVar2 == 0) {
    return 1;
  }
  uVar3 = __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                    (0,0x1eb4c97b0,0x1e076f708);
  uVar4 = func_0x0001900fd350(param_5,lVar2,uVar3);
  func_0x000190108f10(lVar2);
  if ((uVar4 & 1) == 0) {
    return 1;
  }
  __sSo26NSStoplightZoomInteractionCMa_18b52afd8();
  func_0x0001901095e0(0x1eb4ca3e9,auStack_88,0x20,0);
  func_0x000190108f20();
  lVar2 = func_0x00018b52a8e4(auStack_88 + 0x18,0x1eb4ca3e9,0x1eb4c98c0,&UNK_18b7fd660,0x1eb4ca3f0,
                              &UNK_18b7f5d90);
  func_0x000190109830(auStack_88);
  func_0x00018b224828(auStack_88 + 0x18);
  if (lVar2 == 0) {
    return 0;
  }
  func_0x00019008eb40(lVar2);
  lVar5 = func_0x000190108f50();
  func_0x000190108f10(lVar2);
  if (lVar5 == 0) {
    return 0;
  }
  func_0x0001900855a0(lVar5,extraout_x1,0);
  auVar9 = func_0x000190108f50();
  uVar3 = auVar9._8_8_;
  lVar2 = auVar9._0_8_;
  if (lVar2 == 0) {
LAB_18b52befc:
    func_0x0001900855a0(lVar5,uVar3,1);
    auVar9 = func_0x000190108f50();
    uVar3 = auVar9._8_8_;
    lVar2 = auVar9._0_8_;
    if (lVar2 != 0) {
      uVar3 = func_0x00019008ddc0();
      uVar6 = param_2;
      uVar7 = param_3;
      uVar8 = param_4;
      uVar4 = func_0x000190101cb0();
      if ((uVar4 & 1) == 0) {
        uVar4 = func_0x000190101c80(uVar3,param_2,param_3,param_4);
        func_0x000190108f10(lVar2);
        uVar3 = extraout_x1_03;
        if ((uVar4 & 1) == 0) goto LAB_18b52bfd4;
      }
      else {
        func_0x000190108f10(lVar2);
        uVar3 = extraout_x1_02;
        param_2 = uVar6;
        param_3 = uVar7;
        param_4 = uVar8;
      }
    }
    func_0x0001900855a0(lVar5,uVar3,2);
    lVar2 = func_0x000190108f50();
    if (lVar2 != 0) {
      uVar3 = func_0x00019008ddc0();
      uVar4 = func_0x000190101cb0();
      if ((uVar4 & 1) == 0) {
        uVar4 = func_0x000190101c80(uVar3,param_2,param_3,param_4);
        func_0x000190108f10(lVar2);
        if ((uVar4 & 1) == 0) goto LAB_18b52bfd4;
      }
      else {
        func_0x000190108f10(lVar2);
      }
    }
    uVar3 = 0;
  }
  else {
    uVar3 = func_0x00019008ddc0();
    uVar6 = param_2;
    uVar7 = param_3;
    uVar8 = param_4;
    iVar1 = func_0x000190101cb0();
    if (iVar1 != 0) {
      func_0x000190108f10(lVar2);
      uVar3 = extraout_x1_00;
      param_2 = uVar6;
      param_3 = uVar7;
      param_4 = uVar8;
      goto LAB_18b52befc;
    }
    iVar1 = func_0x000190101c80(uVar3,param_2,param_3,param_4);
    func_0x000190108f10(lVar2);
    uVar3 = extraout_x1_01;
    if (iVar1 != 0) goto LAB_18b52befc;
LAB_18b52bfd4:
    uVar3 = 1;
  }
  func_0x000190108f10(lVar5);
  return uVar3;
}

