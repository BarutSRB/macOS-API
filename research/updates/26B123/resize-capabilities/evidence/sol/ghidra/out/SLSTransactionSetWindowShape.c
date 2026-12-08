
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00018273bcb0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _SLSTransactionSetWindowShape(long param_1,undefined4 param_2,undefined8 param_3)

{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  undefined8 uVar4;
  long lVar5;
  long lVar6;
  ulong uVar7;
  undefined8 local_88;
  undefined8 local_80;
  code *local_78;
  undefined *puStack_70;
  undefined8 local_68;
  long lStack_60;
  undefined4 local_58;
  uint local_54;
  undefined8 local_50;
  long local_48;
  
  local_48 = *_DAT_1e01cc7f0;
  if (*(ulong *)(param_1 + 0x30) < *(long *)(param_1 + 0x28) + 1U) {
    __SLSTransactionEncode_resize(param_1 + 0x20,1);
  }
  if (*(long *)(param_1 + 0x20) == 0) {
    *(long *)(param_1 + 0x28) = *(long *)(param_1 + 0x28) + 1;
  }
  else {
    lVar6 = *(long *)(param_1 + 0x28);
    *(long *)(param_1 + 0x28) = lVar6 + 1;
    puVar1 = (undefined1 *)(lVar6 + *(long *)(param_1 + 0x20));
    if (puVar1 != (undefined1 *)0x0) {
      *puVar1 = 0xb;
    }
  }
  __SLSTransactionEncode_packed64(param_1 + 0x20,param_2);
  local_50 = 0;
  local_54 = 0;
  iVar3 = func_0x00018807f330(param_3,&local_50,&local_54);
  uVar2 = local_54;
  if (iVar3 != 0) {
    uVar2 = 0;
  }
  __SLSTransactionEncode_packed64(param_1 + 0x20,uVar2);
  uVar4 = local_50;
  if (iVar3 == 0) {
    uVar7 = (ulong)local_54;
    if (*(ulong *)(param_1 + 0x30) < *(long *)(param_1 + 0x28) + uVar7) {
      __SLSTransactionEncode_resize(param_1 + 0x20,uVar7);
    }
    if (*(long *)(param_1 + 0x20) == 0) {
      *(ulong *)(param_1 + 0x28) = *(long *)(param_1 + 0x28) + uVar7;
    }
    else {
      lVar6 = *(long *)(param_1 + 0x28);
      *(ulong *)(param_1 + 0x28) = lVar6 + uVar7;
      lVar6 = lVar6 + *(long *)(param_1 + 0x20);
      if (lVar6 != 0) {
        func_0x00018806c550(lVar6,uVar4,uVar7);
      }
    }
  }
  func_0x000188073790(param_3);
  local_88 = _DAT_1e01cc7d0;
  local_80 = DAT_182c2b108;
  local_78 = ___SLSTransactionSetWindowShape_block_invoke;
  puStack_70 = &___block_descriptor_52_e5_v8__0l;
  local_68 = param_3;
  lStack_60 = param_1;
  local_58 = param_2;
  __ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE(param_1,&local_88);
  if (*_DAT_1e01cc7f0 == local_48) {
    return;
  }
  lVar6 = func_0x00018806c140();
  func_0x000188076e60();
  uVar4 = _SLSMainConnection();
  lVar5 = _CGSWindowGetMappedImpl(uVar4,*(undefined4 *)(lVar6 + 0x30),1);
  if (lVar5 != 0) {
    _CGSWindowSetCachedWindowRelativeShape
              (lVar5,*(undefined8 *)(lVar6 + 0x20),*(undefined8 *)(lVar6 + 0x28),0);
    *(uint *)(lVar5 + 0xe8) = *(uint *)(lVar5 + 0xe8) | 0x10;
  }
  if (*(long *)(lVar6 + 0x20) != 0) {
    func_0x000188073780();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

