
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18a5313c4(double param_1,double param_2,double param_3,double param_4,double param_5,
                      double param_6,long param_7)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  ulong uVar4;
  ulong uVar5;
  ulong unaff_x30;
  double dVar6;
  double dVar7;
  
  lVar2 = param_7;
  dVar6 = param_1;
  dVar7 = param_2;
  func_0x00019008ead0();
  if (0 < lVar2) {
    uVar3 = __NSApp;
    func_0x00019004a3b0(__NSApp);
    lVar2 = param_7;
    func_0x00019008ead0(param_7);
    dVar6 = param_1;
    dVar7 = param_2;
    func_0x000190106630(param_1,param_2,param_3,param_4,param_5,param_6,uVar3,lVar2);
  }
  uVar5 = 0;
  if (param_7 != 0) {
    uVar5 = *(ulong *)(*(long *)(param_7 + __OBJC_IVAR___NSWindow__auxiliaryStorage) + 0x2d8);
  }
  uVar4 = uVar5;
  func_0x00019010ce90(uVar5,0x1f5922b15);
  if (((uVar4 & 1) != 0) &&
     ((((uVar4 = uVar5, func_0x00019008e7f0(), uVar4 == 0 ||
        (func_0x0001900641c0(), dVar6 != param_1)) || (dVar7 != param_2)) ||
      (((func_0x0001900634c0(uVar4), dVar6 != param_3 || (dVar7 != param_4)) ||
       ((func_0x000190069e50(uVar4), dVar6 != param_5 || (dVar7 != param_6)))))))) {
    lVar2 = 0x1e2901270;
    func_0x000190108ca0();
    if (lVar2 != 0) {
      func_0x00019010cc70();
      func_0x00019005a9e0(param_1,param_2,param_3,param_4,param_5,param_6);
      func_0x000190081590(uVar5);
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a531534);
        (*pcVar1)();
      }
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
  }
  return;
}

