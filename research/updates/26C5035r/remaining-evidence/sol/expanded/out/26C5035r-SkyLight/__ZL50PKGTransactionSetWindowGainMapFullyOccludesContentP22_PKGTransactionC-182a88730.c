
/* WARNING: Removing unreachable block (ram,0x000182a88ab8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__ZL50PKGTransactionSetWindowGainMapFullyOccludesContentP22_PKGTransactionContext(long param_1)

{
  ulong uVar1;
  byte bVar2;
  ulong uVar3;
  long lVar4;
  long lVar5;
  byte *pbVar6;
  long unaff_x19;
  undefined8 uVar7;
  undefined8 uVar8;
  ulong unaff_x22;
  undefined1 auVar9 [16];
  undefined1 *puStack_c0;
  undefined8 uStack_b8;
  code *pcStack_b0;
  undefined *puStack_a8;
  long lStack_a0;
  long lStack_98;
  ulong uStack_90;
  undefined8 uStack_88;
  long lStack_80;
  long lStack_78;
  long lStack_70;
  code *pcStack_68;
  undefined1 *local_60;
  undefined8 local_58;
  code *local_50;
  undefined *puStack_48;
  long local_40;
  undefined8 local_38;
  
  local_38 = *_DAT_1e01cbd68;
  local_60 = &SUB_aaaaaaaaaaaaaaaa;
  uVar3 = __SLSTransactionDecode_packed64(param_1 + 0x10,&local_60);
  if (((uVar3 & 1) == 0) || (*(long *)(param_1 + 0x18) == 0)) {
LAB_182a888a4:
    uVar8 = 0;
  }
  else {
    pbVar6 = *(byte **)(param_1 + 0x10);
    *(byte **)(param_1 + 0x10) = pbVar6 + 1;
    *(long *)(param_1 + 0x18) = *(long *)(param_1 + 0x18) + -1;
    if (pbVar6 == (byte *)0x0) goto LAB_182a888a4;
    lVar4 = *(long *)(param_1 + 8);
    lVar5 = unaff_x19;
    if ((lVar4 == 0) || ((*(ushort *)(lVar4 + 0x2e0) >> 8 & 1) == 0)) {
LAB_182a888e0:
      uVar8 = 1;
      unaff_x19 = lVar5;
    }
    else {
      bVar2 = *pbVar6;
      unaff_x22 = (ulong)bVar2;
      uVar8 = 1;
      lVar5 = __ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj
                        (lVar4,(ulong)local_60 & 0xffffffff,1,0,0);
      if (lVar5 != 0) {
        param_1 = *(long *)(param_1 + 8);
        uVar3 = *(ulong *)(lVar5 + 0x970);
        if ((((uVar3 & 4) == 0 ^ bVar2) & 1) == 0) {
          uVar1 = 4;
          if ((bVar2 & 1) == 0) {
            uVar1 = 0;
          }
          *(ulong *)(lVar5 + 0x970) = uVar3 & 0xfffffffffffffffb | uVar1;
          if ((uVar3 >> 0x3e & 1) != 0) {
            lVar4 = _CGXCreateScreenVisibleFrameShapeForWindow(lVar5);
            uVar3 = func_0x00018807f130();
            if ((uVar3 & 1) == 0) {
              _CGXInvalidateDisplayShape(*(undefined8 *)(lVar5 + 0x30),lVar5,lVar4);
              _CGXScheduleUpdateAllDisplays
                        (*(undefined8 *)(lVar5 + 0x30),0,&cfstringStruct_1e2259d50);
            }
            if (lVar4 != 0) {
              func_0x000188073780(lVar4);
            }
          }
        }
        if ((bVar2 & 1) == 0) {
          _WSConnectionInvalidateTrackedOverride(*(undefined8 *)(lVar5 + 0x960));
        }
        else {
          local_60 = _DAT_1e01cbd48;
          local_58 = DAT_182c55268;
          local_50 = 
          ____ZN9CGXWindow35set_gain_map_fully_occludes_contentEP13CGXConnectionb_block_invoke;
          puStack_48 = &___block_descriptor_40_e5_v8__0l;
          local_40 = lVar5;
          _WSConnectionTrackOverrideImpl
                    (param_1,&local_60,lVar5 + 0x960,"set_gain_map_fully_occludes_content");
        }
        goto LAB_182a888e0;
      }
    }
  }
  if (*_DAT_1e01cbd68 == local_38) {
    return uVar8;
  }
  lVar5 = func_0x00018806c140();
  pcStack_68 = 
  __ZL56PKGTransactionSetWindowSupportsNonCompositingGainMapModeP22_PKGTransactionContext;
  lStack_98 = *_DAT_1e01cbd68;
  puStack_c0 = &SUB_aaaaaaaaaaaaaaaa;
  uStack_90 = unaff_x22;
  uStack_88 = uVar8;
  lStack_80 = param_1;
  lStack_78 = unaff_x19;
  lStack_70 = (long)register0x00000008 + -0x10;
  uVar3 = __SLSTransactionDecode_packed64(lVar5 + 0x10,&puStack_c0);
  if (((uVar3 & 1) != 0) && (*(long *)(lVar5 + 0x18) != 0)) {
    pbVar6 = *(byte **)(lVar5 + 0x10);
    *(byte **)(lVar5 + 0x10) = pbVar6 + 1;
    *(long *)(lVar5 + 0x18) = *(long *)(lVar5 + 0x18) + -1;
    if (pbVar6 != (byte *)0x0) {
      lVar4 = *(long *)(lVar5 + 8);
      if ((lVar4 == 0) || ((*(ushort *)(lVar4 + 0x2e0) >> 8 & 1) == 0)) {
        uVar8 = 1;
      }
      else {
        bVar2 = *pbVar6;
        uVar8 = 1;
        lVar4 = __ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj
                          (lVar4,(ulong)puStack_c0 & 0xffffffff,1,0,0);
        if (lVar4 != 0) {
          uVar7 = *(undefined8 *)(lVar5 + 8);
          if ((((*(ulong *)(lVar4 + 0x970) & 8) == 0 ^ bVar2) & 1) == 0) {
            uVar3 = 8;
            if ((bVar2 & 1) == 0) {
              uVar3 = 0;
            }
            *(ulong *)(lVar4 + 0x970) = *(ulong *)(lVar4 + 0x970) & 0xfffffffffffffff7 | uVar3;
            __ZN9CGXWindow24invalidate_visible_shapeEv(lVar4);
          }
          if ((bVar2 & 1) == 0) {
            _WSConnectionInvalidateTrackedOverride(*(undefined8 *)(lVar4 + 0x968));
          }
          else {
            puStack_c0 = _DAT_1e01cbd48;
            uStack_b8 = DAT_182c55268;
            pcStack_b0 = 
            ____ZN9CGXWindow38set_wants_noncompositing_gain_map_modeEP13CGXConnectionb_block_invoke;
            puStack_a8 = &___block_descriptor_40_e5_v8__0l;
            lStack_a0 = lVar4;
            _WSConnectionTrackOverrideImpl
                      (uVar7,&puStack_c0,lVar4 + 0x968,"set_wants_noncompositing_gain_map_mode");
          }
        }
      }
      goto LAB_182a8896c;
    }
  }
  uVar8 = 0;
LAB_182a8896c:
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar8;
  }
  auVar9 = func_0x00018806c140();
  uVar8 = _connection_holds_rights_on_window
                    (*(undefined8 *)(*(long *)(auVar9._0_8_ + 0x20) + 8),4,auVar9._8_8_,1,0x11);
  if ((int)uVar8 == 0) {
    return uVar8;
  }
  uVar8 = _WSWindowResetSpaces(auVar9._8_8_);
  return uVar8;
}

