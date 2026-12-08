
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18a439618(undefined8 param_1,undefined8 param_2,undefined8 *param_3)

{
  code *pcVar1;
  undefined8 *puVar2;
  long lVar3;
  ulong unaff_x30;
  
  lVar3 = (long)iRam00000001eb426890;
  puVar2 = *(undefined8 **)((long)param_3 + lVar3);
  if (puVar2 == (undefined8 *)0x0) {
    puVar2 = param_3;
    func_0x00019008f450();
    func_0x0001901092c0();
    *(undefined8 **)((long)param_3 + lVar3) = puVar2;
    puVar2[3] = 0x47efffffe0000000;
    puVar2[2] = 0x47efffffe0000000;
  }
  func_0x000190108de0(param_1,param_2,*puVar2,puVar2[1]);
  if (((ulong)puVar2 & 1) != 0) {
    return;
  }
  puVar2 = *(undefined8 **)((long)param_3 + lVar3);
  *puVar2 = param_1;
  puVar2[1] = param_2;
  *(ulong *)(*(long *)((long)param_3 + (long)__OBJC_IVAR___NSWindow__auxiliaryStorage) + 0xe8) =
       *(ulong *)(*(long *)((long)param_3 + (long)__OBJC_IVAR___NSWindow__auxiliaryStorage) + 0xe8)
       | 0x80000000000;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a4396d8);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

