
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18a5311b8(long param_1,undefined8 param_2)

{
  code *pcVar1;
  ulong uVar2;
  long lVar3;
  ulong unaff_x30;
  undefined8 uStack_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  
  if ((*(byte *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0xfa) >> 5 & 1) ==
      0) {
    uStack_30 = 0;
    uStack_28 = 0;
    uStack_40 = 0;
    uStack_38 = 0;
    func_0x000190015cd0(param_1,param_2,&uStack_30,&uStack_40);
    lVar3 = (long)__OBJC_IVAR___NSWindow__borderView;
    uVar2 = *(ulong *)(param_1 + lVar3);
    func_0x00019010ce90(uVar2,0x1f58f6937);
    if ((uVar2 & 1) != 0) {
      func_0x000190064120(*(undefined8 *)(param_1 + lVar3));
    }
    return;
  }
  func_0x00019010cda0(param_1,0x1f58f69c7);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a531274);
  (*pcVar1)();
}

