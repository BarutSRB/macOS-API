
void f029(void)

{
  code *pcVar1;
  
  func_0x000190108070("AppKit._NSIdleUserDetectionInteraction",0x26,"init()",6,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b27435c);
  (*pcVar1)();
}

