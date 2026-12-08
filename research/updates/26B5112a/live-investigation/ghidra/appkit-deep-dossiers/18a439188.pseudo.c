
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18a439188(double param_1,ulong param_2,undefined8 param_3,int param_4)

{
  code *pcVar1;
  ulong uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long lVar6;
  ulong unaff_x30;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined *puStack_80;
  undefined *puStack_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined *puStack_58;
  undefined *puStack_50;
  undefined1 *puStack_48;
  
  if (param_4 == 0) {
    uVar2 = param_2;
    func_0x000190020ce0();
    if ((int)uVar2 != 0) {
      lVar6 = (long)__OBJC_IVAR___NSWindow__auxiliaryStorage;
      lVar5 = *(long *)(param_2 + lVar6);
      if (((lVar5 != 0) && (-1 < *(char *)(lVar5 + 0xfc))) &&
         (uVar2 = param_2, func_0x00019001afd0(), (uVar2 & 1) == 0)) {
        uVar3 = uRam00000001e016e148;
        func_0x00019008cf50();
        lVar5 = *(long *)(param_2 + lVar6);
        *(ulong *)(lVar5 + 0xf8) = *(ulong *)(lVar5 + 0xf8) | 0x8000000000;
        uVar4 = _UNK_18b7e86d8;
        uStack_90 = uRam00000001e01c8888;
        uStack_88 = _UNK_18b7e86d8;
        puStack_80 = &___52__NSWindow_NSFullScreen___refreshTilingConstraints___block_invoke;
        puStack_78 = &___block_descriptor_40_e8_32o_e5_v8__0l;
        uStack_70 = uVar3;
        func_0x000190102dd0();
        uStack_68 = uRam00000001e01c8888;
        uStack_60 = uVar4;
        puStack_58 = &____NSMainRunLoopPerformBlockInModesAfterDelay_block_invoke;
        puStack_50 = &___block_descriptor_40_e8_32b_e27_v16__0____CFRunLoopTimer__8l;
        uVar4 = 0;
        puStack_48 = (undefined1 *)&uStack_90;
        func_0x000190103730(param_1 + 0.25,0,0,0,0,&uStack_68);
        func_0x000190103640();
        func_0x000190103600();
        func_0x0001900f8370(uVar4);
      }
    }
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a4391d4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

