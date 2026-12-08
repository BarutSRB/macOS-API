
/* WARNING: Control flow encountered bad instruction data */

void __sSo26NSStoplightZoomInteractionC6AppKitE7didMove4from2toySo6NSViewCSg_AIt_18b52c1b4
               (undefined8 param_1,long param_2)

{
  code *pcVar1;
  ulong unaff_x30;
  undefined1 auVar2 [16];
  
  if (param_2 == 0) {
    return;
  }
  func_0x000190062d00();
  auVar2 = func_0x000190108f50();
  func_0x000190040720(param_2,auVar2._8_8_,auVar2._0_8_);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52c208);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

