
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18b157dd8(ulong param_1,undefined8 param_2,double *param_3)

{
  ulong uVar1;
  ulong uVar2;
  ulong uVar3;
  ulong uVar4;
  double dVar5;
  double dVar6;
  double dVar7;
  double dVar8;
  double dVar9;
  double dVar10;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined *puStack_b8;
  undefined *puStack_b0;
  ulong uStack_a8;
  ulong uStack_a0;
  ulong uStack_98;
  ulong uStack_90;
  double dStack_88;
  double dStack_80;
  double *pdStack_78;
  double dStack_70;
  double dStack_68;
  
  func_0x00019008b460();
  uVar1 = param_1;
  func_0x00019003d9a0();
  uVar2 = param_1;
  func_0x00019001d5f0();
  if ((uVar1 != 0) && (uVar2 != 0)) {
    dVar5 = 0.0;
    if (0.0 <= *param_3) {
      dVar5 = *param_3;
    }
    dVar8 = 0.0;
    if (0.0 <= param_3[1]) {
      dVar8 = param_3[1];
    }
    func_0x000190006b00(param_1);
    func_0x00019004adf0();
    uVar3 = uVar1;
    dVar6 = dVar5;
    func_0x000190066530(uVar1,param_2,0);
    func_0x000190066530(uVar1,param_2,1);
    func_0x000190049710(uVar3);
    uVar4 = uVar1;
    dVar7 = dVar6;
    func_0x000190049710();
    dVar9 = dVar5;
    dVar10 = dVar8;
    func_0x000190108de0(dVar6,dVar7);
    if ((uVar4 & 1) == 0) {
      uStack_c8 = uRam00000001e01c8888;
      uStack_c0 = _UNK_18b7e86d8;
      puStack_b8 = &
                   ___75__NSWindow_NSConstraintBasedLayoutInternal___validateSizeUsingConstraints___block_invoke
      ;
      puStack_b0 = &___block_descriptor_104_e8_32o40o48o56o_e5_v8__0l;
      uStack_a8 = uVar2;
      uStack_a0 = uVar3;
      uStack_98 = uVar1;
      uStack_90 = param_1;
      dStack_88 = dVar5;
      dStack_80 = dVar8;
      pdStack_78 = param_3;
      dStack_70 = dVar6;
      dStack_68 = dVar7;
      func_0x00019008ee40(uVar2,param_2,6,&uStack_c8);
    }
    else {
      func_0x000190065e90(*(undefined8 *)(param_1 + (long)__OBJC_IVAR___NSWindow__borderView));
      *param_3 = dVar9;
      param_3[1] = dVar10;
    }
  }
  return;
}

