
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSDirectTouchSystemGestureMenuItem_updateMultiTouchSystemGestureBehavior__18a8a7918(void)

{
  code *pcVar1;
  uint uVar2;
  undefined8 uVar3;
  undefined8 extraout_x1;
  ulong unaff_x30;
  
  func_0x000190062ec0(__NSApp);
  uVar3 = func_0x000190108d50();
  uVar2 = func_0x00019004ec30();
  func_0x0001900768e0(uVar3,extraout_x1,uVar2 ^ 1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a8a796c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

