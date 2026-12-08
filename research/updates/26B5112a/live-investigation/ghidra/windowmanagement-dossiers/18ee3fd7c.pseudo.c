
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMXPCInterface_appServiceEndpoint_(int param_1,undefined8 param_2)

{
  undefined8 uVar1;
  code *pcVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  func_0x0001900cf7a0();
  uVar1 = _DAT_1e018b598;
  uVar3 = DAT_1e0887eb8;
  func_0x0001900a5150(DAT_1e0887eb8);
  func_0x00019010cd00();
  uVar4 = DAT_1e0887eb8;
  func_0x0001900cf7e0(DAT_1e0887eb8);
  func_0x00019010cd00();
  if (param_1 == 0) {
    func_0x000190051a40(uVar1,param_2,uVar3,uVar4,0);
    func_0x00019010cd00();
  }
  else {
    func_0x0001900cf950();
    func_0x00019010cd00();
  }
  func_0x00019010cec0(uVar4);
  func_0x00019010cec0(uVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ee3fe2c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

