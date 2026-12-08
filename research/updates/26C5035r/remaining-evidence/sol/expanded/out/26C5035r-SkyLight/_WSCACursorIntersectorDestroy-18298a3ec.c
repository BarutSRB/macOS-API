
/* WARNING: Removing unreachable block (ram,0x00018298a4d0) */

void _WSCACursorIntersectorDestroy(undefined8 param_1)

{
  int iVar1;
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar2;
  ulong uVar3;
  ulong unaff_x30;
  
  if (__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE4once != -1) {
    func_0x000188076560(&__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE4once,
                        &___block_literal_global_9_19523);
  }
  if (__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE31intersector_functions_available !=
      '\x01') {
    return;
  }
  UNRECOVERED_JUMPTABLE_00 = (code *)__ZL39getCAContentIntersectorDestroySymbolLocv();
  if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      UNRECOVERED_JUMPTABLE_00 = (code *)SoftwareBreakpoint(0xc471,0x18298a450);
      (*UNRECOVERED_JUMPTABLE_00)();
    }
                    /* WARNING: Could not recover jumptable at 0x00018298a450. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(param_1);
    return;
  }
  func_0x00018806c340();
  uVar2 = func_0x00018807b4a0("%s");
  UNRECOVERED_JUMPTABLE_00 = (code *)__ZL47getCAContentIntersectorGetTopLevelRectSymbolLocv();
  if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x00018298a4d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(uVar2);
    return;
  }
  func_0x00018806c340();
  iVar1 = func_0x00018807b4a0("%s");
  uVar3 = (ulong)(iVar1 + 0x7ffffc6dU);
  if (0x16 < iVar1 + 0x7ffffc6dU) {
    return;
  }
  if (0x16 < uVar3) {
    uVar3 = 0;
  }
                    /* WARNING: Could not execute MULTIEQUAL */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)((long)(int)(&UINT_1826c637c)[uVar3] + 0x18298a514))();
  return;
}

