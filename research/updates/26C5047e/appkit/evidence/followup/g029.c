
undefined8 g029(undefined8 param_1,undefined8 param_2)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long unaff_x20;
  undefined1 auVar3 [16];
  undefined1 auStack_c0 [128];
  
  func_0x000190109a20();
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb4fad60);
  *puVar1 = param_1;
  puVar1[1] = param_2;
  func_0x000190109bc0(param_2);
  func_0x000190108f40(auStack_c0 + 0x80,0x1f5809770,0,0);
  auVar3 = func_0x000190108ff0();
  uVar2 = auVar3._0_8_;
  func_0x00019007eb30(uVar2,auVar3._8_8_,0);
  auVar3 = func_0x0001900fc560(0xd000000000000024,0x800000018b7feb90);
  func_0x00019007b730(uVar2,auVar3._8_8_,auVar3._0_8_);
  func_0x000190108fb0(auVar3._0_8_);
  func_0x0001900733f0(uVar2,extraout_x1,1);
  func_0x000190030c70(uVar2,extraout_x1_00,1);
  func_0x000190108fb0(uVar2);
  return uVar2;
}

