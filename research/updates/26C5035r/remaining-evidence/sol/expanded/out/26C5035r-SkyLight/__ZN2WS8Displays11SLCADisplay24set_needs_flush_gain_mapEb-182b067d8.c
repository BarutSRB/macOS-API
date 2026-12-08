
void __ZN2WS8Displays11SLCADisplay24set_needs_flush_gain_mapEb(long param_1,int param_2)

{
  byte bVar1;
  
  bVar1 = 0x40;
  if (param_2 == 0) {
    bVar1 = 0;
  }
  *(byte *)(param_1 + 0xae0) = *(byte *)(param_1 + 0xae0) & 0xbf | bVar1;
  return;
}

