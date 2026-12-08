
void _SLSTransactionSetWindowSupportsNonCompositingGainMapMode
               (long param_1,undefined4 param_2,undefined1 param_3)

{
  undefined1 *puVar1;
  long lVar2;
  
  if (*(ulong *)(param_1 + 0x30) < *(long *)(param_1 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(param_1 + 0x20,1);
  }
  if (*(long *)(param_1 + 0x20) == 0) {
    *(long *)(param_1 + 0x28) = *(long *)(param_1 + 0x28) + 1;
  }
  else {
    lVar2 = *(long *)(param_1 + 0x28);
    *(long *)(param_1 + 0x28) = lVar2 + 1;
    puVar1 = (undefined1 *)(lVar2 + *(long *)(param_1 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = 0x90;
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
    lVar2 = *(long *)(param_1 + 0x28);
    *(long *)(param_1 + 0x28) = lVar2 + 1;
    puVar1 = (undefined1 *)(lVar2 + *(long *)(param_1 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = param_3;
    }
  }
  return;
}

