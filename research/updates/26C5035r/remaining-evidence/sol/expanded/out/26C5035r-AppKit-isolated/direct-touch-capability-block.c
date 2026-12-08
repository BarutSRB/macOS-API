
void direct_touch_capability_block(void)

{
  undefined1 uVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined1 auVar4 [16];
  
  auVar4 = func_0x000190108eb0(uRam00000001e01c2868);
  uVar3 = auVar4._0_8_;
  iVar2 = func_0x00019005d580(uVar3,auVar4._8_8_,0x1f5a305b6);
  uVar1 = 0;
  if ((iVar2 != 0) &&
     (iVar2 = func_0x00019005d580(uVar3,extraout_x1,0x1f5a3039a), uVar1 = 0, iVar2 != 0)) {
    uVar1 = func_0x00019005d580(uVar3,extraout_x1_00,0x1f592bc7c);
  }
  uRam00000001eb4d6d05 = uVar1;
  return;
}

