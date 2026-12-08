
/* WARNING: Removing unreachable block (ram,0x000182ad09ec) */

void __ZNK2WS8Displays11SLCADisplay14flush_gain_mapERNS0_6UpdateEb
               (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,long param_6,undefined8 param_7)

{
  long *plVar1;
  char cVar2;
  long lVar3;
  byte bVar4;
  long lVar5;
  code *UNRECOVERED_JUMPTABLE;
  undefined8 uVar6;
  ulong unaff_x30;
  undefined8 extraout_d0;
  
  lVar5 = __ZL21QuartzCoreLibraryCorePPc_30769(0);
  if ((lVar5 != 0) && (lVar5 = __ZL39getCARenderUpdateFlushGainMapsSymbolLocv(), lVar5 != 0)) {
    lVar5 = *(long *)(param_6 + 0x178);
    if (*(long *)(param_6 + 0x180) != 0) {
      plVar1 = (long *)(*(long *)(param_6 + 0x180) + 8);
      lVar3 = *plVar1;
      *plVar1 = lVar3 + 1;
      __ZNSt3__119__shared_weak_count16__release_sharedB9nqn220106Ev(lVar3);
    }
    if ((lVar5 != 0) && (lVar5 = *(long *)(lVar5 + 0x38), lVar5 != 0)) {
      UNRECOVERED_JUMPTABLE = (code *)__ZL39getCARenderUpdateFlushGainMapsSymbolLocv();
      if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          UNRECOVERED_JUMPTABLE = (code *)SoftwareBreakpoint(0xc471,0x182ad08e8);
          (*UNRECOVERED_JUMPTABLE)();
        }
                    /* WARNING: Could not recover jumptable at 0x000182ad08e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (*UNRECOVERED_JUMPTABLE)(lVar5,param_7);
        return;
      }
      func_0x00018806c340();
      lVar5 = func_0x00018807b4a0("%s");
      func_0x00018806ebf0(lVar5 + 0x720);
      *(undefined8 *)(lVar5 + 0x700) = extraout_d0;
      *(undefined8 *)(lVar5 + 0x708) = param_2;
      *(undefined8 *)(lVar5 + 0x710) = param_3;
      *(undefined8 *)(lVar5 + 0x718) = param_4;
      func_0x00018806c600(lVar5 + 0x720);
      cVar2 = *(char *)(lVar5 + 0xae0);
      bVar4 = __ZNK2WS8Displays11SLCADisplay19cursor_in_centerhudEv(lVar5);
      if ((((uint)(int)cVar2 < 0x80000000 ^ bVar4) & 1) != 0) {
        return;
      }
      _SLSCurrentRealTime();
      if (___sessionControlRef == 0) {
        uVar6 = 0;
      }
      else {
        uVar6 = *(undefined8 *)(___sessionControlRef + 0x20);
      }
      _reschedule_callback_on_session
                (&_gMainThreadQueue,
                 __ZZN2WS8Displays11SLCADisplay42set_centerhud_soft_cursor_roi_global_spaceE6CGRectEN3__08__invokeEPvd
                 ,0,uVar6,0,0);
      return;
    }
  }
  return;
}

