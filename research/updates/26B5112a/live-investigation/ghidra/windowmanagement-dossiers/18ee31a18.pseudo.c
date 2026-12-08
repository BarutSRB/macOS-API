
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager__performXPCTransaction__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 local_48;
  undefined8 local_40;
  code *local_38;
  undefined *puStack_30;
  undefined8 local_28;
  
  func_0x00019010ced0();
  func_0x00019010c320(*(undefined8 *)(param_1 + 8));
  func_0x0001900cf750(param_1);
  func_0x00019010cd00();
  local_48 = _DAT_1e01c8888;
  local_40 = 0xc2000000;
  local_38 = ___48__WMClientWindowManager__performXPCTransaction___block_invoke;
  puStack_30 = &___block_descriptor_40_e8_32s_e17_v16__0__NSError_8l;
  local_28 = param_3;
  func_0x00019010ced0(param_3);
  func_0x0001900cf990(param_1,param_2,param_3,&local_48);
  func_0x00019010cec0(param_1);
  func_0x00019010cec0(local_28);
  func_0x00019010cec0(param_3);
  return;
}

