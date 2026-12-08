
long _CARenderUpdateGainMapLayerInfoCreate(uint param_1)

{
  undefined1 *puVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  ulong uVar5;
  
  if (param_1 != 0) {
    uVar5 = (ulong)param_1;
    lVar2 = func_0x0001900f5fa0(uVar5,8,0x2004093837f09);
    if (lVar2 == 0) {
      return 0;
    }
    lVar3 = func_0x0001900f5fa0(uVar5,0x30,0x1000040b3dc9b6d);
    if (lVar3 != 0) {
      lVar4 = 0;
      do {
        puVar1 = (undefined1 *)(lVar3 + lVar4 * 0x30);
        *(undefined1 **)(lVar2 + lVar4 * 8) = puVar1;
        *puVar1 = 1;
        lVar4 = lVar4 + 1;
        uVar5 = uVar5 - 1;
      } while (uVar5 != 0);
      return lVar2;
    }
    func_0x0001900f5dc0(lVar2);
  }
  return 0;
}

