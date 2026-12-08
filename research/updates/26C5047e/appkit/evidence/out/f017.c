
void f017(void)

{
  long lVar1;
  long lVar2;
  long unaff_x20;
  undefined1 auStack_68 [24];
  
  func_0x000190109a20();
  if (*(char *)(unaff_x20 + lRam00000001eb4fac68) == '\x01') {
    *(undefined1 *)(unaff_x20 + lRam00000001eb4fac68) = 0;
    func_0x000190109680(0x1eb4fb409,auStack_68,0x20,0);
    lVar1 = func_0x000190108fc0();
    lVar2 = func_0x00018b27cd5c(auStack_68 + 0x18,0x1eb4fb409);
    func_0x0001901098d0(auStack_68);
    func_0x00018b2350bc(auStack_68 + 0x18);
    if (lVar2 != 0) {
      func_0x000190108fb0(lVar2);
      (**(code **)(lVar1 + lRam00000001eb4fac60))(0);
    }
  }
  func_0x000190109680(0x1eb4fb409,auStack_68,0x20,0);
  func_0x000190108fc0();
  lVar1 = func_0x00018b27cd5c(auStack_68 + 0x18,0x1eb4fb409);
  func_0x0001901098d0(auStack_68);
  func_0x00018b2350bc(auStack_68 + 0x18);
  if (lVar1 != 0) {
    func_0x000190108fb0(lVar1);
    f014(0x4014000000000000);
  }
  return;
}

