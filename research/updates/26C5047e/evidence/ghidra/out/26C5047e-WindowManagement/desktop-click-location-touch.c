
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_notifyClickDidEndOnDesktopBackgroundWindow_location_fromTouch__
               (undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6)

{
  int iVar1;
  undefined8 uVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined1 auVar6 [16];
  undefined8 local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  long local_60;
  undefined8 local_58;
  undefined4 local_50;
  char *local_4c;
  
  uVar2 = func_0x00018806eae0(param_5);
  if (DAT_1ed9afd30 == -1) {
    uVar3 = func_0x00018800eca0(_DAT_1e0191ad8);
    uVar4 = __MergedGlobals;
  }
  else {
    __WMClientWindowManager_performWindowTransaction___cold_1();
    uVar3 = func_0x00018800eca0(_DAT_1e0191ad8);
    uVar4 = __MergedGlobals;
  }
  __MergedGlobals = uVar4;
  if (((uVar3 & 1) == 0) && (iVar1 = func_0x0001880770b0(uVar4,0x11), iVar1 != 0)) {
    local_50 = (undefined4)DAT_187fc2f78;
    local_4c = 
    "-[WMClientWindowManager notifyClickDidEndOnDesktopBackgroundWindow:location:fromTouch:]";
    func_0x000188075f70(&MACH_HEADER,uVar4,0x11,"%s must be called from main queue.",&local_50,0xc);
  }
  auVar6 = func_0x000188076e30(DAT_1e07161c0);
  local_58 = func_0x000188064bc0(param_1,param_2,auVar6._0_8_,auVar6._8_8_,uVar2,param_6);
  uVar5 = *(undefined8 *)(param_3 + 8);
  local_80 = _DAT_1e01eb5a8;
  local_78 = DAT_187fc2f80;
  local_70 = 
  ___87__WMClientWindowManager_notifyClickDidEndOnDesktopBackgroundWindow_location_fromTouch___block_invoke
  ;
  puStack_68 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
  local_60 = param_3;
  uVar4 = func_0x00018806eae0();
  func_0x0001880766d0(uVar5,&local_80);
  func_0x00018806ead0(local_58);
  func_0x00018806ead0(uVar4);
  func_0x00018806ead0(uVar2);
  return;
}

