
void _WSCACursorIntersectorSetDebugOptions(int param_1)

{
  ulong uVar1;
  
  uVar1 = (ulong)(param_1 + 0x7ffffc6dU);
  if (0x16 < param_1 + 0x7ffffc6dU) {
    return;
  }
  if (0x16 < uVar1) {
    uVar1 = 0;
  }
                    /* WARNING: Could not execute MULTIEQUAL */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)((long)(int)(&UINT_1826c637c)[uVar1] + 0x18298a514))();
  return;
}

