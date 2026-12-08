
/* WARNING: Control flow encountered bad instruction data */

void __ZNSt3__110unique_ptrI23CenterHUDROIDebugWindowNS_14default_deleteIS1_EEE5resetB9nqn220106EPS1_
               (long *param_1,long param_2)

{
  code *pcVar1;
  long lVar2;
  ulong unaff_x30;
  
  lVar2 = *param_1;
  *param_1 = param_2;
  if (lVar2 == 0) {
    return;
  }
  __ZN23CenterHUDROIDebugWindow4hideEv(lVar2);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1826e8c7c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

