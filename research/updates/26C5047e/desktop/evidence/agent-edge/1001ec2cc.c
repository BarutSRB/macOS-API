
/* WARNING: Removing unreachable block (ram,0x0001001ec3f0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_1001ec2cc(undefined8 param_1,undefined8 param_2,undefined8 param_3,uint param_4)

{
  undefined1 *puVar1;
  code *pcVar2;
  int iVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  undefined8 uVar7;
  undefined *puVar8;
  long unaff_x20;
  ulong uVar9;
  ulong uVar10;
  
  lVar6 = unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::inputModel;
  lVar4 = FUN_1001ecc50(0);
  iVar3 = FUN_100013cb0(lVar6,1,lVar4);
  if (iVar3 != 1) {
    FUN_10011db24(0);
    uVar5 = FUN_10011ce5c(*(undefined8 *)(lVar6 + *(int *)(lVar4 + 0x14)),param_1);
    if (((((uVar5 & 1) != 0) && (*(byte *)(lVar6 + *(int *)(lVar4 + 0x1c) + 9) - 1 < 2)) &&
        (uVar5 = FUN_1001ec8b0(), (uVar5 & 1) == 0)) &&
       (((param_4 & 0xff) == 1 ||
        (uVar5 = FUN_1001ec6d0(param_2,param_4 >> 8 & 0xff,2), (uVar5 & 1) != 0)))) {
      lVar6 = FUN_1001e988c(0);
      uVar5 = *(ulong *)(*(long *)(lVar6 + -8) + 0x48);
      uVar10 = (ulong)*(byte *)(*(long *)(lVar6 + -8) + 0x50);
      uVar9 = uVar10 + 0x20 & (uVar10 ^ 0xffffffffffffffff);
      if (CARRY8(uVar9,uVar5)) {
                    /* WARNING: Does not return */
        pcVar2 = (code *)SoftwareBreakpoint(1,0x1001ec47c);
        (*pcVar2)();
      }
      uVar7 = FUN_100003490(&DAT_1006105e0,&DAT_1004cf6a0);
      puVar8 = (undefined *)_swift_allocObject(uVar7,uVar9 + uVar5,uVar10 | 7);
      uVar7 = _DAT_1004a6d20;
      *(undefined8 *)(puVar8 + 0x18) = _UNK_1004a6d28;
      *(undefined8 *)(puVar8 + 0x10) = uVar7;
      puVar1 = puVar8 + uVar9;
      *puVar1 = 0;
      *(undefined8 *)(puVar1 + 8) = param_1;
      _swift_storeEnumTagMultiPayload(puVar1,lVar6,1);
      _swift_retain(param_1);
      return puVar8;
    }
  }
  return PTR___swiftEmptyArrayStorage_1005dc2c8;
}

