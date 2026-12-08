
undefined1  [16]
__sSo26NSStoplightZoomInteractionC6AppKitE17interactiveRegion2inSo6CGRectVS_18b52ac7c
          (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
          undefined8 param_5)

{
  ulong uVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  undefined8 extraout_x1;
  undefined8 uVar5;
  double dVar6;
  double dVar7;
  double dVar8;
  double dVar9;
  double dVar10;
  undefined1 auVar11 [16];
  undefined8 uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  undefined1 auStack_a8 [24];
  
  uVar5 = func_0x000190045dd0();
  uVar1 = func_0x000190101c80();
  uVar14 = 0;
  uVar15 = 0;
  if ((uVar1 & 1) != 0) goto LAB_18b52af84;
  auVar11 = func_0x000190101c40(uVar5,param_2,param_3,param_4,0xc022000000000000,0xc022000000000000)
  ;
  uVar15 = auVar11._8_8_;
  uVar14 = auVar11._0_8_;
  uVar5 = param_2;
  uVar12 = param_3;
  uVar13 = param_4;
  func_0x00018b52afd8();
  func_0x0001901095e0(0x1eb4ca3e9,auStack_a8,0x20,0);
  uVar2 = func_0x000190108f20();
  lVar3 = func_0x00018b52a8e4(auStack_a8 + 0x18,0x1eb4ca3e9,0x1eb4c98c0,&UNK_18b7fd660,0x1eb4ca3f0,
                              &UNK_18b7f5d90);
  func_0x000190109830(auStack_a8);
  func_0x00018b224828(auStack_a8 + 0x18);
  if (lVar3 == 0) goto LAB_18b52af84;
  func_0x0001900457e0(lVar3);
  uVar15 = func_0x00019004af30(param_5,extraout_x1,lVar3);
  if (lRam00000001ed99b178 != -1) {
    func_0x000190109ad0(0x1ed99b178,&DAT_18b683720);
  }
  dVar10 = dRam00000001eb50d618;
  dVar6 = dRam00000001eb50d610;
  dVar9 = dRam00000001eb50d608;
  dVar8 = dRam00000001eb50d600;
  lVar4 = func_0x000190052810(uVar2);
  if (lVar4 < 2) {
    if (lVar4 == 0) {
      dVar9 = (double)func_0x000190101c10(uVar14,param_2,param_3,param_4);
      dVar7 = (double)func_0x000190101c10(uVar15,uVar5,uVar12,uVar13);
      dVar7 = (double)NEON_fminnm(dVar9 - dVar7,0x4024000000000000);
      dVar9 = 0.0;
      if (0.0 < dVar7) {
        dVar9 = dVar7;
      }
    }
    else {
      if (lVar4 != 1) goto LAB_18b52ae98;
      dVar6 = (double)func_0x000190101c20(uVar14,param_2,param_3,param_4);
      dVar7 = (double)func_0x000190101c20(uVar15,uVar5,uVar12,uVar13);
      dVar7 = (double)NEON_fminnm(dVar6 - dVar7,0x4024000000000000);
      dVar6 = 0.0;
      if (0.0 < dVar7) {
        dVar6 = dVar7;
      }
    }
  }
  else {
    if (lVar4 == 2) {
      dVar10 = (double)func_0x000190101bd0(uVar15,uVar5,uVar12,uVar13);
      dVar7 = (double)func_0x000190101bd0(uVar14,param_2,param_3,param_4);
      dVar7 = (double)NEON_fminnm(dVar10 - dVar7,0x4024000000000000);
      dVar10 = 0.0;
      if (0.0 < dVar7) {
        dVar10 = dVar7;
      }
    }
    else {
      if (lVar4 == 3) {
        dVar8 = (double)func_0x000190101be0(uVar15,uVar5,uVar12,uVar13);
        dVar7 = (double)func_0x000190101be0(uVar14,param_2,param_3,param_4);
        dVar7 = (double)NEON_fminnm(dVar8 - dVar7,0x4024000000000000);
        dVar8 = 0.0;
        if (0.0 < dVar7) {
          dVar8 = dVar7;
        }
        goto LAB_18b52af40;
      }
LAB_18b52ae98:
    }
  }
LAB_18b52af40:
  func_0x00019005ef10(lVar3);
  auVar11 = func_0x00018a66045c(uVar14,param_2,param_3,param_4,dVar8,dVar9,dVar6,dVar10);
  uVar15 = auVar11._8_8_;
  uVar14 = auVar11._0_8_;
  func_0x000190108f10(lVar3);
LAB_18b52af84:
  auVar11._8_8_ = uVar15;
  auVar11._0_8_ = uVar14;
  return auVar11;
}

