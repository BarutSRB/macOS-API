
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001d2b082c8) */

void __s13WindowManager34SystemGesturePreferencesControllerCfD_1d2b08270(void)

{
  code *pcVar1;
  long extraout_x16;
  long unaff_x20;
  ulong unaff_x30;
  
  func_0x0001d8108370(*(undefined8 *)(unaff_x20 + 0x10));
  func_0x0001d2b0f46c();
  func_0x0001d2a2545c();
  (**(code **)(extraout_x16 + 8))();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1d2b082f0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

