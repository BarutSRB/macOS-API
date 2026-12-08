
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _AXAnyTargetAccessEvaluate(undefined8 *param_1,long param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined8 *puVar6;
  long lVar7;
  long lVar8;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined8 uStack_58;
  
  uVar3 = _UNK_192a43ab8;
  uVar2 = _DAT_192a43ab0;
  uVar1 = _DAT_192a43aa0;
  param_1[1] = _UNK_192a43aa8;
  *param_1 = uVar1;
  param_1[3] = uVar3;
  param_1[2] = uVar2;
  uStack_68 = 0;
  local_70 = 0;
  uStack_58 = 0;
  uStack_60 = 0;
  local_78 = 0;
  iVar4 = (**(code **)(param_2 + 0x10))(param_2,2,&local_70,&local_78);
  if (iVar4 == 0) {
    uVar5 = 0xffffffff;
    iVar4 = 1;
  }
  else {
    lVar8 = 0;
    puVar6 = &DAT_192a43a80;
    lVar7 = -2;
    do {
      if ((local_70 & 1) != 0) {
        *(uint *)(param_1 + 3) = (uint)local_70._1_1_;
        *(undefined4 *)param_1 = *(undefined4 *)(puVar6 + -1);
        *(int *)((long)param_1 + 4) = (int)lVar7 + 3;
        return;
      }
      if ((local_70 & 0x100) == 0) {
        iVar4 = (int)lVar7 + 3;
LAB_192a0ff50:
        *(int *)((long)param_1 + 4) = iVar4;
        *(uint *)(param_1 + 3) = (uint)local_70._1_1_;
        return;
      }
      if (lVar7 == 0) {
        iVar4 = 3;
        goto LAB_192a0ff50;
      }
      lVar8 = lVar8 + 1;
      uStack_68 = 0;
      local_70 = 0;
      uStack_58 = 0;
      uStack_60 = 0;
      local_78 = 0;
      iVar4 = (**(code **)(param_2 + 0x10))
                        (param_2,*(undefined8 *)(&_AXAnyTargetAccessEvaluate_rights + lVar8 * 0x10),
                         &local_70,&local_78);
      puVar6 = puVar6 + 2;
      lVar7 = lVar7 + 1;
    } while (iVar4 != 0);
    iVar4 = (int)lVar7 + 3;
    uVar5 = 1;
  }
  *(int *)((long)param_1 + 4) = iVar4;
  *(undefined4 *)(param_1 + 3) = uVar5;
  *(undefined1 *)(param_1 + 1) = 1;
  param_1[2] = local_78;
  return;
}

