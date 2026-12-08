
/* WARNING: Control flow encountered bad instruction data */

void h017(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x0001901099f0();
  func_0x000190108d70();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b607118);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

