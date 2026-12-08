
/* WARNING: Removing unreachable block (ram,0x00010027c25c) */
/* WARNING: Removing unreachable block (ram,0x00010027c110) */
/* WARNING: Removing unreachable block (ram,0x00010027becc) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10027be84(void)

{
  byte bVar1;
  code *pcVar2;
  bool bVar3;
  int iVar4;
  undefined8 *puVar5;
  undefined8 uVar6;
  WindowManagerPreferences WVar7;
  long lVar8;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x8_04;
  ulong uVar9;
  long extraout_x9;
  long extraout_x16;
  long extraout_x16_00;
  long extraout_x16_01;
  long extraout_x16_02;
  long unaff_x20;
  undefined8 uVar10;
  long lVar11;
  long lVar12;
  long lVar13;
  undefined *puVar14;
  undefined *unaff_x25;
  ulong uVar15;
  long lVar16;
  ulong uVar17;
  undefined1 auVar18 [16];
  undefined1 auStack_f0 [128];
  undefined1 auStack_48 [72];
  
  auVar18 = FUN_1000145bc();
  puVar5 = auVar18._0_8_;
  FUN_1001e3a48(0);
  FUN_1000604a4();
  (*(code *)PTR____chkstk_darwin_1005df358)(*(undefined8 *)(extraout_x8 + 0x40));
  FUN_10001409c();
  lVar11 = extraout_x9 - extraout_x8_00;
  FUN_100281afc();
  FUN_100014460();
  (*(code *)PTR____chkstk_darwin_1005df358)
            (*(long *)(extraout_x16_00 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar13 = lVar11 - extraout_x8_01;
  FUN_10025b730();
  uVar6 = FUN_1001cf99c(0);
  iVar4 = _swift_getEnumCaseMultiPayload(puVar5,uVar6);
  if (iVar4 == 0) {
    _memcpy(auStack_48,puVar5,0x41);
    uVar6 = FUN_100280164(auStack_48);
  }
  else {
    if (iVar4 == 0x3a) {
      FUN_100210380();
      FUN_100013e80(unaff_x20 + 0x30);
      *(undefined8 *)(unaff_x20 + 0x38) = 0;
      *(undefined8 *)(unaff_x20 + 0x30) = 0;
      *(undefined8 *)(unaff_x20 + 0x48) = 0;
      *(undefined8 *)(unaff_x20 + 0x40) = 0;
      *(undefined8 *)(unaff_x20 + 0x50) = 0;
      goto LAB_10027c038;
    }
    if (iVar4 == 0x15) {
      FUN_1002802fc(*puVar5,puVar5[1],*(undefined1 *)(puVar5 + 2));
      FUN_10016cf94();
      goto LAB_10027c038;
    }
    if (iVar4 == 0x1b) {
      FUN_100281a1c();
      uVar6 = FUN_100281ac8(unaff_x20 + extraout_x8_02);
      FUN_100013b0c(uVar6,lVar13);
      uVar6 = FUN_100280d34(0);
      WVar7.unknown = (undefined *)FUN_100013cb0(lVar13,1,uVar6);
      if ((int)WVar7.unknown == 0) {
        bVar3 = WindowManager::WindowManagerPreferences::get_enableStandardClickToShowDesktop(WVar7)
        ;
        FUN_100281960();
        FUN_100013e80(lVar13);
        if (bVar3) {
          FUN_1001cbf78(0);
          uVar6 = FUN_1001c9a00();
          uVar9 = *(ulong *)(extraout_x8_04 + 0x48);
          uVar15 = (ulong)*(byte *)(extraout_x16_02 + 0x50);
          uVar17 = uVar15 + 0x20 & (uVar15 ^ 0xffffffffffffffff);
          if (CARRY8(uVar17,uVar9)) {
                    /* WARNING: Does not return */
            pcVar2 = (code *)SoftwareBreakpoint(1,0x10027c2e0);
            (*pcVar2)();
          }
          uVar10 = FUN_100210688();
          lVar13 = _swift_allocObject(uVar10,uVar17 + uVar9,uVar15 | 7);
          uVar10 = _DAT_1004a6d20;
          *(undefined8 *)(lVar13 + 0x18) = _UNK_1004a6d28;
          *(undefined8 *)(lVar13 + 0x10) = uVar10;
          uVar10 = FUN_1002819d0(lVar13 + uVar17);
          _swift_storeEnumTagMultiPayload(uVar10,uVar6,0x11);
          FUN_1002d334c(lVar13);
          _swift_release(lVar13);
        }
      }
      else {
        FUN_100281960();
        FUN_100013e80(lVar13);
      }
      goto LAB_10027c038;
    }
    if (iVar4 != 9) goto LAB_10027c038;
    uVar6 = FUN_1002800a0(puVar5);
  }
  FUN_1002d334c();
  _swift_bridgeObjectRelease(uVar6);
LAB_10027c038:
  FUN_10027e8ac(puVar5);
  FUN_10016cf94();
  uVar10 = *(undefined8 *)(unaff_x20 + 0x58);
  _swift_retain(uVar10);
  uVar6 = FUN_10033cc6c(puVar5);
  _swift_release(uVar10);
  FUN_1002d334c(uVar6);
  _swift_bridgeObjectRelease(uVar6);
  uVar6 = _swift_getKeyPath(&DAT_1004d8718);
  lVar8 = FUN_10027f120(uVar6,FUN_100281928,auStack_f0 + 0x80);
  _swift_release(uVar6);
  lVar13 = *(long *)(lVar8 + 0x10);
  if (lVar13 == 0) {
    _swift_bridgeObjectRelease(lVar8);
    puVar14 = PTR___swiftEmptyArrayStorage_1005dc2c8;
  }
  else {
    FUN_1000889e8(0,lVar13,0);
    uVar6 = FUN_1001cbf78(0);
    lVar16 = 0;
    FUN_100014068();
    bVar1 = *(byte *)(extraout_x16_01 + 0x50);
    lVar12 = *(long *)(extraout_x8_03 + 0x48);
    do {
      uVar10 = FUN_100281930(lVar8 + ((ulong)bVar1 + 0x20 & ((ulong)bVar1 ^ 0xffffffffffffffff)) +
                             lVar12 * lVar16);
      FUN_10028114c(uVar10,lVar11);
      uVar10 = FUN_100013c90(lVar11,0,2,uVar6);
      uVar9 = *(ulong *)(unaff_x25 + 0x10);
      if (*(ulong *)(unaff_x25 + 0x18) >> 1 <= uVar9) {
        uVar10 = FUN_1000ca7b8();
        uVar10 = FUN_1000889e8(uVar10,uVar9 + 1,1);
      }
      lVar16 = lVar16 + 1;
      *(ulong *)(unaff_x25 + 0x10) = uVar9 + 1;
      FUN_100281974(uVar10,unaff_x25 +
                           *(long *)(extraout_x16 + 0x48) * uVar9 +
                           ((ulong)*(byte *)(extraout_x16 + 0x50) + 0x20 &
                           ((ulong)*(byte *)(extraout_x16 + 0x50) ^ 0xffffffffffffffff)));
      FUN_1002817f0(lVar11);
      lVar13 = lVar13 + -1;
    } while (lVar13 != 0);
    _swift_bridgeObjectRelease(lVar8);
    puVar14 = unaff_x25;
  }
  FUN_10016cf94(puVar14);
  FUN_1000145a4(unaff_x25,auVar18._8_8_);
  return;
}

