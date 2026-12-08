
/* WARNING: Control flow encountered bad instruction data */

void ___45__NSPopover__setContentView_size_canAnimate___block_invoke_148_18afe74e8(long param_1)

{
  code *pcVar1;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 uVar2;
  ulong unaff_x30;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  
  uVar2 = *(undefined8 *)(param_1 + 0x20);
  func_0x0001900455b0(uVar2);
  auVar3 = func_0x00018afe75cc(uVar2,0);
  func_0x000190075590(*(undefined8 *)(param_1 + 0x28),auVar3._8_8_,0);
  func_0x000190077bb0(*(undefined8 *)(param_1 + 0x38),*(undefined8 *)(param_1 + 0x40),
                      *(undefined8 *)(param_1 + 0x48),*(undefined8 *)(param_1 + 0x50),
                      *(undefined8 *)(param_1 + 0x28),extraout_x1,0);
  func_0x000190075590(*(undefined8 *)(param_1 + 0x28),extraout_x1_00,*(undefined8 *)(param_1 + 0x30)
                     );
  uVar2 = *(undefined8 *)(param_1 + 0x30);
  func_0x0001900455b0(uVar2);
  auVar4 = func_0x00018afe75cc(uVar2,0);
  func_0x000190075590(*(undefined8 *)(param_1 + 0x28),auVar4._8_8_,0);
  func_0x000190077bb0(*(undefined8 *)(param_1 + 0x58),*(undefined8 *)(param_1 + 0x60),
                      *(undefined8 *)(param_1 + 0x68),*(undefined8 *)(param_1 + 0x70),
                      *(undefined8 *)(param_1 + 0x28),extraout_x1_01,0);
  auVar5 = func_0x00019010cc80(&_OBJC_CLASS____NSPopoverTransitionView);
  auVar3 = func_0x00019005ad20(auVar5._0_8_,auVar5._8_8_,auVar3._0_8_,auVar4._0_8_);
  func_0x000190075590(*(undefined8 *)(param_1 + 0x28),auVar3._8_8_,auVar3._0_8_);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18afe75c8);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

