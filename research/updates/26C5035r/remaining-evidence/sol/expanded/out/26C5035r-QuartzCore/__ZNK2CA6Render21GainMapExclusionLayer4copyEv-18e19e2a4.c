
void __ZNK2CA6Render21GainMapExclusionLayer4copyEv(undefined8 *param_1,long param_2)

{
  undefined8 *puVar1;
  
  if (__ZZ17x_malloc_get_zoneE4once != -1) {
    func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
  }
  puVar1 = (undefined8 *)func_0x00019011ab10(__ZL11malloc_zone,1,0x20,&DAT_deec3011);
  if (puVar1 != (undefined8 *)0x0) {
    *(undefined4 *)(puVar1 + 1) = 1;
    *(undefined4 *)((long)puVar1 + 0xc) = 0x15;
    DAT_1ed9f335c = DAT_1ed9f335c + 1;
    *puVar1 = &DAT_1e2cf97d8;
    *(undefined1 *)(puVar1 + 2) = *(undefined1 *)(param_2 + 0x10);
    *(undefined4 *)((long)puVar1 + 0x14) = *(undefined4 *)(param_2 + 0x14);
    *(undefined4 *)(puVar1 + 3) = *(undefined4 *)(param_2 + 0x18);
  }
  *param_1 = puVar1;
  return;
}

