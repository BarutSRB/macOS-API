
/* WARNING: Control flow encountered bad instruction data */

void __WMClientWindowManager__serverProxy_(void)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong unaff_x30;
  
  func_0x0001880026d0();
  uVar2 = func_0x00018806e980();
  func_0x00018801b460();
  func_0x00018806e980();
  func_0x00018806ead0(uVar2);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fafd3c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

