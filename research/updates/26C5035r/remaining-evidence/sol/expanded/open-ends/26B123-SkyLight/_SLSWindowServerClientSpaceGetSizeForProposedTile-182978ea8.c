
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001829792e0) */
/* WARNING: Removing unreachable block (ram,0x000182979324) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _SLSWindowServerClientSpaceGetSizeForProposedTile
                (undefined1 param_1 [16],double param_2,double param_3,double param_4,
                undefined8 param_5,undefined8 param_6,undefined8 param_7)

{
  double dVar1;
  int iVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 extraout_x1;
  undefined4 uVar6;
  undefined8 *puVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  long lVar10;
  uint uVar11;
  int iVar12;
  double dVar13;
  undefined8 extraout_d0;
  double dVar14;
  undefined1 auVar15 [16];
  undefined8 local_138;
  int local_130;
  uint local_12c;
  undefined8 local_128;
  undefined4 local_120;
  undefined8 local_11c;
  undefined4 local_114;
  undefined4 uStack_110;
  double local_10c;
  undefined8 local_104;
  undefined4 local_fc;
  long local_f8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined *puStack_a8;
  undefined8 *local_a0;
  undefined8 uStack_98;
  undefined4 local_90;
  undefined8 local_88;
  undefined8 *local_80;
  undefined8 local_78;
  code *local_70;
  code *local_68;
  char *pcStack_60;
  double local_58;
  double dStack_50;
  long local_48;
  
  local_48 = *_DAT_1e01cc7f0;
  local_88 = 0;
  local_78 = DAT_182c2bab0;
  local_70 = ___Block_byref_object_copy__20082;
  local_68 = ___Block_byref_object_dispose__20083;
  pcStack_60 = "";
  dStack_50 = _DAT_1e0164e40[1];
  local_58 = *_DAT_1e0164e40;
  uVar4 = param_7;
  local_80 = &local_88;
  local_90 = __ZL22lookup_connection_portjPKc
                       (param_5,"SLSWindowServerClientSpaceGetSizeForProposedTile");
  uVar6 = (undefined4)uVar4;
  local_c0 = _DAT_1e01cc7d0;
  local_b8 = DAT_182c2b0c8;
  local_b0 = 0x182978ffc;
  puStack_a8 = &___block_descriptor_52_e8_32r_e13_i20__0r_v8I16l;
  local_a0 = &local_88;
  uStack_98 = param_6;
  _CGSPropertyListPerformWithSerializedBytes(param_7,&local_c0);
  uVar3 = func_0x00018806c020(&local_88,8);
  if (*_DAT_1e01cc7f0 == local_48) {
    return uVar3;
  }
  uVar4 = func_0x00018806c140();
  func_0x00018806c020(&local_88,8);
  auVar15 = func_0x00018806c090(uVar4);
  local_11c = auVar15._8_8_;
  lVar10 = auVar15._0_8_;
  local_f8 = *_DAT_1e01cc7f0;
  iVar2 = *(int *)(lVar10 + 0x30);
  local_104 = *(undefined8 *)(lVar10 + 0x28);
  local_120 = 1;
  local_114 = 0x1aa0101;
  local_10c = *_DAT_1e01cc9f8;
  uStack_110 = uVar6;
  local_fc = uVar6;
  local_12c = func_0x000188080d70();
  local_138 = DAT_182c2b350;
  local_128 = DAT_182c2bee0;
  local_130 = iVar2;
  func_0x000188078e50(&local_138);
  puVar9 = (undefined8 *)(ulong)local_12c;
  puVar7 = (undefined8 *)&DAT_00000040;
  puVar8 = (undefined8 *)&DAT_0000003c;
  uVar3 = func_0x000188076b60(&local_138,0x304003);
  iVar12 = (int)uVar3;
  iVar2 = -0x134;
  if (local_128._4_4_ != 0x47) {
    iVar2 = iVar12;
  }
  _SLSServerPortCheckError("SpaceGetSizeForProposedTile",iVar2);
  if (iVar12 + 0xeffffffeU < 0xf && (1 << (ulong)(iVar12 + 0xeffffffeU & 0x1f) & 0x4003U) != 0)
  goto LAB_1829791bc;
  if (iVar12 == 0) {
    if (local_128._4_4_ == 0x47) {
      uVar3 = 0xfffffecc;
LAB_182979170:
      func_0x000188076b70(&local_138);
      iVar12 = (int)uVar3;
      goto joined_r0x00018297914c;
    }
    if (local_128._4_4_ != 0x773c) {
      uVar3 = 0xfffffed3;
      goto LAB_182979170;
    }
    if ((int)local_138 < 0) {
LAB_18297916c:
      uVar3 = 0xfffffed4;
      goto LAB_182979170;
    }
    if (local_138._4_4_ != 0x34) {
      if (local_138._4_4_ == 0x24) {
        uVar11 = local_11c._4_4_;
        if (local_130 != 0 || local_11c._4_4_ == 0) {
          uVar11 = 0xfffffed4;
        }
        uVar3 = (ulong)uVar11;
        goto LAB_182979170;
      }
      goto LAB_18297916c;
    }
    if (local_130 != 0) goto LAB_18297916c;
    uVar3 = (ulong)local_11c._4_4_;
    if (local_11c._4_4_ != 0) goto LAB_182979170;
    dVar13 = (double)CONCAT44(uStack_110,local_114);
    dVar14 = local_10c;
  }
  else {
    func_0x000188080d50(local_12c);
joined_r0x00018297914c:
    if (iVar12 != 0) goto LAB_1829791bc;
    dVar13 = -NAN;
    dVar14 = -NAN;
  }
  uVar3 = 0;
  param_3 = *_DAT_1e0164e40;
  param_4 = _DAT_1e0164e40[1];
  param_2 = param_4;
  dVar1 = param_3;
  if (dVar13 != 0.0 || dVar14 != 0.0) {
    param_2 = dVar14;
    dVar1 = dVar13;
  }
  lVar10 = *(long *)(*(long *)(lVar10 + 0x20) + 8);
  *(double *)(lVar10 + 0x30) = dVar1;
  *(double *)(lVar10 + 0x38) = param_2;
LAB_1829791bc:
  if (*_DAT_1e01cc7f0 == local_f8) {
    return uVar3;
  }
  uVar4 = func_0x00018806c140();
  iVar2 = _SLSWindowManagementClientOperationsEnabled();
  if (iVar2 == 0) {
    uVar3 = _SLSWindowServerClientSpaceGetSpacersAtPoint
                      (extraout_d0,param_2,uVar4,extraout_x1,puVar7,puVar8,puVar9);
    return uVar3;
  }
  func_0x000188076e60();
  auVar15 = func_0x000188076e20(DAT_1e024f1a0);
  uVar4 = func_0x000188019b70(extraout_d0,auVar15._0_8_,auVar15._8_8_,extraout_x1);
  __ZL54_SLSPerformSynchronousBridgedWindowManagementOperationP46SLSSynchronousBridgedWindowManagementOperation
            ();
  uVar5 = func_0x00018806e980();
  func_0x00018806ead0(uVar4);
  if (puVar7 != (undefined8 *)0x0) {
    uVar4 = func_0x00018801d930(uVar5);
    *puVar7 = uVar4;
  }
  if (puVar8 != (undefined8 *)0x0) {
    uVar4 = func_0x0001880193c0(uVar5);
    *puVar8 = uVar4;
  }
  if (puVar9 != (undefined8 *)0x0) {
    uVar4 = func_0x00018801b0e0(uVar5);
    *puVar9 = uVar4;
    puVar9[1] = param_2;
    puVar9[2] = param_3;
    puVar9[3] = param_4;
  }
  func_0x00018806ead0(uVar5);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

