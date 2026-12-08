
undefined8 __sSo26NSStoplightZoomInteractionC6AppKitE6activeSbvg_18b52aae8(void)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  func_0x0001900347f0();
  lVar1 = func_0x000190108f50();
  if (lVar1 == 0) {
    uVar3 = 0;
  }
  else {
    if (*(long *)(lVar1 + lRam00000001eb4c8470) == 0) {
      uVar3 = 0;
    }
    else {
      uVar2 = func_0x000190108f20(*(long *)(lVar1 + lRam00000001eb4c8470));
      uVar3 = func_0x0001900605a0();
      func_0x000190108f10(uVar2);
    }
    func_0x000190108f10(lVar1);
  }
  return uVar3;
}

