
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018a6007ac: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018a6007b0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopover__setContentView_size_canAnimate___18a6004e4
               (double param_1,double param_2,double param_3,double param_4,long param_5,
               undefined8 param_6,long param_7,int param_8)

{
  code *pcVar1;
  int iVar2;
  ulong uVar3;
  long lVar4;
  long lVar5;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long lVar6;
  ulong unaff_x30;
  double dVar7;
  undefined8 uVar8;
  double dVar9;
  double dVar10;
  double dVar11;
  double dVar12;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined *puStack_138;
  undefined *puStack_130;
  long lStack_128;
  long lStack_120;
  long lStack_118;
  undefined8 uStack_110;
  double dStack_108;
  double dStack_100;
  double dStack_f8;
  undefined8 uStack_f0;
  double dStack_e8;
  double dStack_e0;
  double dStack_d8;
  long lStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined *puStack_b8;
  undefined *puStack_b0;
  long lStack_a8;
  long lStack_a0;
  long lStack_98;
  double dStack_90;
  double dStack_88;
  
  dVar9 = param_2;
  func_0x000190108f20();
  func_0x000190108d00();
  lVar6 = *(long *)(param_5 + __OBJC_IVAR___NSPopover__visualRepresentation);
  if (param_8 == 0) {
    if (lVar6 != 0) goto LAB_18a6005f0;
  }
  else if (lVar6 != 0) {
    if ((((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags) & 1) != 0) &&
        (uVar3 = func_0x0001900605a0(lVar6), param_7 != 0)) && ((uVar3 & 1) != 0)) {
      dVar7 = (double)func_0x00019004a2f0(param_5);
      dVar10 = dVar9;
      lVar4 = func_0x00019004a410(lVar6);
      if (param_7 == lVar4) {
        dVar10 = dVar9;
        param_3 = param_1;
        param_4 = param_2;
        uVar3 = func_0x000190104e20(dVar7);
        if ((uVar3 & 1) != 0) {
          return;
        }
      }
      lVar5 = func_0x000190042570(param_5);
      uVar8 = func_0x000190054710(lVar6);
      lStack_d0 = 0;
      dVar11 = param_3;
      dVar12 = param_4;
      if ((param_1 == dVar7) && (param_2 == dVar9)) {
        uStack_110 = uVar8;
        param_2 = dVar10;
        lStack_d0 = lVar5;
      }
      else {
        uStack_110 = func_0x00019000d0c0(param_1,param_5,extraout_x1,&lStack_d0);
        if (lStack_d0 != lVar5) {
          func_0x000190073600(param_5,extraout_x1_00,0xffffffffffffffff);
        }
      }
      if (param_7 == lVar4) {
        halt_baddata();
      }
      uStack_148 = uRam00000001e01cbd48;
      uStack_140 = _UNK_18b807bd0;
      puStack_138 = &___45__NSPopover__setContentView_size_canAnimate___block_invoke_148;
      puStack_130 = &___block_descriptor_120_e8_32o40o48o_e5_v8__0l;
      lStack_128 = lVar4;
      lStack_120 = lVar6;
      lStack_118 = param_7;
      dStack_108 = param_2;
      dStack_100 = dVar11;
      dStack_f8 = dVar12;
      uStack_f0 = uVar8;
      dStack_e8 = dVar10;
      dStack_e0 = param_3;
      dStack_d8 = param_4;
      func_0x00018a447f8c(&uStack_148);
      halt_baddata();
    }
LAB_18a6005f0:
    lVar4 = func_0x00019004a410(lVar6);
    if (param_7 == lVar4) {
      func_0x00019004a2f0(param_5);
      iVar2 = func_0x000190104e20();
      if ((iVar2 != 0) && ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 5 & 1) == 0))
      {
        return;
      }
    }
    uStack_c8 = uRam00000001e01cbd48;
    uStack_c0 = _UNK_18b807bd0;
    puStack_b8 = &___45__NSPopover__setContentView_size_canAnimate___block_invoke;
    puStack_b0 = &___block_descriptor_72_e8_32o40o48o_e5_v8__0l;
    lStack_a8 = param_7;
    lStack_a0 = lVar6;
    lStack_98 = param_5;
    dStack_90 = param_1;
    dStack_88 = param_2;
    func_0x00018a447f8c(&uStack_c8);
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a6006ec);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

