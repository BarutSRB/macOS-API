
void __AXRegisterControlComputerAccessForDestination
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  uVar3 = _AXPerAppPermissionsFeatureEnabled();
  uVar4 = func_0x000198104560();
  iVar2 = _AXShouldReportRefusalForDestination(uVar3,param_1,uVar4);
  if (iVar2 == 0) {
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x192a027f4);
    (*pcVar1)();
  }
  _registerControlComputerAccessForDestination(param_1,param_2,param_3,0);
  return;
}

