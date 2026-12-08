
long * _CAContentIntersectorCreateWithSerializedData(long param_1)

{
  long *plVar1;
  long lVar2;
  int *piVar3;
  long lVar4;
  undefined1 auVar5 [16];
  
  if (param_1 != 0) {
    plVar1 = (long *)func_0x00019011a840(0x18,0x20c40960023a9);
    plVar1[1] = 0;
    plVar1[2] = 0;
    *plVar1 = 0;
    lVar2 = func_0x0001900f4190(param_1);
    if ((((0xc < lVar2) && (piVar3 = (int *)func_0x0001900f4170(param_1), piVar3 != (int *)0x0)) &&
        (*piVar3 == 0x494e5452)) &&
       ((((short)piVar3[1] == 1 && (*(short *)((long)piVar3 + 6) == 8)) &&
        (lVar4 = (ulong)(uint)piVar3[2] * 8, lVar2 == lVar4 + 0xc)))) {
      auVar5 = __ZNSt3__119__allocate_at_leastB9nqn220106INS_9allocatorIN2CA11GenericRectItEEEENS_16allocator_traitsIS5_EEEENS_19__allocation_resultINT0_7pointerENS9_9size_typeEEERT_m
                         ();
      lVar2 = auVar5._0_8_;
      func_0x0001900f5c30(lVar2,lVar4);
      func_0x0001900f5ff0(lVar2,piVar3 + 3,lVar4);
      plVar1[1] = lVar2 + lVar4;
      *plVar1 = lVar2;
      plVar1[2] = lVar2 + auVar5._8_8_ * 8;
      return plVar1;
    }
    func_0x00019011a820(plVar1,0x20c40960023a9);
  }
  return (long *)0x0;
}

