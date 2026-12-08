
/* WARNING: Control flow encountered bad instruction data */

void __sSo26NSStoplightZoomInteractionC6AppKitE7dismiss8animatedySb_tF_18b52b134(uint param_1)

{
  code *pcVar1;
  long lVar2;
  ulong unaff_x30;
  
  func_0x0001900347f0();
  lVar2 = func_0x000190108f50();
  if (lVar2 == 0) {
    return;
  }
  __s6AppKit27NSStoplightZoomUIControllerCfD_anon13_18b4ebc0c(param_1 & 1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52b184);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

