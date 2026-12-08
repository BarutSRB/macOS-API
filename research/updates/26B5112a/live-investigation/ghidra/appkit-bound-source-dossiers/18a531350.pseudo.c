
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] focused_18a531350(long param_1,undefined8 param_2)

{
  undefined1 auVar1 [16];
  code *pcVar2;
  ulong unaff_x30;
  undefined8 uStack_30;
  undefined8 uStack_28;
  undefined8 uStack_20;
  undefined8 uStack_18;
  
  if ((*(byte *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0xfa) >> 6 & 1) ==
      0) {
    uStack_30 = 0;
    uStack_28 = 0;
    uStack_20 = 0;
    uStack_18 = 0;
    func_0x000190015cd0(param_1,param_2,&uStack_30,&uStack_20);
    auVar1._8_8_ = uStack_18;
    auVar1._0_8_ = uStack_20;
    return auVar1;
  }
  func_0x00019010cda0(param_1,0x1f58f530a);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18a5313c0);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

