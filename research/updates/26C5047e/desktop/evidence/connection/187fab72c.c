
long __WMClientWindowManager_init_(undefined8 param_1)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 local_30;
  undefined *puStack_28;
  
  puStack_28 = PTR_DAT_1e0715f78;
  local_30 = param_1;
  lVar1 = func_0x00018806ea60(&local_30,0x1f48fe6f0);
  if (lVar1 != 0) {
    *(undefined4 *)(lVar1 + 0x28) = 0xffffffff;
    func_0x000188076570(0,1);
    uVar2 = func_0x00018806e980();
    uVar3 = func_0x0001880765a0("WMClientWindowManager",uVar2);
    uVar4 = *(undefined8 *)(lVar1 + 8);
    *(undefined8 *)(lVar1 + 8) = uVar3;
    func_0x00018806ead0(uVar4);
    func_0x00018806ead0(uVar2);
  }
  return lVar1;
}

