
bool __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
               (long *param_1,uint param_2,long param_3,undefined8 *param_4)

{
  ushort *puVar1;
  int iVar2;
  ulong uVar3;
  ulong uVar4;
  undefined8 uVar5;
  float fVar6;
  float fVar7;
  undefined8 uVar8;
  
  while( true ) {
    uVar4 = param_1[1] - *param_1 >> 3;
    if (uVar4 <= param_2) {
      return false;
    }
    uVar3 = (ulong)(param_2 << 1 | 1);
    puVar1 = (ushort *)(*param_1 + (ulong)param_2 * 8);
    uVar8 = *(undefined8 *)(param_3 + 0x28);
    uVar5 = NEON_fmaxnm(uVar8,CONCAT44((float)puVar1[1],(float)*puVar1),4);
    uVar5 = NEON_fminnm(uVar5,CONCAT44((float)((uint)puVar1[3] + (uint)puVar1[1]),
                                       (float)((uint)puVar1[2] + (uint)*puVar1)),4);
    fVar6 = (float)uVar8 - (float)uVar5;
    fVar7 = (float)((ulong)uVar8 >> 0x20) - (float)((ulong)uVar5 >> 0x20);
    fVar6 = fVar6 * fVar6 + fVar7 * fVar7;
    fVar7 = *(float *)(param_3 + 0x24);
    if ((uVar4 <= uVar3) && (fVar6 <= fVar7)) {
      *param_4 = uVar5;
    }
    if (fVar7 < fVar6 || uVar4 <= uVar3) break;
    param_2 = param_2 * 2 + 2;
    iVar2 = __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (param_1,uVar3,param_3,param_4);
    if (iVar2 != 0) {
      return true;
    }
  }
  return fVar6 <= fVar7;
}

