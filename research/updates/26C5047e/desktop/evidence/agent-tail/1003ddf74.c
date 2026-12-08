
void FUN_1003ddf74(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  char param_5,undefined1 param_6)

{
  undefined8 uVar1;
  bool bVar2;
  undefined8 uVar3;
  undefined8 extraout_x1;
  long extraout_x8;
  long extraout_x9;
  long extraout_x16;
  undefined8 *puVar4;
  
  uVar3 = FUN_1001cf99c(0);
  FUN_100014444(uVar3,uVar3);
  (*(code *)PTR____chkstk_darwin_1005df968)(*(undefined8 *)(extraout_x16 + 0x40));
  FUN_10001409c();
  puVar4 = (undefined8 *)(extraout_x9 - extraout_x8);
  bVar2 = param_5 == '\x01';
  uVar3 = 0;
  if (!bVar2) {
    uVar3 = param_3;
  }
  uVar1 = 0;
  if (!bVar2) {
    uVar1 = param_4;
  }
  *puVar4 = param_2;
  puVar4[2] = uVar3;
  puVar4[3] = uVar1;
  *(bool *)(puVar4 + 4) = bVar2;
  *(undefined1 *)((long)puVar4 + 0x21) = param_6;
  _swift_storeEnumTagMultiPayload(puVar4,extraout_x1,0x1b);
  _swift_retain(param_2);
  FUN_1003c81e4(puVar4);
  FUN_1003df3dc();
  FUN_1003df15c(puVar4);
  return;
}

