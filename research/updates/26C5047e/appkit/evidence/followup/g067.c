
long g067(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  long unaff_x20;
  undefined1 auStack_e0 [128];
  
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb505a80);
  *puVar1 = 0;
  puVar1[1] = 0;
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb505a88);
  *puVar1 = 0;
  puVar1[1] = 0;
  lVar4 = unaff_x20 + lRam00000001eb505a90;
  func_0x000190109d80(lVar4,0);
  *(undefined8 *)(unaff_x20 + lRam00000001eb505aa0) = 0;
  *(undefined8 *)(unaff_x20 + lRam00000001eb505aa8) = 0;
  lVar2 = lRam00000001eb505ab0;
  g058(0);
  func_0x000190108d70();
  uVar3 = func_0x000190058ce0();
  *(undefined8 *)(unaff_x20 + lVar2) = uVar3;
  func_0x000190109d60(lVar4,param_1);
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb505a98);
  *puVar1 = param_2;
  puVar1[1] = param_3;
  lVar4 = func_0x000190108f40(auStack_e0 + 0x80,uRam00000001e075dcc8);
  func_0x000190109d60(*(long *)(lVar4 + lRam00000001eb505ab0) + lRam00000001eb505ac8,lVar4);
  return lVar4;
}

