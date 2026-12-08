
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSAuditTokenHoldsCachedProcessRight(undefined8 *param_1,undefined8 *param_2,code *param_3)

{
  undefined8 uVar1;
  int iVar2;
  int iVar3;
  ulong uVar4;
  ulong uVar5;
  undefined8 *puVar6;
  long lVar7;
  long lVar8;
  undefined8 in_x6;
  undefined8 in_x7;
  ulong unaff_x19;
  ulong uVar9;
  ulong unaff_x22;
  long lVar10;
  undefined1 auVar11 [16];
  undefined4 local_190;
  undefined8 local_18c;
  undefined8 local_180;
  long local_178;
  undefined8 *local_170;
  undefined8 *puStack_168;
  ulong local_160;
  undefined *puStack_158;
  undefined1 local_150 [16];
  long **local_140;
  undefined8 uStack_138;
  undefined8 local_130;
  long local_128;
  long *local_120;
  undefined8 uStack_118;
  undefined8 local_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  long local_e8;
  ulong local_e0;
  ulong uStack_d8;
  ulong local_d0;
  ulong uStack_c8;
  long local_c0 [3];
  undefined8 uStack_a8;
  undefined8 local_a0;
  undefined *puStack_98;
  undefined8 *local_90;
  int local_88;
  undefined8 local_80;
  undefined8 *puStack_78;
  undefined8 local_70;
  ulong local_68;
  undefined8 local_58;
  
  local_58 = *_DAT_1e01cc7f0;
  puStack_78 = (undefined8 *)param_1[1];
  local_80 = *param_1;
  local_68 = param_1[3];
  local_70 = param_1[2];
  uStack_a8 = param_1[1];
  local_c0[2] = *param_1;
  puStack_98 = (undefined *)param_1[3];
  local_a0 = param_1[2];
  uVar4 = func_0x000188080a10(local_c0 + 2);
  uVar5 = func_0x000188080a20(&local_80);
  iVar3 = (int)uVar4;
  if (iVar3 == 0) {
    uVar9 = (ulong)*(byte *)(param_2 + 4);
  }
  else {
    iVar2 = func_0x00018806c420();
    if (iVar3 == iVar2) {
      uVar9 = 1;
      unaff_x19 = uVar5;
    }
    else {
      unaff_x19 = uVar4 & 0xffffffff | uVar5 << 0x20;
      if (_getProcessCredentialCache_onceToken != -1) {
        func_0x000188076550(&_getProcessCredentialCache_onceToken,&___block_literal_global_100);
      }
      if (_getProcessCredentialCache_processCredentialCache == (undefined8 *)0x0) {
        unaff_x22 = 0;
      }
      else {
        unaff_x22 = func_0x000188073100(_getProcessCredentialCache_processCredentialCache,unaff_x19)
        ;
      }
      if ((param_2[3] & unaff_x22) == 0) {
        uStack_a8 = param_1[1];
        local_c0[2] = *param_1;
        puStack_98 = (undefined *)param_1[3];
        local_a0 = param_1[2];
        uVar9 = (*param_3)(local_c0 + 2,*param_2);
        lVar8 = 0x10;
        if ((int)uVar9 == 0) {
          lVar8 = 8;
        }
        param_1 = *(undefined8 **)((long)param_2 + lVar8);
        if (_getProcessCredentialCache_onceToken != -1) {
          func_0x000188076550(&_getProcessCredentialCache_onceToken,&___block_literal_global_100);
        }
        param_2 = _getProcessCredentialCache_processCredentialCache;
        if (_getProcessCredentialCache_processCredentialCache != (undefined8 *)0x0) {
          iVar2 = func_0x000188073080(_getProcessCredentialCache_processCredentialCache,unaff_x19);
          if (iVar2 == 0) {
            local_90 = &local_80;
            local_80 = 0;
            local_70 = DAT_182c2b0e8;
            local_68 = local_68 & 0xffffffff00000000;
            local_c0[2] = _DAT_1e01cc7d0;
            uStack_a8 = DAT_182c2b0f0;
            local_a0 = 0x18271a7bc;
            puStack_98 = &___block_descriptor_tmp_104_2906;
            local_88 = iVar3;
            puStack_78 = local_90;
            _WSDoWithCredentials(0x5000000000,local_c0 + 2);
            if (*(int *)(puStack_78 + 3) != 0) {
              func_0x000188073140(param_2,unaff_x19,(ulong)param_1 | unaff_x22);
              _register_for_port_notification_in_session
                        (*(undefined4 *)(puStack_78 + 3),_processCredentialCacheRemoveDeadProcess,
                         unaff_x19,0);
            }
            func_0x00018806c020(&local_80,8);
          }
          else {
            func_0x000188073140(param_2,unaff_x19,(ulong)param_1 | unaff_x22);
          }
        }
      }
      else {
        uVar9 = (ulong)((param_2[2] & unaff_x22) != 0);
      }
    }
  }
  if (*_DAT_1e01cc7f0 == local_58) {
    return uVar9;
  }
  auVar11 = func_0x00018806c140();
  puVar6 = auVar11._0_8_;
  local_c0[1] = 0x18271a484;
  local_e8 = *_DAT_1e01cc7f0;
  local_e0 = unaff_x22;
  uStack_d8 = uVar9;
  local_d0 = uVar4;
  uStack_c8 = unaff_x19;
  local_c0[0] = (long)register0x00000008 + -0x10;
  if (_audit_token_check_tcc_access_TCCAccessPreflightWithAuditToken == (code *)0x0) {
    _audit_token_check_tcc_access_TCCAccessPreflightWithAuditToken =
         (code *)_tcc_lookup_symbol("TCCAccessPreflightWithAuditToken");
    uVar4 = 0;
    if (_audit_token_check_tcc_access_TCCAccessPreflightWithAuditToken != (code *)0x0)
    goto LAB_18271a4d8;
  }
  else {
LAB_18271a4d8:
    uStack_108 = puVar6[1];
    local_110 = *puVar6;
    uStack_f8 = puVar6[3];
    uStack_100 = puVar6[2];
    iVar3 = (*_audit_token_check_tcc_access_TCCAccessPreflightWithAuditToken)
                      (auVar11._8_8_,&local_110,0);
    uVar4 = (ulong)(iVar3 == 0);
  }
  if (*_DAT_1e01cc7f0 == local_e8) {
    return uVar4;
  }
  func_0x00018806c140(uVar4);
  uStack_118 = 0x18271a528;
  local_128 = *_DAT_1e01cc7f0;
  local_120 = local_c0;
  _getProcessCredentialCache_processCredentialCache = (undefined8 *)func_0x0001880730a0(0,0,0,0);
  local_130 = 0;
  iVar3 = func_0x000188080e40("com.apple.tcc.access.changed",(long)&local_130 + 4,0,&local_130);
  if (iVar3 == 0) {
    uVar4 = _register_for_port_data_in_session(local_130._4_4_,0x18271a5ec,(long)(int)local_130,0);
    if (*_DAT_1e01cc7f0 == local_128) {
      return uVar4;
    }
  }
  else {
    func_0x00018806e460("getProcessCredentialCache_block_invoke","Credentials.c",0x226,
                        "status == NOTIFY_STATUS_OK");
  }
  func_0x00018806c140();
  puStack_158 = &DAT_1eb125000;
  uStack_138 = 0x18271a5ec;
  local_178 = *_DAT_1e01cc7f0;
  local_170 = param_1;
  puStack_168 = param_2;
  local_160 = unaff_x22;
  local_140 = &local_120;
  local_150 = auVar11;
  if (_getProcessCredentialCache_onceToken != -1) {
    func_0x000188076550(&_getProcessCredentialCache_onceToken,&___block_literal_global_100);
  }
  uVar1 = _getProcessCredentialCache_processCredentialCache;
  uVar4 = func_0x0001880730c0(_getProcessCredentialCache_processCredentialCache);
  if (uVar4 != 0) {
    uVar5 = -uVar4;
    if ((long)uVar4 >= 0) {
      uVar5 = uVar4;
    }
    if (uVar5 >> 0x3d != 0 || uVar5 * 8 != 0 && (long)uVar4 < 0) {
      local_180 = 0;
      func_0x00018806c2b0(&local_180,
                          "ProcessCredentialCache claims %ld entries, the data for which would overflow."
                         );
      _SLSLogBreak();
      uVar1 = _default_log;
      iVar3 = func_0x0001880770a0(_default_log,0x10);
      if (iVar3 != 0) {
        local_190 = (undefined4)DAT_182c2b138;
        local_18c = local_180;
        func_0x000188075f50(&MACH_HEADER,uVar1,0x10,"%s",&local_190,0xc,in_x6,in_x7,uVar4);
      }
      DAT_1eb11e7f0 = local_180;
      func_0x00018806c270();
      goto LAB_18271a7b8;
    }
    lVar8 = uVar5 * -8;
    if (-1 < (long)uVar4) {
      lVar8 = uVar5 * 8;
    }
    lVar7 = func_0x00018806c4f0(lVar8,0x9bda18f9);
    lVar8 = func_0x00018806c4f0(lVar8,0xee366db1);
    func_0x0001880730e0(uVar1,lVar7,lVar8);
    if (0 < (long)uVar4) {
      lVar10 = 0;
      do {
        uVar5 = *(ulong *)(lVar8 + lVar10 * 8);
        if ((uVar5 & 0xfffffffffffffc3c) != uVar5) {
          func_0x000188073140(uVar1,*(undefined8 *)(lVar7 + lVar10 * 8));
        }
        lVar10 = lVar10 + 1;
        uVar4 = uVar4 - 1;
      } while (uVar4 != 0);
    }
    func_0x00018806c3d0(lVar8);
    func_0x00018806c3d0(lVar7);
  }
  if (*_DAT_1e01cc7f0 == local_178) {
    return 0;
  }
LAB_18271a7b8:
  func_0x00018806c140();
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

