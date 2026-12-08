
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ___31__WMClientWindowManager_stages__block_invoke_2
               (long param_1,undefined8 param_2,long param_3)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  
  func_0x00019010ced0(param_2);
  func_0x00019010ced0();
  if (param_3 != 0) {
    lVar6 = param_3;
    _WMLogHandle();
    func_0x00019010cd00();
    lVar1 = lVar6;
    func_0x0001900fa0c0();
    if ((int)lVar1 != 0) {
      ___50__WMClientWindowManager_proposeKeyWindowWithInfo___block_invoke_2_cold_1(param_3,lVar6);
    }
    func_0x00019010cec0(lVar6);
  }
  uVar2 = _DAT_1e015fa10;
  func_0x00019004b460(param_2);
  func_0x00019004de50();
  func_0x00019010cd00();
  uVar3 = uVar2;
  func_0x00019010ced0();
  func_0x000190051ef0(param_2);
  uVar4 = uVar3;
  func_0x00019004afc0();
  lVar6 = *(long *)(*(long *)(param_1 + 0x20) + 8);
  uVar5 = *(undefined8 *)(lVar6 + 0x28);
  *(undefined8 *)(lVar6 + 0x28) = uVar4;
  func_0x00019010cec0(uVar5);
  func_0x00019010cec0(uVar2);
  func_0x00019010cec0(uVar3);
  func_0x00019010cec0(param_3);
  func_0x00019010cec0(param_2);
  return;
}

