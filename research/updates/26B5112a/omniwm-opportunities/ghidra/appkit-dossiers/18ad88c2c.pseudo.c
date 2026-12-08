
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ad88e78: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018ad88e7c) */
/* WARNING: Removing unreachable block (ram,0x00018ad88ea4) */
/* WARNING: Removing unreachable block (ram,0x000190051720) */
/* WARNING: Removing unreachable block (ram,0x00018ad88ea0) */
/* WARNING: Removing unreachable block (ram,0x00018b6b70f8) */
/* WARNING: Removing unreachable block (ram,0x00018a68f4f0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18ad88c2c(double param_1,double param_2,double param_3,double param_4,
                      undefined8 param_5,undefined8 param_6,ulong param_7)

{
  undefined8 uVar1;
  code *pcVar2;
  int iVar3;
  long lVar4;
  undefined8 uVar5;
  ulong uVar6;
  long lVar7;
  ulong unaff_x30;
  double dVar8;
  double dVar9;
  double dVar10;
  double dVar11;
  
  uVar5 = uRam00000001e016e148;
  func_0x00019010cea0(uRam00000001e016e148);
  uVar6 = param_7;
  func_0x00019010ce70(param_7,uVar5);
  if ((uVar6 & 1) != 0) {
    uVar6 = param_7;
    func_0x0001900664f0();
    iVar3 = (int)uVar6;
    func_0x0001900fa3f0();
    if (iVar3 == 0) {
      func_0x000190084260(param_7);
      dVar8 = param_1;
      dVar10 = param_2;
      func_0x000190054430(param_5);
      uVar5 = param_5;
      func_0x000190018880();
      if ((int)uVar5 != 0) {
        func_0x000190015740(param_5);
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ad88d2c);
          (*pcVar2)();
        }
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
      func_0x0001900153d0(dVar8,dVar10,param_3,param_4,param_1 - param_3,param_2 - param_4,param_5);
      if (__gEnhancedUserInterfaceEnabled == '\x01') {
        dVar9 = param_3;
        dVar11 = param_4;
        func_0x000190054430(param_5);
        func_0x000190049770(dVar8,dVar10,param_5);
        dVar9 = dVar9 - param_3;
        dVar8 = -dVar9;
        if (0.0 <= dVar9) {
          dVar8 = dVar9;
        }
        dVar11 = dVar11 - param_4;
        dVar10 = -dVar11;
        if (0.0 <= dVar11) {
          dVar10 = dVar11;
        }
        if (dVar10 <= dVar8) {
          dVar10 = dVar8;
        }
        if (5.0 <= dVar10) {
          if (dVar10 < 200.0) {
            func_0x0001900449c0(uRam00000001e076e588);
            func_0x00019004b9c0(uRam00000001e076e588);
            func_0x000190076ce0(_UNK_18b7e8850);
            func_0x000190042830(param_5);
            halt_baddata();
          }
          func_0x000190042830(param_5);
        }
      }
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ad88e28);
      (*pcVar2)();
    }
  }
  lVar4 = lRam00000001e016df20;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ad88cbc);
    (*pcVar2)();
  }
  func_0x00019010ce60();
  func_0x000190085e80();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18a76b0b4);
    (*pcVar2)();
  }
  func_0x00018a47b580();
  func_0x00018a47b504(lVar4);
  uVar6 = 0x7df0901ffffffff;
  func_0x00019010c5d0();
  if ((uVar6 & 1) != 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b6b7134);
      (*pcVar2)();
    }
    func_0x00019010d0a0(&__NSAccessibilityErrorStateLock);
    if (___NSAccessibilityErrorState == 0 && ___NSAccessibilityIsAllowedToSetErrorStack < 1) {
      lVar7 = lRam00000001e016dbb8;
      func_0x00019010cc70();
      if (lVar4 != 0) {
        func_0x00019004dea0(uRam00000001e015f998);
      }
      func_0x000190059b30();
      ___NSAccessibilityErrorState = lVar7;
    }
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b6b7218);
      (*pcVar2)();
    }
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b6b7158);
    (*pcVar2)();
  }
  func_0x00018a47b580();
  func_0x00018a47b504(lVar4);
  uVar1 = uRam00000001e015f9b0;
  uVar5 = uRam00000001e015f998;
  func_0x000190066450(uRam00000001e016dda0);
  func_0x00019004ded0(uVar5);
  func_0x000190052380(uVar1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18a68f574);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

