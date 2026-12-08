
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_sendWindowTransaction__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  undefined8 local_50;
  undefined8 local_48;
  undefined *local_40;
  undefined *puStack_38;
  long local_30;
  undefined8 local_28;
  
  func_0x00019010ced0();
  uVar1 = *(undefined8 *)(param_1 + 8);
  local_50 = _DAT_1e01c8888;
  local_48 = 0xc2000000;
  local_40 = &___47__WMClientWindowManager_sendWindowTransaction___block_invoke;
  puStack_38 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
  local_30 = param_1;
  local_28 = param_3;
  func_0x00019010ced0();
  func_0x00019010c560(uVar1,&local_50);
  func_0x00019010cec0(local_28);
  func_0x00019010cec0(param_3);
  return;
}

