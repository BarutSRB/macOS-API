
/* WARNING: Removing unreachable block (ram,0x000182ad09ec) */
/* WARNING: Removing unreachable block (ram,0x000182ad08e4) */
/* WARNING: Removing unreachable block (ram,0x000182ad0840) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZN2WS8Displays11SLCADisplay13copy_gain_mapERNS0_6UpdateEP9CGXWindowbbb
               (undefined1 param_1 [16],double param_2,double param_3,double param_4,long param_5,
               long param_6,double *param_7,uint param_8,uint param_9,int param_10)

{
  long *plVar1;
  char cVar2;
  long lVar3;
  byte bVar4;
  long lVar5;
  long lVar6;
  code *UNRECOVERED_JUMPTABLE_00;
  long extraout_x1;
  double *pdVar7;
  double *pdVar8;
  double dVar9;
  uint uVar10;
  uint uVar11;
  undefined8 uVar12;
  undefined8 extraout_d0;
  undefined1 auVar13 [16];
  double local_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  double local_78;
  double local_70;
  double dStack_68;
  long local_58;
  
  local_58 = *_DAT_1e01cbd68;
  pdVar7 = param_7;
  lVar5 = __ZL21QuartzCoreLibraryCorePPc_30769(0);
  if ((((lVar5 != 0) &&
       (lVar5 = __ZL38getCARenderUpdateCopyGainMapsSymbolLocv(), param_7 != (double *)0x0)) &&
      (lVar5 != 0)) && (dVar9 = param_7[3], dVar9 != 0.0)) {
    if (*(int *)((long)param_7 + 4) == 5) {
      bVar4 = *(byte *)((long)dVar9 + *(long *)((long)dVar9 + 0x638) * 0x1b0 + 0x39f) >> 3 & 1;
    }
    else {
      bVar4 = 0;
    }
    if (((param_9 & 1) != 0) || (bVar4 != 0)) {
      lVar5 = *(long *)(param_6 + 0x178);
      if (*(long *)(param_6 + 0x180) != 0) {
        plVar1 = (long *)(*(long *)(param_6 + 0x180) + 8);
        lVar3 = *plVar1;
        *plVar1 = lVar3 + 1;
        __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(lVar3);
      }
      if ((lVar5 != 0) &&
         (lVar3 = *(long *)((long)param_7[3] + 0x2d0 + *(long *)((long)param_7[3] + 0x638) * 0x1b0),
         lVar3 != 0)) {
        func_0x00018807f0d0(param_7[0x30]);
        dVar9 = 0.0;
        __ZNK9CGXWindow21screen_rect_from_rectE6CGRect(0,param_7);
        uStack_88 = *(undefined8 *)(param_5 + 0x5d8);
        local_90 = *(double *)(param_5 + 0x5d0);
        local_78 = *(double *)(param_5 + 0x5e8);
        uStack_80 = *(undefined8 *)(param_5 + 0x5e0);
        dStack_68 = *(double *)(param_5 + 0x5f8);
        local_70 = *(double *)(param_5 + 0x5f0);
        local_70 = (double)func_0x00018807ed80(&local_90);
        param_3 = (double)*(float *)(param_5 + 0x7a4);
        local_70 = local_70 * param_3;
        param_2 = (dVar9 + param_4) * param_3;
        uStack_88 = 0;
        uStack_80 = 0;
        local_90 = param_3;
        local_78 = param_3;
        dStack_68 = param_2;
        lVar6 = __ZL21QuartzCoreLibraryCorePPc_30769(0);
        if ((lVar6 == 0) ||
           (lVar6 = __ZL49getCARenderUpdateCopyGainMapsWithOptionsSymbolLocv(), lVar6 == 0)) {
          pdVar7 = &local_90;
          __ZL30CARenderUpdateCopyGainMapsFuncP15_CARenderUpdateS0_P17CGAffineTransform
                    (lVar3,*(undefined8 *)(lVar5 + 0x38));
        }
        else {
          uVar12 = *(undefined8 *)(lVar5 + 0x38);
          UNRECOVERED_JUMPTABLE_00 =
               (code *)__ZL49getCARenderUpdateCopyGainMapsWithOptionsSymbolLocv();
          if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
            func_0x00018806c340();
            func_0x00018807b4a0("%s");
            goto LAB_182ad07e4;
          }
          uVar10 = 0;
          if (param_9 == 0) {
            uVar10 = 8;
          }
          uVar11 = 4;
          if (param_10 == 0) {
            uVar11 = 0;
          }
          pdVar7 = &local_90;
          (*UNRECOVERED_JUMPTABLE_00)(lVar3,uVar12,pdVar7,uVar10 | param_8 | uVar11);
        }
      }
    }
  }
  if (*_DAT_1e01cbd68 == local_58) {
    return;
  }
LAB_182ad07e4:
  auVar13 = func_0x00018806c140();
  pdVar8 = pdVar7;
  UNRECOVERED_JUMPTABLE_00 = (code *)__ZL38getCARenderUpdateCopyGainMapsSymbolLocv();
  if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x000182ad0844. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(auVar13._0_8_,auVar13._8_8_,pdVar7);
    return;
  }
  func_0x00018806c340();
  func_0x00018807b4a0("%s");
  lVar5 = __ZL21QuartzCoreLibraryCorePPc_30769(0);
  if ((lVar5 != 0) && (lVar5 = __ZL39getCARenderUpdateFlushGainMapsSymbolLocv(), lVar5 != 0)) {
    lVar5 = *(long *)(extraout_x1 + 0x178);
    if (*(long *)(extraout_x1 + 0x180) != 0) {
      plVar1 = (long *)(*(long *)(extraout_x1 + 0x180) + 8);
      lVar3 = *plVar1;
      *plVar1 = lVar3 + 1;
      __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(lVar3);
    }
    if ((lVar5 != 0) && (lVar5 = *(long *)(lVar5 + 0x38), lVar5 != 0)) {
      UNRECOVERED_JUMPTABLE_00 = (code *)__ZL39getCARenderUpdateFlushGainMapsSymbolLocv();
      if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x000182ad08e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (*UNRECOVERED_JUMPTABLE_00)(lVar5,pdVar8);
        return;
      }
      func_0x00018806c340();
      lVar5 = func_0x00018807b4a0("%s");
      func_0x00018806ebf0(lVar5 + 0x720);
      *(undefined8 *)(lVar5 + 0x700) = extraout_d0;
      *(double *)(lVar5 + 0x708) = param_2;
      *(double *)(lVar5 + 0x710) = param_3;
      *(double *)(lVar5 + 0x718) = param_4;
      func_0x00018806c600(lVar5 + 0x720);
      cVar2 = *(char *)(lVar5 + 0xae0);
      bVar4 = __ZNK2WS8Displays11SLCADisplay19cursor_in_centerhudEv(lVar5);
      if ((((uint)(int)cVar2 < 0x80000000 ^ bVar4) & 1) != 0) {
        return;
      }
      _SLSCurrentRealTime();
      if (___sessionControlRef == 0) {
        uVar12 = 0;
      }
      else {
        uVar12 = *(undefined8 *)(___sessionControlRef + 0x20);
      }
      _reschedule_callback_on_session
                (&_gMainThreadQueue,
                 __ZZN2WS8Displays11SLCADisplay42set_centerhud_soft_cursor_roi_global_spaceE6CGRectEN3__08__invokeEPvd
                 ,0,uVar12,0,0);
      return;
    }
  }
  return;
}

