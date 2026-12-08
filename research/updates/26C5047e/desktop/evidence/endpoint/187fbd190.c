
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMXPCInterface_appServiceEndpoint_(void)

{
  undefined8 uVar1;
  code *pcVar2;
  int iVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  undefined1 auVar5 [16];
  
  iVar3 = func_0x000188064680();
  uVar1 = _DAT_1e01aed58;
  func_0x000188060f90(DAT_1e0716170);
  uVar4 = func_0x00018806e980();
  func_0x0001880646e0(DAT_1e0716170);
  auVar5 = func_0x00018806e980();
  if (iVar3 == 0) {
    func_0x0001880648c0(uVar1,auVar5._8_8_,uVar4,auVar5._0_8_,0);
    func_0x00018806e980();
  }
  else {
    func_0x0001880648d0();
    func_0x00018806e980();
  }
  func_0x00018806ead0(auVar5._0_8_);
  func_0x00018806ead0(uVar4);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x187fbd240);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

