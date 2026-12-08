
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __AXPerTargetDecisionForThisProcessToBundleIdentifier(undefined8 param_1)

{
  int iVar1;
  long lVar2;
  ulong uVar3;
  code *pcVar4;
  undefined8 uVar5;
  ulong *puVar6;
  undefined8 local_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 local_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  undefined4 local_138 [64];
  long local_38;
  
  local_38 = *_DAT_1e01eb5c8;
  lVar2 = _TCCLibraryCore(0);
  uVar3 = 0;
  if ((((lVar2 != 0) &&
       (lVar2 = _getkTCCServiceAccessibilityPerTargetSymbolLoc(), uVar3 = 0, lVar2 != 0)) &&
      (lVar2 = _TCCLibraryCore(0), uVar3 = 0, lVar2 != 0)) &&
     (lVar2 = _gettcc_indirect_object_create_with_target_app_bundle_identifierSymbolLoc(), uVar3 = 0
     , lVar2 != 0)) {
    uStack_158 = 0;
    local_160 = 0;
    uStack_148 = 0;
    uStack_150 = 0;
    local_138[0] = 8;
    iVar1 = func_0x000198107450(*_DAT_1e01eb850,0xf,&local_160,local_138);
    if (iVar1 == 0) {
      uVar3 = func_0x000198105f40(param_1,local_138,0x100,0x8000100);
      if ((int)uVar3 != 0) {
        pcVar4 = (code *)_gettcc_indirect_object_create_with_target_app_bundle_identifierSymbolLoc()
        ;
        if (pcVar4 == (code *)0x0) {
          uVar3 = __AXPerTargetDecisionForThisProcessToBundleIdentifier_cold_1();
          goto LAB_192a06614;
        }
        lVar2 = (*pcVar4)(local_138);
        uVar3 = 0;
        if (lVar2 != 0) {
          uVar5 = _getkTCCServiceAccessibilityPerTarget();
          uStack_178 = uStack_158;
          local_180 = local_160;
          uStack_168 = uStack_148;
          uStack_170 = uStack_150;
          uVar5 = func_0x00019810ded0(uVar5,&local_180,lVar2,0);
          func_0x000198107270(lVar2);
          uVar3 = _AXPerTargetDecisionForRight(uVar5);
        }
      }
    }
    else {
      uVar3 = 0;
    }
  }
  if (*_DAT_1e01eb5c8 == local_38) {
    return uVar3;
  }
LAB_192a06614:
  func_0x000198104320(uVar3);
  puVar6 = (ulong *)_getkTCCServiceAccessibilityPerTargetSymbolLoc();
  if (puVar6 != (ulong *)0x0) {
    return *puVar6;
  }
  __AXPerTargetDecisionForThisProcessToBundleIdentifier_cold_1();
  if (__AXAnyTargetAccessAvailable_onceToken != -1) {
    __AXAnyTargetAccessAvailable_cold_1();
  }
  return (ulong)__AXAnyTargetAccessAvailable_available;
}

