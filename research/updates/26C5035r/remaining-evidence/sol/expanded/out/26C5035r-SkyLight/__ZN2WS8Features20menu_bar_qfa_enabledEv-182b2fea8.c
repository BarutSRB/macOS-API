
bool __ZN2WS8Features20menu_bar_qfa_enabledEv(void)

{
  uint uVar1;
  ulong uVar2;
  
  uVar2 = func_0x000188075f30("MenuBar","MenuBarQFA");
  if ((uVar2 & 1) == 0) {
    uVar1 = func_0x000188075f30("MenuBar","LiveActivitiesQFA");
  }
  else {
    uVar1 = 1;
  }
  return uVar1 != __ZN7cgdebugL22invert_ff_menu_bar_qfaE;
}

