
/* WARNING: Control flow encountered bad instruction data */

void f018(ulong param_1)

{
  ulong uVar1;
  code *pcVar2;
  long unaff_x20;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  ulong unaff_x30;
  undefined1 auVar6 [16];
  
  uVar3 = *(undefined8 *)(unaff_x20 + lRam00000001eb4fac90);
  func_0x00019006d610(uVar3);
  if (param_1 >> 0x3e == 0) {
    lVar4 = *(long *)((param_1 & 0xffffffffffffff8) + 0x10);
  }
  else {
    uVar1 = param_1 & 0xffffffffffffff8;
    if (0x7fffffffffffffff < param_1) {
      uVar1 = param_1;
    }
    lVar4 = func_0x0001900fdc30(uVar1);
  }
  if (lVar4 != 0) {
    if (lVar4 < 1) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(1,0x18b273a38);
      (*pcVar2)();
    }
    lVar5 = 0;
    do {
      if ((param_1 & 0xc000000000000001) == 0) {
        auVar6 = func_0x000190108fc0(*(undefined8 *)(param_1 + 0x20 + lVar5 * 8));
      }
      else {
        auVar6 = func_0x0001900fd920(lVar5,param_1);
      }
      lVar5 = lVar5 + 1;
      func_0x000190040da0(uVar3,auVar6._8_8_,auVar6._0_8_);
      func_0x000190108fb0(auVar6._0_8_);
    } while (lVar4 != lVar5);
  }
  func_0x000190109690(param_1);
  if (*(long *)(unaff_x20 + lRam00000001eb4fac88) == 0) {
    return;
  }
  func_0x000190109bc0(*(long *)(unaff_x20 + lRam00000001eb4fac88));
  func_0x00018b274ad8();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b273a18);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

