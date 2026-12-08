
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __s6AppKit27NSStoplightZoomUIControllerCfD_18b4e9b8c(void)

{
  undefined8 *puVar1;
  long lVar2;
  code *pcVar3;
  undefined8 uVar4;
  long unaff_x20;
  undefined1 auVar5 [16];
  undefined1 auStack_c0 [128];
  
  lVar2 = lRam00000001eb4c8458;
  func_0x00019005d9d0(*(undefined8 *)(unaff_x20 + lRam00000001eb4c8458));
  uVar4 = *(undefined8 *)(unaff_x20 + lVar2);
  *(undefined8 *)(unaff_x20 + lVar2) = 0;
  func_0x000190108f10(uVar4);
  func_0x00018b4ecf38();
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb4c8460);
  if (*(char *)(puVar1 + 1) != '\x01') {
    uVar4 = *puVar1;
    *puVar1 = 0;
    *(undefined1 *)(puVar1 + 1) = 1;
    if (__NSApp == 0) {
                    /* WARNING: Does not return */
      pcVar3 = (code *)SoftwareBreakpoint(1,0x18b4e9c60);
      (*pcVar3)();
    }
    func_0x000190062e50();
    auVar5 = func_0x000190108f50();
    func_0x000190037f50(auVar5._0_8_,auVar5._8_8_,uVar4);
    func_0x000190108f10(auVar5._0_8_);
  }
  uVar4 = *(undefined8 *)(unaff_x20 + lRam00000001eb4c8468);
  *(undefined8 *)(unaff_x20 + lRam00000001eb4c8468) = 0;
  func_0x000190108f10(uVar4);
  func_0x00018b4f1600();
  func_0x000190108ea0(auStack_c0 + 0x80,0x1f54e21b0);
  return;
}

