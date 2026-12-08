
/* WARNING: Control flow encountered bad instruction data */

void NSStoplightZoomUIController_imp_slot_8(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190108f20();
  __s6AppKit27NSStoplightZoomUIControllerCfD_anon22_18b4ed5c8();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b4ee1c4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

