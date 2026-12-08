
/* WARNING: Removing unreachable block (ram,0x000182719f64) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _audit_token_has_entitlement(long *param_1,undefined8 param_2)

{
  bool bVar1;
  long lVar2;
  long lVar3;
  ulong uVar4;
  undefined8 *puVar5;
  undefined8 uVar6;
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
  long *plStack_60;
  code *pcStack_58;
  long local_50;
  long lStack_48;
  long lStack_40;
  long lStack_38;
  long local_28;
  
  local_28 = *_DAT_1e01cc7f0;
  lStack_48 = param_1[1];
  local_50 = *param_1;
  lStack_38 = param_1[3];
  lStack_40 = param_1[2];
  lVar2 = func_0x0001880803a0(0,&local_50);
  if (lVar2 == 0) {
    bVar1 = *_DAT_1e01640b8 == 0;
  }
  else {
    lVar3 = func_0x00018807aca0(lVar2,param_2,0);
    bVar1 = lVar3 == *_DAT_1e01640b8;
    if (lVar3 != 0) {
      func_0x000188073780();
    }
    func_0x000188073780(lVar2);
  }
  if (*_DAT_1e01cc7f0 == local_28) {
    return (ulong)bVar1;
  }
  func_0x00018806c140();
  pcStack_58 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_68 = *_DAT_1e01cc7f0;
  plStack_60 = (long *)((long)register0x00000008 + -0x10);
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar4 = 0;
  }
  else {
    uStack_88 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_90 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_78 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_80 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar4 = _audit_token_has_entitlement(&uStack_90,&cfstringStruct_1e22632f0);
  }
  if (*_DAT_1e01cc7f0 == lStack_68) {
    return uVar4;
  }
  puVar5 = (undefined8 *)func_0x00018806c140(uVar4);
  pcStack_98 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_a8 = *_DAT_1e01cc7f0;
  uStack_c8 = puVar5[1];
  uStack_d0 = *puVar5;
  uStack_b8 = puVar5[3];
  uStack_c0 = puVar5[2];
  pplStack_a0 = &plStack_60;
  uVar4 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_d0,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01cc7f0 == lStack_a8) {
    return uVar4;
  }
  func_0x00018806c140();
  pcStack_d8 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_e8 = *_DAT_1e01cc7f0;
  ppplStack_e0 = &pplStack_a0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar4 = 0;
  }
  else {
    uStack_108 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_110 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_f8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_100 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar4 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_110,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01cc7f0 == lStack_e8) {
    return uVar4;
  }
  uVar6 = func_0x00018806c140(uVar4);
  pcStack_118 = _caller_has_entitlement;
  lStack_128 = *_DAT_1e01cc7f0;
  ppplStack_120 = (long ***)&ppplStack_e0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar4 = 0;
  }
  else {
    uStack_148 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_150 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_138 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_140 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar4 = _audit_token_has_entitlement(&uStack_150,uVar6);
  }
  if (*_DAT_1e01cc7f0 == lStack_128) {
    return uVar4;
  }
  func_0x00018806c140(uVar4);
  uVar4 = _caller_has_entitlement(&cfstringStruct_1e2263410);
  if (((uVar4 & 1) == 0) &&
     (uVar4 = _caller_has_entitlement(&cfstringStruct_1e22633f0), (uVar4 & 1) == 0)) {
    uVar4 = _caller_has_entitlement(&cfstringStruct_1e22633d0);
    return uVar4;
  }
  return 1;
}

