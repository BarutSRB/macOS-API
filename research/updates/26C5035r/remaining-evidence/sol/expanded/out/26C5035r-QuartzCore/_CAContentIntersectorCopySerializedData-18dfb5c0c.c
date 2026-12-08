
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * _CAContentIntersectorCopySerializedData(long *param_1)

{
  ulong uVar1;
  long lVar2;
  long lVar3;
  int *piVar4;
  long *plVar5;
  undefined1 auVar6 [16];
  undefined8 local_44;
  undefined4 local_3c;
  long local_38;
  
  local_38 = *_DAT_1e01cbd68;
  if (param_1 == (long *)0x0) {
    plVar5 = (long *)0x0;
  }
  else {
    plVar5 = (long *)0x0;
    uVar1 = param_1[1] - *param_1;
    if ((uVar1 != 0) && ((ulong)((long)uVar1 >> 3) < 0xbb9)) {
      local_44 = 0x80001494e5452;
      local_3c = (undefined4)(uVar1 >> 3);
      plVar5 = (long *)func_0x0001900ff0d0(*_DAT_1e0163fc8,uVar1 + 0xc);
      if (plVar5 != (long *)0x0) {
        func_0x0001900ff0b0(plVar5,&local_44,0xc);
        func_0x0001900ff0b0(plVar5,*param_1,uVar1);
      }
    }
  }
  if (*_DAT_1e01cbd68 == local_38) {
    return plVar5;
  }
  lVar2 = func_0x0001900f5ac0();
  if (lVar2 != 0) {
    plVar5 = (long *)func_0x00019011a840(0x18,0x20c40960023a9);
    plVar5[1] = 0;
    plVar5[2] = 0;
    *plVar5 = 0;
    lVar3 = func_0x0001900f4190(lVar2);
    if ((((0xc < lVar3) && (piVar4 = (int *)func_0x0001900f4170(lVar2), piVar4 != (int *)0x0)) &&
        (*piVar4 == 0x494e5452)) &&
       ((((short)piVar4[1] == 1 && (*(short *)((long)piVar4 + 6) == 8)) &&
        (lVar2 = (ulong)(uint)piVar4[2] * 8, lVar3 == lVar2 + 0xc)))) {
      auVar6 = __ZNSt3__119__allocate_at_leastB9nqn220106INS_9allocatorIN2CA11GenericRectItEEEENS_16allocator_traitsIS5_EEEENS_19__allocation_resultINT0_7pointerENS9_9size_typeEEERT_m
                         ();
      lVar3 = auVar6._0_8_;
      func_0x0001900f5c30(lVar3,lVar2);
      func_0x0001900f5ff0(lVar3,piVar4 + 3,lVar2);
      plVar5[1] = lVar3 + lVar2;
      *plVar5 = lVar3;
      plVar5[2] = lVar3 + auVar6._8_8_ * 8;
      return plVar5;
    }
    func_0x00019011a820(plVar5,0x20c40960023a9);
  }
  return (long *)0x0;
}

