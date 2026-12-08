
void g052(ulong param_1)

{
  char cVar1;
  code *pcVar2;
  long lVar3;
  undefined8 uVar4;
  long lVar5;
  undefined8 extraout_x1;
  long unaff_x20;
  undefined1 auStack_48 [24];
  
  if (*(char *)(unaff_x20 + 0x20) == '\x01') {
    *(undefined1 *)(unaff_x20 + 0x20) = 0;
    lVar3 = func_0x000190109d90(unaff_x20 + 0x10);
    if (lVar3 != 0) {
      if ((param_1 & 1) == 0) {
        func_0x000190108fb0();
      }
      else {
        func_0x000190109680(lVar3 + lRam00000001eb4fad90,auStack_48,0x21,0);
        uVar4 = func_0x00018b30dfbc();
        func_0x0001901098d0(auStack_48);
        func_0x000190108fb0(lVar3);
        func_0x000190109ba0(uVar4);
      }
    }
    lVar3 = func_0x000190109d90(unaff_x20 + 0x18);
    if (lVar3 != 0) {
      func_0x000190109680(lVar3 + lRam00000001eb4fade0,auStack_48,0x21,0);
      uVar4 = func_0x00018b30dfbc();
      func_0x0001901098d0(auStack_48);
      func_0x000190109ba0(uVar4);
      func_0x00019008c140(lVar3);
      lVar5 = func_0x000190109d90(unaff_x20 + 0x10);
      if ((lVar5 != 0) &&
         (cVar1 = *(char *)(lVar5 + lRam00000001eb4fad98), func_0x000190108fb0(), cVar1 == '\x01'))
      {
        if (SBORROW8(*(long *)(lVar3 + lRam00000001eb4fade8),1)) {
                    /* WARNING: Does not return */
          pcVar2 = (code *)SoftwareBreakpoint(1,0x18b27550c);
          (*pcVar2)();
        }
        *(long *)(lVar3 + lRam00000001eb4fade8) = *(long *)(lVar3 + lRam00000001eb4fade8) + -1;
        func_0x00019008c130(lVar3,extraout_x1,0);
      }
      func_0x000190108fb0(lVar3);
    }
    func_0x000190109d60(unaff_x20 + 0x10,0);
    func_0x000190109d60(unaff_x20 + 0x18,0);
  }
  return;
}

