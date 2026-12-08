
void _CGXSetWindowListAlpha(undefined8 param_1,float param_2,undefined8 param_3,long param_4)

{
  code *pcVar1;
  ulong unaff_x30;
  float fVar2;
  float fVar3;
  float fVar4;
  
  if (param_4 != 0) {
    fVar4 = (float)param_1;
    if (param_2 == 0.0) {
      __ZN9CGXWindow11fade_finishEP13CGXConnection(param_4);
      *(float *)(param_4 + 500) = fVar4;
      if ((*(byte *)(param_4 + 0x976) >> 2 & 1) != 0) {
        fVar2 = 1.0;
        if (fVar4 <= 1.0) {
          fVar2 = fVar4;
        }
        fVar3 = 0.0;
        if (0.0 <= fVar4) {
          fVar3 = fVar2;
        }
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182a20268);
          (*pcVar1)();
        }
        __ZL17set_window_alphasP13CGXConnectionP9CGXWindowf(fVar3,param_3,param_4);
        return;
      }
    }
    else {
      __ZN9CGXWindow10fade_beginEP13CGXConnectionffU13block_pointerFvPS_bE(param_1,param_4,0);
      *(float *)(param_4 + 500) = fVar4;
    }
  }
  return;
}

