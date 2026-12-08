
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1 *
___WMWindow_initWithWindowIdentifier__(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  undefined8 *puVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 local_40;
  undefined1 *puStack_38;
  
  puVar2 = &local_40;
  func_0x00019010ced0();
  puStack_38 = &DAT_1000006d944850;
  local_40 = param_1;
  func_0x00019010ce50(&local_40,0x1f520c230);
  if (puVar2 != (undefined8 *)0x0) {
    if (_sWMWindowInstances == 0) {
      lVar3 = _DAT_1e016dd00;
      func_0x000190085f60();
      func_0x00019010cd00();
      lVar1 = _sWMWindowInstances;
      _sWMWindowInstances = lVar3;
      func_0x00019010cec0(lVar1);
    }
    uVar4 = param_3;
    func_0x00019004afc0();
    uVar5 = *(undefined8 *)((long)puVar2 + 0x38);
    *(undefined8 *)((long)puVar2 + 0x38) = uVar4;
    func_0x00019010cec0(uVar5);
    func_0x00019007b3d0(_sWMWindowInstances);
    uVar4 = *(undefined8 *)((long)puVar2 + 0x60);
    *(cfstringStruct **)((long)puVar2 + 0x60) = &cfstringStruct_1e2e6b590;
    func_0x00019010cec0(uVar4);
    *(undefined8 *)((long)puVar2 + 0x78) = 0;
    uVar4 = _DAT_1e015f938;
    func_0x000190043420();
    func_0x00019010cd00();
    uVar5 = *(undefined8 *)((long)puVar2 + 0xd8);
    *(undefined8 *)((long)puVar2 + 0xd8) = uVar4;
    func_0x00019010cec0(uVar5);
  }
  func_0x00019010cec0(param_3);
  return (undefined1 *)puVar2;
}

