
void g045(void)

{
  code *pcVar1;
  bool bVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  ulong uVar7;
  ulong uVar8;
  ulong uVar9;
  long lVar10;
  undefined8 uVar11;
  undefined8 extraout_x1;
  ulong uVar12;
  ulong uVar13;
  ulong uVar14;
  ulong uVar15;
  long unaff_x20;
  long lVar16;
  long lVar17;
  undefined1 auVar18 [16];
  code *pcStack_b0;
  ulong *puStack_a8;
  long lStack_98;
  long lStack_90;
  ulong uStack_88;
  ulong *puStack_80;
  ulong uStack_78;
  long lStack_70;
  ulong uStack_68;
  
  if ((*(byte *)(unaff_x20 + 0x38) & 1) != 0) {
    return;
  }
  uVar3 = (**(code **)(unaff_x20 + 0x10))();
  if ((uVar3 & 0xc000000000000001) == 0) {
    uVar12 = -1L << ((ulong)*(byte *)(uVar3 + 0x20) & 0x3f);
    uVar15 = ~uVar12;
    puStack_a8 = (ulong *)(uVar3 + 0x38);
    uVar12 = -uVar12;
    uVar7 = 0xffffffffffffffff;
    if (uVar12 < 0x40) {
      uVar7 = ~(-1L << (uVar12 & 0x3f));
    }
    uVar7 = uVar7 & *puStack_a8;
    pcStack_b0 = *(code **)(unaff_x20 + 0x20);
    uVar4 = *(undefined8 *)(unaff_x20 + 0x30);
    func_0x0001901096b0(uVar3);
    lStack_70 = 0;
    uVar12 = uVar3;
  }
  else {
    uVar7 = uVar3 & 0xffffffffffffff8;
    if (0x7fffffffffffffff < uVar3) {
      uVar7 = uVar3;
    }
    func_0x0001901096b0(uVar3);
    uVar4 = func_0x0001900fd6f0(uVar7);
    uVar5 = g040(0);
    uVar6 = func_0x00018b275350();
    func_0x0001900fcdf0(&uStack_88,uVar4,uVar5,uVar6);
    pcStack_b0 = *(code **)(unaff_x20 + 0x20);
    puStack_a8 = puStack_80;
    uVar4 = *(undefined8 *)(unaff_x20 + 0x30);
    uVar15 = uStack_78;
    uVar12 = uStack_88;
    uVar7 = uStack_68;
  }
  lVar10 = lStack_70;
LAB_18b274c0c:
  lVar17 = lVar10;
  uVar13 = uVar7;
  if ((long)uVar12 < 0) {
    lVar16 = func_0x0001900fd790();
    if (lVar16 == 0) {
LAB_18b274de4:
      lStack_90 = 0;
LAB_18b274de8:
      func_0x00018a738bac(uVar12,puStack_a8,uVar15,lVar10,uVar7);
      uVar7 = func_0x00018b58fbec(uVar4);
      if (((long)uVar7 < 0) || ((uVar7 >> 0x3e & 1) != 0)) {
        uVar15 = func_0x0001900fdc30(uVar7);
      }
      else {
        uVar15 = *(ulong *)(uVar7 + 0x10);
      }
      if (uVar15 == 0) {
        func_0x000190109690(uVar3);
      }
      else {
        g040(0);
        uVar12 = uVar3 & 0xffffffffffffff8;
        if (0x7fffffffffffffff < uVar3) {
          uVar12 = uVar3;
        }
        func_0x000190109bc0(uVar7);
        uVar13 = 0;
        do {
          if ((uVar7 & 0xc000000000000001) == 0) {
            if (*(ulong *)(uVar7 + 0x10) <= uVar13) {
                    /* WARNING: Does not return */
              pcVar1 = (code *)SoftwareBreakpoint(1,0x18b275078);
              (*pcVar1)();
            }
            uVar5 = func_0x000190108fc0(*(undefined8 *)(uVar7 + 0x20 + uVar13 * 8));
          }
          else {
            uVar5 = func_0x0001900fd920(uVar13,uVar7);
          }
          bVar2 = SCARRY8(uVar13,1);
          uVar13 = uVar13 + 1;
          if (bVar2) {
                    /* WARNING: Does not return */
            pcVar1 = (code *)SoftwareBreakpoint(1,0x18b275074);
            (*pcVar1)();
          }
          if ((uVar3 & 0xc000000000000001) == 0) {
            if (*(long *)(uVar3 + 0x10) != 0) {
              uVar8 = func_0x0001900fd3c0(*(undefined8 *)(uVar3 + 0x28));
              uVar14 = -1L << ((ulong)*(byte *)(uVar3 + 0x20) & 0x3f);
              uVar8 = uVar8 & (uVar14 ^ 0xffffffffffffffff);
              if ((*(ulong *)(uVar3 + 0x38 + (uVar8 >> 3 & 0xffffffffffffff8)) >> (uVar8 & 0x3f) & 1
                  ) != 0) {
                do {
                  uVar6 = func_0x000190108fc0(*(undefined8 *)(*(long *)(uVar3 + 0x30) + uVar8 * 8));
                  uVar9 = func_0x0001900fd3d0(uVar6,uVar5);
                  func_0x000190108fb0(uVar6);
                  if ((uVar9 & 1) != 0) goto LAB_18b274e88;
                  uVar8 = uVar8 + 1 & ~uVar14;
                } while ((*(ulong *)(uVar3 + 0x38 + (uVar8 >> 3 & 0xffffffffffffff8)) >>
                          (uVar8 & 0x3f) & 1) != 0);
              }
            }
LAB_18b274f90:
            auVar18 = func_0x000190108fc0(uVar5);
            uVar6 = auVar18._0_8_;
            func_0x000190066c20(uVar4,auVar18._8_8_,uVar6);
            lVar10 = func_0x000190108ff0();
            if (lVar10 != 0) {
              uVar8 = *(ulong *)(lVar10 + 0x10);
              if (uVar8 >> 0x3e == 0) {
                lVar17 = *(long *)((uVar8 & 0xffffffffffffff8) + 0x10);
              }
              else {
                uVar14 = uVar8 & 0xffffffffffffff8;
                if (0x7fffffffffffffff < uVar8) {
                  uVar14 = uVar8;
                }
                lVar17 = func_0x0001900fdc30(uVar14);
              }
              if (lVar17 != 0) {
                if (lVar17 < 1) {
                    /* WARNING: Does not return */
                  pcVar1 = (code *)SoftwareBreakpoint(1,0x18b27507c);
                  (*pcVar1)();
                }
                lVar16 = 0;
                do {
                  if ((uVar8 & 0xc000000000000001) == 0) {
                    uVar11 = func_0x000190108fc0(*(undefined8 *)(uVar8 + 0x20 + lVar16 * 8));
                  }
                  else {
                    uVar11 = func_0x0001900fd920(lVar16,uVar8);
                  }
                  lVar16 = lVar16 + 1;
                  func_0x00019008dbf0();
                  auVar18 = func_0x000190108ff0();
                  func_0x00019006db60(auVar18._0_8_,auVar18._8_8_,uVar11);
                  func_0x000190108fb0(auVar18._0_8_);
                  func_0x000190108fb0(uVar11);
                } while (lVar17 != lVar16);
              }
              func_0x000190109ba0(lVar10);
            }
            func_0x000190108fb0(uVar6);
            func_0x00019006deb0(uVar4,extraout_x1,uVar6);
          }
          else {
            uVar6 = func_0x000190108fc0(uVar5);
            uVar8 = func_0x0001900fd7a0(uVar6,uVar12);
            func_0x000190108fb0(uVar6);
            if ((uVar8 & 1) == 0) goto LAB_18b274f90;
          }
LAB_18b274e88:
          func_0x000190108fb0(uVar5);
        } while (uVar13 != uVar15);
        func_0x000190109690(uVar3);
        func_0x000190109ba0(uVar7);
      }
      func_0x000190109ba0(uVar7);
      return;
    }
    lStack_98 = lVar16;
    uVar5 = g040(0);
    func_0x000190109810(&lStack_90,&lStack_98,lRam00000001e01e9b80 + 8,uVar5,7);
    lVar16 = lStack_90;
  }
  else {
    while (uVar13 == 0) {
      if (SCARRY8(lVar17,1)) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(1,0x18b275070);
        (*pcVar1)();
      }
      lVar17 = lVar17 + 1;
      if ((long)(uVar15 + 0x40 >> 6) <= lVar17) {
        uVar7 = 0;
        goto LAB_18b274de4;
      }
      uVar13 = puStack_a8[lVar17];
    }
    uVar8 = (uVar13 & 0xaaaaaaaaaaaaaaaa) >> 1 | (uVar13 & 0x5555555555555555) << 1;
    uVar8 = (uVar8 & 0xcccccccccccccccc) >> 2 | (uVar8 & 0x3333333333333333) << 2;
    uVar8 = (uVar8 & 0xf0f0f0f0f0f0f0f0) >> 4 | (uVar8 & 0xf0f0f0f0f0f0f0f) << 4;
    uVar8 = (uVar8 & 0xff00ff00ff00ff00) >> 8 | (uVar8 & 0xff00ff00ff00ff) << 8;
    uVar8 = (uVar8 & 0xffff0000ffff0000) >> 0x10 | (uVar8 & 0xffff0000ffff) << 0x10;
    uVar13 = uVar13 - 1 & uVar13;
    lVar16 = *(long *)(*(long *)(uVar12 + 0x30) +
                      (lVar17 << 9 | LZCOUNT(uVar8 >> 0x20 | uVar8 << 0x20) << 3));
    lStack_90 = lVar16;
    func_0x000190108fc0(lVar16);
  }
  if (lVar16 == 0) goto LAB_18b274de8;
  auVar18 = func_0x000190108fc0(lVar16);
  uVar5 = auVar18._0_8_;
  func_0x000190066c20(uVar4,auVar18._8_8_,uVar5);
  lVar10 = func_0x000190108ff0();
  if (lVar10 == 0) {
    uVar7 = (*pcStack_b0)();
    if (uVar7 >> 0x3e == 0) {
      lVar10 = *(long *)((uVar7 & 0xffffffffffffff8) + 0x10);
    }
    else {
      uVar8 = uVar7 & 0xffffffffffffff8;
      if (0x7fffffffffffffff < uVar7) {
        uVar8 = uVar7;
      }
      lVar10 = func_0x0001900fdc30(uVar8);
    }
    if (lVar10 != 0) {
      if (lVar10 < 1) {
                    /* WARNING: Does not return */
        pcVar1 = (code *)SoftwareBreakpoint(1,0x18b275080);
        (*pcVar1)();
      }
      lVar16 = 0;
      do {
        if ((uVar7 & 0xc000000000000001) == 0) {
          uVar6 = func_0x000190108fc0(*(undefined8 *)(uVar7 + 0x20 + lVar16 * 8));
        }
        else {
          uVar6 = func_0x0001900fd920(lVar16,uVar7);
        }
        lVar16 = lVar16 + 1;
        func_0x000190006b80(uVar5);
        auVar18 = func_0x000190108ff0();
        func_0x0001900409a0(auVar18._0_8_,auVar18._8_8_,uVar6);
        func_0x000190108fb0(uVar6);
        func_0x000190108fb0(auVar18._0_8_);
      } while (lVar10 != lVar16);
    }
    func_0x000190108fb0(uVar5);
    uVar6 = func_0x00018b27532c(0);
    auVar18 = func_0x000190109620(uVar6,0x18,7);
    lVar10 = auVar18._0_8_;
    *(ulong *)(lVar10 + 0x10) = uVar7;
    func_0x00019007bb90(uVar4,auVar18._8_8_,lVar10,uVar5);
    func_0x000190109ba0(lVar10);
  }
  else {
    func_0x000190109ba0();
    func_0x000190108fb0(uVar5);
  }
  func_0x000190108fb0(uVar5);
  lVar10 = lVar17;
  uVar7 = uVar13;
  goto LAB_18b274c0c;
}

