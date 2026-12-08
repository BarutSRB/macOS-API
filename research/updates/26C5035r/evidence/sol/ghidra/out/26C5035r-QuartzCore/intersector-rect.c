
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] _CAContentIntersectorGetTopLevelRect(long *param_1)

{
  ushort *puVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  
  if ((param_1 == (long *)0x0) || (puVar1 = (ushort *)*param_1, (ushort *)param_1[1] == puVar1)) {
    auVar3._0_8_ = *_DAT_1e0164d78;
    auVar3._8_8_ = 0;
    return auVar3;
  }
  auVar2._0_8_ = NEON_ucvtf((ulong)*puVar1);
  NEON_ucvtf((ulong)puVar1[1]);
  NEON_ucvtf((ulong)puVar1[2]);
  NEON_ucvtf((ulong)puVar1[3]);
  auVar2._8_8_ = 0;
  return auVar2;
}

