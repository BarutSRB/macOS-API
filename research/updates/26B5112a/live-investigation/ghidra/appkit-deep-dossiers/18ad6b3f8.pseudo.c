
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18ad6b3f8(long param_1,long param_2)

{
  long lVar1;
  undefined *puVar2;
  long lVar3;
  
  if (param_1 != 0) {
    func_0x00019010cec0(*(undefined8 *)
                         (*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8));
    lVar1 = param_2;
    func_0x00019010ced0();
    lVar3 = (long)iRam00000001eb4268d8;
    *(long *)(*(long *)(param_1 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8) = lVar1;
    func_0x00019010cec0(*(undefined8 *)(param_1 + lVar3));
    if (param_2 == 0) {
      puVar2 = (undefined *)0x0;
    }
    else {
      puVar2 = &_OBJC_CLASS____NSWMWindowTilingStateController;
      func_0x00019010cc70();
      func_0x00019005c4f0();
    }
    *(undefined **)(param_1 + iRam00000001eb4268d8) = puVar2;
  }
  return;
}

