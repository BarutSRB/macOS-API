
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_performWindowTransaction__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  ulong uVar4;
  undefined4 local_40;
  char *local_3c;
  
  func_0x00019010ced0(param_3);
  if (DAT_1ed944bf8 == -1) {
    uVar4 = _DAT_1e016df68;
    func_0x00019005f290();
    uVar1 = __MergedGlobals;
  }
  else {
    __WMClientWindowManager_performWindowTransaction___cold_1();
    uVar4 = _DAT_1e016df68;
    func_0x00019005f290();
    uVar1 = __MergedGlobals;
  }
  __MergedGlobals = uVar1;
  if (((uVar4 & 1) == 0) && (uVar2 = uVar1, func_0x0001900fa0c0(uVar1,0x11), (int)uVar2 != 0)) {
    local_40 = 0x8200102;
    local_3c = "-[WMClientWindowManager performWindowTransaction:]";
    func_0x0001900f9b70(&MACH_HEADER,uVar1,0x11,"%s must be called from main queue.",&local_40,0xc);
  }
  lVar3 = param_1;
  func_0x00019006a3e0();
  func_0x00019010cd00();
  if (lVar3 != 0) {
    func_0x0001900722f0(param_1);
  }
  func_0x00019010cec0(lVar3);
  func_0x00019010cec0(param_3);
  return;
}

