
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
___WMDesktopBackgroundClickInfo_initWithCoder__
          (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  
  uVar1 = func_0x00018806eae0(param_3);
  auVar5 = func_0x00018806ea70(_DAT_1e0191a90);
  func_0x000188009e90(uVar1,auVar5._8_8_,auVar5._0_8_,&cfstringStruct_1e274b758);
  auVar5 = func_0x00018806e980();
  lVar2 = auVar5._0_8_;
  if (lVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = func_0x000188009e10(uVar1,auVar5._8_8_,&cfstringStruct_1e274bb18);
    uVar4 = func_0x000188009e10(uVar1,extraout_x1,&cfstringStruct_1e274bb38);
    auVar5 = func_0x000188009da0(uVar1,extraout_x1_00,&cfstringStruct_1e274bb58);
    func_0x000188064bc0(uVar3,uVar4,param_1,auVar5._8_8_,lVar2,auVar5._0_8_);
    param_1 = func_0x00018806eaf0();
    uVar3 = param_1;
  }
  func_0x00018806ead0(lVar2);
  func_0x00018806ead0(uVar1);
  func_0x00018806ead0(param_1);
  return uVar3;
}

