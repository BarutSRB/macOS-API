
/* WARNING: Removing unreachable block (ram,0x00018b607280) */

void g055(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  undefined8 uVar2;
  long lVar3;
  long extraout_x8;
  undefined1 *puVar4;
  undefined1 auStack_c0 [128];
  
  lVar1 = func_0x0001900f6730(0);
  lVar3 = *(long *)(lVar1 + -8);
  (*pcRam00000001e212bf60)(*(undefined8 *)(lVar3 + 0x40));
  puVar4 = auStack_c0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  func_0x0001900f66f0(puVar4,param_3);
  uVar2 = func_0x000190108fc0(param_1);
  g054(puVar4);
  func_0x000190108fb0(uVar2);
  (**(code **)(lVar3 + 8))(puVar4,lVar1);
  return;
}

