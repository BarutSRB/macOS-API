
/* WARNING: Control flow encountered bad instruction data */

void NSStoplightZoomInteraction_imp_slot_17(void)

{
  code *pcVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  undefined8 extraout_x1;
  ulong unaff_x30;
  
  uVar2 = func_0x000190108f20();
  func_0x0001900347f0();
  lVar3 = func_0x000190108f50();
  lVar4 = lVar3;
  if (lVar3 == 0) {
    __s6AppKit27NSStoplightZoomUIControllerCMa_18b4f1600();
    func_0x000190108cd0();
    func_0x000190058a40();
    lVar4 = func_0x000190108f50();
  }
  func_0x000190108f20(lVar3);
  func_0x000190082440(uVar2,extraout_x1,lVar4);
  func_0x000190108f10(uVar2);
  func_0x000190108f10(lVar4);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52b608);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

