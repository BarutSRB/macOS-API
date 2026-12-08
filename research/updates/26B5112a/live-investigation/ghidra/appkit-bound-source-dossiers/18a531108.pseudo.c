
/* WARNING: Control flow encountered bad instruction data */

void focused_18a531108(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190054430();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a53113c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

