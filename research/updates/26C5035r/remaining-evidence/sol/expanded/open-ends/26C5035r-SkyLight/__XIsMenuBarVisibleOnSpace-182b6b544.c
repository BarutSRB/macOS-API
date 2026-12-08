
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XIsMenuBarVisibleOnSpace(int *param_1,long param_2)

{
  int iVar1;
  long lVar2;
  byte bVar3;
  undefined8 uVar4;
  double dVar5;
  double dVar6;
  
  if ((*param_1 < 0) || (param_1[1] != 0x28)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cbf70;
  }
  else {
    lVar2 = _PKGSpaceForID(*(undefined8 *)(param_1 + 8));
    if (((lVar2 == 0) || (lVar2 = *(long *)(lVar2 + 0x18), lVar2 == 0)) ||
       (4 < *(uint *)(lVar2 + 8) || (1 << (ulong)(*(uint *)(lVar2 + 8) & 0x1f) & 0x13U) == 0)) {
      bVar3 = 0;
    }
    else {
      bVar3 = 0;
      if (*(long *)(lVar2 + 0x58) != 0) {
        uVar4 = *(undefined8 *)(*(long *)(lVar2 + 0x58) + 0x970);
        iVar1 = _PKGManagedMenuSpaceUsesStationaryMenuBar(lVar2);
        bVar3 = (byte)((ulong)uVar4 >> 0x38);
        if (iVar1 == 0) {
          bVar3 = bVar3 >> 6 & 1;
        }
        else {
          dVar6 = *(double *)
                   (*(long *)(*(long *)(*(long *)(___sessionControlRef + 0x20) + 0xd8) + 0x240) +
                   0xe0);
          dVar5 = *(double *)(lVar2 + 0x80);
          if (dVar6 <= *(double *)(lVar2 + 0x80)) {
            dVar5 = dVar6;
          }
          bVar3 = bVar3 >> 6 & 0.0 < dVar5;
        }
      }
    }
    *(byte *)(param_2 + 0x24) = bVar3;
    *(undefined4 *)(param_2 + 0x20) = 0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cbf70;
    *(undefined4 *)(param_2 + 4) = 0x28;
  }
  return;
}

