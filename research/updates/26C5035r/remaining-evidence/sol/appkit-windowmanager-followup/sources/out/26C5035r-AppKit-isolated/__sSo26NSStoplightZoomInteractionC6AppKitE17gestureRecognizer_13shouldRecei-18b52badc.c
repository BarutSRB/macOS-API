
undefined8
__sSo26NSStoplightZoomInteractionC6AppKitE17gestureRecognizer_13shouldRecei_18b52badc
          (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
          undefined8 param_5,undefined8 param_6)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  ulong uVar4;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined1 auStack_98 [24];
  
  func_0x00019001e500();
  lVar2 = func_0x000190108f50();
  if (lVar2 != 0) {
    uVar3 = __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                      (0,0x1eb4c97b0,0x1e076f708);
    uVar4 = func_0x0001900fd350(param_5,lVar2,uVar3);
    func_0x000190108f10(lVar2);
    if ((uVar4 & 1) != 0) {
      __sSo26NSStoplightZoomInteractionCMa_18b52afd8();
      func_0x0001901095e0(0x1eb4ca3e9,auStack_98,0x20,0);
      uVar3 = func_0x000190108f20();
      lVar2 = func_0x00018b52a8e4(auStack_98 + 0x18,0x1eb4ca3e9,0x1eb4c98c0,&UNK_18b7fd660,
                                  0x1eb4ca3f0,&UNK_18b7f5d90);
      func_0x000190109830(auStack_98);
      func_0x00018b224828(auStack_98 + 0x18);
      if (lVar2 == 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(1,0x18b52bcf4);
        (*pcVar1)();
      }
      uVar5 = func_0x00019005d720(uVar3,extraout_x1,lVar2);
      func_0x000190108f10(lVar2);
      uVar6 = param_2;
      uVar4 = func_0x000190101c80(uVar5,param_2,param_3,param_4);
      if ((uVar4 & 1) != 0) {
        return 0;
      }
      func_0x0001901095e0(0x1eb4ca3e9,auStack_98,0x20,0);
      func_0x000190108f20(uVar3);
      lVar2 = func_0x00018b52a8e4(auStack_98 + 0x18,0x1eb4ca3e9,0x1eb4c98c0,&UNK_18b7fd660,
                                  0x1eb4ca3f0,&UNK_18b7f5d90);
      func_0x000190109830(auStack_98);
      func_0x00018b224828(auStack_98 + 0x18);
      if (lVar2 == 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(1,0x18b52bcf8);
        (*pcVar1)();
      }
      uVar3 = func_0x000190062aa0(param_6,extraout_x1_00,lVar2);
      func_0x000190108f10(lVar2);
      uVar3 = func_0x000190105110(uVar3,uVar6,uVar5,param_2,param_3,param_4);
      return uVar3;
    }
  }
  return 1;
}

