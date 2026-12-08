
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XMoveWindowList(int *param_1,long param_2)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  int *piVar4;
  undefined8 uVar5;
  long lVar6;
  ulong uVar7;
  undefined4 uVar8;
  long lVar9;
  ulong uVar10;
  long lVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  undefined1 auVar15 [16];
  undefined4 local_5c;
  long local_58;
  
  local_58 = *_DAT_1e01cc7f0;
  if ((((*param_1 < 0) || (iVar12 = param_1[1], iVar12 - 0x102dU < 0xffffefff)) ||
      (uVar1 = param_1[10], 0x400 < uVar1)) ||
     (iVar12 - 0x2cU >> 2 < uVar1 || iVar12 != uVar1 * 4 + 0x2c)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cc9f8;
  }
  else {
    uVar5 = _CGXConnectionForPort(param_1[3]);
    uVar10 = (ulong)(uint)param_1[10];
    if (param_1[10] == 0) {
      uVar8 = 1000;
    }
    else {
      lVar9 = 0;
      iVar12 = param_1[8];
      iVar13 = param_1[9];
      do {
        puVar3 = (undefined4 *)__ZL12window_by_idj(param_1[lVar9 + 0xb]);
        iVar14 = _connection_holds_rights_on_window(uVar5,1,puVar3,1,1);
        if (iVar14 == 0) {
          if ((puVar3 != (undefined4 *)0x0) &&
             (iVar14 = _connection_holds_rights_on_window(uVar5,4,puVar3,1,1), iVar14 != 0)) {
            local_5c = *puVar3;
            goto LAB_182b32960;
          }
        }
        else {
          local_5c = _WSWindowGetID(puVar3);
LAB_182b32960:
          _CGXMoveWindowList((float)iVar12,(float)iVar13,uVar5,&local_5c,1,0);
        }
        lVar9 = lVar9 + 1;
        uVar10 = uVar10 - 1;
      } while (uVar10 != 0);
      uVar8 = 0;
    }
    *(undefined4 *)(param_2 + 0x20) = uVar8;
  }
  if (*_DAT_1e01cc7f0 == local_58) {
    return;
  }
  auVar15 = func_0x00018806c140();
  lVar9 = auVar15._8_8_;
  piVar4 = auVar15._0_8_;
  if (((*piVar4 < 0) || (iVar12 = piVar4[1], iVar12 - 0x1031U < 0xffffefff)) ||
     ((uVar1 = piVar4[0xb], 0x400 < uVar1 ||
      (iVar12 - 0x30U >> 2 < uVar1 || iVar12 != uVar1 * 4 + 0x30)))) {
    *(undefined4 *)(lVar9 + 0x20) = 0xfffffed0;
    *(undefined8 *)(lVar9 + 0x18) = *_DAT_1e01cc9f8;
  }
  else {
    uVar5 = _CGXConnectionForPort(piVar4[3]);
    uVar10 = (ulong)(uint)piVar4[0xb];
    if (piVar4[0xb] == 0) {
      uVar8 = 1000;
    }
    else {
      lVar11 = 0;
      iVar12 = piVar4[10];
      iVar13 = piVar4[8];
      iVar14 = piVar4[9];
      do {
        lVar6 = __ZL12window_by_idj(piVar4[lVar11 + 0xc]);
        uVar7 = _connection_holds_rights_on_window(uVar5,1,lVar6,1,1);
        if (((uVar7 & 1) != 0) ||
           ((lVar6 != 0 &&
            (iVar2 = _connection_holds_rights_on_window(uVar5,4,lVar6,1,1), iVar2 != 0)))) {
          _PKGWindowMoveOnMatchingDisplayChangedSeed((float)iVar13,(float)iVar14,uVar5,lVar6,iVar12)
          ;
        }
        lVar11 = lVar11 + 1;
        uVar10 = uVar10 - 1;
      } while (uVar10 != 0);
      uVar8 = 0;
    }
    *(undefined4 *)(lVar9 + 0x20) = uVar8;
  }
  return;
}

