
bool f013(void)

{
  long lVar1;
  long lVar2;
  
  lVar2 = lRam00000001eb4fac20;
  lVar1 = func_0x000190108fc0();
  if (lVar2 != -1) {
    func_0x000190109b70(0x1eb4fac20,&DAT_18b272344);
  }
  lVar2 = func_0x000190109d90(0x1eb547f00);
  func_0x000190108fb0(lVar1);
  if (lVar2 != 0) {
    func_0x000190108fb0(lVar2);
  }
  return lVar2 != 0 && lVar2 == lVar1;
}

