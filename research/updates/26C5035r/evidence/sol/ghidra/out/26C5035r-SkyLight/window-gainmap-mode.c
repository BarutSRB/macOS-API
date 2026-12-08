
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__ZNK9CGXWindow40resolves_to_noncompositing_gain_map_modeEi(uint param_1,undefined8 param_2)

{
  int iVar1;
  long *plVar2;
  long lVar3;
  undefined8 uVar4;
  long *local_38;
  undefined1 *local_30;
  long local_28;
  
  uVar4 = 0;
  local_28 = *_DAT_1e01cbd68;
  if (((int)param_2 != 0) && ((param_1 >> 3 & 1) != 0)) {
    local_38 = (long *)&SUB_aaaaaaaaaaaaaaaa;
    local_30 = &SUB_aaaaaaaaaaaaaaaa;
    uVar4 = __ZN2WS8Displays9CAManagerEv();
    __ZNK2WS8Displays7Manager13display_by_idEi(&local_38,uVar4,param_2);
    if ((local_38 == (long *)0x0) || (iVar1 = (**(code **)(*local_38 + 0x150))(), iVar1 == 0)) {
      uVar4 = 0;
    }
    else {
      uVar4 = (**(code **)(*local_38 + 0x648))();
    }
    if (local_30 != (undefined1 *)0x0) {
      __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
    }
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar4;
  }
  uVar4 = func_0x00018806c140();
  if (local_30 != (undefined1 *)0x0) {
    __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev();
  }
  plVar2 = (long *)func_0x00018806c090(uVar4);
  if (plVar2 != (long *)0x0) {
    do {
      lVar3 = __ZL12window_by_idj((int)plVar2[2]);
      if ((lVar3 != 0) && ((*(byte *)(lVar3 + 0x977) >> 6 & 1) != 0)) {
        return 1;
      }
      plVar2 = (long *)*plVar2;
    } while (plVar2 != (long *)0x0);
  }
  return 0;
}

