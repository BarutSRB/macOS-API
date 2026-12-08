
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18b6c3338(long param_1,int param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  ulong unaff_x30;
  
  uVar2 = 0;
  if (param_1 != 0) {
    uVar2 = *(undefined8 *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8);
  }
  if ((param_2 != 0) && (func_0x00019007a4a0(uVar2,param_2,1), _everDidShowOverlayDrawing == '\x01')
     ) {
    lVar4 = *(long *)(param_1 + __OBJC_IVAR___NSWindow__borderView);
    lVar3 = lVar4;
    func_0x000190061500();
    if (lVar3 != 0) {
      func_0x0001900399c0(lVar4);
    }
  }
  func_0x000190005be0();
  if ((*(ulong *)(param_1 + 0xe8) >> 0x22 & 1) == 0) {
    *(ulong *)(param_1 + 0xe8) = *(ulong *)(param_1 + 0xe8) | 0x400000000;
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b6c33b4);
      (*pcVar1)();
    }
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  return;
}

