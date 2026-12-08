
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_stages_(long param_1)

{
  undefined8 uVar1;
  code *pcVar2;
  undefined8 uVar3;
  ulong uVar4;
  ulong unaff_x30;
  undefined8 local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  long local_60;
  undefined4 *puStack_58;
  undefined4 local_50;
  undefined4 uStack_4c;
  undefined4 *puStack_48;
  undefined8 local_40;
  code *local_38;
  undefined *local_30;
  undefined8 local_28;
  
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
  if (((uVar4 & 1) == 0) && (uVar3 = uVar1, func_0x0001900fa0c0(uVar1,0x11), (int)uVar3 != 0)) {
    local_50 = 0x8200102;
    uStack_4c = 0x8ee45f66;
    puStack_48._0_4_ = 1;
    func_0x0001900f9b70(&MACH_HEADER,uVar1,0x11,"%s must be called from main queue.",&local_50,0xc);
  }
  puStack_58 = &local_50;
  local_50 = 0;
  uStack_4c = 0;
  local_40 = 0x3032000000;
  local_38 = ___Block_byref_object_copy_;
  local_30 = &___Block_byref_object_dispose_;
  local_28 = 0;
  local_80 = _DAT_1e01c8888;
  local_78 = 0xc2000000;
  local_70 = ___31__WMClientWindowManager_stages__block_invoke;
  puStack_68 = &___block_descriptor_48_e8_32s40r_e5_v8__0l;
  local_60 = param_1;
  puStack_48 = puStack_58;
  func_0x00019010c560(*(undefined8 *)(param_1 + 8),&local_80);
  func_0x00019010ced0(*(undefined8 *)(puStack_48 + 10));
  func_0x00019010b000(&local_50,8);
  func_0x00019010cec0(local_28);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ee2fb40);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

