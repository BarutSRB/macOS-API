
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __ZL21gainmap_layer_to_infoPN2CA6Render6Update12GainMapLayerEP18CAGainMapLayerInfo
                (ulong param_1,undefined2 *param_2)

{
  ulong uVar1;
  long lVar2;
  float fVar3;
  double dVar4;
  float fVar5;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 uStack_50;
  undefined8 uStack_48;
  long local_38;
  
  local_38 = *_DAT_1e01cbd68;
  uVar1 = param_1;
  if (param_2 != (undefined2 *)0x0) {
    *param_2 = 0x101;
    lVar2 = *(long *)(param_1 + 8);
    uStack_58 = *(undefined8 *)(lVar2 + 0x50);
    local_60 = *(undefined8 *)(lVar2 + 0x48);
    uStack_48 = *(undefined8 *)(lVar2 + 0x60);
    uStack_50 = *(undefined8 *)(lVar2 + 0x58);
    uVar1 = __ZN2CA8Mat4Impl18mat4_apply_to_rectEPKdPd(param_1 + 0x10,&local_60);
    *(undefined8 *)(param_2 + 0xc) = uStack_58;
    *(undefined8 *)(param_2 + 8) = local_60;
    *(undefined8 *)(param_2 + 0x14) = uStack_48;
    *(undefined8 *)(param_2 + 0x10) = uStack_50;
    *(undefined1 *)(param_2 + 1) = *(undefined1 *)(param_1 + 0xab);
    *(undefined8 *)(param_2 + 2) = DAT_18e25e260;
    fVar3 = 0.0;
    if (*(long *)(lVar2 + 0x88) != 0) {
      fVar5 = *(float *)(*(long *)(lVar2 + 0x88) + 0x100);
      if (NAN(fVar5)) {
        if (fVar5 == NAN) {
          dVar4 = *(double *)(lVar2 + 0x58);
          if (*(double *)(lVar2 + 0x60) <= *(double *)(lVar2 + 0x58)) {
            dVar4 = *(double *)(lVar2 + 0x60);
          }
          fVar3 = (float)(dVar4 * 0.5);
        }
      }
      else {
        fVar3 = fVar5;
      }
    }
    *(float *)(param_2 + 6) = fVar3;
  }
  if (*_DAT_1e01cbd68 == local_38) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  return (ulong)*(uint *)(lVar2 + 0x228);
}

