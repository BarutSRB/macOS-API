
undefined8 __ZNK2WS8Displays11SLCADisplay16is_safe_apertureEv(long *param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  uVar2 = (**(code **)(*param_1 + 0x130))();
  if ((int)uVar2 != 0) {
    if ((__ZN2WS8Displays12_GLOBAL__N_112_GLOBAL__N_17cgdebug20safe_aperture_engageE & 1) == 0) {
      if ((__ZN2WS8Displays12_GLOBAL__N_112_GLOBAL__N_17cgdebug21safe_aperture_disableE & 1) != 0) {
        return 0;
      }
      uVar3 = (**(code **)(*param_1 + 0x160))(param_1);
      if ((uVar3 & 1) == 0) {
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182ad90a0);
          (*pcVar1)();
        }
                    /* WARNING: Could not recover jumptable at 0x000182ad90a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        uVar2 = (**(code **)(*param_1 + 0x158))(param_1);
        return uVar2;
      }
    }
    uVar2 = 1;
  }
  return uVar2;
}

