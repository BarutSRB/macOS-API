
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b273278: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b27327c) */
/* WARNING: Removing unreachable block (ram,0x00018b27336c) */
/* WARNING: Removing unreachable block (ram,0x00018b273284) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void f008(void)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  undefined1 auVar4 [16];
  
  if (lRam00000001eb4fac20 != -1) {
    func_0x000190109b70(0x1eb4fac20,&DAT_18b272344);
  }
  lVar2 = func_0x000190109d90(0x1eb547f00);
  if (lVar2 == 0) {
    if (lRam00000001eb4fac28 != -1) {
      func_0x000190109b70(0x1eb4fac28,&DAT_18b272334);
    }
    auVar4 = func_0x000190109d90(0x1eb547f08);
    if (auVar4._0_8_ == 0) {
      return;
    }
    if (__NSApp == 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(1,0x18b273374);
      (*pcVar1)();
    }
    func_0x00019002e070(__NSApp,auVar4._8_8_,auVar4._0_8_);
    func_0x000190109d60(0x1eb547f08,0);
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b2732f4);
      (*pcVar1)();
    }
  }
  else {
    if (lRam00000001eb4fac28 != -1) {
      func_0x000190109b70(0x1eb4fac28,&DAT_18b272334);
    }
    if (__NSApp == 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(1,0x18b27336c);
      (*pcVar1)();
    }
    func_0x00019001cfa0();
    uVar3 = func_0x000190108ff0();
    func_0x000190109d60(0x1eb547f08,uVar3);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

