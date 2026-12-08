
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ___WMWindow_setWindowConstraints__(long param_1,undefined8 param_2,ulong param_3)

{
  ulong uVar1;
  undefined8 local_50;
  undefined8 local_48;
  code *local_40;
  undefined *puStack_38;
  long local_30;
  ulong local_28;
  
  func_0x00019010ced0();
  uVar1 = *(ulong *)(param_1 + 0xa0);
  if ((param_3 != uVar1) && (func_0x00019005e8d0(uVar1,param_2,param_3), (uVar1 & 1) == 0)) {
    local_50 = _DAT_1e01c8888;
    local_48 = 0xc2000000;
    local_40 = ___34___WMWindow_setWindowConstraints___block_invoke;
    puStack_38 = &___block_descriptor_48_e8_32s40s_e19_v16__0___WMWindow_8l;
    uVar1 = param_3;
    local_30 = param_1;
    func_0x00019010ced0();
    local_28 = uVar1;
    func_0x000190068d70(param_1,param_2,&local_50);
    func_0x00019010cec0(local_28);
  }
  func_0x00019010cec0(param_3);
  return;
}

