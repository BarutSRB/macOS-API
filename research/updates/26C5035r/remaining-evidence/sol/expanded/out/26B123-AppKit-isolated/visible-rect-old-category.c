
undefined1  [16]
visible_rect_old_category
          (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
          undefined8 param_5)

{
  int iVar1;
  ulong uVar2;
  undefined8 uVar3;
  ulong uVar4;
  undefined1 auVar5 [16];
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  
  uVar2 = func_0x000190019ad0();
  uVar6 = param_2;
  uVar7 = param_3;
  uVar8 = param_4;
  iVar1 = func_0x000190108de0();
  if (iVar1 != 0) {
    uVar2 = func_0x00019008d9b0(param_5);
    param_2 = uVar6;
    param_3 = uVar7;
    param_4 = uVar8;
  }
  uVar3 = func_0x0001900455b0(param_5);
  uVar4 = func_0x000190108f40(uVar2,param_2,param_3,param_4,uVar3,uVar6,uVar7,uVar8);
  iVar1 = func_0x000190108de0();
  if (iVar1 == 0) {
    uVar2 = uVar4;
  }
  auVar5._8_8_ = 0;
  auVar5._0_8_ = uVar2;
  return auVar5;
}

