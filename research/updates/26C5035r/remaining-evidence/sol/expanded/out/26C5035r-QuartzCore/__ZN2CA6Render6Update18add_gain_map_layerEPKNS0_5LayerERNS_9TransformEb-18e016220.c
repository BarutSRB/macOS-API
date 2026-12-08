
void __ZN2CA6Render6Update18add_gain_map_layerEPKNS0_5LayerERNS_9TransformEb
               (undefined8 *param_1,long param_2,undefined8 *param_3,undefined1 param_4)

{
  int *piVar1;
  byte bVar2;
  byte bVar3;
  int iVar4;
  undefined8 *puVar5;
  long lVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  
  if ((((((DAT_1ed9f8597 & 1) == 0) && (*(long **)(param_2 + 0x88) != (long *)0x0)) &&
       (lVar6 = **(long **)(param_2 + 0x88), lVar6 != 0)) &&
      ((*(uint *)(lVar6 + 0xc) & 0xff) == 0x14)) &&
     ((*(char *)(lVar6 + 0x10) != '\0' ||
      (*(float *)(lVar6 + 0x14) < 1.0 || (*(uint *)(lVar6 + 0xc) & 0x100) != 0)))) {
    puVar5 = (undefined8 *)_x_heap_malloc_small_(*param_1,0xb8);
    piVar1 = (int *)(param_2 + 8);
    *puVar5 = param_1[0xa6];
    LOAcquire();
    iVar4 = *piVar1;
    *piVar1 = iVar4 + 1;
    LORelease();
    lVar6 = param_2;
    if (iVar4 == 0) {
      lVar6 = 0;
      LOAcquire();
      *piVar1 = *piVar1 + -1;
      LORelease();
    }
    puVar5[1] = lVar6;
    uVar8 = param_3[1];
    uVar7 = *param_3;
    uVar10 = param_3[3];
    uVar9 = param_3[2];
    uVar11 = param_3[4];
    uVar13 = param_3[7];
    uVar12 = param_3[6];
    puVar5[7] = param_3[5];
    puVar5[6] = uVar11;
    puVar5[9] = uVar13;
    puVar5[8] = uVar12;
    puVar5[3] = uVar8;
    puVar5[2] = uVar7;
    puVar5[5] = uVar10;
    puVar5[4] = uVar9;
    uVar8 = param_3[9];
    uVar7 = param_3[8];
    uVar10 = param_3[0xb];
    uVar9 = param_3[10];
    uVar11 = param_3[0xc];
    uVar13 = param_3[0xf];
    uVar12 = param_3[0xe];
    puVar5[0xf] = param_3[0xd];
    puVar5[0xe] = uVar11;
    puVar5[0x11] = uVar13;
    puVar5[0x10] = uVar12;
    puVar5[0xb] = uVar8;
    puVar5[10] = uVar7;
    puVar5[0xd] = uVar10;
    puVar5[0xc] = uVar9;
    uVar7 = param_3[0x10];
    puVar5[0x13] = param_3[0x11];
    puVar5[0x12] = uVar7;
    bVar2 = *(byte *)(param_3 + 0x12);
    bVar3 = *(byte *)(puVar5 + 0x14);
    *(byte *)(puVar5 + 0x14) = bVar3 & 0xf8 | bVar2 & 7;
    bVar2 = bVar2 & 7 | (*(byte *)(param_3 + 0x12) >> 3 & 1) << 3;
    *(byte *)(puVar5 + 0x14) = bVar3 & 0xf0 | bVar2;
    *(byte *)(puVar5 + 0x14) = bVar3 & 0xe0 | bVar2 | *(byte *)(param_3 + 0x12) & 0x10;
    *(undefined1 *)((long)puVar5 + 0xa9) = param_4;
    *(undefined1 *)(puVar5 + 0x15) = 0;
    if (((*(long **)(param_2 + 0x88) != (long *)0x0) &&
        (lVar6 = **(long **)(param_2 + 0x88), lVar6 != 0)) && (*(char *)(lVar6 + 0xc) == '\x14')) {
      *(undefined1 *)(puVar5 + 0x15) = *(undefined1 *)(lVar6 + 0x10);
      *(byte *)((long)puVar5 + 0xaa) = *(byte *)(lVar6 + 0xd) & 1;
      *(byte *)((long)puVar5 + 0xab) = (byte)(*(uint *)(lVar6 + 0xc) >> 9) & 1;
      *(byte *)((long)puVar5 + 0xac) = (byte)(*(uint *)(lVar6 + 0xc) >> 10) & 1;
      *(byte *)((long)puVar5 + 0xad) = (byte)(*(uint *)(lVar6 + 0xc) >> 0xb) & 1;
      *(undefined4 *)(puVar5 + 0x16) = *(undefined4 *)(lVar6 + 0x14);
    }
    param_1[0xa6] = puVar5;
  }
  return;
}

