
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XWindowIsVisible(int *param_1,long param_2)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  byte bVar4;
  
  if ((*param_1 < 0) || (param_1[1] != 0x24)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cc9f8;
    return;
  }
  iVar1 = param_1[3];
  lVar2 = __ZL12window_by_idj(param_1[8]);
  if ((lVar2 == 0) ||
     ((uVar3 = _CGXConnectionForPort(iVar1), 1 < *(int *)(lVar2 + 0x8dc) - 1U &&
      (iVar1 = _WSCheckWindowRights(uVar3,lVar2,0x10000,"_CGXWindowIsVisible",1,1), iVar1 != 0)))) {
    bVar4 = 0;
  }
  else {
    bVar4 = *(byte *)(lVar2 + 0x967) >> 4 & 1;
  }
  *(byte *)(param_2 + 0x24) = bVar4;
  *(undefined4 *)(param_2 + 0x20) = 0;
  *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cc9f8;
  *(undefined4 *)(param_2 + 4) = 0x28;
  return;
}

