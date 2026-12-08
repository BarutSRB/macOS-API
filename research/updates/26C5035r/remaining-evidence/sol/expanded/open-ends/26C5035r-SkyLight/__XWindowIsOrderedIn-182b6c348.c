
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XWindowIsOrderedIn(int *param_1,long param_2)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  byte bVar4;
  
  if ((*param_1 < 0) || (param_1[1] != 0x24)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cbf70;
  }
  else {
    iVar1 = param_1[8];
    uVar2 = _CGXConnectionForPort(param_1[3]);
    lVar3 = __ZL12window_by_idj(iVar1);
    if ((lVar3 == 0) ||
       ((1 < *(int *)(lVar3 + 0x8dc) - 1U &&
        (iVar1 = _WSCheckWindowRights(uVar2,lVar3,0x10000,"_CGXWindowIsOrderedIn",1,0x11),
        iVar1 != 0)))) {
      bVar4 = 0;
    }
    else {
      bVar4 = *(byte *)(lVar3 + 0x976) >> 2 & 1;
    }
    *(byte *)(param_2 + 0x24) = bVar4;
    *(undefined4 *)(param_2 + 0x20) = 0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cbf70;
    *(undefined4 *)(param_2 + 4) = 0x28;
  }
  return;
}

