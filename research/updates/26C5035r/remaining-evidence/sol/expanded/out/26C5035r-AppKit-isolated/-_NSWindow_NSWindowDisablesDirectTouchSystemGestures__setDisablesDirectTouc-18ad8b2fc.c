
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSWindow_NSWindowDisablesDirectTouchSystemGestures__setDisablesDirectTouc_18ad8b2fc
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  int iVar2;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 uVar3;
  ulong unaff_x30;
  
  func_0x000190108eb0();
  iVar2 = func_0x00019003dec0();
  if (iVar2 == 0) {
    return;
  }
  uVar3 = 0;
  if (param_1 != 0) {
    uVar3 = *(undefined8 *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8);
  }
  func_0x000190081890(uVar3,extraout_x1,param_3);
  func_0x0001900817e0(uVar3,extraout_x1_00,param_3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ad8b370);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

