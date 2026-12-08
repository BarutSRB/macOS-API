
/* WARNING: Control flow encountered bad instruction data */

void ___67__WMClientWindowManager_releaseTearOffTabDragWithWindowIdentifier___block_invoke
               (long param_1)

{
  code *pcVar1;
  ulong uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  uVar2 = *(long *)(param_1 + 0x20) + 0x30;
  func_0x00019010ce00();
  if ((uVar2 != 0) && (uVar3 = uVar2, func_0x00019010ce90(uVar2,0x1f58cb909), (uVar3 & 1) != 0)) {
    func_0x0001900cf890(uVar2);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee31a14);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

