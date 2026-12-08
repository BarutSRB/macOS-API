
/* WARNING: Removing unreachable block (ram,0x0001001ebe6c) */

undefined * FUN_1001ebe10(long param_1)

{
  byte bVar1;
  undefined1 uVar2;
  long lVar3;
  int iVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  ulong uVar9;
  undefined *puVar10;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long lVar11;
  long unaff_x20;
  undefined8 uVar12;
  undefined1 *puVar13;
  long *plVar14;
  long lVar15;
  long alStack_70 [2];
  
  lVar5 = FUN_1001e988c(0);
  alStack_70[1] = *(long *)(lVar5 + -8);
  (*(code *)PTR____chkstk_darwin_1005df028)(*(undefined8 *)(alStack_70[1] + 0x40));
  lVar3 = -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  puVar13 = (undefined1 *)((long)alStack_70 + lVar3);
  lVar6 = FUN_100003490(&DAT_1006050e8,&DAT_1004bb120);
  (*(code *)PTR____chkstk_darwin_1005df028)
            (*(long *)(*(long *)(lVar6 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar15 = (long)puVar13 - extraout_x8_00;
  lVar7 = FUN_1001bb95c(0);
  (*(code *)PTR____chkstk_darwin_1005df028)(*(undefined8 *)(*(long *)(lVar7 + -8) + 0x40));
  plVar14 = (long *)(lVar15 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0));
  lVar8 = FUN_1001ecc50(0);
  (*(code *)PTR____chkstk_darwin_1005df028)(*(undefined8 *)(*(long *)(lVar8 + -8) + 0x40));
  lVar11 = (long)plVar14 - (extraout_x8_02 + 0xfU & 0xfffffffffffffff0);
  lVar6 = unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::inputModel;
  iVar4 = FUN_100013cb0(lVar6,1,lVar8);
  if (iVar4 != 1) {
    FUN_1001f0eb0(lVar6,lVar11,FUN_1001ecc50);
    FUN_1001bb220(lVar15,*(undefined8 *)(param_1 + 0x18));
    iVar4 = FUN_100013cb0(lVar15,1,lVar7);
    if (iVar4 == 1) {
      FUN_1001f124c(lVar11,FUN_1001ecc50);
      FUN_100013e80(lVar15,&DAT_1006050e8,&DAT_1004bb120);
    }
    else {
      FUN_1001f11f8(lVar15,plVar14,FUN_1001bb95c);
      bVar1 = *(byte *)(param_1 + 0x10);
      if (5 < bVar1) {
        bVar1 = 0;
      }
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
      switch(bVar1) {
      default:
        FUN_1001f124c(plVar14,FUN_1001bb95c);
        FUN_1001f124c(lVar11,FUN_1001ecc50);
        *(undefined1 *)
         (unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::menuTrackedOnClickBegan) = 2
        ;
        break;
      case 1:
        FUN_1001f124c(plVar14,FUN_1001bb95c);
        uVar2 = *(undefined1 *)(lVar11 + *(int *)(lVar8 + 0x20));
        FUN_1001f124c(lVar11,FUN_1001ecc50);
        *(undefined1 *)
         (unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::menuTrackedOnClickBegan) =
             uVar2;
        break;
      case 3:
        uVar2 = *(undefined1 *)
                 (unaff_x20 +
                 _TtC18WindowManagerAgent22DesktopOverlayModifier::menuTrackedOnClickBegan);
        *(undefined1 *)
         (unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::menuTrackedOnClickBegan) = 2
        ;
        if ((*plVar14 ==
             *(long *)(unaff_x20 +
                      _TtC18WindowManagerAgent22DesktopOverlayModifier::overlayDisplayItemID) &&
             plVar14[1] ==
             ((long *)(unaff_x20 +
                      _TtC18WindowManagerAgent22DesktopOverlayModifier::overlayDisplayItemID))[1])
           && (uVar9 = FUN_1001ec6d0(plVar14[2],*(undefined1 *)(param_1 + 0x40),uVar2),
              (uVar9 & 1) != 0)) {
          uVar12 = *(undefined8 *)(lVar11 + *(int *)(lVar8 + 0x14));
          *puVar13 = 1;
          *(undefined8 *)((long)alStack_70 + lVar3 + 8) = uVar12;
          _swift_storeEnumTagMultiPayload(puVar13,lVar5,1);
          _swift_retain(uVar12);
          puVar10 = (undefined *)FUN_100128fe4(0,1,1,PTR___swiftEmptyArrayStorage_1005dc2c8);
          uVar9 = *(ulong *)(puVar10 + 0x10);
          if (*(ulong *)(puVar10 + 0x18) >> 1 <= uVar9) {
            puVar10 = (undefined *)FUN_100128fe4(1 < *(ulong *)(puVar10 + 0x18),uVar9 + 1,1,puVar10)
            ;
          }
          *(ulong *)(puVar10 + 0x10) = uVar9 + 1;
          FUN_1001f11f8(puVar13,puVar10 + *(long *)(alStack_70[1] + 0x48) * uVar9 +
                                          ((ulong)*(byte *)(alStack_70[1] + 0x50) + 0x20 &
                                          ((ulong)*(byte *)(alStack_70[1] + 0x50) ^
                                          0xffffffffffffffff)),FUN_1001e988c);
          FUN_1001f124c(plVar14,FUN_1001bb95c);
          FUN_1001f124c(lVar11,FUN_1001ecc50);
          return puVar10;
        }
      case 2:
        FUN_1001f124c(plVar14,FUN_1001bb95c);
        FUN_1001f124c(lVar11,FUN_1001ecc50);
      }
    }
  }
  return PTR___swiftEmptyArrayStorage_1005dc2c8;
}

