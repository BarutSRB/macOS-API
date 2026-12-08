
/* WARNING: Removing unreachable block (ram,0x00018b607650) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void g075(void)

{
  code *pcVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  long lVar7;
  long extraout_x8;
  long extraout_x8_00;
  ulong uVar8;
  long lVar9;
  undefined1 *puVar10;
  ulong uVar11;
  ulong uVar12;
  undefined1 auStack_e0 [128];
  
  lVar2 = func_0x0001900fbf30(0);
  lVar7 = *(long *)(lVar2 + -8);
  (*pcRam00000001e212bf60)(*(undefined8 *)(lVar7 + 0x40));
  puVar10 = auStack_e0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  lVar3 = func_0x00018b229eac(0x1eb4fbba0,&UNK_18b8064f0);
  (*pcRam00000001e212bf60)(*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar9 = (long)puVar10 - extraout_x8_00;
  func_0x00018b0aab2c();
  lVar3 = func_0x000190108ff0();
  if (lVar3 != 0) {
    uVar4 = func_0x000190109a20();
    func_0x0001900fbf10(puVar10);
    uVar8 = *(ulong *)(lVar7 + 0x48);
    uVar12 = (ulong)*(byte *)(lVar7 + 0x50);
    uVar11 = uVar12 + 0x20 & (uVar12 ^ 0xffffffffffffffff);
    if (CARRY8(uVar11,uVar8)) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(1,0x18b607808);
      (*pcVar1)();
    }
    uVar5 = func_0x00018b229eac(0x1eb4fbbb0,&UNK_18b801028);
    lVar6 = func_0x000190109620(uVar5,uVar11 + uVar8,uVar12 | 7);
    uVar5 = _UNK_18b826430;
    *(undefined8 *)(lVar6 + 0x18) = _UNK_18b826438;
    *(undefined8 *)(lVar6 + 0x10) = uVar5;
    (**(code **)(lVar7 + 0x10))(lVar6 + uVar11,puVar10,lVar2);
    func_0x0001900fc0e0(lVar9,lVar6);
    (**(code **)(lVar7 + 8))(puVar10,lVar2);
    lVar2 = func_0x0001900fc0f0(0);
    (**(code **)(*(long *)(lVar2 + -8) + 0x38))(lVar9,0,1,lVar2);
    func_0x0001900fd0d0(lVar9,uVar4);
    func_0x000190109cd0(lVar3);
  }
  return;
}

