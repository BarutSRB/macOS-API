
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager__createBSConnection_(long param_1)

{
  undefined8 uVar1;
  code *pcVar2;
  long lVar3;
  undefined8 extraout_x1;
  ulong unaff_x30;
  undefined1 auVar4 [16];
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
  
  func_0x000188076400(*(undefined8 *)(param_1 + 8));
  uVar1 = _DAT_1e01aed38;
  func_0x0001880646a0(DAT_1e0716170);
  auVar4 = func_0x00018806e980();
  func_0x000188064850(uVar1,auVar4._8_8_,auVar4._0_8_);
  lVar3 = func_0x00018806e980();
  func_0x00018806ead0(auVar4._0_8_);
  func_0x00018806ea00(auStack_48,param_1);
  func_0x00018806ea00(auStack_50,lVar3);
  uVar1 = DAT_187fc2f80;
  local_88 = _DAT_1e01eb5a8;
  local_80 = DAT_187fc2f80;
  local_78 = ___44__WMClientWindowManager__createBSConnection__block_invoke;
  puStack_70 = &___block_descriptor_56_e8_32s40w48w_e42_v16__0__<BSServiceConnectionConfiguring>_8l;
  local_68 = param_1;
  func_0x00018806e9a0(auStack_60,auStack_48);
  func_0x00018806e9a0(auStack_58,auStack_50);
  func_0x000188018520(lVar3,extraout_x1,&local_88);
  if (lVar3 == 0) {
    local_b0 = _DAT_1e01eb5a8;
    local_a8 = uVar1;
    local_a0 = ___44__WMClientWindowManager__createBSConnection__block_invoke_59;
    puStack_98 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_90 = param_1;
    func_0x000188076420(*(undefined8 *)(param_1 + 8),&local_b0);
  }
  func_0x00018806e9b0(auStack_58);
  func_0x00018806e9b0(auStack_60);
  func_0x00018806e9b0(auStack_50);
  func_0x00018806e9b0(auStack_48);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x187faf00c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

