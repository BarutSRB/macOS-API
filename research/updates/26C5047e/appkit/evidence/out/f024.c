
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long f024(long param_1)

{
  undefined8 uVar1;
  long lVar2;
  long lVar3;
  undefined1 auStack_48 [24];
  
  uVar1 = func_0x00018b229eac(0x1ed9c2160,&UNK_18b7fcd00);
  lVar2 = func_0x000190109620(uVar1,0x28,7);
  uVar1 = _UNK_18b7fccf0;
  *(undefined8 *)(lVar2 + 0x18) = _UNK_18b7fccf8;
  *(undefined8 *)(lVar2 + 0x10) = uVar1;
  lVar3 = func_0x000190109620(&UNK_1e2838538,0x18,7);
  func_0x000190109680(param_1 + 0x10,auStack_48,0,0);
  uVar1 = func_0x000190109d90(param_1 + 0x10);
  func_0x000190109d80(lVar3 + 0x10,uVar1);
  func_0x000190108fb0(uVar1);
  func_0x00018b274628(0);
  func_0x000190108d70();
  uVar1 = func_0x00018b27474c(&DAT_18b274a58,lVar3);
  func_0x000190109ba0(lVar3);
  *(undefined8 *)(lVar2 + 0x20) = uVar1;
  return lVar2;
}

