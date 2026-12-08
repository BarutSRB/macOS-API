
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEv(undefined8 param_1)

{
  long lVar1;
  undefined8 uVar2;
  ulong uVar3;
  float fVar4;
  undefined8 local_40;
  undefined8 local_38;
  code *local_30;
  undefined *puStack_28;
  undefined8 local_20;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_40 = _DAT_1e01cbd48;
  local_38 = DAT_182c55268;
  local_30 = ____ZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEv_block_invoke;
  puStack_28 = &___block_descriptor_40_e5_v8__0l;
  local_20 = param_1;
  if (__ZZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEvE9onceToken != -1) {
    func_0x000188076560(&__ZZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEvE9onceToken,
                        &local_40);
  }
  if (*_DAT_1e01cbd68 == local_18) {
    return;
  }
  lVar1 = func_0x00018806c140(
                             __ZZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEvE15gain_map_outset
                             );
  lVar1 = *(long *)(lVar1 + 0x20);
  uVar2 = func_0x0001880802d0(&cfstringStruct_1e225c970);
  uVar3 = func_0x00018806eaa0(*(undefined8 *)(lVar1 + 0x408),uVar2);
  if ((uVar3 & 1) != 0) {
    fVar4 = (float)func_0x00018806ea50(*(undefined8 *)(lVar1 + 0x408),uVar2);
    __ZZNK2WS8Displays11SLCADisplay25gain_map_outset_thicknessEvE15gain_map_outset = (int)fVar4;
  }
  return;
}

