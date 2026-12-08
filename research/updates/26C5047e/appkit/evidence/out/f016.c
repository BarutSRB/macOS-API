
void f016(undefined1 *param_1,long param_2)

{
  long lVar1;
  long lVar2;
  long lVar3;
  undefined1 uVar4;
  undefined1 auStack_90 [24];
  long alStack_78 [3];
  undefined8 uStack_60;
  undefined1 auStack_58 [24];
  
  func_0x000190109680(param_2 + 0x10,auStack_58,0,0);
  lVar1 = func_0x000190109d90(param_2 + 0x10);
  if (lVar1 == 0) {
    uVar4 = 1;
  }
  else {
    if ((*(byte *)(lVar1 + lRam00000001eb4fac68) & 1) == 0) {
      *(undefined1 *)(lVar1 + lRam00000001eb4fac68) = 1;
      uStack_60 = func_0x00018b2743dc();
      alStack_78[0] = lVar1;
      func_0x000190109680(0x1eb4fb409,auStack_90,0x20,0);
      lVar2 = func_0x000190108fc0(lVar1);
      lVar3 = func_0x00018b27cd5c(alStack_78,0x1eb4fb409);
      func_0x0001901098d0(auStack_90);
      func_0x00018b2350bc(alStack_78);
      if (lVar3 != 0) {
        func_0x000190108fb0(lVar3);
        (**(code **)(lVar2 + lRam00000001eb4fac60))(1);
      }
    }
    func_0x000190108fb0(lVar1);
    uVar4 = 0;
  }
  *param_1 = uVar4;
  return;
}

