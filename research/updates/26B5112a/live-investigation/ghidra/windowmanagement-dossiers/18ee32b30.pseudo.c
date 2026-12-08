
/* WARNING: Control flow encountered bad instruction data */

void __WMClientWindowManager__serverProxy_(undefined8 param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x0001900cf6a0();
  func_0x00019010cd00();
  func_0x0001900afd00();
  func_0x00019010cd00();
  func_0x00019010cec0(param_1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee32b7c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

