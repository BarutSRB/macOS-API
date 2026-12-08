
undefined8
_connection_holds_rights_on_window
          (long param_1,ulong param_2,long param_3,undefined8 param_4,undefined8 param_5)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  uVar2 = 0;
  if ((param_1 != 0) && (param_3 != 0)) {
    if ((*(byte *)(param_3 + 0x966) >> 2 & 1) == 0) {
      uVar3 = __ConnectionCheckUniversalOwnerAccess(param_1,param_5);
      if ((uVar3 & 1) == 0) {
        if ((param_2 & 0x30007) == 0) {
          return 0;
        }
        if ((param_2 & 0xfffcfff8) != 0) {
          return 0;
        }
        if (((((uint)param_5 >> 2 & 1) == 0) || (*(int *)(param_3 + 0x8dc) != 2)) ||
           (*(long *)(param_3 + 0x30) != 0)) {
          if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
            pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182864934);
            (*pcVar1)();
          }
          uVar2 = __ConnectionHoldsRightsOnWindow(param_1,param_2,param_3,param_4);
          return uVar2;
        }
      }
      uVar2 = 1;
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}

