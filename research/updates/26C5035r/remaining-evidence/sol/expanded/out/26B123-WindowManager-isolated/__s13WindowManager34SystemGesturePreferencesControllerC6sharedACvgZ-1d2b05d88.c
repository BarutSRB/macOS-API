
/* WARNING: Control flow encountered bad instruction data */

void __s13WindowManager34SystemGesturePreferencesControllerC6sharedACvgZ_1d2b05d88(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  if (lRam00000001ed184ee8 != -1) {
    func_0x0001d810a670(0x1ed184ee8,&DAT_1d2b05d48);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1d2b05ddc);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

