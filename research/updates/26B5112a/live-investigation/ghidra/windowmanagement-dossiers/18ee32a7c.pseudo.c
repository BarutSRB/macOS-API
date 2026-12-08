
/* WARNING: Control flow encountered bad instruction data */

void __WMClientWindowManager__connection_(long param_1)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  func_0x00019010c320(*(undefined8 *)(param_1 + 8));
  if ((*(byte *)(param_1 + 0x2c) & 1) == 0) {
    if (*(long *)(param_1 + 0x20) == 0) {
      lVar2 = param_1;
      func_0x0001900cf6c0();
      func_0x00019010cd00();
      uVar3 = *(undefined8 *)(param_1 + 0x20);
      *(long *)(param_1 + 0x20) = lVar2;
      func_0x00019010cec0(uVar3);
      func_0x00019003fc20(*(undefined8 *)(param_1 + 0x20));
      func_0x00019010ced0(*(undefined8 *)(param_1 + 0x20));
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee32b2c);
        (*pcVar1)();
      }
    }
    else {
      func_0x00019010ced0();
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee32ae4);
        (*pcVar1)();
      }
    }
  }
  else if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee32abc);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

