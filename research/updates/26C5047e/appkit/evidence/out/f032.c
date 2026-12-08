
void f032(void)

{
  code *pcVar1;
  
  func_0x0001900fdbd0("Fatal error",0xb,2,0xd00000000000001d,0x800000018b82c670,
                      "AppKit/NSIdleUserDetectionInteraction.swift",0x2b,2,0xf9,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b27445c);
  (*pcVar1)();
}

