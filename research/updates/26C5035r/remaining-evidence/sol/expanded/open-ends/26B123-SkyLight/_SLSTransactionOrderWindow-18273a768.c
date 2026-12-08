
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00018273a92c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _SLSTransactionOrderWindow
               (long param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined8 uVar2;
  long lVar3;
  undefined1 auVar4 [16];
  undefined8 local_68;
  undefined8 local_60;
  code *local_58;
  undefined *puStack_50;
  undefined4 local_48;
  undefined4 uStack_44;
  undefined4 local_40;
  long local_38;
  
  local_38 = *_DAT_1e01cc7f0;
  if (*(ulong *)(param_1 + 0x30) < *(long *)(param_1 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(param_1 + 0x20,1);
  }
  if (*(long *)(param_1 + 0x20) == 0) {
    *(long *)(param_1 + 0x28) = *(long *)(param_1 + 0x28) + 1;
  }
  else {
    lVar3 = *(long *)(param_1 + 0x28);
    *(long *)(param_1 + 0x28) = lVar3 + 1;
    puVar1 = (undefined1 *)(lVar3 + *(long *)(param_1 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = 1;
    }
  }
  __SLSTransactionEncode_packed64(param_1 + 0x20,param_2);
  if (*(ulong *)(param_1 + 0x30) < *(long *)(param_1 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(param_1 + 0x20,1);
  }
  if (*(long *)(param_1 + 0x20) == 0) {
    *(long *)(param_1 + 0x28) = *(long *)(param_1 + 0x28) + 1;
  }
  else {
    lVar3 = *(long *)(param_1 + 0x28);
    *(long *)(param_1 + 0x28) = lVar3 + 1;
    puVar1 = (undefined1 *)(lVar3 + *(long *)(param_1 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = (char)param_3;
    }
  }
  __SLSTransactionEncode_packed64(param_1 + 0x20,param_4);
  local_68 = _DAT_1e01cc7d0;
  local_60 = DAT_182c2b108;
  local_58 = ___SLSTransactionOrderWindow_block_invoke;
  puStack_50 = &___block_descriptor_44_e5_v8__0l;
  local_48 = param_2;
  uStack_44 = param_3;
  local_40 = param_4;
  __ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE(param_1,&local_68);
  if (*_DAT_1e01cc7f0 == local_38) {
    return;
  }
  auVar4 = func_0x00018806c140();
  lVar3 = auVar4._0_8_;
  if (*(long *)(lVar3 + 0x40) == 0) {
    uVar2 = func_0x000188072910(0,0,_DAT_1e0164618);
    *(undefined8 *)(lVar3 + 0x40) = uVar2;
  }
  uVar2 = func_0x00018806c000(auVar4._8_8_);
  func_0x0001880728e0(*(undefined8 *)(lVar3 + 0x40),uVar2);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

