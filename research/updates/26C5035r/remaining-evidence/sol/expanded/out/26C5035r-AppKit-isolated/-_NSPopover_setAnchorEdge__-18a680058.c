
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopover_setAnchorEdge___18a680058(long param_1,undefined8 param_2)

{
  code *pcVar1;
  ulong unaff_x30;
  undefined1 auVar2 [16];
  
  if (*(long *)(param_1 + __OBJC_IVAR___NSPopover__visualRepresentation) == 0) {
    auVar2 = func_0x00019004bda0(uRam00000001e01719b8);
    func_0x000190055e60(auVar2._0_8_,auVar2._8_8_,param_2,param_1,0x1e28d2000,0x2dd,0x1e28d2020);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a6800a8);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

