
void g062(void)

{
  long lVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  ulong uVar5;
  long unaff_x20;
  undefined1 auStack_48 [24];
  
  lVar3 = *(long *)(unaff_x20 + 0x10);
  lVar1 = *(long *)(unaff_x20 + 0x18);
  func_0x000190109680(lVar3 + 0x10,auStack_48,0,0);
  lVar3 = func_0x000190109d90(lVar3 + 0x10);
  if (lVar3 == 0) {
    return;
  }
  if (*(long *)(lVar3 + lRam00000001eb505aa8) == 0) {
    if (lVar1 != 0) goto code_r0x00018b6070d4;
  }
  else if (*(long *)(lVar3 + lRam00000001eb505aa8) != lVar1) goto code_r0x00018b6070d4;
  lVar4 = (**(code **)(lVar3 + lRam00000001eb505a98))();
  if (lVar4 != 0) {
    uVar5 = func_0x00019005f750();
    func_0x000190108fb0(lVar4);
    if ((uVar5 & 1) != 0) {
      if ((lVar1 != 0) && (iVar2 = func_0x000190060210(lVar1), iVar2 != 0)) {
        func_0x000190048150(lVar1);
      }
      goto code_r0x00018b6070d4;
    }
  }
  func_0x00018b60696c(1);
code_r0x00018b6070d4:
  func_0x000190108fb0(lVar3);
  return;
}

