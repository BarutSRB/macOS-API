
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager__createBSConnection_(long param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  long lVar3;
  ulong unaff_x30;
  undefined8 local_b0;
  undefined8 local_a8;
  code *local_a0;
  undefined *puStack_98;
  long local_90;
  undefined8 local_88;
  undefined8 local_80;
  code *local_78;
  undefined *puStack_70;
  long local_68;
  undefined1 auStack_60 [8];
  undefined1 auStack_58 [8];
  undefined1 auStack_50 [8];
  undefined1 auStack_48 [8];
  
  func_0x00019010c320(*(undefined8 *)(param_1 + 8));
  lVar3 = _DAT_1e018b588;
  uVar2 = DAT_1e0887eb8;
  func_0x0001900cf7b0(DAT_1e0887eb8);
  func_0x00019010cd00();
  func_0x0001900cf910();
  func_0x00019010cd00();
  func_0x00019010cec0(uVar2);
  func_0x00019010cdd0(auStack_48,param_1);
  func_0x00019010cdd0(auStack_50,lVar3);
  local_88 = _DAT_1e01c8888;
  local_80 = 0xc2000000;
  local_78 = ___44__WMClientWindowManager__createBSConnection__block_invoke;
  puStack_70 = &___block_descriptor_56_e8_32s40w48w_e42_v16__0__<BSServiceConnectionConfiguring>_8l;
  local_68 = param_1;
  func_0x00019010cd30(auStack_60,auStack_48);
  func_0x00019010cd30(auStack_58,auStack_50);
  func_0x0001900b5ea0(lVar3);
  if (lVar3 == 0) {
    local_b0 = _DAT_1e01c8888;
    local_a8 = 0xc2000000;
    local_a0 = ___44__WMClientWindowManager__createBSConnection__block_invoke_58;
    puStack_98 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_90 = param_1;
    func_0x00019010c330(*(undefined8 *)(param_1 + 8),&local_b0);
  }
  func_0x00019010cd40(auStack_58);
  func_0x00019010cd40(auStack_60);
  func_0x00019010cd40(auStack_50);
  func_0x00019010cd40(auStack_48);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee31e4c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

