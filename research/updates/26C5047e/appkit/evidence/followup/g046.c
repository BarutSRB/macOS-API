
void g046(void)

{
  ulong uVar1;
  code *pcVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  undefined8 uVar6;
  long unaff_x20;
  ulong uVar7;
  long lVar8;
  long lVar9;
  undefined1 auVar10 [16];
  undefined1 auStack_a8 [32];
  undefined1 auStack_88 [32];
  long lStack_68;
  
  if ((*(byte *)(unaff_x20 + 0x38) & 1) == 0) {
    *(undefined1 *)(unaff_x20 + 0x38) = 1;
    uVar3 = *(undefined8 *)(unaff_x20 + 0x30);
    func_0x000190066bf0();
    lVar4 = func_0x000190108ff0();
    if (lVar4 != 0) {
      func_0x000190065c90(lVar4);
      lVar5 = func_0x000190108ff0();
      while (lVar5 != 0) {
        func_0x0001900fd5a0(auStack_a8);
        func_0x000190109cd0(lVar5);
        func_0x00018b235058(auStack_a8,auStack_88);
        func_0x00018b235058(auStack_88,auStack_a8);
        uVar6 = func_0x00018b229eac(0x1eb4fad78,&UNK_18b7feca0);
        func_0x000190109810(&lStack_68,auStack_a8,lRam00000001e01e9b88 + 8,uVar6,7);
        lVar5 = lStack_68;
        if (lStack_68 == 0) goto LAB_18b275254;
        uVar7 = *(ulong *)(lStack_68 + 0x10);
        if (uVar7 >> 0x3e == 0) {
          lVar8 = *(long *)((uVar7 & 0xffffffffffffff8) + 0x10);
        }
        else {
          uVar1 = uVar7 & 0xffffffffffffff8;
          if (0x7fffffffffffffff < uVar7) {
            uVar1 = uVar7;
          }
          lVar8 = func_0x0001900fdc30(uVar1);
        }
        if (lVar8 != 0) {
          if (lVar8 < 1) {
                    /* WARNING: Does not return */
            pcVar2 = (code *)SoftwareBreakpoint(1,0x18b275288);
            (*pcVar2)();
          }
          lVar9 = 0;
          do {
            if ((uVar7 & 0xc000000000000001) == 0) {
              uVar6 = func_0x000190108fc0(*(undefined8 *)(uVar7 + 0x20 + lVar9 * 8));
            }
            else {
              uVar6 = func_0x0001900fd920(lVar9,uVar7);
            }
            lVar9 = lVar9 + 1;
            func_0x00019008dbf0();
            auVar10 = func_0x000190108ff0();
            func_0x00019006db60(auVar10._0_8_,auVar10._8_8_,uVar6);
            func_0x000190108fb0(auVar10._0_8_);
            func_0x000190108fb0(uVar6);
          } while (lVar8 != lVar9);
        }
        func_0x000190109ba0(lVar5);
        func_0x000190065c90(lVar4);
        lVar5 = func_0x000190108ff0();
      }
    }
    lStack_68 = 0;
LAB_18b275254:
    func_0x000190108fb0(lVar4);
    func_0x00019006d610(uVar3);
  }
  return;
}

