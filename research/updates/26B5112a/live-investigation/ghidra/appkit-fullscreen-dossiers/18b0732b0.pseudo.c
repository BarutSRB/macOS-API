
/* WARNING: Control flow encountered bad instruction data */

void focused_18b0732b0(long param_1)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  ulong unaff_x30;
  
  lVar3 = *(long *)(param_1 + 0x20);
  if (*(char *)(lVar3 + 0x2a) == '\x01') {
    func_0x000190084a10();
    iVar2 = (int)lVar3;
    func_0x00019005eef0();
    if (iVar2 != 0) {
      func_0x000190084a10(*(undefined8 *)(param_1 + 0x20));
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b073300);
        (*pcVar1)();
      }
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
  }
  return;
}

