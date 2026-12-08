
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b4f0ff4: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b4f0ff8) */

void __s6AppKit27NSStoplightZoomUIControllerCfD_anon40_18b4f0f5c(void)

{
  long lVar1;
  code *pcVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long unaff_x20;
  ulong unaff_x30;
  undefined1 auVar5 [16];
  
  lVar1 = lRam00000001eb4c8470;
  if (*(long *)(unaff_x20 + lRam00000001eb4c8470) == 0) {
    return;
  }
  uVar3 = func_0x000190108f20();
  func_0x000190068430();
  auVar5 = func_0x000190108f50();
  lVar4 = auVar5._0_8_;
  if (lVar4 != 0) {
    func_0x0001900855a0(lVar4,auVar5._8_8_,0);
    auVar5 = func_0x000190108f50();
    if (auVar5._0_8_ != 0) {
      if (*(long *)(unaff_x20 + lVar1) != 0) {
        func_0x00019002ea30(*(long *)(unaff_x20 + lVar1),auVar5._8_8_,2);
      }
      func_0x00018b4f09b8();
      func_0x000190030990(lVar4,extraout_x1,1);
      func_0x000190068bf0(auVar5._0_8_);
      func_0x000190030990(lVar4,extraout_x1_00,0);
      halt_baddata();
    }
    func_0x000190108f10(uVar3);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b4f104c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

