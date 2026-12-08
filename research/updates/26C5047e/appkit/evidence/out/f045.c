
void f045(undefined8 param_1,undefined8 param_2,long param_3)

{
  code *pcVar1;
  undefined1 auStack_40 [32];
  
  if (param_3 != 0) {
    func_0x000190109cf0(param_3);
    func_0x0001900fd5a0(auStack_40);
    func_0x000190109cd0(param_3);
  }
  func_0x000190108070("AppKit._NSPassiveTouchDownGestureRecognizer",0x2b,"init(target:action:)",0x14
                      ,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b274614);
  (*pcVar1)();
}

