
void __ZZN2WS8Displays11SLCADisplay42set_centerhud_soft_cursor_roi_global_spaceE6CGRectEN3__08__invokeEPvd
               (void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  _CGXReloadCursor();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182b075b8);
    (*pcVar1)();
  }
  _CGXScheduleUpdateAllDisplays(0,0,&cfstringStruct_1e225d4d0);
  return;
}

