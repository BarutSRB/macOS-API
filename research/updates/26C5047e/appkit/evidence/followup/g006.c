
/* WARNING: Removing unreachable block (ram,0x00018b2728fc) */

void g006(void)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  undefined8 uVar5;
  long extraout_x8;
  long lVar6;
  long extraout_x8_00;
  long lVar7;
  long unaff_x20;
  undefined1 *puVar8;
  undefined1 auStack_60 [16];
  long lStack_50;
  
  lVar3 = func_0x00018b229eac(0x1eb4fac38,&UNK_18b816770);
  (*pcRam00000001e212bf60)(*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar8 = auStack_60 + -extraout_x8;
  lVar3 = func_0x00018b5a9f80(0);
  lVar6 = *(long *)(lVar3 + -8);
  (*pcRam00000001e212bf60)(*(undefined8 *)(lVar6 + 0x40));
  lVar7 = (long)puVar8 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  if (lRam00000001eb4fac20 != -1) {
    func_0x000190109b70(0x1eb4fac20,g000);
  }
  lVar4 = func_0x000190109d90(0x1eb547f00);
  if (((lVar4 == 0) || (func_0x000190108fb0(), lVar4 != unaff_x20)) &&
     (lVar4 = func_0x000190109d90(unaff_x20 + lRam00000001eb4faba8), lVar4 != 0)) {
    uVar5 = func_0x000190108fc0();
    func_0x00018b5a9c44(puVar8);
    iVar2 = (**(code **)(lVar6 + 0x30))(puVar8,1,lVar3);
    if (iVar2 == 1) {
      func_0x000190108fb0(uVar5);
      func_0x00018b22a1b8(puVar8,0x1eb4fac38,&UNK_18b816770);
    }
    else {
      f009(puVar8,lVar7);
      func_0x00018b272ab0();
      if (lRam00000001eb505060 != -1) {
        func_0x000190109b70(0x1eb505060,&DAT_18b5b701c);
      }
      uVar1 = uRam00000001eb548500;
      lStack_50 = lVar7;
      func_0x000190109bc0(uRam00000001eb548500);
      f006(f010,auStack_60);
      func_0x000190109ba0(uVar1);
      func_0x000190108fb0(uVar5);
      f011(lVar7,&SUB_18b5a9f80);
    }
  }
  return;
}

