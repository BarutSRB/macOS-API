
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_notifyClickDidEndOnDesktopBackgroundWindow__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  undefined8 uVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 local_70;
  undefined8 local_68;
  code *local_60;
  undefined *puStack_58;
  long local_50;
  undefined8 local_48;
  undefined4 local_40;
  char *local_3c;
  
  uVar2 = func_0x00018806eae0(param_3);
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
    local_40 = (undefined4)DAT_187fc2f78;
    local_3c = "-[WMClientWindowManager notifyClickDidEndOnDesktopBackgroundWindow:]";
    func_0x000188075f70(&MACH_HEADER,uVar4,0x11,"%s must be called from main queue.",&local_40,0xc);
  }
  uVar4 = *(undefined8 *)(param_1 + 8);
  local_70 = _DAT_1e01eb5a8;
  local_68 = DAT_187fc2f80;
  local_60 = ___68__WMClientWindowManager_notifyClickDidEndOnDesktopBackgroundWindow___block_invoke;
  puStack_58 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
  local_50 = param_1;
  local_48 = uVar2;
  uVar2 = func_0x00018806eae0(uVar2);
  func_0x0001880766d0(uVar4,&local_70);
  func_0x00018806ead0(local_48);
  func_0x00018806ead0(uVar2);
  return;
}

