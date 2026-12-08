
void __ZN2WS8Displays11SLCADisplay42set_centerhud_soft_cursor_roi_global_spaceE6CGRect
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               long param_5)

{
  char cVar1;
  code *pcVar2;
  byte bVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  func_0x00018806ebf0(param_5 + 0x720);
  *(undefined8 *)(param_5 + 0x700) = param_1;
  *(undefined8 *)(param_5 + 0x708) = param_2;
  *(undefined8 *)(param_5 + 0x710) = param_3;
  *(undefined8 *)(param_5 + 0x718) = param_4;
  func_0x00018806c600(param_5 + 0x720);
  cVar1 = *(char *)(param_5 + 0xae0);
  bVar3 = __ZNK2WS8Displays11SLCADisplay19cursor_in_centerhudEv(param_5);
  if ((((uint)(int)cVar1 < 0x80000000 ^ bVar3) & 1) != 0) {
    return;
  }
  _SLSCurrentRealTime();
  if (___sessionControlRef == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = *(undefined8 *)(___sessionControlRef + 0x20);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x182ad09f0);
    (*pcVar2)();
  }
  _reschedule_callback_on_session
            (&_gMainThreadQueue,
             __ZZN2WS8Displays11SLCADisplay42set_centerhud_soft_cursor_roi_global_spaceE6CGRectEN3__08__invokeEPvd
             ,0,uVar4,0,0);
  return;
}

