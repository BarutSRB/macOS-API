
void expose_controller_initializer(void)

{
  code *pcVar1;
  
  func_0x0001d80ec060("WindowManager.ExposeSystemGesturePreferencesController",0x36,"init()",6,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x1d31ff570);
  (*pcVar1)();
}

