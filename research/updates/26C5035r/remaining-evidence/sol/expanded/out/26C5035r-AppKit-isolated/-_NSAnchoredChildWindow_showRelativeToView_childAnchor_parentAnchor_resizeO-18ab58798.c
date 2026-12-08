
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ab58808: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab588c0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab58918: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab5895c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab5896c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab589dc: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018ab58970) */
/* WARNING: Removing unreachable block (ram,0x00018ab589a0) */
/* WARNING: Removing unreachable block (ram,0x00018ab5899c) */
/* WARNING: Removing unreachable block (ram,0x00018ab58960) */
/* WARNING: Removing unreachable block (ram,0x00018ab5891c) */
/* WARNING: Removing unreachable block (ram,0x00018ab58968) */
/* WARNING: Removing unreachable block (ram,0x00018ab58938) */
/* WARNING: Removing unreachable block (ram,0x00018ab588c4) */
/* WARNING: Removing unreachable block (ram,0x00018ab5880c) */
/* WARNING: Removing unreachable block (ram,0x00018ab589e0) */
/* WARNING: Removing unreachable block (ram,0x00018ab58810) */

void __NSAnchoredChildWindow_showRelativeToView_childAnchor_parentAnchor_resizeO_18ab58798
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  undefined1 auVar3 [16];
  
  uVar1 = func_0x000190108f20(param_3);
  func_0x00019008eb40();
  lVar2 = func_0x000190108d50();
  if (lVar2 == 0) {
    func_0x00019004bda0(uRam00000001e01719b8);
    auVar3 = func_0x000190108d50();
    func_0x000190055e60(auVar3._0_8_,auVar3._8_8_,param_2,param_1,0x1e2891520,0x15,0x1e2891540);
  }
  else {
    func_0x00019005f120(uVar1);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

