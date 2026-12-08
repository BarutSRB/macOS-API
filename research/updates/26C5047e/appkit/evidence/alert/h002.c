
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b6061fc: Changing call to branch */

void h002(void)

{
  code *pcVar1;
  long lVar2;
  long unaff_x20;
  ulong unaff_x30;
  undefined1 auVar3 [16];
  
  lVar2 = *(long *)(unaff_x20 + lRam00000001eb505aa0);
  *(undefined8 *)(unaff_x20 + lRam00000001eb505aa0) = 0;
  if (lVar2 == 0) {
    return;
  }
  auVar3 = func_0x000190109d90(unaff_x20 + lRam00000001eb505a90);
  if (auVar3._0_8_ == 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b60621c);
      (*pcVar1)();
    }
  }
  else {
    func_0x000190027760(auVar3._0_8_,auVar3._8_8_,lVar2);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

