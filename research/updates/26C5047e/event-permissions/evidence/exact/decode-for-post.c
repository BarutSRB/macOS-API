
undefined8 __ZL24decodeEventRecordForPostP14SLSEventRecordPv(long param_1,long *param_2)

{
  uint uVar1;
  undefined4 uVar2;
  long lVar3;
  code *pcVar4;
  int iVar5;
  uint uVar6;
  ulong uVar7;
  undefined8 uVar8;
  long lVar9;
  ulong unaff_x30;
  double dVar10;
  
  lVar9 = *param_2;
  _CGXMarkUpSyntheticEvent();
  if (((((*(byte *)(param_1 + 0x54) >> 2 & 1) == 0) || (*(int *)(param_1 + 0x48) != 0)) &&
      ((*(uint *)(param_1 + 8) & 0xfffffffe) == 10)) && (*(short *)(param_1 + 0x90) == 0x7f)) {
    return 0x3e9;
  }
  iVar5 = _WSEventIsQuarantined(param_1);
  if (((iVar5 != 0) &&
      ((0x1e < *(uint *)(param_1 + 8) ||
       ((0x4981a0e1U >> (ulong)(*(uint *)(param_1 + 8) & 0x1f) & 1) == 0)))) &&
     (uVar7 = _WSEventIsPerTargetPostableInteraction(param_1), (uVar7 & 1) == 0)) {
    _WSRestrictedPosterLogReject("a record post of a type it may not post",param_1);
    return 0x3e9;
  }
  uVar1 = *(uint *)(lVar9 + 0x110);
  if ((int)param_2[2] == 0) {
    if (uVar1 != 0) {
      *(undefined4 *)(lVar9 + 0x110) = 0;
      _CGXUpdateSyntheticEventFlagsSet();
    }
  }
  else {
    if (*(int *)(param_1 + 8) == 0xc) {
      *(undefined4 *)(lVar9 + 0x110) = *(undefined4 *)(param_1 + 0x38);
      _CGXUpdateSyntheticEventFlagsSet();
    }
    uVar6 = _CGXCurrentEventFlags();
    *(uint *)(param_1 + 0x38) = *(uint *)(param_1 + 0x38) | uVar6;
  }
  uVar6 = *(uint *)(lVar9 + 0x110);
  iVar5 = _WSEventIsQuarantined(param_1);
  if ((iVar5 != 0) && ((uVar6 & (uVar1 ^ 0xffffffff)) != 0)) {
    *(uint *)(lVar9 + 0x110) = uVar6 & uVar1;
    _CGXUpdateSyntheticEventFlagsSet();
  }
  uVar1 = *(uint *)(param_1 + 0x54);
  if ((uVar1 >> 2 & 1) == 0) {
    *(int *)(param_1 + 0x48) = (int)*(undefined8 *)(lVar9 + 0x268);
    *(undefined8 *)(param_1 + 0x68) = 0;
    uVar1 = uVar1 | 4;
    *(uint *)(param_1 + 0x54) = uVar1;
    *(undefined4 *)(param_1 + 0x60) = 0;
  }
  lVar3 = param_2[1];
  if ((int)lVar3 == 0) {
    *(uint *)(param_1 + 0x54) = uVar1 | 0x10;
  }
  __ZL18fixup_event_recordP14SLSEventRecordbb(param_1,(int)lVar3 != 0,0);
  _CGXFilterEvent(1,param_1);
  iVar5 = _WSEventIsQuarantined(param_1);
  if (iVar5 != 0) {
    if ((*(int *)(param_1 + 8) == 2) && ((*(uint *)(lVar9 + 0x88) >> 0xc & 1) != 0)) {
      *(uint *)(lVar9 + 0x88) = *(uint *)(lVar9 + 0x88) & 0xffffefff;
      _deschedule_callback
                (&_gMainThreadQueue,__ZL31mouseDownEventMaskingDeadSwitchPvd,
                 *(undefined4 *)(lVar9 + 0x50));
      _CGXUpdateInhibitLocalEvents();
    }
    return 0;
  }
  if (*(uint *)(lVar9 + 0x110) != uVar6) {
    *(uint *)(lVar9 + 0x110) = uVar6;
    _CGXUpdateSyntheticEventFlagsSet();
  }
  iVar5 = *(int *)(param_1 + 8);
  if (iVar5 == 6) {
    _deschedule_callback
              (&_gMainThreadQueue,__ZL31mouseDownEventMaskingDeadSwitchPvd,
               *(undefined4 *)(lVar9 + 0x50));
  }
  else {
    if (iVar5 == 2) {
      *(uint *)(lVar9 + 0x88) = *(uint *)(lVar9 + 0x88) & 0xffffefff;
      _deschedule_callback
                (&_gMainThreadQueue,__ZL31mouseDownEventMaskingDeadSwitchPvd,
                 *(undefined4 *)(lVar9 + 0x50));
      goto LAB_182733704;
    }
    if (iVar5 != 1) goto LAB_182733704;
    *(uint *)(lVar9 + 0x88) = *(uint *)(lVar9 + 0x88) | 0x1000;
  }
  uVar2 = *(undefined4 *)(lVar9 + 0x50);
  dVar10 = (double)_SLSCurrentRealTime();
  if (___sessionControlRef == 0) {
    uVar8 = 0;
  }
  else {
    uVar8 = *(undefined8 *)(___sessionControlRef + 0x20);
  }
  _reschedule_callback_on_session
            (dVar10 + 60.0,&_gMainThreadQueue,__ZL31mouseDownEventMaskingDeadSwitchPvd,uVar2,uVar8,0
             ,0);
LAB_182733704:
  if (0.0 < *(float *)((long)param_2 + 0xc)) {
    *(uint *)(lVar9 + 0x88) = *(uint *)(lVar9 + 0x88) | 0x40000;
  }
  *(undefined8 *)(lVar9 + 0x114) = *(undefined8 *)((long)param_2 + 0x14);
  _CGXUpdateInhibitLocalEvents();
  *(uint *)(lVar9 + 0x88) = *(uint *)(lVar9 + 0x88) & 0xfffbffff;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar4 = (code *)SoftwareBreakpoint(0xc471,0x182733760);
    (*pcVar4)();
  }
  uVar8 = _CGXSuppressLocalEventsForInterval((double)*(float *)((long)param_2 + 0xc));
  return uVar8;
}

