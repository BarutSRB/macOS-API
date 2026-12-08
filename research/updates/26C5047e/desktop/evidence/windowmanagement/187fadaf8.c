
/* WARNING: Control flow encountered bad instruction data */

void ___87__WMClientWindowManager_notifyClickDidEndOnDesktopBackgroundWindow_location_fromTouch___block_invoke
               (long param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  undefined1 auVar2 [16];
  
  func_0x000188064630(*(undefined8 *)(param_1 + 0x20));
  auVar2 = func_0x00018806e980();
  func_0x000188064ca0(auVar2._0_8_,auVar2._8_8_,*(undefined8 *)(param_1 + 0x28));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fadb40);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

