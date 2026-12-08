
uint __ConnectionCheckUniversalOwnerAccess(long param_1,uint param_2)

{
  if (((param_2 & 1) == 0) || ((*(uint *)(param_1 + 0x88) >> 0x19 & 1) == 0)) {
    param_2 = *(ushort *)(param_1 + 0x2e0) & param_2;
    return param_2 >> 3 & 1 | (param_2 & 0x10) >> 4 | (param_2 & 0x40) >> 6;
  }
  return 1;
}

