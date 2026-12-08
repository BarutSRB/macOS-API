
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b4ed8ec: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ed9f0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edb14: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edb54: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edb64: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edba4: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edb8c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edb9c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4edaac: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4eda44: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4eda54: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4eda34: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b4eda58) */
/* WARNING: Removing unreachable block (ram,0x00018b4eda48) */
/* WARNING: Removing unreachable block (ram,0x00018b4edba0) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb90) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb68) */
/* WARNING: Removing unreachable block (ram,0x00018b4edba4) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb58) */
/* WARNING: Removing unreachable block (ram,0x00018b4ed9f4) */
/* WARNING: Removing unreachable block (ram,0x00018b4edab0) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb18) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb78) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb2c) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb80) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb8c) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb48) */
/* WARNING: Removing unreachable block (ram,0x00018b4edacc) */
/* WARNING: Removing unreachable block (ram,0x00018b4edae8) */
/* WARNING: Removing unreachable block (ram,0x00018b4edbec) */
/* WARNING: Removing unreachable block (ram,0x00018b4edaf8) */
/* WARNING: Removing unreachable block (ram,0x00018b4edbf0) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb00) */
/* WARNING: Removing unreachable block (ram,0x00018b4edb10) */
/* WARNING: Removing unreachable block (ram,0x00018b4ed8f0) */
/* WARNING: Removing unreachable block (ram,0x00018b4edbcc) */
/* WARNING: Removing unreachable block (ram,0x00018b4ed950) */
/* WARNING: Removing unreachable block (ram,0x00018b4eda90) */
/* WARNING: Removing unreachable block (ram,0x00018b4ed9a4) */
/* WARNING: Removing unreachable block (ram,0x00018b4eda38) */
/* WARNING: Removing unreachable block (ram,0x00018b4ed624) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __s6AppKit27NSStoplightZoomUIControllerCfD_anon22_18b4ed5c8(void)

{
  long lVar1;
  code *pcVar2;
  long lVar3;
  undefined8 uVar4;
  long lVar5;
  undefined8 uVar6;
  ulong uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long unaff_x20;
  ulong unaff_x30;
  undefined1 auVar10 [16];
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined *puStack_90;
  undefined *puStack_88;
  undefined *puStack_80;
  long lStack_78;
  
  lVar3 = func_0x0001900f9560(0);
  (*pcRam00000001e2111118)(*(undefined8 *)(*(long *)(lVar3 + -8) + 0x40));
  if (*(long *)(unaff_x20 + lRam00000001eb4c8470) == 0) {
    return;
  }
  uVar4 = func_0x000190108f20();
  func_0x000190068430();
  auVar10 = func_0x000190108f50();
  lVar3 = auVar10._0_8_;
  if (lVar3 != 0) {
    func_0x0001900855a0(lVar3,auVar10._8_8_,2);
    lVar5 = func_0x000190108f50();
    if (lVar5 != 0) {
      if (*(long *)(unaff_x20 + lRam00000001eb4c8468) == 0) {
                    /* WARNING: Does not return */
        pcVar2 = (code *)SoftwareBreakpoint(1,0x18b4edbf8);
        (*pcVar2)();
      }
      if (*(long *)(*(long *)(unaff_x20 + lRam00000001eb4c8468) + lRam00000001eb4c84f0) == 0) {
        func_0x000190108f10(uVar4);
        halt_baddata();
      }
      uVar6 = func_0x000190108f20();
      uVar7 = func_0x00019005eb50(lVar5);
      if ((uVar7 & 1) == 0) {
        halt_baddata();
      }
      lStack_78 = func_0x000190109580(&UNK_1e2828ba0,0x30,7);
      *(undefined8 *)(lStack_78 + 0x10) = uVar6;
      *(undefined8 *)(lStack_78 + 0x18) = uVar4;
      *(long *)(lStack_78 + 0x20) = lVar3;
      *(long *)(lStack_78 + 0x28) = lVar5;
      uVar9 = _UNK_18b7dfb60;
      puStack_80 = &DAT_18b4f1674;
      uStack_a0 = uRam00000001e01cbd48;
      uStack_98 = _UNK_18b7dfb60;
      puStack_90 = &DAT_18b35eedc;
      puStack_88 = &_block_descriptor;
      uVar8 = func_0x000190107030(&uStack_a0);
      lVar1 = lStack_78;
      func_0x000190108f20(uVar4);
      uVar4 = func_0x000190108f20(uVar6);
      uVar6 = func_0x000190108f20(lVar3);
      func_0x000190108f20(lVar5);
      func_0x000190109b00(lVar1);
      func_0x000190021bc0(uVar4,extraout_x1,1,uVar8);
      uVar4 = func_0x000190108f50();
      func_0x000190107060(uVar8);
      lVar3 = *(long *)(unaff_x20 + lRam00000001eb4c84c8);
      *(undefined8 *)(unaff_x20 + lRam00000001eb4c84c8) = uVar4;
      if (lVar3 != 0) {
        func_0x000190109c40(uVar4);
        func_0x00019005d9d0(lVar3);
        func_0x000190109c20(uVar4);
        func_0x000190109c20(lVar3);
      }
      func_0x000190108ef0(uRam00000001e0171cf0);
      func_0x00019004d010();
      uVar8 = func_0x000190108f50();
      uVar4 = __NSThemeZoomWidgetMenuDidDismissNotification;
      func_0x00019003da80(uVar6);
      uVar6 = func_0x000190108f50();
      lVar3 = func_0x000190109580(&UNK_1e2828bf0,0x18,7);
      func_0x000190109cd0(lVar3 + 0x10);
      puStack_80 = &DAT_18b4f16d4;
      uStack_a0 = uRam00000001e01cbd48;
      uStack_98 = uVar9;
      puStack_90 = &DAT_18b4770e8;
      puStack_88 = &_block_descriptor_5;
      lStack_78 = lVar3;
      uVar9 = func_0x000190107030(&uStack_a0);
      func_0x000190109b00(lStack_78);
      func_0x000190040c10(uVar8,extraout_x1_00,uVar4,uVar6,0,uVar9);
      func_0x000190108f50();
      func_0x000190107060(uVar9);
      halt_baddata();
    }
    func_0x000190108f10(uVar4);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b4eda8c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

