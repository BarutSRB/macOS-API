
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00018273dc14) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _SLSTransactionSetWindowLockedBoundsAtPlace
               (double param_1,double param_2,double param_3,double param_4,long param_5,
               undefined4 param_6,int param_7)

{
  undefined1 *puVar1;
  undefined8 uVar2;
  long lVar3;
  undefined8 local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  undefined4 local_60;
  long local_58;
  
  local_58 = *_DAT_1e01cc7f0;
  if (*(ulong *)(param_5 + 0x30) < *(long *)(param_5 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(param_5 + 0x20,1);
  }
  if (*(long *)(param_5 + 0x20) == 0) {
    *(long *)(param_5 + 0x28) = *(long *)(param_5 + 0x28) + 1;
  }
  else {
    lVar3 = *(long *)(param_5 + 0x28);
    *(long *)(param_5 + 0x28) = lVar3 + 1;
    puVar1 = (undefined1 *)(lVar3 + *(long *)(param_5 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = 0x12;
    }
  }
  __SLSTransactionEncode_packed64(param_5 + 0x20,param_6);
  if ((((9.223372036854776e+18 <= param_1) || (param_1 < -9.223372036854776e+18)) ||
      ((double)(long)param_1 != param_1)) || (param_1 != (double)(long)param_1)) {
    if (*(ulong *)(param_5 + 0x30) < *(long *)(param_5 + 0x28) + 9U) {
      __SLSTransactionEncode_resize(param_5 + 0x20,9);
    }
    if (*(long *)(param_5 + 0x20) == 0) {
      *(long *)(param_5 + 0x28) = *(long *)(param_5 + 0x28) + 9;
    }
    else {
      lVar3 = *(long *)(param_5 + 0x28);
      *(long *)(param_5 + 0x28) = lVar3 + 9;
      puVar1 = (undefined1 *)(lVar3 + *(long *)(param_5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x88;
        *(double *)(puVar1 + 1) = param_1;
      }
    }
  }
  else {
    __SLSTransactionEncode_packed64(param_5 + 0x20,(long)param_1);
  }
  if (((9.223372036854776e+18 <= param_2) || (param_2 < -9.223372036854776e+18)) ||
     (((double)(long)param_2 != param_2 || (param_2 != (double)(long)param_2)))) {
    if (*(ulong *)(param_5 + 0x30) < *(long *)(param_5 + 0x28) + 9U) {
      __SLSTransactionEncode_resize(param_5 + 0x20,9);
    }
    if (*(long *)(param_5 + 0x20) == 0) {
      *(long *)(param_5 + 0x28) = *(long *)(param_5 + 0x28) + 9;
    }
    else {
      lVar3 = *(long *)(param_5 + 0x28);
      *(long *)(param_5 + 0x28) = lVar3 + 9;
      puVar1 = (undefined1 *)(lVar3 + *(long *)(param_5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x88;
        *(double *)(puVar1 + 1) = param_2;
      }
    }
  }
  else {
    __SLSTransactionEncode_packed64(param_5 + 0x20,(long)param_2);
  }
  if (((9.223372036854776e+18 <= param_3) || (param_3 < -9.223372036854776e+18)) ||
     (((double)(long)param_3 != param_3 || (param_3 != (double)(long)param_3)))) {
    if (*(ulong *)(param_5 + 0x30) < *(long *)(param_5 + 0x28) + 9U) {
      __SLSTransactionEncode_resize(param_5 + 0x20,9);
    }
    if (*(long *)(param_5 + 0x20) == 0) {
      *(long *)(param_5 + 0x28) = *(long *)(param_5 + 0x28) + 9;
    }
    else {
      lVar3 = *(long *)(param_5 + 0x28);
      *(long *)(param_5 + 0x28) = lVar3 + 9;
      puVar1 = (undefined1 *)(lVar3 + *(long *)(param_5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x88;
        *(double *)(puVar1 + 1) = param_3;
      }
    }
  }
  else {
    __SLSTransactionEncode_packed64(param_5 + 0x20,(long)param_3);
  }
  if ((((9.223372036854776e+18 <= param_4) || (param_4 < -9.223372036854776e+18)) ||
      ((double)(long)param_4 != param_4)) || (param_4 != (double)(long)param_4)) {
    if (*(ulong *)(param_5 + 0x30) < *(long *)(param_5 + 0x28) + 9U) {
      __SLSTransactionEncode_resize(param_5 + 0x20,9);
    }
    if (*(long *)(param_5 + 0x20) == 0) {
      *(long *)(param_5 + 0x28) = *(long *)(param_5 + 0x28) + 9;
    }
    else {
      lVar3 = *(long *)(param_5 + 0x28);
      *(long *)(param_5 + 0x28) = lVar3 + 9;
      puVar1 = (undefined1 *)(lVar3 + *(long *)(param_5 + 0x20));
      if (puVar1 != (undefined1 *)0x0) {
        *puVar1 = 0x88;
        *(double *)(puVar1 + 1) = param_4;
      }
    }
  }
  else {
    __SLSTransactionEncode_packed64(param_5 + 0x20,(long)param_4);
  }
  __SLSTransactionEncode_packed64(param_5 + 0x20,(long)param_7);
  local_80 = _DAT_1e01cc7d0;
  local_78 = DAT_182c2b108;
  local_70 = ___SLSTransactionSetWindowLockedBoundsAtPlace_block_invoke;
  puStack_68 = &___block_descriptor_36_e5_v8__0l;
  local_60 = param_6;
  __ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE(param_5,&local_80);
  if (*_DAT_1e01cc7f0 == local_58) {
    return;
  }
  lVar3 = func_0x00018806c140();
  func_0x000188076e60();
  uVar2 = _SLSMainConnection();
  lVar3 = _CGSWindowGetMappedImpl(uVar2,*(undefined4 *)(lVar3 + 0x20),0);
  if (lVar3 != 0) {
    *(uint *)(lVar3 + 0xe8) = *(uint *)(lVar3 + 0xe8) | 1;
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

