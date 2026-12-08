
/* WARNING: Control flow encountered bad instruction data */

void __s13WindowManager34SystemGesturePreferencesControllerC39notificationCenter_1d2b0768c
               (uint param_1)

{
  code *pcVar1;
  long unaff_x20;
  ulong unaff_x30;
  
  if (*(long *)(unaff_x20 + 0x10) == 0) {
    return;
  }
  func_0x0001d8112330(param_1 & 1);
  func_0x0001d2a35460();
  func_0x0001d8043390();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1d2b076d0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

