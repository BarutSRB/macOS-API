
undefined8 _WSEventIsPerTargetPostableInteraction(long param_1)

{
  uint uVar1;
  undefined8 uVar2;
  
  uVar1 = *(uint *)(param_1 + 8);
  if (uVar1 < 0x1d) {
    if ((1 << (ulong)(uVar1 & 0x1f) & 0x1640001eU) != 0) {
      return 1;
    }
    if (((1 << (ulong)(uVar1 & 0x1f) & 0x1c00U) != 0) ||
       ((uVar1 == 0xe && (*(short *)(param_1 + 0x8a) == 7)))) {
      uVar2 = _WSIsBackCountryAvailable();
      return uVar2;
    }
  }
  return 0;
}

