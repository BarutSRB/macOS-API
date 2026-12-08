
void g002(void)

{
  long lVar1;
  long lVar2;
  long unaff_x20;
  undefined1 auStack_c0 [128];
  
  func_0x000190109a20();
  if (lRam00000001eb4fac20 != -1) {
    func_0x000190109b70(0x1eb4fac20,g000);
  }
  lVar1 = func_0x000190109d90(0x1eb547f00);
  if ((((lVar1 != 0) && (func_0x000190108fb0(), lVar1 == unaff_x20)) &&
      (lVar1 = func_0x000190109d90(0x1eb547f00), lVar1 != 0)) &&
     ((func_0x000190108fb0(), lVar1 == unaff_x20 &&
      (lVar1 = func_0x000190109d90(unaff_x20 + lRam00000001eb4faba8), lVar1 != 0)))) {
    func_0x00019001fc20();
    lVar2 = func_0x000190108ff0();
    func_0x000190108fb0(lVar1);
    if (lVar2 != 0) {
      func_0x000190108f40(auStack_c0 + 0x80,0x1f59094f2);
      func_0x000190109d60(0x1eb547f00,0);
      f008();
      func_0x0001900270d0(lVar2);
      func_0x000190108fb0(lVar2);
    }
  }
  return;
}

