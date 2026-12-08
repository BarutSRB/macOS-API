
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
_shape_window_internal
          (float param_1,float param_2,undefined8 param_3,undefined8 param_4,undefined8 param_5,
          long param_6,undefined8 param_7,undefined1 param_8,undefined8 param_9)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 extraout_x1;
  long lVar7;
  long lVar8;
  undefined8 local_b8;
  undefined8 local_b0;
  code *local_a8;
  undefined *puStack_a0;
  undefined8 local_98;
  long lStack_90;
  undefined8 local_88;
  undefined4 local_80;
  undefined1 local_7c;
  long local_78;
  
  local_78 = *_DAT_1e01cc7f0;
  lVar8 = param_6;
  uVar6 = param_7;
  uVar1 = func_0x000188076e60();
  uVar2 = _SLSMainConnection();
  lVar7 = 1;
  lVar3 = _CGSWindowGetMappedImpl(uVar2,param_3,1);
  if (lVar3 == 0) {
    uVar2 = 1000;
  }
  else {
    lVar4 = func_0x00018807eff0((double)param_1,(double)param_2,param_4);
    local_b8 = _DAT_1e01cc7d0;
    local_b0 = DAT_182c2b108;
    local_a8 = ___CGSWindowSetShape_block_invoke;
    puStack_a0 = &___block_descriptor_61_e13_i20__0r_v8I16l;
    local_80 = (undefined4)param_7;
    local_98 = param_5;
    lStack_90 = lVar3;
    local_88 = param_4;
    local_7c = param_8;
    uVar5 = _SLSRegionPerformWithSerializedBytes(lVar4,&local_b8);
    if (lVar4 != 0) {
      uVar5 = func_0x000188073780(lVar4);
    }
    uVar2 = 0;
    if (param_6 != 0) {
      _SLSSetWindowOpaqueShape(uVar5,param_3,param_6);
      uVar2 = 0;
      lVar7 = param_6;
    }
  }
  func_0x000188076e50(uVar1);
  if (*_DAT_1e01cc7f0 == local_78) {
    return uVar2;
  }
  func_0x00018806c140();
  uVar6 = _shape_window_internal(0,0,extraout_x1,lVar7,lVar8,uVar6,param_9,1);
  return uVar6;
}

