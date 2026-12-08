
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b52b1d8: Changing call to branch */

void NSStoplightZoomInteraction_imp_slot_4(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  long lVar2;
  ulong unaff_x30;
  
  func_0x000190108f20();
  func_0x0001900347f0();
  lVar2 = func_0x000190108f50();
  if (lVar2 == 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52b1fc);
      (*pcVar1)();
    }
  }
  else {
    __s6AppKit27NSStoplightZoomUIControllerCfD_anon13_18b4ebc0c(param_3);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

