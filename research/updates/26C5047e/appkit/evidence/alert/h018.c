
void f061(void)

{
  code *pcVar1;
  
  func_0x000190108070("AppKit_Internal.NSDocumentNonModalAlertPopoverController",0x38,"init()",6,0);
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b60714c);
  (*pcVar1)();
}

