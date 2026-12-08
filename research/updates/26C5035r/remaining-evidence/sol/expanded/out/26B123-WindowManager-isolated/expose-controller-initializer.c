
void expose_controller_initializer(void)

{
  code *pcVar1;
  
  func_0x0001d810a0e0("WindowManager.ExposeSystemGesturePreferencesController",0x36,"init()",6,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x1d2b11f34);
  (*pcVar1)();
}

