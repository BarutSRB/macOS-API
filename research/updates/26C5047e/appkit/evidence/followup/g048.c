
/* WARNING: Control flow encountered bad instruction data */

void g048(void)

{
  code *pcVar1;
  long unaff_x20;
  ulong unaff_x30;
  
  func_0x000190109ba0(*(undefined8 *)(unaff_x20 + 0x18));
  func_0x000190109ba0(*(undefined8 *)(unaff_x20 + 0x28));
  func_0x000190108fb0(*(undefined8 *)(unaff_x20 + 0x30));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b275304);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

