
/* WARNING: Control flow encountered bad instruction data */

void h013(long param_1)

{
  code *pcVar1;
  long lVar2;
  long unaff_x20;
  ulong unaff_x30;
  
  if (param_1 == 0) {
    if (*(long *)(unaff_x20 + lRam00000001eb505aa8) != 0) {
      return;
    }
  }
  else if (param_1 != *(long *)(unaff_x20 + lRam00000001eb505aa8)) {
    return;
  }
  *(undefined8 *)(unaff_x20 + lRam00000001eb505aa8) = 0;
  func_0x000190108fb0();
  h002();
  func_0x00019004e640();
  lVar2 = func_0x000190108ff0();
  if (lVar2 == 0) {
    return;
  }
  (**(code **)(lVar2 + 0x10))();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b606d50);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

