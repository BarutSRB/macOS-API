
void ____ZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEv_block_invoke(long param_1)

{
  undefined8 uVar1;
  ulong uVar2;
  long lVar3;
  float fVar4;
  
  lVar3 = *(long *)(param_1 + 0x20);
  uVar1 = func_0x0001880802d0(&cfstringStruct_1e225c970);
  uVar2 = func_0x00018806eaa0(*(undefined8 *)(lVar3 + 0x408),uVar1);
  if ((uVar2 & 1) != 0) {
    fVar4 = (float)func_0x00018806ea50(*(undefined8 *)(lVar3 + 0x408),uVar1);
    __ZZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEvE15gain_map_outset = (int)fVar4;
  }
  return;
}

