
long ___WMDesktopBackgroundClickInfo_initWithWindowID_location_fromTouch__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined1 param_6)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 local_50;
  undefined *puStack_48;
  
  uVar1 = func_0x00018806eae0(param_5);
  puStack_48 = PTR_DAT_1e0715fc8;
  local_50 = param_3;
  lVar2 = func_0x00018806ea60(&local_50,0x1f48fe6f0);
  if (lVar2 != 0) {
    uVar3 = func_0x000188009480(uVar1);
    uVar4 = *(undefined8 *)(lVar2 + 0x10);
    *(undefined8 *)(lVar2 + 0x10) = uVar3;
    func_0x00018806ead0(uVar4);
    *(undefined8 *)(lVar2 + 0x18) = param_1;
    *(undefined8 *)(lVar2 + 0x20) = param_2;
    *(undefined1 *)(lVar2 + 8) = param_6;
  }
  func_0x00018806ead0(uVar1);
  return lVar2;
}

