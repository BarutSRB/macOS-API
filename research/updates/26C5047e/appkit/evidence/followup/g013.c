
bool g013(undefined8 param_1)

{
  undefined8 uVar1;
  bool bVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  undefined8 uStack_30;
  undefined8 uStack_28;
  
  uStack_28 = func_0x000190109a20();
  uVar1 = uRam00000001e073cd08;
  uStack_30 = param_1;
  lVar4 = func_0x000190108fc0(param_1);
  iVar3 = func_0x000190108f40(&uStack_30,uVar1);
  if (iVar3 == 0) {
    if (lRam00000001eb4fac20 != -1) {
      func_0x000190109b70(0x1eb4fac20,g000);
    }
    lVar5 = func_0x000190109d90(0x1eb547f00);
    func_0x000190108fb0(lVar4);
    if (lVar5 == 0) {
      bVar2 = false;
    }
    else {
      func_0x000190108fb0(lVar5);
      bVar2 = lVar5 == lVar4;
    }
  }
  else {
    func_0x000190108fb0(lVar4);
    bVar2 = true;
  }
  return bVar2;
}

