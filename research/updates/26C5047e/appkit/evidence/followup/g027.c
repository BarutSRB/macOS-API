
void g027(void)

{
  code *pcVar1;
  
  func_0x000190108070("AppKit.CustomMenuItemWindow",0x1b,
                      "init(contentRect:styleMask:backing:defer:)",0x2a,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b272fe8);
  (*pcVar1)();
}

