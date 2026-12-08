
void ____AXAnyTargetAccessAvailable_block_invoke(void)

{
  int iVar1;
  long lVar2;
  
  lVar2 = _TCCLibraryCore(0);
  if ((((lVar2 == 0) || (lVar2 = _getkTCCServiceAccessibilityPerTargetSymbolLoc(), lVar2 == 0)) ||
      (lVar2 = _TCCLibraryCore(0), lVar2 == 0)) ||
     (lVar2 = _gettcc_authorization_get_fine_grained_statusSymbolLoc(), lVar2 == 0)) {
    __AXAnyTargetAccessAvailable_available = false;
  }
  else {
    iVar1 = _AXTCCChangeObserverCanReachTCCD();
    __AXAnyTargetAccessAvailable_available = iVar1 != 0;
  }
  return;
}

