
/* WARNING: Control flow encountered bad instruction data */

void __WMClientWindowManager__connection_(long param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  func_0x000188076400(*(undefined8 *)(param_1 + 8));
  if ((*(byte *)(param_1 + 0x2c) & 1) == 0) {
    if (*(long *)(param_1 + 0x20) == 0) {
      func_0x0001880645a0(param_1);
      uVar2 = func_0x00018806e980();
      uVar3 = *(undefined8 *)(param_1 + 0x20);
      *(undefined8 *)(param_1 + 0x20) = uVar2;
      func_0x00018806ead0(uVar3);
      func_0x0001880073d0(*(undefined8 *)(param_1 + 0x20));
      func_0x00018806eae0(*(undefined8 *)(param_1 + 0x20));
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fafcec);
        (*pcVar1)();
      }
    }
    else {
      func_0x00018806eae0();
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fafca4);
        (*pcVar1)();
      }
    }
  }
  else if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fafc7c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

