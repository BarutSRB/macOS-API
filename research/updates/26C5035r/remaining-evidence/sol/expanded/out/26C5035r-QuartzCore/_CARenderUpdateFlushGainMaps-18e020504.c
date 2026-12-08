
void _CARenderUpdateFlushGainMaps(long param_1,int param_2)

{
  byte bVar1;
  
  bVar1 = 2;
  if (param_2 == 0) {
    bVar1 = 0;
  }
  *(byte *)(param_1 + 0x540) = *(byte *)(param_1 + 0x540) & 0xfd | bVar1;
  return;
}

