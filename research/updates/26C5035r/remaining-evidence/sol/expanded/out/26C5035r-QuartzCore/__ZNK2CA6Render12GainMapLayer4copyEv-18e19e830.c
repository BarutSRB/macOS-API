
void __ZNK2CA6Render12GainMapLayer4copyEv(undefined8 *param_1,long param_2)

{
  undefined8 *puVar1;
  
  if (__ZZ17x_malloc_get_zoneE4once != -1) {
    func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
  }
  puVar1 = (undefined8 *)func_0x00019011ab10(__ZL11malloc_zone,1,0x18,&DAT_deec3011);
  if (puVar1 != (undefined8 *)0x0) {
    *(undefined4 *)(puVar1 + 1) = 1;
    *(undefined4 *)((long)puVar1 + 0xc) = 0x14;
    DAT_1ed9f3358 = DAT_1ed9f3358 + 1;
    *puVar1 = &DAT_1e2cf96c8;
    *(undefined4 *)((long)puVar1 + 0x14) = 0x3f800000;
    *(undefined1 *)(puVar1 + 2) = *(undefined1 *)(param_2 + 0x10);
    *(uint *)((long)puVar1 + 0xc) = *(uint *)(param_2 + 0xc) & 0xffffff00 | 0x14;
    *(undefined4 *)((long)puVar1 + 0x14) = *(undefined4 *)(param_2 + 0x14);
  }
  *param_1 = puVar1;
  return;
}

