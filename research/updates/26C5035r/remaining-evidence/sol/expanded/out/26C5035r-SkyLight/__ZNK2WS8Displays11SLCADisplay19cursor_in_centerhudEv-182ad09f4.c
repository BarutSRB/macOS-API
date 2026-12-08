
/* WARNING: Control flow encountered bad instruction data */

undefined8 __ZNK2WS8Displays11SLCADisplay19cursor_in_centerhudEv(long param_1)

{
  char *pcVar1;
  double *pdVar2;
  code *pcVar3;
  bool bVar4;
  ulong uVar5;
  ulong unaff_x30;
  double dVar6;
  double dVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  
  func_0x00018807eee0(*(undefined8 *)(param_1 + 0x6c0),*(undefined8 *)(param_1 + 0x6c8),
                      *(undefined8 *)(param_1 + 0x6d0),*(undefined8 *)(param_1 + 0x6d8),
                      *(undefined8 *)(param_1 + 0x6e0),*(undefined8 *)(param_1 + 0x6e8));
  func_0x00018806ebf0(param_1 + 0x720);
  uVar8 = *(undefined8 *)(param_1 + 0x700);
  uVar9 = *(undefined8 *)(param_1 + 0x708);
  uVar10 = *(undefined8 *)(param_1 + 0x710);
  uVar11 = *(undefined8 *)(param_1 + 0x718);
  func_0x00018806c600(param_1 + 0x720);
  uVar5 = func_0x00018807eec0(uVar8,uVar9,uVar10,uVar11);
  if ((uVar5 & 1) != 0) {
    return 0;
  }
  bVar4 = -1 < *(char *)(param_1 + 0xae0);
  pcVar1 = &__ZN7cgdebugL36cursor_roi_padding_sw_to_hw_overrideE_1;
  if (bVar4) {
    pcVar1 = &__ZN7cgdebugL36cursor_roi_padding_hw_to_sw_overrideE_1;
  }
  dVar6 = 64.0;
  if (bVar4) {
    dVar6 = 0.0;
  }
  pdVar2 = (double *)&__ZN7cgdebugL36cursor_roi_padding_sw_to_hw_overrideE_0;
  if (bVar4) {
    pdVar2 = (double *)&__ZN7cgdebugL36cursor_roi_padding_hw_to_sw_overrideE_0;
  }
  dVar7 = *pdVar2;
  if (*pcVar1 == '\0') {
    dVar7 = dVar6;
  }
  func_0x00018807ee60(uVar8,uVar9,uVar10,uVar11,-dVar7,-dVar7);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar3 = (code *)SoftwareBreakpoint(0xc471,0x182ad0b50);
    (*pcVar3)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

