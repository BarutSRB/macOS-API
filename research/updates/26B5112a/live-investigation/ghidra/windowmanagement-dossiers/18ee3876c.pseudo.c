
/* WARNING: Control flow encountered bad instruction data */

void ___34___WMWindow_setWindowConstraints___block_invoke(long param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  uVar2 = *(undefined8 *)(param_1 + 0x28);
  func_0x00019004afc0();
  uVar3 = *(undefined8 *)(*(long *)(param_1 + 0x20) + 0xa0);
  *(undefined8 *)(*(long *)(param_1 + 0x20) + 0xa0) = uVar2;
  func_0x00019010cec0(uVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee387bc);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

