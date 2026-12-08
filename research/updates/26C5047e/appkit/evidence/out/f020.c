
undefined8 f020(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  long unaff_x20;
  undefined1 auStack_70 [24];
  
  func_0x000190109a20();
  func_0x000190041d50(*(undefined8 *)(unaff_x20 + lRam00000001eb4fac90));
  uVar1 = func_0x000190108ff0();
  uVar2 = func_0x00018b274a60(0);
  uVar2 = func_0x0001900fca90(uVar1,uVar2);
  func_0x000190108fb0(uVar1);
  uVar1 = func_0x00018b23f1a0(uVar2);
  func_0x000190109690(uVar2);
  func_0x000190109680(0x1eb4fb409,auStack_70,0x20,0);
  func_0x000190108fc0();
  lVar3 = func_0x00018b27cd5c(auStack_70 + 0x18,0x1eb4fb409);
  func_0x0001901098d0(auStack_70);
  func_0x00018b2350bc(auStack_70 + 0x18);
  if (lVar3 != 0) {
    func_0x00019008efe0(lVar3);
    lVar4 = func_0x000190108ff0();
    func_0x000190108fb0(lVar3);
    if (lVar4 != 0) {
      func_0x00018b301fb4(auStack_70 + 0x18,lVar4);
      func_0x000190108fb0(unaff_x20);
    }
  }
  return uVar1;
}

