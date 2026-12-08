
/* WARNING: Control flow encountered bad instruction data */

void _CAContentIntersectorDestroy_18dfb5160(long *param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  
  if (param_1 == (long *)0x0) {
    return;
  }
  if (*param_1 != 0) {
    param_1[1] = *param_1;
    func_0x00019011a810();
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18dfb51b4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

