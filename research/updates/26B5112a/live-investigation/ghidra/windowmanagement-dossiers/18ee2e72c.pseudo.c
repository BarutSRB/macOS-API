
undefined1 * __WMClientWindowManager_init_(undefined8 param_1)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined8 uVar4;
  undefined8 local_30;
  undefined1 *puStack_28;
  
  puVar1 = &local_30;
  puStack_28 = &DAT_1000006d944b98;
  local_30 = param_1;
  func_0x00019010ce50(&local_30,0x1f520c230);
  if (puVar1 != (undefined8 *)0x0) {
    *(undefined4 *)((long)puVar1 + 0x28) = 0xffffffff;
    uVar2 = 0;
    func_0x00019010c440(0,1);
    func_0x00019010cd00();
    pcVar3 = "WMClientWindowManager";
    func_0x00019010c470("WMClientWindowManager",uVar2);
    uVar4 = *(undefined8 *)((long)puVar1 + 8);
    *(char **)((long)puVar1 + 8) = pcVar3;
    func_0x00019010cec0(uVar4);
    func_0x00019010cec0(uVar2);
  }
  return (undefined1 *)puVar1;
}

