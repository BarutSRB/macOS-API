
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ab58a98: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018ab58a9c) */
/* WARNING: Removing unreachable block (ram,0x00018ab58aa0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSAnchoredChildWindow__positioningViewDidChangeGeometryInWindow___18ab58a48
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  ulong uVar2;
  long lVar3;
  ulong unaff_x30;
  
  func_0x000190108f20(param_3);
  lVar3 = (long)___MergedGlobals;
  if (*(long *)(param_1 + lVar3) != 0) {
    uVar2 = func_0x00019005f120();
    if ((uVar2 & 1) == 0) {
      func_0x00019008eb40(*(undefined8 *)(param_1 + lVar3));
      func_0x000190108d50();
      halt_baddata();
    }
    func_0x00019000f990(param_1);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ab58ad4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

