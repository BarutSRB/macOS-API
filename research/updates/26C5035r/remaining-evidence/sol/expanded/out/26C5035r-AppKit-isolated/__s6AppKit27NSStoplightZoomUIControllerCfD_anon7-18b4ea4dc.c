
/* WARNING: Removing unreachable block (ram,0x00018b4ea550) */

void __s6AppKit27NSStoplightZoomUIControllerCfD_anon7_18b4ea4dc
               (undefined1 param_1 [16],double param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6)

{
  long *plVar1;
  undefined8 *puVar2;
  ulong uVar3;
  code *pcVar4;
  undefined1 uVar5;
  int iVar6;
  long lVar7;
  undefined8 uVar8;
  ulong uVar9;
  undefined2 *puVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 extraout_x1_03;
  undefined8 extraout_x1_04;
  undefined8 extraout_x1_05;
  undefined8 extraout_x1_06;
  undefined8 extraout_x1_07;
  long lVar13;
  long extraout_x8;
  long lVar14;
  long lVar15;
  long extraout_x12;
  long extraout_x12_00;
  long unaff_x20;
  long lVar16;
  undefined1 *puVar17;
  long lVar18;
  long lVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  undefined1 auVar25 [16];
  undefined8 uStack_d0;
  long lStack_c8;
  long lStack_c0;
  undefined1 auStack_b8 [24];
  
  lVar7 = func_0x0001900f9560(0);
  lVar13 = *(long *)(lVar7 + -8);
  (*pcRam00000001e2111118)(*(undefined8 *)(lVar13 + 0x40));
  puVar17 = auStack_b8 + (-0x18 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  (*pcRam00000001e2111118)();
  lVar18 = (long)puVar17 - extraout_x12;
  (*pcRam00000001e2111118)();
  lVar19 = lVar18 - extraout_x12_00;
  auVar25 = func_0x000190085b30(param_5);
  uVar8 = auVar25._8_8_;
  lVar14 = auVar25._0_8_;
  if (3 < lVar14) {
    if (1 < lVar14 - 4U) {
      return;
    }
    func_0x00018b4eb458();
    puVar2 = (undefined8 *)(unaff_x20 + lRam00000001eb4c84d0);
    *puVar2 = 0;
    puVar2[1] = 0;
    *(undefined8 *)(unaff_x20 + lRam00000001eb4c84d8) = 0;
    *(undefined8 *)(unaff_x20 + lRam00000001eb4c84e0) = 0;
    plVar1 = (long *)(unaff_x20 + lRam00000001eb4c8450);
    func_0x0001901095e0(plVar1,auStack_b8,1,0);
    lVar14 = lRam00000001e01ca340;
    lVar13 = *plVar1;
    *plVar1 = lRam00000001e01ca340;
    lVar7 = *(long *)(lVar13 + 0x10);
    if (lVar7 == *(long *)(lVar14 + 0x10)) {
      if (lVar7 != 0 && lVar13 != lVar14) {
        lVar18 = 0;
        do {
          if (*(long *)(lVar13 + 0x20 + lVar18 * 8) != *(long *)(lVar14 + 0x20 + lVar18 * 8))
          goto LAB_18b4ea750;
          lVar18 = lVar18 + 1;
          lVar7 = lVar7 + -1;
        } while (lVar7 != 0);
      }
    }
    else {
LAB_18b4ea750:
      func_0x00018b4eb828();
    }
    func_0x0001901095f0(lVar13);
    if (*(long *)(unaff_x20 + lRam00000001eb4c8468) == 0) {
      return;
    }
    uVar8 = func_0x000190108f20();
    uVar9 = func_0x00018b4e8d44();
    if (uVar9 >> 0x3e == 0) {
      lVar7 = *(long *)((uVar9 & 0xffffffffffffff8) + 0x10);
    }
    else {
      uVar3 = uVar9 & 0xffffffffffffff8;
      if (0x7fffffffffffffff < uVar9) {
        uVar3 = uVar9;
      }
      lVar7 = func_0x0001900fdbb0(uVar3);
    }
    if (lVar7 != 0) {
      if (lVar7 < 1) {
                    /* WARNING: Does not return */
        pcVar4 = (code *)SoftwareBreakpoint(1,0x18b4eb3e0);
        (*pcVar4)();
      }
      lVar14 = 0;
      do {
        if ((uVar9 & 0xc000000000000001) == 0) {
          auVar25 = func_0x000190108f20(*(undefined8 *)(uVar9 + 0x20 + lVar14 * 8));
        }
        else {
          auVar25 = func_0x0001900fd8a0(lVar14,uVar9);
        }
        lVar14 = lVar14 + 1;
        func_0x000190057050(auVar25._0_8_,auVar25._8_8_,0);
        func_0x000190108f10(auVar25._0_8_);
      } while (lVar7 != lVar14);
    }
    func_0x000190108f10(uVar8);
    func_0x0001901095f0(uVar9);
    return;
  }
  if (lVar14 != 1) {
    if (lVar14 == 2) goto LAB_18b4eb2cc;
    if (lVar14 != 3) {
      return;
    }
    lStack_c0 = lVar13;
    func_0x00018b4eb458();
    *(undefined8 *)(unaff_x20 + lRam00000001eb4c84e0) = 0;
    plVar1 = (long *)(unaff_x20 + lRam00000001eb4c8450);
    func_0x0001901095e0(plVar1,auStack_b8,1,0);
    lVar13 = lRam00000001e01ca340;
    lVar16 = *plVar1;
    *plVar1 = lRam00000001e01ca340;
    lVar14 = *(long *)(lVar16 + 0x10);
    if (lVar14 == *(long *)(lVar13 + 0x10)) {
      if (lVar14 != 0 && lVar16 != lVar13) {
        lVar15 = 0;
        do {
          if (*(long *)(lVar16 + 0x20 + lVar15 * 8) != *(long *)(lVar13 + 0x20 + lVar15 * 8))
          goto LAB_18b4ea8f0;
          lVar15 = lVar15 + 1;
          lVar14 = lVar14 + -1;
        } while (lVar14 != 0);
      }
    }
    else {
LAB_18b4ea8f0:
      func_0x00018b4eb828();
    }
    func_0x0001901095f0(lVar16);
    lStack_c8 = lRam00000001eb4c8470;
    lVar14 = *(long *)(unaff_x20 + lRam00000001eb4c8470);
    if (lVar14 == 0) {
LAB_18b4ea96c:
      if (*(char *)(unaff_x20 + lRam00000001eb4c84e8) == '\x01') {
        func_0x00018b4efce4();
      }
    }
    else {
      __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                (0,0x1ed99be40,0x1e07705d8);
      uVar8 = func_0x000190108f20(lVar14);
      uVar9 = func_0x0001900fd350(param_6,uVar8);
      func_0x000190108f10(uVar8);
      if ((uVar9 & 1) == 0) goto LAB_18b4ea96c;
    }
    if ((*(long *)(unaff_x20 + lRam00000001eb4c8468) == 0) ||
       (*(char *)(unaff_x20 + lRam00000001eb4c84e8) != '\x02')) goto LAB_18b4eb03c;
    lVar14 = func_0x000190108f20();
    uStack_d0 = param_5;
    func_0x00018b4ea3e8(param_5,param_6);
    lVar13 = func_0x00018b4e914c();
    if (*(long *)(lVar13 + 0x10) == 0) {
LAB_18b4eaec4:
      func_0x0001901095f0(lVar13);
      if (lRam00000001eb4c6280 != -1) {
        func_0x000190109ad0(0x1eb4c6280,&DAT_18b3edadc);
      }
      uVar8 = func_0x00018b22ada4(lVar7,0x1eb4c6288);
      lVar13 = lStack_c0;
      (**(code **)(lStack_c0 + 0x10))(puVar17,uVar8,lVar7);
      uVar8 = func_0x0001900f9540();
      uVar5 = func_0x0001900fd070();
      iVar6 = func_0x0001900f60c0(uVar8,uVar5);
      if (iVar6 == 0) {
        (**(code **)(lVar13 + 8))(puVar17,lVar7);
        func_0x000190108f10(uVar8);
      }
      else {
        puVar10 = (undefined2 *)func_0x000190109b70(2,0xffffffffffffffff);
        *puVar10 = 0;
        func_0x0001900f5b70(&MACH_HEADER,uVar8,uVar5,
                            "Did continuous press gesture, but didn\'t select a button",puVar10,2);
        func_0x000190109b80(puVar10,0xffffffffffffffff,0xffffffffffffffff);
        func_0x000190108f10(uVar8);
        (**(code **)(lVar13 + 8))(puVar17,lVar7);
      }
      if (*(long *)(lVar14 + lRam00000001eb4c84f0) != 0) {
        func_0x0001900470c0();
        lVar7 = func_0x000190108f50();
        if (lVar7 != 0) {
          uVar8 = func_0x000190108ef0(uRam00000001e0770b58);
          auVar25 = func_0x0001901097b0(lVar7,uVar8);
          if (auVar25._0_8_ != 0) {
            func_0x00019007f400(auVar25._0_8_,auVar25._8_8_,1);
          }
          func_0x000190108f10(lVar7);
        }
      }
      *(undefined1 *)(unaff_x20 + lRam00000001eb4c84f8) = 0;
      func_0x00018b4ebc0c(1);
    }
    else {
      if ((*(long *)(lVar13 + 0x20) == 2) && (*(long *)(unaff_x20 + lStack_c8) != 0)) {
        func_0x000190068430();
        auVar25 = func_0x000190108f50();
        lVar16 = auVar25._0_8_;
        if (lVar16 != 0) {
          func_0x0001900855a0(lVar16,auVar25._8_8_,2);
          lVar15 = func_0x000190108f50();
          func_0x000190108f10(lVar16);
          if (lVar15 != 0) {
            func_0x0001900470c0(lVar15);
            lVar16 = func_0x000190108f50();
            func_0x000190108f10(lVar15);
            if (lVar16 != 0) {
              uVar8 = func_0x000190108ef0(uRam00000001e0770b58);
              lVar15 = func_0x0001901097b0(lVar16,uVar8);
              if (lVar15 == 0) {
                func_0x000190108f10(lVar16);
              }
              else {
                uVar9 = func_0x000190069140();
                func_0x000190108f10(lVar16);
                if (((uVar9 & 1) != 0) && ((*(byte *)(unaff_x20 + lRam00000001eb4c84f8) & 1) == 0))
                {
                  lStack_c8 = lRam00000001eb4c84f8;
                  if (lRam00000001eb4c6280 != -1) {
                    func_0x000190109ad0(0x1eb4c6280,&DAT_18b3edadc);
                  }
                  uVar8 = func_0x00018b22ada4(lVar7,0x1eb4c6288);
                  lVar18 = lStack_c0;
                  (**(code **)(lStack_c0 + 0x10))(lVar19,uVar8,lVar7);
                  uVar8 = func_0x0001900f9540();
                  uVar5 = func_0x0001900fd070();
                  iVar6 = func_0x0001900f60c0(uVar8,uVar5);
                  if (iVar6 == 0) {
                    (**(code **)(lVar18 + 8))(lVar19,lVar7);
                    func_0x000190108f10(uVar8);
                  }
                  else {
                    puVar10 = (undefined2 *)func_0x000190109b70(2,0xffffffffffffffff);
                    *puVar10 = 0;
                    func_0x0001900f5b70(&MACH_HEADER,uVar8,uVar5,
                                        "Menu was already showing, skipping continuous press action"
                                        ,puVar10,2);
                    func_0x000190109b80(puVar10,0xffffffffffffffff,0xffffffffffffffff);
                    func_0x000190108f10(uVar8);
                    (**(code **)(lVar18 + 8))(lVar19,lVar7);
                  }
                  uVar8 = *(undefined8 *)(lVar13 + 0x20);
                  func_0x0001901095f0(lVar13);
                  dVar20 = (double)func_0x000190062aa0(uStack_d0,extraout_x1_07,0);
                  dVar21 = (double)func_0x00018a8ac8e4();
                  dVar22 = *(double *)(unaff_x20 + lRam00000001eb4c84d0);
                  dVar24 = ((double *)(unaff_x20 + lRam00000001eb4c84d0))[1];
                  dVar23 = *(double *)(unaff_x20 + lRam00000001eb4c84d8);
                  auVar25 = func_0x000190108ef0(uRam00000001e076f848);
                  func_0x0001900725d0(dVar21 - dVar23,dVar20 - dVar22,param_2 - dVar24,auVar25._0_8_
                                      ,auVar25._8_8_,uVar8);
                  if (*(long *)(lVar14 + lRam00000001eb4c84f0) != 0) {
                    func_0x0001900470c0();
                    lVar7 = func_0x000190108f50();
                    if (lVar7 != 0) {
                      uVar8 = func_0x000190108ef0(uRam00000001e0770b58);
                      auVar25 = func_0x0001901097b0(lVar7,uVar8);
                      if (auVar25._0_8_ != 0) {
                        func_0x00019007f400(auVar25._0_8_,auVar25._8_8_,0);
                      }
                      func_0x000190108f10(lVar7);
                    }
                  }
                  func_0x000190108f10(lVar14);
                  *(undefined1 *)(unaff_x20 + lStack_c8) = 1;
                  goto LAB_18b4eb03c;
                }
              }
            }
          }
        }
      }
      if (((*(long *)(lVar13 + 0x10) == 0) || (2 < *(ulong *)(lVar13 + 0x20))) ||
         (lVar19 = *(long *)(lVar14 + **(long **)(&UNK_1e0704b08 + *(ulong *)(lVar13 + 0x20) * 8)),
         uVar8 = func_0x000190108f20(lVar19), lVar19 == 0)) goto LAB_18b4eaec4;
      if (lRam00000001eb4c6280 != -1) {
        func_0x000190109ad0(0x1eb4c6280,&DAT_18b3edadc);
      }
      uVar11 = func_0x00018b22ada4(lVar7,0x1eb4c6288);
      lVar19 = lStack_c0;
      (**(code **)(lStack_c0 + 0x10))(lVar18,uVar11,lVar7);
      uVar12 = func_0x0001900f9540();
      uVar5 = func_0x0001900fd070();
      iVar6 = func_0x0001900f60c0(uVar12,uVar5);
      uVar11 = uStack_d0;
      if (iVar6 == 0) {
        (**(code **)(lVar19 + 8))(lVar18,lVar7);
        func_0x000190108f10(uVar12);
      }
      else {
        puVar10 = (undefined2 *)func_0x000190109b70(2,0xffffffffffffffff);
        *puVar10 = 0;
        func_0x0001900f5b70(&MACH_HEADER,uVar12,uVar5,"Did continuous press action",puVar10,2);
        func_0x000190109b80(puVar10,0xffffffffffffffff,0xffffffffffffffff);
        func_0x000190108f10(uVar12);
        (**(code **)(lVar19 + 8))(lVar18,lVar7);
        uVar11 = uStack_d0;
      }
      uVar12 = *(undefined8 *)(lVar13 + 0x20);
      func_0x0001901095f0(lVar13);
      dVar20 = (double)func_0x000190062aa0(uVar11,extraout_x1_03,0);
      dVar21 = (double)func_0x00018a8ac8e4();
      dVar22 = *(double *)(unaff_x20 + lRam00000001eb4c84d0);
      dVar24 = ((double *)(unaff_x20 + lRam00000001eb4c84d0))[1];
      dVar23 = *(double *)(unaff_x20 + lRam00000001eb4c84d8);
      auVar25 = func_0x000190108ef0(uRam00000001e076f848);
      func_0x0001900725d0(dVar21 - dVar23,dVar20 - dVar22,param_2 - dVar24,auVar25._0_8_,
                          auVar25._8_8_,uVar12);
      lVar7 = lRam00000001eb4c84f0;
      uVar12 = extraout_x1_04;
      if (*(long *)(lVar14 + lRam00000001eb4c84f0) != 0) {
        func_0x0001900470c0();
        auVar25 = func_0x000190108f50();
        uVar12 = auVar25._8_8_;
        lVar13 = auVar25._0_8_;
        if (lVar13 != 0) {
          uVar12 = func_0x000190108ef0(uRam00000001e0770b58);
          auVar25 = func_0x0001901097b0(lVar13,uVar12);
          if (auVar25._0_8_ != 0) {
            func_0x00019007f400(auVar25._0_8_,auVar25._8_8_,1);
          }
          func_0x000190108f10(lVar13);
          uVar12 = extraout_x1_05;
        }
        if (*(long *)(lVar14 + lVar7) != 0) {
          func_0x0001900470c0();
          auVar25 = func_0x000190108f50();
          uVar12 = auVar25._8_8_;
          lVar7 = auVar25._0_8_;
          if (lVar7 != 0) {
            uVar12 = func_0x000190108ef0(uRam00000001e0770b58);
            auVar25 = func_0x0001901097b0(lVar7,uVar12);
            if (auVar25._0_8_ != 0) {
              func_0x00019007c060(auVar25._0_8_,auVar25._8_8_,0);
            }
            func_0x000190108f10(lVar7);
            uVar12 = extraout_x1_06;
          }
        }
      }
      *(undefined1 *)(unaff_x20 + lRam00000001eb4c84f8) = 0;
      func_0x000190068bf0(uVar8,uVar12,uVar11);
      func_0x000190108f10(uVar8);
    }
    func_0x000190108f10(lVar14);
LAB_18b4eb03c:
    func_0x00018b4eb680();
    return;
  }
  lVar7 = *(long *)(unaff_x20 + lRam00000001eb4c8470);
  if (lVar7 == 0) {
LAB_18b4ea840:
    func_0x0001900855a0(param_6,uVar8,0);
    auVar25 = func_0x000190108f50();
    uVar8 = auVar25._8_8_;
    if (auVar25._0_8_ == 0) {
LAB_18b4eab60:
      dVar20 = 1.7976931348623157e+308;
    }
    else {
      auVar25 = func_0x000190108f20();
      uVar8 = auVar25._0_8_;
      dVar21 = (double)func_0x000190062aa0(param_5,auVar25._8_8_,uVar8);
      dVar20 = param_2;
      uVar11 = func_0x0001900457e0(uVar8);
      func_0x000190108f10(uVar8);
      dVar22 = (double)func_0x000190101bf0(uVar11,dVar20,param_3,param_4);
      dVar20 = (double)func_0x000190101c00(uVar11,dVar20,param_3,param_4);
      func_0x000190108f10(uVar8);
      param_2 = dVar20 - param_2;
      dVar20 = (double)func_0x000190108920(dVar22 - dVar21);
      uVar8 = extraout_x1_00;
      if (1.7976931348623157e+308 <= dVar20) goto LAB_18b4eab60;
    }
    func_0x0001900855a0(param_6,uVar8,1);
    auVar25 = func_0x000190108f50();
    uVar8 = auVar25._8_8_;
    if (auVar25._0_8_ == 0) {
LAB_18b4eac10:
      uVar11 = 0;
    }
    else {
      auVar25 = func_0x000190108f20();
      uVar8 = auVar25._0_8_;
      dVar22 = (double)func_0x000190062aa0(param_5,auVar25._8_8_,uVar8);
      dVar21 = param_2;
      uVar11 = func_0x0001900457e0(uVar8);
      func_0x000190108f10(uVar8);
      dVar23 = (double)func_0x000190101bf0(uVar11,dVar21,param_3,param_4);
      dVar21 = (double)func_0x000190101c00(uVar11,dVar21,param_3,param_4);
      func_0x000190108f10(uVar8);
      param_2 = dVar21 - param_2;
      dVar21 = (double)func_0x000190108920(dVar23 - dVar22);
      uVar8 = extraout_x1_01;
      if (dVar20 <= dVar21) goto LAB_18b4eac10;
      uVar11 = 1;
      dVar20 = dVar21;
    }
    func_0x0001900855a0(param_6,uVar8,2);
    lVar7 = func_0x000190108f50();
    if (lVar7 != 0) {
      auVar25 = func_0x000190108f20();
      uVar8 = auVar25._0_8_;
      dVar22 = (double)func_0x000190062aa0(param_5,auVar25._8_8_,uVar8);
      dVar21 = param_2;
      uVar12 = func_0x0001900457e0(uVar8);
      func_0x000190108f10(uVar8);
      dVar23 = (double)func_0x000190101bf0(uVar12,dVar21,param_3,param_4);
      dVar21 = (double)func_0x000190101c00(uVar12,dVar21,param_3,param_4);
      func_0x000190108f10(uVar8);
      param_2 = dVar21 - param_2;
      dVar21 = (double)func_0x000190108920(dVar23 - dVar22);
      if (dVar21 < dVar20) {
        uVar11 = 2;
      }
    }
    __s6AppKit27NSStoplightZoomUIControllerCfD_anon5_18b4e9e54(param_6,uVar11);
  }
  else {
    __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
              (0,0x1ed99be40,0x1e07705d8);
    uVar8 = func_0x000190108f20(lVar7);
    uVar9 = func_0x0001900fd350(param_6,uVar8);
    func_0x000190108f10(uVar8);
    uVar8 = extraout_x1;
    if ((uVar9 & 1) == 0) goto LAB_18b4ea840;
  }
  func_0x00019008a0c0(param_5);
  lVar7 = func_0x000190108f50();
  if (lVar7 == 0) {
                    /* WARNING: Does not return */
    pcVar4 = (code *)SoftwareBreakpoint(1,0x18b4eb458);
    (*pcVar4)();
  }
  uVar8 = __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                    (0,0x1eb4c4cc8,0x1e07703b0);
  uVar9 = func_0x0001900fca20(lVar7,uVar8);
  func_0x000190108f10(lVar7);
  if (uVar9 >> 0x3e == 0) {
    lVar7 = *(long *)((uVar9 & 0xffffffffffffff8) + 0x10);
  }
  else {
    uVar3 = uVar9 & 0xffffffffffffff8;
    if (0x7fffffffffffffff < uVar9) {
      uVar3 = uVar9;
    }
    lVar7 = func_0x0001900fdbb0(uVar3);
  }
  if (lVar7 == 0) {
    func_0x0001901095f0(uVar9);
  }
  else {
    if ((uVar9 & 0xc000000000000001) == 0) {
      if (*(long *)((uVar9 & 0xffffffffffffff8) + 0x10) == 0) {
                    /* WARNING: Does not return */
        pcVar4 = (code *)SoftwareBreakpoint(1,0x18b4eb3f4);
        (*pcVar4)();
      }
      uVar8 = func_0x000190108f20(*(undefined8 *)(uVar9 + 0x20));
    }
    else {
      uVar8 = func_0x0001900fd8a0(0,uVar9);
    }
    func_0x0001901095f0(uVar9);
    uVar11 = func_0x000190062aa0(param_5,extraout_x1_02,0);
    puVar2 = (undefined8 *)(unaff_x20 + lRam00000001eb4c84d0);
    *puVar2 = uVar11;
    puVar2[1] = param_2;
    uVar11 = func_0x00018a8ac8e4();
    *(undefined8 *)(unaff_x20 + lRam00000001eb4c84d8) = uVar11;
    uVar11 = func_0x0001900371d0(uVar8);
    func_0x000190108f10(uVar8);
    *(undefined8 *)(unaff_x20 + lRam00000001eb4c84e0) = uVar11;
  }
LAB_18b4eb2cc:
  func_0x00018b4eb458();
  if ((*(long *)(unaff_x20 + lRam00000001eb4c8468) != 0) &&
     (*(char *)(unaff_x20 + lRam00000001eb4c84e8) == '\x02')) {
    uVar8 = func_0x000190108f20();
    func_0x00018b4ea3e8(param_5,param_6);
    lVar14 = func_0x00018b4e914c();
    plVar1 = (long *)(unaff_x20 + lRam00000001eb4c8450);
    func_0x0001901095e0(plVar1,auStack_b8,1,0);
    lVar13 = *plVar1;
    *plVar1 = lVar14;
    lVar7 = *(long *)(lVar13 + 0x10);
    if (lVar7 == *(long *)(lVar14 + 0x10)) {
      if (lVar7 != 0 && lVar13 != lVar14) {
        lVar18 = 0;
        do {
          if (*(long *)(lVar13 + 0x20 + lVar18 * 8) != *(long *)(lVar14 + 0x20 + lVar18 * 8))
          goto LAB_18b4eb394;
          lVar18 = lVar18 + 1;
          lVar7 = lVar7 + -1;
        } while (lVar7 != 0);
      }
    }
    else {
LAB_18b4eb394:
      func_0x00018b4eb828();
    }
    func_0x0001901095f0(lVar13);
    func_0x000190108f10(uVar8);
  }
  return;
}

