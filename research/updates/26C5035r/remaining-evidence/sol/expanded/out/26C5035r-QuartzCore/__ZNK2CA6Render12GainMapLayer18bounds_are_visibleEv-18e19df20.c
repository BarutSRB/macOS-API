
byte __ZNK2CA6Render12GainMapLayer18bounds_are_visibleEv(long param_1)

{
  byte bVar1;
  
  if (*(char *)(param_1 + 0x10) == '\x01') {
    if ((DAT_1ed9f8598 & 1) == 0) goto LAB_18e19df64;
  }
  else if (*(char *)(param_1 + 0x10) != '\x03') {
    bVar1 = 1;
    if (((*(byte *)(param_1 + 0xd) >> 1 & 1) != 0) || ((DAT_1ed9f8598 & 1) != 0))
    goto LAB_18e19df80;
LAB_18e19df64:
    if (__ZZ25CADeviceSupportsHWGainMapE4once != -1) {
      func_0x000190108470(&__ZZ25CADeviceSupportsHWGainMapE4once,&___block_literal_global_72);
    }
    bVar1 = __ZZ25CADeviceSupportsHWGainMapE17supports_gain_map ^ 1;
    goto LAB_18e19df80;
  }
  bVar1 = 1;
LAB_18e19df80:
  return bVar1 & 1;
}

