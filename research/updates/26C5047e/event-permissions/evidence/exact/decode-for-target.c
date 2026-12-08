
undefined8 __ZL26decodeEventRecordForPostToP14SLSEventRecordPv(long param_1,undefined8 *param_2)

{
  code *pcVar1;
  int iVar2;
  ulong uVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  _CGXMarkUpSyntheticEvent();
  if (((((*(byte *)(param_1 + 0x54) >> 2 & 1) != 0) && (*(int *)(param_1 + 0x48) == 0)) ||
      ((*(uint *)(param_1 + 8) & 0xfffffffe) != 10)) || (*(short *)(param_1 + 0x90) != 0x7f)) {
    iVar2 = _WSEventIsQuarantined(param_1);
    if (((iVar2 == 0) ||
        ((*(uint *)(param_1 + 8) < 0x1f &&
         ((0x4981a0e1U >> (ulong)(*(uint *)(param_1 + 8) & 0x1f) & 1) != 0)))) ||
       (uVar3 = _WSEventIsPerTargetPostableInteraction(param_1), (uVar3 & 1) != 0)) {
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1826d5e80);
        (*pcVar1)();
      }
      uVar4 = _CPXPostEventToProcessOnly(*param_2,param_1);
      return uVar4;
    }
    _WSRestrictedPosterLogReject("a process post of a type it may not post",param_1);
  }
  return 0x3e9;
}

