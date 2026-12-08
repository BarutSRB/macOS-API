
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1 *
__WMWindowTransactionAction__createWindowPropertySnapshotForWindow_properties__
          (undefined8 param_1,undefined8 param_2,undefined1 *param_3,undefined1 *param_4,
          undefined8 param_5,undefined8 param_6)

{
  code *pcVar1;
  undefined1 *puVar2;
  long lVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined1 **ppuVar9;
  undefined8 uVar10;
  uint uVar11;
  undefined4 uVar12;
  long lVar13;
  undefined1 *unaff_x21;
  undefined1 *unaff_x23;
  undefined8 unaff_x24;
  undefined8 uVar14;
  ulong unaff_x30;
  undefined1 *puStack_260;
  undefined1 *puStack_258;
  undefined8 uStack_250;
  undefined1 *puStack_248;
  undefined1 *puStack_240;
  undefined1 *puStack_238;
  long lStack_230;
  undefined1 *puStack_228;
  undefined1 *puStack_220;
  code *pcStack_218;
  long local_208;
  undefined1 *local_200;
  undefined1 *local_1f8;
  undefined8 local_1f0;
  long lStack_1e8;
  long *local_1e0;
  undefined8 uStack_1d8;
  undefined8 local_1d0;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  undefined8 local_1b0;
  long lStack_1a8;
  long *local_1a0;
  undefined8 uStack_198;
  undefined8 local_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined1 auStack_170 [128];
  undefined1 auStack_f0 [128];
  long local_70;
  
  local_70 = *_DAT_1e01c88a8;
  puVar6 = param_4;
  func_0x00019010ced0();
  lVar13 = DAT_1e0887e98;
  func_0x00019010cc70();
  puVar2 = param_3;
  func_0x00019008e9f0();
  func_0x00019010cd00();
  lVar3 = lVar13;
  func_0x00019005c580();
  func_0x00019010cec0(puVar2);
  puVar4 = param_4;
  func_0x0001900cfdf0(lVar3);
  uVar11 = (uint)param_4;
  if (((ulong)param_4 & 1) != 0) {
    puVar2 = param_3;
    func_0x000190088d80();
    func_0x00019010cd00();
    puVar4 = puVar2;
    func_0x00019007fd80(lVar3);
    func_0x00019010cec0(puVar2);
  }
  if ((uVar11 >> 1 & 1) != 0) {
    func_0x000190054430(param_3);
    func_0x000190077b50(lVar3);
  }
  if ((uVar11 >> 3 & 1) != 0) {
    puVar4 = param_3;
    func_0x00019008ea50();
    func_0x000190081600(lVar3);
  }
  if ((uVar11 >> 0xc & 1) != 0) {
    puVar2 = param_3;
    func_0x000190068ea0();
    func_0x00019010cd00();
    puVar4 = puVar2;
    func_0x00019007bcd0(lVar3);
    func_0x00019010cec0(puVar2);
  }
  if ((uVar11 >> 0xd & 1) != 0) {
    puVar4 = param_3;
    func_0x000190085f90();
    func_0x00019007f100(lVar3);
  }
  if ((uVar11 >> 0xe & 1) != 0) {
    puVar4 = param_3;
    func_0x0001900cf980();
    func_0x000190077bf0(lVar3);
  }
  if ((uVar11 >> 0x1e & 1) != 0) {
    puVar4 = param_3;
    func_0x0001900cf940();
    func_0x0001900765f0(lVar3);
  }
  puVar5 = _DAT_1e015f9f8;
  if ((uVar11 >> 0xf & 1) != 0) {
    puVar2 = param_3;
    func_0x0001900cfe20();
    func_0x00019010cd00();
    puVar4 = puVar2;
    func_0x00019007e230(lVar3);
    func_0x00019010cec0(puVar2);
    puVar5 = _DAT_1e015f9f8;
  }
  _DAT_1e015f9f8 = puVar5;
  if ((uVar11 >> 0x12 & 1) != 0) {
    local_1f8 = param_4;
    func_0x00019010cc70();
    puVar6 = param_3;
    func_0x0001900cf930(param_3);
    func_0x00019010cd00();
    func_0x00019004b460();
    func_0x000190059140();
    func_0x00019010cec0(puVar6);
    uStack_188 = 0;
    local_190 = 0;
    uStack_178 = 0;
    uStack_180 = 0;
    lStack_1a8 = 0;
    local_1b0 = 0;
    uStack_198 = 0;
    local_1a0 = (long *)0x0;
    unaff_x23 = param_3;
    func_0x0001900cf930();
    func_0x00019010cd00();
    puVar6 = auStack_f0;
    param_5 = 0x10;
    puVar4 = unaff_x23;
    func_0x00019004b470();
    if (puVar4 != (undefined1 *)0x0) {
      lVar13 = *local_1a0;
      do {
        unaff_x21 = (undefined1 *)0x0;
        do {
          if (*local_1a0 != lVar13) {
            func_0x00019010cd70(unaff_x23);
          }
          uVar10 = *(undefined8 *)(lStack_1a8 + (long)unaff_x21 * 8);
          uVar7 = DAT_1e0887ea8;
          func_0x00019010cc90(DAT_1e0887ea8);
          func_0x0001900575a0(uVar10);
          func_0x0001900789e0(uVar7);
          func_0x000190060f60(uVar10);
          func_0x000190079b90(uVar7);
          func_0x0001900408e0(puVar5);
          func_0x00019010cec0(uVar7);
          unaff_x21 = unaff_x21 + 1;
          puVar4 = puVar4 + -1;
        } while (puVar4 != (undefined1 *)0x0);
        puVar6 = auStack_f0;
        param_5 = 0x10;
        puVar4 = unaff_x23;
        func_0x00019004b470();
        unaff_x24 = 0;
      } while (puVar4 != (undefined1 *)0x0);
    }
    func_0x00019010cec0(unaff_x23);
    puVar4 = puVar5;
    func_0x000190076340(lVar3);
    func_0x00019010cec0(puVar5);
    uVar11 = (uint)local_1f8;
    puVar2 = puVar5;
    param_4 = local_1f8;
  }
  local_1f8 = param_4;
  if ((uVar11 >> 0x16 & 1) != 0) {
    func_0x00019004b360(param_3);
    func_0x000190075850(lVar3);
  }
  uVar11 = (uint)param_4;
  if ((int)uVar11 < 0) {
    puVar2 = param_3;
    func_0x00019004b350();
    func_0x00019010cd00();
    puVar4 = puVar2;
    func_0x000190075840(lVar3);
    func_0x00019010cec0(puVar2);
  }
  if (((ulong)param_4 >> 0x20 & 1) != 0) {
    puVar2 = param_3;
    func_0x00019008e7f0();
    func_0x00019010cd00();
    puVar4 = puVar2;
    func_0x000190081590(lVar3);
    func_0x00019010cec0(puVar2);
  }
  puVar5 = _DAT_1e015f9f8;
  if ((uVar11 >> 0x17 & 1) != 0) {
    func_0x0001900454b0(param_3);
    func_0x0001900cfd30(lVar3);
    puVar5 = _DAT_1e015f9f8;
  }
  _DAT_1e015f9f8 = puVar5;
  if ((uVar11 >> 4 & 1) != 0) {
    local_208 = lVar3;
    func_0x00019010cc70();
    puVar6 = param_3;
    func_0x000190047640(param_3);
    func_0x00019010cd00();
    func_0x00019004b460();
    func_0x000190059140();
    func_0x00019010cec0(puVar6);
    uStack_1c8 = 0;
    local_1d0 = 0;
    uStack_1b8 = 0;
    uStack_1c0 = 0;
    lStack_1e8 = 0;
    local_1f0 = 0;
    uStack_1d8 = 0;
    local_1e0 = (long *)0x0;
    local_200 = param_3;
    func_0x000190047640();
    func_0x00019010cd00();
    puVar6 = auStack_170;
    param_5 = 0x10;
    puVar4 = param_3;
    func_0x00019004b470();
    if (puVar4 != (undefined1 *)0x0) {
      lVar13 = *local_1e0;
      do {
        unaff_x21 = (undefined1 *)0x0;
        do {
          if (*local_1e0 != lVar13) {
            func_0x00019010cd70(param_3);
          }
          uVar14 = *(undefined8 *)(lStack_1e8 + (long)unaff_x21 * 8);
          uVar7 = DAT_1e0887ea0;
          func_0x00019010cc90(DAT_1e0887ea0);
          uVar10 = uVar14;
          func_0x000190047630(uVar14);
          func_0x00019010cd00();
          uVar8 = uVar10;
          func_0x00019008e9f0();
          func_0x00019010cd00();
          func_0x0001900cfe10(uVar7);
          func_0x00019010cec0(uVar8);
          func_0x00019010cec0(uVar10);
          func_0x000190069770(uVar14);
          func_0x0001900cfdc0(uVar7);
          func_0x0001900408e0(puVar5);
          func_0x00019010cec0(uVar7);
          unaff_x21 = unaff_x21 + 1;
          puVar4 = puVar4 + -1;
        } while (puVar4 != (undefined1 *)0x0);
        puVar6 = auStack_170;
        param_5 = 0x10;
        puVar4 = param_3;
        func_0x00019004b470();
        unaff_x24 = 0;
      } while (puVar4 != (undefined1 *)0x0);
    }
    func_0x00019010cec0(param_3);
    unaff_x23 = _DAT_1e015f938;
    func_0x000190043480();
    func_0x00019010cd00();
    lVar3 = local_208;
    puVar4 = unaff_x23;
    func_0x000190074c10(local_208);
    func_0x00019010cec0(unaff_x23);
    func_0x00019010cec0(puVar5);
    uVar11 = (uint)local_1f8;
    puVar2 = puVar5;
    param_3 = local_200;
    param_4 = local_1f8;
  }
  if ((uVar11 >> 6 & 1) != 0) {
    puVar4 = param_3;
    func_0x000190047140();
    func_0x0001900744f0(lVar3);
  }
  uVar12 = SUB84(param_4,0);
  if (((uint)uVar12 >> 7 & 1) != 0) {
    puVar4 = param_3;
    func_0x00019008a880();
    func_0x000190080790(lVar3);
  }
  if (((uint)uVar12 >> 9 & 1) != 0) {
    puVar4 = param_3;
    func_0x00019006a6c0();
    func_0x00019007c480(lVar3);
  }
  if (((uint)uVar12 >> 0x14 & 1) != 0) {
    func_0x00019008ae60(param_3);
    func_0x000190080930(lVar3);
  }
  if (((uint)uVar12 >> 0x19 & 1) != 0) {
    puVar4 = param_3;
    func_0x000190086010();
    func_0x00019007f130(lVar3);
  }
  if (((uint)uVar12 >> 0x1a & 1) != 0) {
    puVar4 = param_3;
    func_0x0001900cf960();
    func_0x0001900773b0(lVar3);
  }
  if (((uint)uVar12 >> 0x1b & 1) != 0) {
    puVar4 = param_3;
    func_0x0001900cf9a0();
    func_0x000190078bc0(lVar3);
  }
  if (((uint)uVar12 >> 0x1d & 1) != 0) {
    unaff_x21 = param_3;
    func_0x0001900878f0();
    func_0x00019010cd00();
    puVar4 = unaff_x21;
    func_0x00019007f6b0(lVar3);
    func_0x00019010cec0(unaff_x21);
  }
  func_0x00019010cec0();
  if (*_DAT_1e01c88a8 != local_70) {
    func_0x0001900f9ac0();
    ppuVar9 = &puStack_260;
    pcStack_218 = 
    __WMWindowTransactionAction_initWithLifecycleActionType_window_updatedProperties_fences__;
    puVar5 = puVar6;
    uStack_250 = unaff_x24;
    puStack_248 = unaff_x23;
    puStack_240 = puVar2;
    puStack_238 = unaff_x21;
    lStack_230 = lVar13;
    puStack_228 = param_4;
    puStack_220 = &stack0xfffffffffffffff0;
    func_0x00019010ced0(puVar6);
    func_0x00019010ced0();
    puStack_258 = &DAT_1000006d944a58;
    puStack_260 = param_3;
    func_0x00019010ce50(&puStack_260,0x1f520c230);
    if (ppuVar9 != (undefined1 **)0x0) {
      *(undefined1 **)((long)ppuVar9 + 8) = puVar4;
      func_0x00019010cf70((undefined1 *)((long)ppuVar9 + 0x10),puVar6);
      *(undefined8 *)((long)ppuVar9 + 0x30) = param_5;
      uVar7 = param_6;
      func_0x00019004afc0();
      uVar10 = *(undefined8 *)((long)ppuVar9 + 0x28);
      *(undefined8 *)((long)ppuVar9 + 0x28) = uVar7;
      func_0x00019010cec0(uVar10);
      *(undefined8 *)((long)ppuVar9 + 0x20) = 0;
      uVar7 = DAT_1e0887eb0;
      func_0x0001900cf6d0();
      func_0x00019010cd00();
      uVar10 = *(undefined8 *)((long)ppuVar9 + 0x88);
      *(undefined8 *)((long)ppuVar9 + 0x88) = uVar7;
      func_0x00019010cec0(uVar10);
    }
    func_0x00019010cec0(param_6);
    func_0x00019010cec0(puVar5);
    return (undefined1 *)ppuVar9;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee3d6c0);
  (*pcVar1)();
}

