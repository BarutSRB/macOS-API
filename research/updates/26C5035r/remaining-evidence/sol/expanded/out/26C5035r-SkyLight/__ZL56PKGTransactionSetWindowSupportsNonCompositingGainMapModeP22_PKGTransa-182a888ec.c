
/* WARNING: Removing unreachable block (ram,0x000182a88ab8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__ZL56PKGTransactionSetWindowSupportsNonCompositingGainMapModeP22_PKGTransactionContext
          (long param_1)

{
  byte bVar1;
  ulong uVar2;
  long lVar3;
  byte *pbVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  undefined1 *local_60;
  undefined8 local_58;
  code *local_50;
  undefined *puStack_48;
  long local_40;
  long local_38;
  
  local_38 = *_DAT_1e01cbd68;
  local_60 = &SUB_aaaaaaaaaaaaaaaa;
  uVar2 = __SLSTransactionDecode_packed64(param_1 + 0x10,&local_60);
  if (((uVar2 & 1) != 0) && (*(long *)(param_1 + 0x18) != 0)) {
    pbVar4 = *(byte **)(param_1 + 0x10);
    *(byte **)(param_1 + 0x10) = pbVar4 + 1;
    *(long *)(param_1 + 0x18) = *(long *)(param_1 + 0x18) + -1;
    if (pbVar4 != (byte *)0x0) {
      lVar3 = *(long *)(param_1 + 8);
      if ((lVar3 == 0) || ((*(ushort *)(lVar3 + 0x2e0) >> 8 & 1) == 0)) {
        uVar6 = 1;
      }
      else {
        bVar1 = *pbVar4;
        uVar6 = 1;
        lVar3 = __ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj
                          (lVar3,(ulong)local_60 & 0xffffffff,1,0,0);
        if (lVar3 != 0) {
          uVar5 = *(undefined8 *)(param_1 + 8);
          if ((((*(ulong *)(lVar3 + 0x970) & 8) == 0 ^ bVar1) & 1) == 0) {
            uVar2 = 8;
            if ((bVar1 & 1) == 0) {
              uVar2 = 0;
            }
            *(ulong *)(lVar3 + 0x970) = *(ulong *)(lVar3 + 0x970) & 0xfffffffffffffff7 | uVar2;
            __ZN9CGXWindow24invalidate_visible_shapeEv(lVar3);
          }
          if ((bVar1 & 1) == 0) {
            _WSConnectionInvalidateTrackedOverride(*(undefined8 *)(lVar3 + 0x968));
          }
          else {
            local_60 = _DAT_1e01cbd48;
            local_58 = DAT_182c55268;
            local_50 = 
            ____ZN9CGXWindow38set_wants_noncompositing_gain_map_modeEP13CGXConnectionb_block_invoke;
            puStack_48 = &___block_descriptor_40_e5_v8__0l;
            local_40 = lVar3;
            _WSConnectionTrackOverrideImpl
                      (uVar5,&local_60,lVar3 + 0x968,"set_wants_noncompositing_gain_map_mode");
          }
        }
      }
      goto LAB_182a8896c;
    }
  }
  uVar6 = 0;
LAB_182a8896c:
  if (*_DAT_1e01cbd68 == local_38) {
    return uVar6;
  }
  auVar7 = func_0x00018806c140();
  uVar6 = _connection_holds_rights_on_window
                    (*(undefined8 *)(*(long *)(auVar7._0_8_ + 0x20) + 8),4,auVar7._8_8_,1,0x11);
  if ((int)uVar6 == 0) {
    return uVar6;
  }
  uVar6 = _WSWindowResetSpaces(auVar7._8_8_);
  return uVar6;
}

