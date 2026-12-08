
/* WARNING: Control flow encountered bad instruction data */

void ___45__NSPopover__setContentView_size_canAnimate___block_invoke_152_18b0df7b0(long param_1)

{
  long lVar1;
  code *pcVar2;
  int iVar3;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 uVar4;
  ulong unaff_x30;
  undefined1 auVar5 [16];
  
  if (*(long *)(param_1 + 0x40) != *(long *)(param_1 + 0x48)) {
    func_0x000190073600(*(undefined8 *)(param_1 + 0x20));
  }
  func_0x000190038520(*(undefined8 *)(param_1 + 0x20));
  if (*(long *)(param_1 + 0x28) == *(long *)(param_1 + 0x30)) {
    return;
  }
  uVar4 = extraout_x1;
  if ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\x02') &&
     ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\0' ||
      (iVar3 = func_0x00018a3d2c00(0x1e28d2200,1,
                                   &_sNSPopoverSetWindowsContentViewControllerComputedValue,
                                   &_NSPopoverSetWindowsContentViewControllerDefaultValueFunction),
      uVar4 = extraout_x1_00, iVar3 != 0)))) {
    lVar1 = *(long *)(param_1 + 0x28);
    func_0x00019004a430(*(undefined8 *)(param_1 + 0x20));
    auVar5 = func_0x00019008d750();
    uVar4 = auVar5._8_8_;
    if (lVar1 == auVar5._0_8_) {
      uVar4 = *(undefined8 *)(param_1 + 0x38);
      auVar5 = func_0x00019004a430(*(undefined8 *)(param_1 + 0x20));
      func_0x0001900758c0(uVar4,auVar5._8_8_,auVar5._0_8_);
      goto LAB_18b0df824;
    }
  }
  func_0x0001900758b0(*(undefined8 *)(param_1 + 0x38),uVar4,*(undefined8 *)(param_1 + 0x28));
LAB_18b0df824:
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b0df840);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

