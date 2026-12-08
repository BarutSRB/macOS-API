
/* WARNING: Control flow encountered bad instruction data */

void __ZN2CA6Render21GainMapExclusionLayerD0Ev(undefined8 *param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  
  DAT_1ed9f335c = DAT_1ed9f335c + -1;
  *param_1 = &DAT_1e2cef0a8;
  if (*(int *)((long)param_1 + 0xc) < 0) {
    __ZN2CA6Render7Encoder11ObjectCache10invalidateEPKNS0_6ObjectE(param_1);
  }
  if (__ZZ17x_malloc_get_zoneE4once != -1) {
    func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18e19ea20);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

