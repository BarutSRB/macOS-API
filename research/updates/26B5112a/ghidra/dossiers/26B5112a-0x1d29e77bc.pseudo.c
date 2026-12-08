
/* WARNING: Removing unreachable block (ram,0x0001d29e7ab8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1d29e77bc(undefined8 *param_1)

{
  undefined4 uVar1;
  undefined *puVar2;
  undefined8 uVar3;
  undefined *puVar4;
  undefined8 uVar5;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x16;
  undefined8 uVar6;
  undefined8 *unaff_x20;
  long lVar7;
  code *pcVar8;
  ulong uVar9;
  long lVar10;
  ulong uVar11;
  undefined8 unaff_x30;
  undefined8 uVar12;
  undefined8 local_b0;
  undefined8 uStack_a8;
  uint local_94;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined8 uStack_38;
  undefined8 local_30;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  
  _OUTLINED_FUNCTION_18();
  ___swift_instantiateConcreteTypeFromMangledNameV2(&DAT_1ed18aa20,&DAT_1d2ae3418);
  _OUTLINED_FUNCTION_8();
  _OUTLINED_FUNCTION_10();
  (*_DAT_1e21210e0)();
  lVar10 = (long)&local_b0 - extraout_x8;
  ___swift_instantiateConcreteTypeFromMangledNameV2(&DAT_1ed18aa28,&DAT_1d2ae3420);
  _OUTLINED_FUNCTION_8();
  _OUTLINED_FUNCTION_10();
  (*_DAT_1e21210e0)();
  lVar7 = lVar10 - extraout_x8_00;
  uVar6 = param_1[1];
  uVar12 = *param_1;
  uStack_48 = unaff_x20[1];
  local_50 = *unaff_x20;
  uStack_38 = unaff_x20[3];
  uStack_40 = unaff_x20[2];
  local_30 = unaff_x20[4];
  local_20._1_1_ = (byte)((ulong)uStack_40 >> 8);
  local_94 = (uint)local_20._1_1_;
  local_20 = uStack_40;
  uStack_18 = uStack_38;
  local_10 = local_30;
  if (local_94 == 1) {
    local_b0 = uVar12;
    uStack_a8 = param_1[1];
    ___swift_instantiateConcreteTypeFromMangledNameV2(&DAT_1ed18aa30,&DAT_1d2ae3428);
    _OUTLINED_FUNCTION_122();
    FUN_1d29e82f8(lVar10,&local_90);
    func_0x0001d810a150(local_88);
    puVar2 = &DAT_1e827c648;
    _OUTLINED_FUNCTION_129();
    func_0x0001d810a0f0();
    *(undefined8 *)(puVar2 + 0x18) = uStack_a8;
    *(undefined8 *)(puVar2 + 0x10) = local_b0;
    _OUTLINED_FUNCTION_101();
    FUN_1d29f0bf0(&local_50,&local_90);
    func_0x0001d811df70(lVar10,uVar12,uVar6,FUN_1d29f0bb8,puVar2);
    uVar1 = 0x65646968;
    lVar7 = lVar10;
  }
  else {
    ___swift_instantiateConcreteTypeFromMangledNameV2(&DAT_1ed18aa38,&DAT_1d2ae3438);
    _OUTLINED_FUNCTION_122();
    FUN_1d29e7c28(lVar7,&local_90);
    func_0x0001d810a150(local_88);
    puVar2 = &DAT_1e827c670;
    _OUTLINED_FUNCTION_129();
    func_0x0001d810a0f0();
    *(undefined8 *)(puVar2 + 0x10) = uVar12;
    *(undefined8 *)(puVar2 + 0x18) = uVar6;
    _OUTLINED_FUNCTION_101();
    FUN_1d29f0bf0(&local_50,&local_90);
    func_0x0001d811df70(lVar7,uVar12,uVar6,FUN_1d29f0bb8,puVar2);
    uVar1 = 0x776f6873;
  }
  uVar5 = 0x80000001d2af73e0;
  uVar3 = 0xd000000000000036;
  func_0x0001d811dc40();
  local_90 = 0;
  local_88 = 0xe000000000000000;
  func_0x0001d8108f50(uVar1,0xe400000000000000);
  func_0x0001d810a150(0xe400000000000000);
  uVar12 = local_88;
  uVar6 = local_90;
  local_90 = uVar3;
  local_88 = uVar5;
  func_0x0001d810a170(uVar5);
  func_0x0001d8108f50(0x2e,0xe100000000000000);
  func_0x0001d8108f50(uVar6,uVar12);
  uVar6 = local_90;
  uVar3 = local_88;
  func_0x0001d811dc40(local_90,local_88);
  func_0x0001d810a150(uVar5);
  func_0x0001d810a150(uVar12);
  func_0x0001d811e0e0(uVar6,uVar3);
  func_0x0001d811e390();
  func_0x0001d811e0c0();
  func_0x0001d810a150(uVar6);
  puVar2 = &DAT_1ed18a378;
  ___swift_instantiateConcreteTypeFromMangledNameV2(&DAT_1ed18a378,&DAT_1d2ae0080);
  uVar6 = 0;
  func_0x0001d811dc80(0);
  _OUTLINED_FUNCTION_0();
  lVar10 = *(long *)(extraout_x8_01 + 0x48);
  uVar11 = (ulong)*(byte *)(extraout_x16 + 0x50);
  uVar9 = uVar11 + 0x20 & (uVar11 ^ 0xffffffffffffffff);
  puVar4 = puVar2;
  func_0x0001d810a0f0(puVar2,uVar9 + lVar10 * 2,uVar11 | 7);
  _OUTLINED_FUNCTION_100(2);
  if (DAT_1ed18b2c0 != -1) {
    func_0x0001d810a470(&DAT_1ed18b2c0,FUN_1d2a20fbc);
  }
  uVar12 = uVar6;
  ___swift_project_value_buffer(uVar6,&DAT_1ed18b2c8);
  pcVar8 = *(code **)(extraout_x16 + 0x10);
  (*pcVar8)(lVar7,uVar12,uVar6);
  func_0x0001d811dc50(lVar7 + lVar10);
  FUN_1d2abe5f8(puVar4);
  func_0x0001d810a4c0(puVar4);
  FUN_1d29ca698();
  if (local_94 == 0) {
    func_0x0001d810a0f0(puVar2,uVar9 + lVar10,uVar11 | 7);
    _OUTLINED_FUNCTION_100(1);
    if (DAT_1ed18b300 != -1) {
      func_0x0001d810a470(&DAT_1ed18b300,FUN_1d2a21124);
    }
    ___swift_project_value_buffer(uVar6,&DAT_1ed18b308);
    _OUTLINED_FUNCTION_145();
    (*pcVar8)();
    FUN_1d2abe5f8(puVar2);
    func_0x0001d810a4c0(puVar2);
    FUN_1d29ca698();
  }
  _OUTLINED_FUNCTION_17(lVar7,unaff_x30);
  return;
}

