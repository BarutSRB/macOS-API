
void f006(code *param_1)

{
  long lVar1;
  undefined8 uVar2;
  long extraout_x8;
  long unaff_x20;
  undefined1 *puVar3;
  undefined1 auStack_b0 [128];
  
  func_0x0001900f9580(0);
  lVar1 = func_0x00018b44b0e8(0);
  (*pcRam00000001e212bf60)(*(undefined8 *)(*(long *)(lVar1 + -8) + 0x40));
  puVar3 = auStack_b0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  (*param_1)(puVar3);
  func_0x000190062de0(*(undefined8 *)(unaff_x20 + 0x28));
  lVar1 = *(long *)(unaff_x20 + 0x18);
  if (lVar1 == 0) {
    uVar2 = func_0x00018b229eac(0x1eb4fac40,&UNK_18b7feb80);
    lVar1 = func_0x000190109620(uVar2,0x28,7);
    uVar2 = uRam00000001e01e9bb0;
    *(undefined8 *)(lVar1 + 0x10) = uRam00000001e01e9ba8;
    *(undefined8 *)(lVar1 + 0x18) = uVar2;
    *(undefined8 *)(lVar1 + 0x20) = 0;
    *(long *)(unaff_x20 + 0x18) = lVar1;
  }
  func_0x000190109bc0(lVar1);
  func_0x00018b62bbd0(puVar3);
  func_0x00018b62b064();
  func_0x000190109ba0(lVar1);
  func_0x00019008b6a0(*(undefined8 *)(unaff_x20 + 0x28));
  func_0x00018b2733d8(puVar3,&SUB_18b44b0e8);
  return;
}

