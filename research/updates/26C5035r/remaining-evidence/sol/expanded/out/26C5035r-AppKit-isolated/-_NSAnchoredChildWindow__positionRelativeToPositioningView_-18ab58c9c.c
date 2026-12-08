
/* WARNING: Control flow encountered bad instruction data */

void __NSAnchoredChildWindow__positionRelativeToPositioningView__18ab58c9c
               (undefined1 param_1 [16],undefined1 param_2 [16],undefined8 param_3,
               undefined8 param_4,undefined8 param_5)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190054710();
  func_0x000190004610(param_3,param_4,param_5);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ab58ce4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

