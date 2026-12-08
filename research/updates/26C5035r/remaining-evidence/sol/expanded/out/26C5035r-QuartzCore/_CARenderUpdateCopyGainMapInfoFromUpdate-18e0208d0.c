
undefined8 _CARenderUpdateCopyGainMapInfoFromUpdate(long param_1,long param_2,uint param_3)

{
  bool bVar1;
  undefined8 uVar2;
  uint uVar3;
  long *plVar4;
  long *plVar5;
  long lVar6;
  ulong uVar7;
  
  uVar2 = 0;
  if (((param_1 != 0) && (param_2 != 0)) && (param_3 != 0)) {
    plVar5 = *(long **)(param_1 + 0x530);
    if (plVar5 == (long *)0x0) {
      uVar2 = 0;
    }
    else {
      uVar3 = 0;
      plVar4 = plVar5;
      do {
        uVar3 = uVar3 + 1;
        plVar4 = (long *)*plVar4;
      } while (plVar4 != (long *)0x0);
      if (uVar3 != 0) {
        lVar6 = 0;
        if (param_3 <= uVar3) {
          uVar3 = param_3;
        }
        uVar7 = 1;
        do {
          __ZL21gainmap_layer_to_infoPN2CA6Render6Update12GainMapLayerEP18CAGainMapLayerInfo
                    (plVar5,*(undefined8 *)(param_2 + lVar6 * 8));
          plVar5 = (long *)*plVar5;
          lVar6 = lVar6 + 1;
          bVar1 = uVar7 < uVar3;
          uVar7 = uVar7 + 1;
        } while (plVar5 != (long *)0x0 && bVar1);
      }
      uVar2 = 1;
    }
  }
  return uVar2;
}

