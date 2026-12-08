
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _SLAccessControlAuditTokenCheckForTarget
               (undefined8 *param_1,undefined8 *param_2,long param_3,undefined8 *param_4)

{
  undefined8 *puVar1;
  bool bVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  code *extraout_x8;
  code *pcVar6;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined8 uStack_58;
  long local_48;
  
  local_48 = *_DAT_1e01eb5c8;
  if (((__ZGVZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app & 1) == 0) &&
     (iVar3 = func_0x00018806e480(&
                                  __ZGVZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app
                                 ), iVar3 != 0)) {
    __ZZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app =
         (code *)__ZN12_GLOBAL__N_117tcc_lookup_symbolEPKc
                           ("tcc_indirect_object_create_with_target_app_audit_token");
    func_0x00018806e490(&__ZGVZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app);
  }
  if (((__ZGVZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target & 1) == 0) &&
     (iVar3 = func_0x00018806e480(&
                                  __ZGVZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target
                                 ), iVar3 != 0)) {
    __ZZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target =
         (code *)__ZN12_GLOBAL__N_117tcc_lookup_symbolEPKc
                           ("tcc_authorization_check_audit_token_with_indirect_object");
    func_0x00018806e490(&__ZGVZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target);
  }
  puVar1 = &__ZZ20SLSDFRSetDimmingStepE4once;
  if (__ZZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app == (code *)0x0 ||
      __ZZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target == (code *)0x0) {
    bVar2 = false;
  }
  else {
    uStack_68 = param_2[1];
    local_70 = *param_2;
    uStack_58 = param_2[3];
    uStack_60 = param_2[2];
    puVar4 = (undefined8 *)
             (*__ZZ39SLAccessControlAuditTokenCheckForTargetE17create_target_app)(&local_70);
    bVar2 = false;
    if (puVar4 != (undefined8 *)0x0) {
      uStack_68 = param_1[1];
      local_70 = *param_1;
      uStack_58 = param_1[3];
      uStack_60 = param_1[2];
      pcVar6 = __ZZ39SLAccessControlAuditTokenCheckForTargetE17check_with_target;
      if ((int)param_4 == 0) {
        uVar5 = 0;
        goto LAB_18288d504;
      }
      param_4 = &__ZZ20SLSDFRSetDimmingStepE4once;
      if ((__ZGVZN12_GLOBAL__N_118tcc_prompt_optionsEvE7options & 1) == 0) goto LAB_18288d5d8;
      goto LAB_18288d4f8;
    }
  }
  while (puVar4 = puVar1, *_DAT_1e01eb5c8 != local_48) {
    func_0x00018806c140(bVar2);
    pcVar6 = extraout_x8;
LAB_18288d5d8:
    iVar3 = func_0x00018806e480(&__ZGVZN12_GLOBAL__N_118tcc_prompt_optionsEvE7options);
    if (iVar3 != 0) {
      uVar5 = __ZZN12_GLOBAL__N_118tcc_prompt_optionsEvENK3__0clEv();
      param_4[0x6a] = uVar5;
      func_0x00018806e490(&__ZGVZN12_GLOBAL__N_118tcc_prompt_optionsEvE7options);
    }
LAB_18288d4f8:
    uVar5 = param_4[0x6a];
LAB_18288d504:
    param_3 = (*pcVar6)(param_3,&local_70,puVar4,uVar5);
    func_0x000188073780(puVar4);
    bVar2 = param_3 == 2 || param_3 == 8;
    puVar1 = puVar4;
  }
  return;
}

