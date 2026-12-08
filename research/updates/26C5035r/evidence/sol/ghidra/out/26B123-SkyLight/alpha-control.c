
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00018273aee8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _SLSTransactionSetWindowAlpha(undefined8 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  long lVar5;
  undefined8 uVar6;
  ulong extraout_x1;
  long lVar7;
  float extraout_s0;
  float fVar8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  code *pcStack_a0;
  undefined *puStack_98;
  undefined4 uStack_90;
  long lStack_88;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40;
  undefined *puStack_38;
  undefined4 local_30;
  long local_28;
  
  local_28 = *_DAT_1e01cc7f0;
  fVar8 = 0.0;
  _SLSTransactionSetWindowAlphaAnimated();
  local_50 = _DAT_1e01cc7d0;
  local_48 = DAT_182c2b108;
  local_40 = 0x18273ae94;
  puStack_38 = &___block_descriptor_36_e5_v8__0l;
  local_30 = param_2;
  __ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE(param_1,&local_50);
  if (*_DAT_1e01cc7f0 == local_28) {
    return;
  }
  lVar5 = func_0x00018806c140();
  lStack_88 = *_DAT_1e01cc7f0;
  if (*(ulong *)(lVar5 + 0x30) < *(long *)(lVar5 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(lVar5 + 0x20,1);
  }
  if (*(long *)(lVar5 + 0x20) == 0) {
    *(long *)(lVar5 + 0x28) = *(long *)(lVar5 + 0x28) + 1;
  }
  else {
    lVar7 = *(long *)(lVar5 + 0x28);
    *(long *)(lVar5 + 0x28) = lVar7 + 1;
    puVar1 = (undefined1 *)(lVar7 + *(long *)(lVar5 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = 3;
    }
  }
  __SLSTransactionEncode_packed64(lVar5 + 0x20,extraout_x1 & 0xffffffff);
  bVar2 = true;
  bVar4 = false;
  if (extraout_s0 < 9.223372e+18) {
    bVar2 = false;
    bVar4 = true;
    if (!NAN(extraout_s0)) {
      bVar2 = extraout_s0 < -9.223372e+18;
      bVar4 = false;
    }
  }
  bVar3 = false;
  if ((bVar2 == bVar4) && (bVar3 = false, !NAN((float)(int)extraout_s0) && !NAN(extraout_s0))) {
    bVar3 = (float)(int)extraout_s0 == extraout_s0;
  }
  bVar2 = false;
  if ((bVar3) && (bVar2 = false, !NAN(extraout_s0) && !NAN((float)(long)extraout_s0))) {
    bVar2 = extraout_s0 == (float)(long)extraout_s0;
  }
  if (bVar2) {
    __SLSTransactionEncode_packed64(lVar5 + 0x20);
  }
  else {
    if (*(ulong *)(lVar5 + 0x30) < *(long *)(lVar5 + 0x28) + 5U) {
      __SLSTransactionEncode_resize(lVar5 + 0x20,5);
    }
    if (*(long *)(lVar5 + 0x20) == 0) {
      *(long *)(lVar5 + 0x28) = *(long *)(lVar5 + 0x28) + 5;
    }
    else {
      lVar7 = *(long *)(lVar5 + 0x28);
      *(long *)(lVar5 + 0x28) = lVar7 + 5;
      puVar1 = (undefined1 *)(lVar7 + *(long *)(lVar5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x48;
        *(float *)(puVar1 + 1) = extraout_s0;
      }
    }
  }
  if ((((9.223372e+18 <= fVar8) || (fVar8 < -9.223372e+18)) || ((float)(int)fVar8 != fVar8)) ||
     (fVar8 != (float)(long)fVar8)) {
    if (*(ulong *)(lVar5 + 0x30) < *(long *)(lVar5 + 0x28) + 5U) {
      __SLSTransactionEncode_resize(lVar5 + 0x20,5);
    }
    if (*(long *)(lVar5 + 0x20) == 0) {
      *(long *)(lVar5 + 0x28) = *(long *)(lVar5 + 0x28) + 5;
    }
    else {
      lVar7 = *(long *)(lVar5 + 0x28);
      *(long *)(lVar5 + 0x28) = lVar7 + 5;
      puVar1 = (undefined1 *)(lVar7 + *(long *)(lVar5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x48;
        *(float *)(puVar1 + 1) = fVar8;
      }
    }
  }
  else {
    __SLSTransactionEncode_packed64(lVar5 + 0x20);
  }
  uStack_b0 = _DAT_1e01cc7d0;
  uStack_a8 = DAT_182c2b108;
  pcStack_a0 = ___SLSTransactionSetWindowAlphaAnimated_block_invoke;
  puStack_98 = &___block_descriptor_36_e5_v8__0l;
  uStack_90 = (undefined4)extraout_x1;
  __ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE(lVar5,&uStack_b0);
  if (*_DAT_1e01cc7f0 == lStack_88) {
    return;
  }
  lVar5 = func_0x00018806c140();
  func_0x000188076e60();
  uVar6 = _SLSMainConnection();
  lVar5 = _CGSWindowGetMappedImpl(uVar6,*(undefined4 *)(lVar5 + 0x20),0);
  if (lVar5 != 0) {
    *(uint *)(lVar5 + 0xe8) = *(uint *)(lVar5 + 0xe8) | 4;
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

