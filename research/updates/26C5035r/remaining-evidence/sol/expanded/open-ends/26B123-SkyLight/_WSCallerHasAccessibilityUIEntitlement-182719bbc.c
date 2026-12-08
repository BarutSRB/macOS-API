
/* WARNING: Removing unreachable block (ram,0x000182719f64) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSCallerHasAccessibilityUIEntitlement(void)

{
  bool bVar1;
  ulong uVar2;
  long lVar3;
  long lVar4;
  undefined8 *puVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  long lStack_168;
  undefined8 ****ppppuStack_160;
  code *pcStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined8 uStack_138;
  long lStack_128;
  long ***ppplStack_120;
  code *pcStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  long lStack_e8;
  long ***ppplStack_e0;
  code *pcStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  long lStack_a8;
  long **pplStack_a0;
  code *pcStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  long lStack_68;
  long *plStack_50;
  code *pcStack_48;
  long local_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  long local_18;
  
  local_18 = *_DAT_1e01cc7f0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_38 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    local_40 = *(long *)(_sCurrentTrailer + 0x14);
    uStack_28 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_30 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&local_40,&_kWSEntitlementAccessibilityUI,_audit_token_has_entitlement);
  }
  if (*_DAT_1e01cc7f0 == local_18) {
    return uVar2;
  }
  auVar7 = func_0x00018806c140(uVar2);
  puVar5 = auVar7._0_8_;
  pcStack_48 = _audit_token_has_entitlement;
  lStack_68 = *_DAT_1e01cc7f0;
  uStack_88 = puVar5[1];
  uStack_90 = *puVar5;
  uStack_78 = puVar5[3];
  uStack_80 = puVar5[2];
  plStack_50 = (long *)((long)register0x00000008 + -0x10);
  lVar3 = func_0x0001880803a0(0,&uStack_90);
  if (lVar3 == 0) {
    bVar1 = *_DAT_1e01640b8 == 0;
  }
  else {
    lVar4 = func_0x00018807aca0(lVar3,auVar7._8_8_,0);
    bVar1 = lVar4 == *_DAT_1e01640b8;
    if (lVar4 != 0) {
      func_0x000188073780();
    }
    func_0x000188073780(lVar3);
  }
  if (*_DAT_1e01cc7f0 == lStack_68) {
    return (ulong)bVar1;
  }
  func_0x00018806c140();
  pcStack_98 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_a8 = *_DAT_1e01cc7f0;
  pplStack_a0 = &plStack_50;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_c8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_d0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_b8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_c0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _audit_token_has_entitlement(&uStack_d0,&cfstringStruct_1e22632f0);
  }
  if (*_DAT_1e01cc7f0 == lStack_a8) {
    return uVar2;
  }
  puVar5 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_d8 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_e8 = *_DAT_1e01cc7f0;
  uStack_108 = puVar5[1];
  uStack_110 = *puVar5;
  uStack_f8 = puVar5[3];
  uStack_100 = puVar5[2];
  ppplStack_e0 = &pplStack_a0;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_110,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01cc7f0 == lStack_e8) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_118 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_128 = *_DAT_1e01cc7f0;
  ppplStack_120 = (long ***)&ppplStack_e0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_148 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_150 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_138 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_140 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_150,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01cc7f0 == lStack_128) {
    return uVar2;
  }
  uVar6 = func_0x00018806c140(uVar2);
  pcStack_158 = _caller_has_entitlement;
  lStack_168 = *_DAT_1e01cc7f0;
  ppppuStack_160 = &ppplStack_120;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_188 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_190 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_178 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_180 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _audit_token_has_entitlement(&uStack_190,uVar6);
  }
  if (*_DAT_1e01cc7f0 == lStack_168) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  uVar2 = _caller_has_entitlement(&cfstringStruct_1e2263410);
  if (((uVar2 & 1) == 0) &&
     (uVar2 = _caller_has_entitlement(&cfstringStruct_1e22633f0), (uVar2 & 1) == 0)) {
    uVar2 = _caller_has_entitlement(&cfstringStruct_1e22633d0);
    return uVar2;
  }
  return 1;
}

