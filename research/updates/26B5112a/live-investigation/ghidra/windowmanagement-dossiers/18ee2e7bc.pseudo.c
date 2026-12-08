
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMClientWindowManager_prepareWindowTransaction__
               (long param_1,undefined8 param_2,undefined8 *param_3)

{
  code *pcVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  long lVar4;
  long lVar5;
  undefined8 *puVar6;
  undefined8 *puVar7;
  long lVar8;
  ulong uVar9;
  long lVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  long lVar13;
  undefined8 *puVar14;
  long lVar15;
  long lVar16;
  ulong unaff_x30;
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined *puStack_1a0;
  undefined *puStack_198;
  undefined8 *puStack_190;
  undefined8 *puStack_188;
  undefined8 uStack_180;
  undefined8 *puStack_178;
  undefined1 *puStack_170;
  code *pcStack_168;
  undefined8 *local_160;
  long local_158;
  undefined8 *local_150;
  long local_148;
  undefined8 local_140;
  long lStack_138;
  long *local_130;
  undefined8 uStack_128;
  undefined8 local_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined4 local_100;
  char *local_fc;
  long local_70;
  
  local_70 = *_DAT_1e01c88a8;
  func_0x00019010ced0();
  if (DAT_1ed944bf8 == -1) {
    uVar9 = _DAT_1e016df68;
    func_0x00019005f290();
    uVar12 = __MergedGlobals;
  }
  else {
    __WMClientWindowManager_performWindowTransaction___cold_1();
    uVar9 = _DAT_1e016df68;
    func_0x00019005f290();
    uVar12 = __MergedGlobals;
  }
  __MergedGlobals = uVar12;
  if (((uVar9 & 1) == 0) && (uVar11 = uVar12, func_0x0001900fa0c0(uVar12,0x11), (int)uVar11 != 0)) {
    local_100 = 0x8200102;
    local_fc = "-[WMClientWindowManager prepareWindowTransaction:]";
    func_0x0001900f9b70(&MACH_HEADER,uVar12,0x11,"%s must be called from main queue.",&local_100,0xc
                       );
  }
  if (*(char *)(param_1 + 0x2c) == '\x01') {
    func_0x0001900cf730(param_1);
  }
  puVar2 = param_3;
  local_160 = param_3;
  func_0x00019003fc10();
  func_0x00019010cd00();
  lStack_138 = 0;
  local_140 = 0;
  uStack_128 = 0;
  local_130 = (long *)0x0;
  uStack_118 = 0;
  local_120 = 0;
  uStack_108 = 0;
  uStack_110 = 0;
  puVar6 = &local_140;
  puVar3 = puVar2;
  func_0x00019004b470();
  if (puVar3 == (undefined8 *)0x0) {
    puVar14 = (undefined8 *)0x0;
  }
  else {
    puVar14 = (undefined8 *)0x0;
    lVar16 = *local_130;
    local_158 = param_1;
    local_150 = puVar2;
    local_148 = lVar16;
    do {
      lVar13 = 0;
      do {
        if (*local_130 != lVar16) {
          func_0x00019010cd70(puVar2);
        }
        lVar15 = *(long *)(lStack_138 + lVar13 * 8);
        lVar10 = lVar15;
        func_0x0001900b5830();
        if (0x1e < lVar10 - 1U) goto LAB_18ee2e910;
        param_3 = DAT_1e0887ec8;
        lVar5 = lVar15;
        lVar4 = lVar15;
        switch(lVar10) {
        default:
          func_0x00019008e680(lVar15);
          func_0x00019010cd00();
          lVar16 = lVar5;
          func_0x00019008e9f0();
          func_0x00019010cd00();
          if (*(long *)(param_1 + 0x10) == 0) {
            uVar12 = _DAT_1e015fa10;
            func_0x00019010cc90();
            uVar11 = *(undefined8 *)(param_1 + 0x10);
            *(undefined8 *)(param_1 + 0x10) = uVar12;
            func_0x00019010cec0(uVar11);
            func_0x00019007b400(*(undefined8 *)(param_1 + 0x10));
            lVar10 = *(long *)(param_1 + 0x18);
            uVar12 = _DAT_1e015fa10;
          }
          else {
            func_0x00019007b400();
            lVar10 = *(long *)(param_1 + 0x18);
            uVar12 = _DAT_1e015fa10;
          }
          _DAT_1e015fa10 = uVar12;
          if (lVar10 == 0) {
            func_0x00019010cc90();
            uVar11 = *(undefined8 *)(param_1 + 0x18);
            *(undefined8 *)(param_1 + 0x18) = uVar12;
            func_0x00019010cec0(uVar11);
          }
          lVar10 = lVar15;
          func_0x0001900845a0(lVar15);
          func_0x00019010cd00();
          func_0x00019007b400(*(undefined8 *)(param_1 + 0x18));
          func_0x00019010cec0(lVar10);
          param_3 = DAT_1e0887ec8;
          func_0x00019010cc70();
          func_0x0001900845a0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cf9e0();
          param_1 = local_158;
          func_0x00019010cec0(lVar15);
          goto LAB_18ee2ece4;
        case 2:
          func_0x00019008e680(lVar15);
          func_0x00019010cd00();
          lVar16 = lVar5;
          func_0x00019008e9f0();
          func_0x00019010cd00();
          lVar10 = *(long *)(param_1 + 0x10);
          if (lVar10 == 0) {
            uVar12 = _DAT_1e015fa10;
            func_0x00019010cc90();
            uVar11 = *(undefined8 *)(param_1 + 0x10);
            *(undefined8 *)(param_1 + 0x10) = uVar12;
            func_0x00019010cec0(uVar11);
            lVar10 = *(long *)(param_1 + 0x10);
          }
          func_0x00019007b400(lVar10);
          lVar10 = *(long *)(param_1 + 0x18);
          func_0x0001900665f0();
          func_0x00019010cd00();
          if (lVar10 == 0) {
            lVar4 = *(long *)(param_1 + 0x18);
            if (lVar4 == 0) {
              uVar12 = _DAT_1e015fa10;
              func_0x00019010cc90();
              uVar11 = *(undefined8 *)(param_1 + 0x18);
              *(undefined8 *)(param_1 + 0x18) = uVar12;
              func_0x00019010cec0(uVar11);
              lVar4 = *(long *)(param_1 + 0x18);
            }
            lVar8 = lVar15;
            func_0x0001900845a0(lVar15);
            func_0x00019010cd00();
          }
          else {
            func_0x0001900845a0(lVar15);
            func_0x00019010cd00();
            lVar8 = lVar10;
            func_0x0001900cfc70(lVar10);
            func_0x00019010cd00();
            func_0x00019010cec0(lVar4);
            lVar4 = *(long *)(param_1 + 0x18);
          }
          func_0x00019007b3d0(lVar4);
          func_0x00019010cec0(lVar8);
          param_3 = DAT_1e0887ec8;
          func_0x00019010cc70();
          lVar4 = lVar15;
          func_0x0001900845a0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cf9e0();
          func_0x00019010cec0(lVar15);
          func_0x00019010cec0(lVar4);
          func_0x00019010cec0(lVar10);
          func_0x00019010cec0(lVar16);
          param_1 = local_158;
          goto LAB_18ee2f430;
        case 3:
          func_0x00019008e680(lVar15);
          func_0x00019010cd00();
          lVar16 = lVar5;
          func_0x00019008e9f0();
          func_0x00019010cd00();
          func_0x00019006d820(*(undefined8 *)(param_1 + 0x18));
          lVar10 = *(long *)(param_1 + 0x18);
          func_0x00019004b460();
          if (lVar10 == 0) {
            uVar12 = *(undefined8 *)(param_1 + 0x18);
            *(undefined8 *)(param_1 + 0x18) = 0;
            func_0x00019010cec0(uVar12);
            func_0x00019006d820(*(undefined8 *)(param_1 + 0x10));
            lVar10 = *(long *)(param_1 + 0x10);
            func_0x00019004b460();
          }
          else {
            func_0x00019006d820(*(undefined8 *)(param_1 + 0x10));
            lVar10 = *(long *)(param_1 + 0x10);
            func_0x00019004b460();
          }
          if (lVar10 == 0) {
            uVar12 = *(undefined8 *)(param_1 + 0x10);
            *(undefined8 *)(param_1 + 0x10) = 0;
            func_0x00019010cec0(uVar12);
          }
          param_3 = DAT_1e0887ec8;
          func_0x00019010cc70();
          func_0x0001900845a0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cf9e0();
          func_0x00019010cec0(lVar15);
LAB_18ee2ece4:
          func_0x00019010cec0(lVar4);
          func_0x00019010cec0(lVar16);
LAB_18ee2f430:
          lVar16 = local_148;
          puVar2 = local_150;
          func_0x00019010cec0(lVar5);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 4:
          func_0x00019010cc70();
          func_0x0001900cfc30(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfa10();
          break;
        case 5:
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          param_3 = DAT_1e0887ec8;
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2eef4;
        case 6:
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          param_3 = DAT_1e0887ec8;
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2eef4:
          puVar6 = param_3;
          func_0x0001900cfa00();
          break;
        case 7:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2efac;
        case 8:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2efac:
          puVar6 = param_3;
          func_0x0001900cf9d0();
          func_0x00019010cec0(lVar15);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 9:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f07c;
        case 10:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2f07c:
          puVar6 = param_3;
          func_0x0001900cf9f0();
          func_0x00019010cec0(lVar15);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 0xb:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f038;
        case 0xc:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2f038:
          puVar6 = param_3;
          func_0x0001900cf9c0();
          func_0x00019010cec0(lVar15);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 0xd:
          func_0x00019010cc70();
          func_0x0001900cfcc0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfb20();
          break;
        case 0xe:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2ef68;
        case 0xf:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2ef68;
        case 0x10:
          func_0x00019010cc70();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2ef68:
          puVar6 = param_3;
          func_0x0001900cf9b0();
          func_0x00019010cec0(lVar15);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 0x11:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x000190084a20(lVar15);
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f168;
        case 0x12:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x000190084a20(lVar15);
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f168;
        case 0x13:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x000190084a20(lVar15);
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f168;
        case 0x14:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x000190084a20(lVar15);
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2f168:
          puVar6 = param_3;
          func_0x0001900cfa80();
          lVar16 = local_148;
          func_0x00019010cec0(lVar15);
          func_0x00019010cec0(lVar5);
          puVar7 = _DAT_1e015f9f8;
          goto joined_r0x00018ee2efc0;
        case 0x15:
          func_0x00019010cc70();
          func_0x0001900cfc20(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfae0();
          break;
        case 0x16:
          func_0x00019010cc70();
          func_0x0001900cfc80(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          goto LAB_18ee2f114;
        case 0x17:
          func_0x00019010cc70();
          func_0x0001900cfc80(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
LAB_18ee2f114:
          puVar6 = param_3;
          func_0x0001900cfb00();
          break;
        case 0x18:
          func_0x00019010cc70();
          func_0x0001900cfcb0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfb10();
          break;
        case 0x19:
          func_0x00019010cc70();
          func_0x0001900cf7d0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfa30();
          break;
        case 0x1a:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfa40();
          break;
        case 0x1b:
          func_0x00019010cc70();
          func_0x0001900cfcd0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfb90();
          break;
        case 0x1c:
          func_0x00019010cc70();
          func_0x0001900cfd00(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfbb0();
          break;
        case 0x1d:
          func_0x00019010cc70();
          func_0x0001900cf800(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfa50();
          break;
        case 0x1e:
          func_0x00019010cc70();
          func_0x0001900cfe70(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfbf0();
          break;
        case 0x1f:
          func_0x00019010cc70();
          func_0x00019008e9a0(lVar15);
          func_0x00019010cd00();
          func_0x0001900cf970(lVar15);
          func_0x00019010cd00();
          puVar6 = param_3;
          func_0x0001900cfba0();
        }
        func_0x00019010cec0(lVar15);
        func_0x00019010cec0(lVar5);
        puVar7 = _DAT_1e015f9f8;
joined_r0x00018ee2efc0:
        _DAT_1e015f9f8 = puVar7;
        if (puVar6 != (undefined8 *)0x0) {
          if (puVar14 == (undefined8 *)0x0) {
            func_0x00019010cc70();
            func_0x00019004b460(puVar2);
            puVar14 = puVar7;
            func_0x000190059140();
            param_3 = puVar7;
          }
          func_0x0001900408e0(puVar14);
          func_0x00019010cec0(puVar6);
        }
LAB_18ee2e910:
        lVar13 = lVar13 + 1;
        puVar3 = (undefined8 *)((long)puVar3 + -1);
      } while (puVar3 != (undefined8 *)0x0);
      puVar6 = &local_140;
      puVar3 = puVar2;
      func_0x00019004b470();
    } while (puVar3 != (undefined8 *)0x0);
  }
  puVar3 = puVar14;
  func_0x00019004b460();
  if (puVar3 == (undefined8 *)0x0) {
    uVar12 = 0;
  }
  else {
    uVar12 = DAT_1e0887ec0;
    func_0x00019010cc90();
    puVar6 = puVar14;
    func_0x000190072930();
  }
  func_0x00019010cec0(puVar2);
  func_0x00019010cec0(puVar14);
  puVar3 = local_160;
  func_0x00019010cec0();
  if (*_DAT_1e01c88a8 != local_70) {
    func_0x0001900f9ac0();
    pcStack_168 = __WMClientWindowManager_sendWindowTransaction__;
    uStack_180 = uVar12;
    puStack_178 = param_3;
    puStack_170 = &stack0xfffffffffffffff0;
    func_0x00019010ced0();
    uVar12 = puVar3[1];
    uStack_1b0 = _DAT_1e01c8888;
    uStack_1a8 = 0xc2000000;
    puStack_1a0 = &___47__WMClientWindowManager_sendWindowTransaction___block_invoke;
    puStack_198 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    puStack_190 = puVar3;
    puStack_188 = puVar6;
    func_0x00019010ced0();
    func_0x00019010c560(uVar12,&uStack_1b0);
    func_0x00019010cec0(puStack_188);
    func_0x00019010cec0(puVar6);
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee2f4d4);
  (*pcVar1)();
}

