
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b072f64: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b073008: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b07300c) */
/* WARNING: Removing unreachable block (ram,0x00018b073058) */
/* WARNING: Removing unreachable block (ram,0x00018b07305c) */
/* WARNING: Removing unreachable block (ram,0x00018b073060) */
/* WARNING: Removing unreachable block (ram,0x00018b073148) */
/* WARNING: Removing unreachable block (ram,0x00018b07314c) */
/* WARNING: Removing unreachable block (ram,0x00018b073164) */
/* WARNING: Removing unreachable block (ram,0x00018b0731a0) */
/* WARNING: Removing unreachable block (ram,0x00018b073064) */
/* WARNING: Removing unreachable block (ram,0x00018b073068) */
/* WARNING: Removing unreachable block (ram,0x00018b073084) */
/* WARNING: Removing unreachable block (ram,0x00018b0730c0) */
/* WARNING: Removing unreachable block (ram,0x00018b0730d8) */
/* WARNING: Removing unreachable block (ram,0x00018b0731ac) */
/* WARNING: Removing unreachable block (ram,0x00018b0731b4) */
/* WARNING: Removing unreachable block (ram,0x00018b0731ec) */
/* WARNING: Removing unreachable block (ram,0x00018b0732fc) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong focused_18b072e04(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                       ulong param_5,int param_6)

{
  long lVar1;
  code *pcVar2;
  ulong uVar3;
  long lVar4;
  long lVar5;
  ulong uVar6;
  undefined8 uVar7;
  ulong uVar8;
  long lVar9;
  undefined8 uVar10;
  
  if ((*(byte *)(param_5 + 0x29) & 1) == 0) {
    *(undefined1 *)(param_5 + 0x29) = 1;
    func_0x000190084a10(param_5);
    func_0x000190088b80();
    uVar3 = param_5;
    func_0x00019004b660(param_5);
    uVar10 = uRam00000001e076e6f8;
    func_0x000190084a10(param_5);
    func_0x000190088ba0();
    func_0x000190084a60(uVar10);
    func_0x000190064d60(param_1,param_2);
    func_0x00019010ca50(uVar3 & 0xffffffff);
    uVar10 = 0;
    lVar4 = lRam00000001e076fda8;
    func_0x000190054830();
    lVar5 = lVar4;
    func_0x00019004b470();
    lVar1 = lRam0000000000000000;
    uVar7 = __NSApp;
    do {
      __NSApp = uVar7;
      if (lVar5 == 0) {
        func_0x00019004a3b0(uVar7);
        uVar3 = param_5;
        func_0x000190084a10(param_5);
        func_0x000190088ba0();
        func_0x000190106ab0(uVar7,uVar3);
        uVar7 = uRam00000001e076e6f8;
        func_0x000190084a10(param_5);
        func_0x000190088ba0();
        func_0x000190084a60(uVar7);
        func_0x0001900535c0(uVar10,param_2,param_3,param_4);
        func_0x000190084a10(param_5);
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
      lVar9 = 0;
      do {
        if (lRam0000000000000000 != lVar1) {
          func_0x00019010cd70(lVar4);
        }
        uVar8 = *(ulong *)(lVar9 * 8);
        uVar3 = uVar8;
        func_0x00019005eef0();
        if ((int)uVar3 != 0) {
          uVar3 = uVar8;
          func_0x0001900680d0();
          uVar6 = param_5;
          func_0x000190084a10();
          func_0x0001900680d0();
          if ((uVar3 == uVar6) && (func_0x000190049e50(), uVar8 != param_5)) {
            halt_baddata();
          }
        }
        lVar9 = lVar9 + 1;
        lVar5 = lVar5 + -1;
      } while (lVar5 != 0);
      lVar5 = lVar4;
      func_0x00019004b470();
      uVar7 = __NSApp;
    } while( true );
  }
  if (*plRam00000001e01c88a8 == *plRam00000001e01c88a8) {
    return (ulong)((*(byte *)(param_5 + 0x2a) ^ 0xffffffff) & 1);
  }
  uVar3 = param_5;
  func_0x0001900f9ac0();
  if (param_6 == 0) {
    func_0x0001900f84e0();
    func_0x00019010cfc0();
    uVar8 = *(ulong *)(uVar3 + 0x20);
    if (*(char *)(uVar8 + 0x2a) == '\x01') {
      func_0x000190084a10();
      func_0x00019005eef0();
      if ((int)uVar8 != 0) {
        func_0x000190084a10(*(undefined8 *)(uVar3 + 0x20));
        halt_baddata();
      }
    }
    return uVar8;
  }
  func_0x00019010ccf0(uVar3);
  *(undefined1 *)(param_5 + 0x29) = 0;
  func_0x00019010cd80();
                    /* WARNING: Does not return */
  pcVar2 = (code *)SoftwareBreakpoint(1,0x18b073290);
  (*pcVar2)();
}

