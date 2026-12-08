
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _SLSOrderWindow(undefined8 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  ulong uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long lVar7;
  undefined4 *extraout_x1;
  undefined8 extraout_x1_00;
  int iVar8;
  undefined4 *puVar9;
  ulong uVar10;
  undefined4 *puVar11;
  uint uVar12;
  long lVar13;
  int iStack_10b4;
  int iStack_10b0;
  int iStack_10ac;
  undefined4 uStack_10a8;
  undefined8 uStack_10a4;
  undefined8 uStack_109c;
  uint uStack_1094;
  int aiStack_1090 [1026];
  long lStack_88;
  undefined4 local_24;
  undefined4 uStack_20;
  undefined4 local_1c;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  puVar9 = &uStack_20;
  uVar12 = (uint)&local_24;
  uVar10 = 1;
  local_24 = param_4;
  uStack_20 = param_3;
  local_1c = param_2;
  uVar4 = _SLSOrderWindowList(param_1,&local_1c);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar4;
  }
  func_0x00018806c140();
  (*_DAT_1e2111118)();
  lStack_88 = *_DAT_1e01cbd68;
  iVar8 = (int)puVar9;
  uVar1 = 0;
  if (iVar8 != 2) {
    uVar1 = uVar12;
  }
  puVar11 = (undefined4 *)(ulong)uVar1;
  if (iVar8 == 2) {
    iVar8 = 1;
  }
  uVar5 = _CGSGetConnectionPortById();
  uVar4 = 1000;
  if ((extraout_x1 == (undefined4 *)0x0) || (uVar12 = (uint)uVar10, uVar12 == 0))
  goto LAB_1829cac30;
  if (uVar12 == 1) {
    uVar4 = __CGSOrderWindow(uVar5,*extraout_x1,iVar8,puVar11);
  }
  else {
    func_0x00018806c570(&iStack_10b4,0xaa,&DAT_0000102c);
    uStack_109c = *_DAT_1e01cbf70;
    if (uVar12 < 0x401) {
      uVar4 = (ulong)(uVar12 * 4);
      func_0x000188075ca0(aiStack_1090,extraout_x1,uVar4,0x1008);
      *(int *)((long)aiStack_1090 + uVar4) = iVar8;
      *(uint *)((long)aiStack_1090 + uVar4 + 4) = uVar1;
      uStack_1094 = uVar12;
      uStack_10a8 = func_0x000188080d90();
      iStack_10ac = (int)uVar5;
      iStack_10b4 = 0x1513;
      uStack_10a4 = DAT_182c561a0;
      func_0x000188078e60(&iStack_10b4);
      uVar4 = func_0x000188076b70(&iStack_10b4,0x304003,uVar12 * 4 + 0x2c,0x2c,uStack_10a8,0,0);
      iVar3 = (int)uVar4;
      iVar2 = -0x134;
      if (uStack_10a4._4_4_ != 0x47) {
        iVar2 = iVar3;
      }
      _SLSServerPortCheckError("OrderWindowListWithOperation",iVar2);
      if ((0xe < iVar3 + 0xeffffffeU) || ((1 << (ulong)(iVar3 + 0xeffffffeU & 0x1f) & 0x4003U) == 0)
         ) {
        if (iVar3 == 0) {
          if (uStack_10a4._4_4_ == 0x47) {
            uVar4 = 0xfffffecc;
          }
          else if (uStack_10a4._4_4_ == 0x767d) {
            uVar4 = 0xfffffed4;
            if ((((-1 < iStack_10b4) && (iStack_10b0 == 0x24)) && (iStack_10ac == 0)) &&
               (uVar4 = (ulong)uStack_1094, uStack_1094 == 0)) goto LAB_1829cabe8;
          }
          else {
            uVar4 = 0xfffffed3;
          }
          func_0x000188076b80(&iStack_10b4);
        }
        else {
          func_0x000188080d70(uStack_10a8);
        }
      }
    }
    else {
      uVar4 = 0xfffffecd;
    }
  }
LAB_1829cabe8:
  lVar13 = 0;
  uVar10 = uVar10 & 0xffffffff;
  do {
    uVar5 = func_0x000188076e70();
    uVar6 = _SLSMainConnection();
    puVar9 = (undefined4 *)0x0;
    lVar7 = _CGSWindowGetMappedImpl(uVar6,extraout_x1[lVar13],0);
    if (lVar7 != 0) {
      puVar9 = puVar11;
      _SLSWindowBridgedOrder(lVar7,iVar8,puVar11,0);
    }
    func_0x000188076e60(uVar5);
    lVar13 = lVar13 + 1;
    uVar10 = uVar10 - 1;
  } while (uVar10 != 0);
LAB_1829cac30:
  if (*_DAT_1e01cbd68 == lStack_88) {
    return uVar4;
  }
  func_0x00018806c140();
  uVar5 = func_0x000188076e70();
  uVar6 = _SLSMainConnection();
  lVar13 = _CGSWindowGetMappedImpl(uVar6,extraout_x1_00,1);
  if (lVar13 != 0) {
    _CGSWindowFlushRegion(lVar13,puVar9,0);
  }
  func_0x000188076e60(uVar5);
  return 0;
}

