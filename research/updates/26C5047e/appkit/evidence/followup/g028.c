
/* WARNING: Control flow encountered bad instruction data */

void g028(long param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190108fb0(*(undefined8 *)(param_1 + lRam00000001eb4faba0));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b273030);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

