
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b4e9ec8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4e9ee8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4e9f18: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4e9fd0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea000: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea058: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea1ac: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea250: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea2b8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea2e4: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea340: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4ea36c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b4e9f28: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b4ea2bc) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea254) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea1b0) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea1b4) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea344) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea1e0) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea258) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea2c0) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea3e4) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea2d4) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea26c) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea3bc) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea2a8) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea204) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea394) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea240) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9fd4) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9fd8) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9ff4) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9ffc) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9f1c) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9f20) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9eec) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9ef0) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9f24) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9f0c) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9ecc) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9ed0) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea2e8) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea390) */
/* WARNING: Removing unreachable block (ram,0x00018b4ea320) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __s6AppKit27NSStoplightZoomUIControllerCfD_anon5_18b4e9e54(undefined8 param_1)

{
  long lVar1;
  code *pcVar2;
  uint uVar3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  long unaff_x20;
  ulong unaff_x30;
  undefined1 auVar7 [16];
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined *puStack_80;
  undefined *puStack_78;
  undefined *puStack_70;
  long lStack_68;
  
  func_0x00019008f130();
  lVar4 = lRam00000001eb4c8470;
  if (*(long *)(unaff_x20 + lRam00000001eb4c8470) != 0) {
    func_0x000190068430();
    auVar7 = func_0x000190108f50();
    if (auVar7._0_8_ != 0) {
      func_0x0001900855a0(auVar7._0_8_,auVar7._8_8_,2);
      func_0x000190108f50();
      halt_baddata();
    }
  }
  lVar1 = lRam00000001eb4c8468;
  if (*(long *)(unaff_x20 + lRam00000001eb4c8468) == 0) {
    func_0x00018b4f1ec4(param_1);
    lVar4 = *(long *)(unaff_x20 + lVar4);
  }
  else {
    lVar4 = *(long *)(unaff_x20 + lVar4);
  }
  if (lVar4 == 0) {
    return;
  }
  uVar5 = func_0x000190108f20();
  auVar7 = func_0x0001900605a0();
  if ((auVar7._0_8_ & 1) == 0) {
    func_0x0001900855a0(param_1,auVar7._8_8_,2);
    lVar4 = func_0x000190108f50();
    if (lVar4 == 0) {
      if ((*(long *)(unaff_x20 + lVar1) != 0) &&
         (*(long *)(*(long *)(unaff_x20 + lVar1) + lRam00000001eb4c84f0) != 0)) {
        func_0x0001900470c0();
        lVar4 = func_0x000190108f50();
        if (lVar4 != 0) {
          uVar5 = func_0x000190108ef0(uRam00000001e0770b58);
          auVar7 = func_0x0001901097b0(lVar4,uVar5);
          if (auVar7._0_8_ == 0) {
            halt_baddata();
          }
          func_0x00019007c060(auVar7._0_8_,auVar7._8_8_,0);
          halt_baddata();
        }
      }
      func_0x00018b4f19b0(param_1);
      func_0x000190077f00(uVar5,extraout_x1,1,0);
      func_0x0001900403d0(param_1,extraout_x1_00,uVar5,1);
      uVar3 = func_0x0001900864a0(param_1);
      if (((uVar3 >> 0xe & 1) != 0) && (*(char *)(unaff_x20 + lRam00000001eb4c8460 + 8) == '\x01'))
      {
        uVar5 = func_0x000190108ef0(uRam00000001e076f968);
        lVar4 = func_0x000190109580(&UNK_1e2828bf0,0x18,7);
        func_0x000190109cd0(lVar4 + 0x10);
        puStack_70 = &DAT_18b4f28f8;
        uStack_90 = uRam00000001e01cbd48;
        uStack_88 = _UNK_18b7dfb60;
        puStack_80 = &DAT_18b4ed574;
        puStack_78 = &_block_descriptor_188;
        lStack_68 = lVar4;
        uVar6 = func_0x000190107030(&uStack_90);
        func_0x000190109b00(lStack_68);
        func_0x0001900282f0(uVar5,extraout_x1_01,1,1,0,uVar6);
        func_0x000190107060(uVar6);
      }
      func_0x00019003da80(param_1);
      uVar5 = func_0x000190108f50();
      __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                (0,0x1ed99be40,0x1e07705d8);
      func_0x0001900fd350(uVar5,param_1);
    }
    else {
      func_0x0001900470c0();
      func_0x000190108f50();
    }
  }
  else if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b4e9f9c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

