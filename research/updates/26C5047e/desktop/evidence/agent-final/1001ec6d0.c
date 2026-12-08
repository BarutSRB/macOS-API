
/* WARNING: Removing unreachable block (ram,0x0001001ec734) */

uint FUN_1001ec6d0(undefined8 param_1,char param_2)

{
  long lVar1;
  bool bVar2;
  int iVar3;
  uint uVar4;
  WindowManagerPreferences WVar5;
  long lVar6;
  WindowManagerPreferences WVar7;
  Rect RVar8;
  Rect RVar9;
  long lVar10;
  long extraout_x8;
  long unaff_x20;
  long lVar11;
  double dVar12;
  undefined1 auVar13 [16];
  undefined8 local_70 [2];
  
  local_70[0] = param_1;
  WVar5 = WindowManager::WindowManagerPreferences::typeMetadataAccessor();
  lVar10 = *(long *)(WVar5.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1005df028)(*(undefined8 *)(lVar10 + 0x40));
  lVar11 = (long)local_70 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  lVar1 = unaff_x20 + _TtC18WindowManagerAgent22DesktopOverlayModifier::inputModel;
  lVar6 = FUN_1001ecc50(0);
  iVar3 = FUN_100013cb0(lVar1,1,lVar6);
  if (((iVar3 != 1) && (*(byte *)(lVar1 + *(int *)(lVar6 + 0x1c) + 9) - 1 < 2)) &&
     (lVar6 = *(long *)(lVar1 + *(int *)(lVar6 + 0x24)), lVar6 != 0)) {
    if (param_2 == '\x01') {
      (**(code **)(lVar10 + 0x10))(lVar11,lVar1,WVar5.unknown);
      WVar7.unknown = (undefined *)_swift_retain(lVar6);
      dVar12 = WindowManager::WindowManagerPreferences::get_showDesktopTouchEdgeInsetInInches(WVar7)
      ;
      (**(code **)(lVar10 + 8))(lVar11,WVar5.unknown);
    }
    else {
      _swift_retain(lVar6);
      dVar12 = 0.0;
    }
    auVar13 = FUN_10010ee68(dVar12);
    RVar9.unknown = auVar13._8_8_;
    RVar8 = MacSystemUI::Rect::init((SIMD4<double>)auVar13._0_8_);
    bVar2 = MacSystemUI::Rect::contains((Point)RVar8.unknown,RVar9);
    _swift_release(lVar6);
    if (bVar2) {
      uVar4 = FUN_1001ec8b0();
      uVar4 = uVar4 ^ 1;
      goto LAB_1001ec88c;
    }
  }
  uVar4 = 0;
LAB_1001ec88c:
  return uVar4 & 1;
}

