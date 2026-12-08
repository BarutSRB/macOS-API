
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18a43dbf4(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                      ulong param_5,undefined8 param_6,undefined8 param_7,int param_8)

{
  code *pcVar1;
  int iVar2;
  ulong uVar4;
  ulong uVar5;
  ulong unaff_x30;
  undefined8 uVar6;
  undefined8 uVar3;
  
  if (param_8 != 0) {
    uVar3 = uRam00000001e076e588;
    func_0x00019004b9c0();
    iVar2 = (int)uVar3;
    func_0x000190041db0();
    if (iVar2 != 0) {
      iVar2 = 9;
      func_0x00019010b0d0();
      if ((iVar2 != 0) && (uVar4 = param_5, func_0x000190042760(), uVar4 != 0)) {
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
          uVar5 = param_5;
          func_0x000190015740();
          if (uVar5 != 0) {
            uVar5 = param_5;
            func_0x000190015740();
            iVar2 = (int)uVar5;
            func_0x000190084a10();
            func_0x00019005e880();
            if ((iVar2 != 0) && (_sNSWindowAnimationConstrainFullScreenTargetComputedValue == '\0'))
            {
              func_0x00018a3c7bd8(0x1e28e2290,1,
                                  &_sNSWindowAnimationConstrainFullScreenTargetComputedValue,
                                  &_NSWindowAnimationConstrainFullScreenTargetDefaultValueFunction);
            }
          }
          func_0x000190006790(param_1,param_2,param_3,param_4,param_5);
          func_0x0001900225f0(param_5);
          uVar5 = param_5;
          uVar3 = param_3;
          uVar6 = param_4;
          func_0x00019005fba0();
          if (((int)uVar5 != 0) && (uVar5 = param_5, func_0x0001900106d0(), uVar5 != 0)) {
            func_0x0001900106d0(param_5);
            func_0x000190003800();
            uVar3 = param_3;
            uVar6 = param_4;
          }
          uVar5 = param_5;
          func_0x000190054430();
          func_0x000190108de0(uVar3,uVar6,param_3,param_4);
          if ((uVar5 & 1) == 0) {
            func_0x000190004670(param_1,param_2,param_3,param_4,param_5);
          }
          else {
            func_0x00019008ce80(uRam00000001e016e148);
            uVar3 = uRam00000001e076e590;
            func_0x00019004b8f0(uRam00000001e076e590);
            func_0x000190042770(uVar4);
            func_0x00019007f7f0(uVar3);
          }
          return;
        }
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a43dc94);
        (*pcVar1)();
      }
    }
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a43dcd4);
  (*pcVar1)();
}

