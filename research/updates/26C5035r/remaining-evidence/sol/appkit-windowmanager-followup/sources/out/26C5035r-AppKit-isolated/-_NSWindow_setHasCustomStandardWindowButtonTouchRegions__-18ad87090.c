
/* WARNING: Control flow encountered bad instruction data */

void __NSWindow_setHasCustomStandardWindowButtonTouchRegions___18ad87090(undefined8 param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  uVar2 = func_0x000190006b40();
  uVar3 = func_0x000190108ee0(uVar2,0x1f5a0fbb3);
  if ((uVar3 & 1) == 0) {
    return;
  }
  func_0x000190006b40(param_1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ad870e0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

