
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__NSWindow_NSWindowDisablesDirectTouchSystemGestures__disablesDirectTouchSy_18ad8b27c(long param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  func_0x000190108eb0();
  uVar2 = func_0x00019003dec0();
  if ((int)uVar2 != 0) {
    uVar2 = 0;
    if (param_1 != 0) {
      uVar2 = *(undefined8 *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8)
      ;
    }
    uVar3 = func_0x00019008e530(uVar2);
    if (((uVar3 & 1) == 0) && (uVar3 = func_0x00019008e3b0(uVar2), (uVar3 & 1) == 0)) {
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ad8b2f8);
        (*pcVar1)();
      }
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
    uVar2 = 1;
  }
  return uVar2;
}

