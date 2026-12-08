
int _CAContentIntersectorRectCountForLevel(long *param_1,uint param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  int iVar5;
  
  iVar5 = 0;
  if ((param_1 != (long *)0x0) && (param_2 < 0x20)) {
    uVar4 = param_1[1] - *param_1;
    if (uVar4 == 0) {
      return 0;
    }
    uVar2 = -1 << (ulong)(param_2 & 0x1f);
    uVar3 = (int)(uVar4 >> 3) - 1;
    uVar1 = uVar3;
    if (param_2 != 0x1f) {
      uVar1 = (1 << (ulong)(param_2 + 1 & 0x1f)) - 2;
    }
    if (uVar1 <= uVar3) {
      uVar3 = uVar1;
    }
    iVar5 = 0;
    if ((ulong)~uVar2 < (ulong)((long)uVar4 >> 3)) {
      iVar5 = uVar2 + uVar3 + 2;
    }
  }
  return iVar5;
}

