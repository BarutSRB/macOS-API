
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x0001828109cc: Changing call to branch */
/* WARNING: Possible PIC construction at 0x000182810cc8: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x000182810d48) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _WSNotifyMenuBarAgentLegacyCursorDataDidChange
               (undefined4 param_1,undefined4 param_2,undefined1 *param_3)

{
  uint uVar1;
  ulong uVar2;
  long lVar3;
  undefined8 uVar4;
  long *plVar5;
  undefined8 *puVar6;
  undefined4 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  long lVar11;
  long lVar12;
  ulong uVar13;
  undefined8 *puVar14;
  undefined1 *puVar15;
  long *plVar16;
  undefined8 *puVar17;
  ulong uVar18;
  long *plVar19;
  ulong uVar20;
  ulong uVar21;
  ulong uVar22;
  long *plVar23;
  uint uVar24;
  bool bVar25;
  uint uVar26;
  undefined1 *puVar27;
  undefined1 *puVar28;
  undefined8 *puVar29;
  undefined8 uVar30;
  undefined1 auVar31 [16];
  undefined4 local_30;
  undefined4 uStack_2c;
  long local_28;
  
  puVar7 = &local_30;
  local_28 = *_DAT_1e01cbd68;
  if (*(int *)(*(long *)(*(long *)(___sessionControlRef + 0x20) + 0xb0) + 0x20) != 0) {
    lVar3 = _CGXConnectionForConnectionID();
    if (lVar3 != 0) {
      local_30 = param_1;
      uStack_2c = param_2;
      _WSPostNotificationToConnection(lVar3,0x33d,&local_30,8);
      param_3 = (undefined1 *)puVar7;
    }
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return;
  }
  auVar31 = func_0x00018806c140();
  uVar4 = auVar31._0_8_;
  puVar8 = param_3;
  plVar5 = (long *)__ZN12_GLOBAL__N_119get_server_notifierEv();
  puVar28 = (undefined1 *)(auVar31._8_8_ & 0xffffffff);
  puVar27 = (undefined1 *)plVar5[1];
  uVar24 = auVar31._8_4_;
  if (puVar27 == (undefined1 *)0x0) {
    puVar10 = &SUB_aaaaaaaaaaaaaaaa;
  }
  else {
    puVar9 = puVar27 + -1;
    uVar26 = (uint)puVar27;
    if (((ulong)puVar27 & (ulong)puVar9) == 0) {
      puVar10 = (undefined1 *)((ulong)(uVar26 - 1) & (ulong)puVar28);
    }
    else {
      uVar1 = 0;
      if (uVar26 != 0) {
        uVar1 = uVar24 / uVar26;
      }
      puVar10 = puVar28;
      if (puVar27 <= puVar28) {
        puVar10 = (undefined1 *)(ulong)(uVar24 - uVar1 * uVar26);
      }
    }
    puVar14 = *(undefined8 **)(*plVar5 + (long)puVar10 * 8);
    if (puVar14 != (undefined8 *)0x0) {
      for (plVar23 = (long *)*puVar14; plVar23 != (long *)0x0; plVar23 = (long *)*plVar23) {
        puVar15 = (undefined1 *)plVar23[1];
        if (puVar15 == puVar28) {
          if (*(uint *)(plVar23 + 2) == uVar24) {
            plVar16 = plVar23 + 4;
            puVar14 = (undefined8 *)*plVar16;
            puVar29 = (undefined8 *)plVar23[3];
            puVar17 = (undefined8 *)plVar23[5];
            if (puVar14 < puVar17) {
              if (puVar29 == puVar14) {
                *puVar14 = uVar4;
                puVar14[1] = param_3;
                *plVar16 = (long)(puVar14 + 2);
                return;
              }
              uVar13 = (long)puVar14 + (-0x10 - (long)puVar29);
              puVar6 = (undefined8 *)((long)puVar29 + uVar13);
              puVar17 = puVar14;
              if (puVar6 < puVar14) {
                puVar17 = puVar14 + 2;
                uVar30 = *puVar6;
                puVar14[1] = puVar6[1];
                *puVar14 = uVar30;
              }
              *plVar16 = (long)puVar17;
              func_0x00018806c560(puVar14 + (uVar13 >> 4) * -2,puVar29);
              *puVar29 = uVar4;
              puVar29[1] = param_3;
              return;
            }
            goto LAB_182810c2c;
          }
        }
        else {
          if (((ulong)puVar27 & (ulong)puVar9) == 0) {
            puVar15 = (undefined1 *)((ulong)puVar15 & (ulong)puVar9);
          }
          else {
            uVar13 = 0;
            if (puVar27 != (undefined1 *)0x0) {
              uVar13 = (ulong)puVar15 / (ulong)puVar27;
            }
            if (puVar27 <= puVar15) {
              puVar15 = puVar15 + -(uVar13 * (long)puVar27);
            }
          }
          if (puVar15 != puVar10) break;
        }
      }
    }
  }
  plVar23 = (long *)func_0x0001880808c0(0x30,0x1020c000b2c5fe4);
  *plVar23 = 0;
  plVar23[1] = (long)puVar28;
  *(uint *)(plVar23 + 2) = uVar24;
  plVar23[4] = 0;
  plVar23[5] = 0;
  plVar23[3] = 0;
  if (*(float *)(plVar5 + 4) * (float)puVar27 < (float)(plVar5[3] + 1)) {
    uVar13 = 1;
    if ((undefined1 *)0x2 < puVar27) {
      uVar13 = (ulong)(((ulong)puVar27 & (ulong)(puVar27 + -1)) != 0);
    }
    puVar10 = (undefined1 *)(uVar13 | (long)puVar27 << 1);
    puVar27 = (undefined1 *)(long)((float)(plVar5[3] + 1) / *(float *)(plVar5 + 4));
    if (puVar10 <= puVar27) {
      puVar10 = puVar27;
    }
    if (puVar10 + -1 == (undefined1 *)0x0) {
      puVar10 = (undefined1 *)0x2;
    }
    else if (((ulong)puVar10 & (ulong)(puVar10 + -1)) != 0) {
      puVar10 = (undefined1 *)func_0x00018806e300(puVar10);
    }
    puVar27 = (undefined1 *)plVar5[1];
    if (puVar27 < puVar10) {
LAB_182810998:
      if ((ulong)puVar10 >> 0x3d != 0) goto LAB_182810d80;
      lVar3 = func_0x0001880808c0((long)puVar10 << 3,0x20c0093837f09);
      bVar25 = false;
LAB_1828109bc:
      lVar11 = *plVar5;
      *plVar5 = lVar3;
      if (lVar11 != 0) {
        halt_baddata();
      }
      plVar5[1] = (long)puVar10;
      if (!bVar25) {
        lVar3 = *plVar5;
        func_0x00018806c2f0(lVar3,(long)puVar10 << 3);
        plVar16 = (long *)plVar5[2];
        if (plVar16 != (long *)0x0) {
          puVar27 = (undefined1 *)plVar16[1];
          puVar9 = puVar10 + -1;
          if (((ulong)puVar10 & (ulong)puVar9) == 0) {
            puVar27 = (undefined1 *)((ulong)puVar27 & (ulong)puVar9);
          }
          else if (puVar10 <= puVar27) {
            uVar13 = 0;
            if (puVar10 != (undefined1 *)0x0) {
              uVar13 = (ulong)puVar27 / (ulong)puVar10;
            }
            puVar27 = puVar27 + -(uVar13 * (long)puVar10);
          }
          *(long **)(lVar3 + (long)puVar27 * 8) = plVar5 + 2;
          for (plVar19 = (long *)*plVar16; plVar19 != (long *)0x0; plVar19 = (long *)*plVar19) {
            puVar15 = (undefined1 *)plVar19[1];
            if (((ulong)puVar10 & (ulong)puVar9) == 0) {
              puVar15 = (undefined1 *)((ulong)puVar15 & (ulong)puVar9);
            }
            else {
              uVar13 = 0;
              if (puVar10 != (undefined1 *)0x0) {
                uVar13 = (ulong)puVar15 / (ulong)puVar10;
              }
              if (puVar10 <= puVar15) {
                puVar15 = puVar15 + -(uVar13 * (long)puVar10);
              }
            }
            if (puVar15 == puVar27) {
              puVar15 = puVar27;
            }
            else if (*(long *)(lVar3 + (long)puVar15 * 8) == 0) {
              *(long **)(lVar3 + (long)puVar15 * 8) = plVar16;
            }
            else {
              *plVar16 = *plVar19;
              *plVar19 = **(undefined8 **)(lVar3 + (long)puVar15 * 8);
              **(long **)(lVar3 + (long)puVar15 * 8) = (long)plVar19;
              plVar19 = plVar16;
              puVar15 = puVar27;
            }
            plVar16 = plVar19;
            puVar27 = puVar15;
          }
        }
      }
      puVar27 = puVar10;
    }
    else if (puVar10 < puVar27) {
      puVar9 = (undefined1 *)(long)((float)(ulong)plVar5[3] / *(float *)(plVar5 + 4));
      if ((puVar27 < (undefined1 *)0x3) || (((ulong)puVar27 & (ulong)(puVar27 + -1)) != 0)) {
        puVar9 = (undefined1 *)func_0x00018806e300();
      }
      else if ((undefined1 *)0x1 < puVar9) {
        puVar9 = (undefined1 *)(1L << (-LZCOUNT(puVar9 + -1) & 0x3fU));
      }
      if (puVar10 <= puVar9) {
        puVar10 = puVar9;
      }
      if (puVar10 < puVar27) {
        if (puVar10 != (undefined1 *)0x0) goto LAB_182810998;
        lVar3 = 0;
        bVar25 = true;
        goto LAB_1828109bc;
      }
      puVar27 = (undefined1 *)plVar5[1];
    }
    if (((ulong)puVar27 & (ulong)(puVar27 + -1)) == 0) {
      puVar10 = (undefined1 *)((ulong)((int)puVar27 - 1) & (ulong)puVar28);
    }
    else if (puVar28 < puVar27) {
      puVar10 = puVar28;
    }
    else {
      uVar13 = 0;
      if (puVar27 != (undefined1 *)0x0) {
        uVar13 = (ulong)puVar28 / (ulong)puVar27;
      }
      puVar10 = puVar28 + -(uVar13 * (long)puVar27);
    }
  }
  lVar3 = *plVar5;
  plVar16 = *(long **)(lVar3 + (long)puVar10 * 8);
  if (plVar16 == (long *)0x0) {
    plVar16 = plVar5 + 2;
    lVar11 = *plVar16;
    *plVar23 = lVar11;
    *plVar16 = (long)plVar23;
    *(long **)(lVar3 + (long)puVar10 * 8) = plVar16;
    if (lVar11 != 0) {
      puVar28 = *(undefined1 **)(lVar11 + 8);
      if (((ulong)puVar27 & (ulong)(puVar27 + -1)) == 0) {
        puVar28 = (undefined1 *)((ulong)puVar28 & (ulong)(puVar27 + -1));
      }
      else if (puVar27 <= puVar28) {
        uVar13 = 0;
        if (puVar27 != (undefined1 *)0x0) {
          uVar13 = (ulong)puVar28 / (ulong)puVar27;
        }
        puVar28 = puVar28 + -(uVar13 * (long)puVar27);
      }
      *(long **)(lVar3 + (long)puVar28 * 8) = plVar23;
    }
  }
  else {
    *plVar23 = *plVar16;
    *plVar16 = (long)plVar23;
  }
  puVar29 = (undefined8 *)0x0;
  puVar14 = (undefined8 *)0x0;
  puVar17 = (undefined8 *)0x0;
  plVar16 = plVar23 + 4;
  plVar5[3] = plVar5[3] + 1;
LAB_182810c2c:
  uVar13 = ((long)puVar14 - (long)puVar29 >> 4) + 1;
  if (uVar13 >> 0x3c == 0) {
    uVar20 = (long)puVar17 - (long)puVar29 >> 3;
    if (uVar20 <= uVar13) {
      uVar20 = uVar13;
    }
    if (0x7fffffffffffffef < (ulong)((long)puVar17 - (long)puVar29)) {
      uVar20 = 0xfffffffffffffff;
    }
    if (uVar20 == 0) {
      puVar17 = (undefined8 *)func_0x0001880808c0(0x10,0x80c00803f642b);
      puVar14 = puVar17 + 2;
    }
    else {
      auVar31 = __ZNSt3__119__allocate_at_leastB9nqn220106INS_9allocatorIN12_GLOBAL__N_17CalloutEEENS_16allocator_traitsIS4_EEEENS_19__allocation_resultINT0_7pointerENS8_9size_typeEEERT_m_20820
                          ();
      puVar6 = auVar31._0_8_;
      puVar14 = puVar6 + auVar31._8_8_ * 2;
      if (auVar31._8_8_ == 0) {
        puVar17 = (undefined8 *)func_0x0001880808c0(0x10,0x80c00803f642b);
        puVar14 = puVar17 + 2;
        if (puVar6 != (undefined8 *)0x0) {
          halt_baddata();
        }
      }
      else {
        puVar17 = puVar6;
      }
    }
    *puVar17 = uVar4;
    puVar17[1] = param_3;
    func_0x00018806c550(puVar17 + 2,puVar29,*plVar16 - (long)puVar29);
    lVar12 = *plVar16;
    *plVar16 = (long)puVar29;
    lVar11 = plVar23[3];
    func_0x00018806c550(puVar17 + ((ulong)((long)puVar29 - lVar11) >> 4) * -2);
    lVar3 = plVar23[3];
    plVar23[3] = (long)(puVar17 + ((ulong)((long)puVar29 - lVar11) >> 4) * -2);
    *plVar16 = (long)(puVar17 + 2) + (lVar12 - (long)puVar29);
    plVar23[5] = (long)puVar14;
    if (lVar3 != 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
    return;
  }
  __ZSt28__throw_bad_array_new_lengthB9nqn220106v();
LAB_182810d80:
  auVar31 = __ZSt28__throw_bad_array_new_lengthB9nqn220106v();
  plVar5 = (long *)__ZN12_GLOBAL__N_119get_server_notifierEv();
  uVar13 = plVar5[1];
  if (uVar13 == 0) {
    return;
  }
  if (plVar5[3] == 0) {
    return;
  }
  uVar20 = auVar31._8_8_ & 0xffffffff;
  uVar18 = uVar13 - 1;
  uVar24 = (uint)uVar13;
  uVar26 = auVar31._8_4_;
  if ((uVar13 & uVar18) == 0) {
    uVar21 = uVar24 - 1 & uVar20;
  }
  else {
    uVar1 = 0;
    if (uVar24 != 0) {
      uVar1 = uVar26 / uVar24;
    }
    uVar21 = uVar20;
    if (uVar13 <= uVar20) {
      uVar21 = (ulong)(uVar26 - uVar1 * uVar24);
    }
  }
  plVar5 = *(long **)(*plVar5 + uVar21 * 8);
  if (plVar5 == (long *)0x0) {
    return;
  }
  plVar5 = (long *)*plVar5;
  do {
    if (plVar5 == (long *)0x0) {
      return;
    }
    uVar22 = plVar5[1];
    if (uVar22 == uVar20) {
      if (*(uint *)(plVar5 + 2) == uVar26) {
        plVar23 = (long *)plVar5[3];
        plVar16 = (long *)plVar5[4];
        if (plVar23 != plVar16) {
          while ((*plVar23 != auVar31._0_8_ || ((undefined1 *)plVar23[1] != puVar8))) {
            plVar23 = plVar23 + 2;
            if (plVar23 == plVar16) {
              return;
            }
          }
        }
        if (plVar23 == plVar16) {
          return;
        }
        lVar3 = (long)plVar16 - (long)(plVar23 + 2);
        func_0x00018806c560(plVar23,plVar23 + 2,lVar3);
        plVar5[4] = (long)plVar23 + lVar3;
        return;
      }
    }
    else {
      if ((uVar13 & uVar18) == 0) {
        uVar22 = uVar22 & uVar18;
      }
      else {
        uVar2 = 0;
        if (uVar13 != 0) {
          uVar2 = uVar22 / uVar13;
        }
        if (uVar13 <= uVar22) {
          uVar22 = uVar22 - uVar2 * uVar13;
        }
      }
      if (uVar22 != uVar21) {
        return;
      }
    }
    plVar5 = (long *)*plVar5;
  } while( true );
}

