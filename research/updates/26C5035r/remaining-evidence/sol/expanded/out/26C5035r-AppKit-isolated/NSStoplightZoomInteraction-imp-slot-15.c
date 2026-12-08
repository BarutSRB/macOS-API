
/* WARNING: Control flow encountered bad instruction data */

void NSStoplightZoomInteraction_imp_slot_15(long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  
  *(undefined8 *)(param_1 + lRam00000001eb4c97c8) = param_3;
  func_0x000190108f20(param_3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52b7f0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

