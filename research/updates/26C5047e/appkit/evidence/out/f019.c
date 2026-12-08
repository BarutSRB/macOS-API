
undefined8 f019(long param_1)

{
  long lVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined1 auStack_68 [24];
  
  func_0x000190109a20();
  func_0x000190109680(0x1eb4fb409,auStack_68,0x20,0);
  lVar1 = func_0x000190108fc0();
  lVar2 = func_0x00018b27cd5c(auStack_68 + 0x18,0x1eb4fb409);
  func_0x0001901098d0(auStack_68);
  func_0x00018b2350bc(auStack_68 + 0x18);
  uVar4 = extraout_x1;
  if (lVar2 != 0) {
    func_0x00019008efe0(lVar2);
    lVar3 = func_0x000190108ff0();
    func_0x000190108fb0(lVar2);
    uVar4 = extraout_x1_00;
    if ((lVar3 != 0) && (func_0x000190108fb0(lVar3), uVar4 = extraout_x1_01, param_1 == lVar3)) {
      return 1;
    }
  }
  uVar4 = func_0x00019004a130(*(undefined8 *)(lVar1 + lRam00000001eb4fac90),uVar4,param_1);
  return uVar4;
}

