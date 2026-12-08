
void focused_18b1581c8(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                      undefined1 (*param_5) [16],undefined1 (*param_6) [16])

{
  undefined8 uVar1;
  undefined1 auVar2 [16];
  undefined8 uVar3;
  undefined1 auVar4 [16];
  
  func_0x000190015660();
  uVar1 = func_0x0001900641c0(param_3);
  uVar3 = param_2;
  auVar2._0_8_ = func_0x0001900634c0(param_3);
  auVar4._8_8_ = param_2;
  auVar4._0_8_ = uVar1;
  auVar4 = NEON_fmaxnm(*param_5,auVar4,8);
  *(long *)(*param_5 + 8) = auVar4._8_8_;
  *(long *)*param_5 = auVar4._0_8_;
  auVar2._8_8_ = uVar3;
  auVar4 = NEON_fminnm(*param_6,auVar2,8);
  *(long *)(*param_6 + 8) = auVar4._8_8_;
  *(long *)*param_6 = auVar4._0_8_;
  return;
}

