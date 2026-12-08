
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMXPCInterface_serviceInterface_(void)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  ulong unaff_x30;
  undefined1 auVar3 [16];
  
  uVar2 = _DAT_1e01aed28;
  func_0x0001880646e0();
  auVar3 = func_0x00018806e980();
  func_0x00018801a050(uVar2,auVar3._8_8_,auVar3._0_8_);
  uVar2 = func_0x00018806e980();
  func_0x00018806ead0(auVar3._0_8_);
  func_0x00018801b210(_DAT_1e01adf68,extraout_x1,__OBJC_PROTOCOL_REFERENCE___WMXPCServerInterface);
  auVar3 = func_0x00018806e980();
  func_0x00018801ccc0(uVar2,auVar3._8_8_,auVar3._0_8_);
  func_0x00018806ead0(auVar3._0_8_);
  func_0x00018801b210(_DAT_1e01adf68,extraout_x1_00,__OBJC_PROTOCOL_REFERENCE___WMXPCClientInterface
                     );
  auVar3 = func_0x00018806e980();
  func_0x00018801bdc0(uVar2,auVar3._8_8_,auVar3._0_8_);
  func_0x00018806ead0(auVar3._0_8_);
  func_0x000188009480(uVar2);
  func_0x00018806ead0(uVar2);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fbd318);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

