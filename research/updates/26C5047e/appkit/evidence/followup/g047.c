
/* WARNING: Control flow encountered bad instruction data */

void g047(void)

{
  code *pcVar1;
  long unaff_x20;
  ulong unaff_x30;
  
  func_0x000190109690(*(undefined8 *)(unaff_x20 + 0x10));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b2752bc);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

