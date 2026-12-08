
void g054(void)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  long unaff_x20;
  undefined8 uStack_58;
  undefined1 auStack_50 [24];
  long lStack_38;
  
  lVar2 = func_0x000190109d90(unaff_x20 + lRam00000001eb505ac8);
  if (lVar2 != 0) {
    func_0x0001900f6710(auStack_50);
    if (lStack_38 == 0) {
      func_0x00018b247140(auStack_50);
      uVar3 = 0;
    }
    else {
      uVar3 = func_0x00018b234330(0,0x1eb505ad0,0x1e078fd70);
      iVar1 = func_0x000190109810(&uStack_58,auStack_50,lRam00000001e01e9b88 + 8,uVar3,6);
      if (iVar1 == 0) {
        uStack_58 = 0;
      }
      uVar3 = uStack_58;
    }
    func_0x00018b606cd0(uVar3);
    func_0x000190108fb0(lVar2);
    func_0x000190108fb0(uVar3);
  }
  return;
}

