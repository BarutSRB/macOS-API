
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _WSCACursorTestCenterHUDIntersection(long param_1,long param_2,undefined8 param_3)

{
  undefined8 uVar1;
  bool bVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long *plVar6;
  code *pcVar7;
  double *pdVar8;
  double *pdVar9;
  double *pdVar10;
  long lVar11;
  long lVar12;
  undefined8 *puVar13;
  undefined4 uVar14;
  undefined4 extraout_s0;
  undefined4 uVar15;
  undefined4 extraout_var;
  double extraout_var_00;
  double dVar16;
  double dVar17;
  double dVar18;
  double dVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  double dVar25;
  double dVar26;
  double dVar27;
  double dVar28;
  double local_270;
  double dStack_268;
  undefined8 local_260;
  double dStack_258;
  double local_250;
  double dStack_248;
  double dStack_240;
  double local_238;
  double local_230;
  undefined8 uStack_228;
  double dStack_220;
  double local_218;
  double local_210;
  undefined8 local_208;
  double dStack_200;
  double local_1f8;
  double dStack_1f0;
  double local_1e8;
  double local_1e0;
  double dStack_1d8;
  undefined8 local_1d0;
  double dStack_1c8;
  double local_1c0;
  double dStack_1b8;
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined8 local_1a0;
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  double local_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  double local_168;
  undefined8 local_160;
  undefined8 uStack_158;
  double local_150;
  double dStack_148;
  double dStack_140;
  double local_138;
  double local_130;
  double dStack_128;
  undefined8 uStack_120;
  double dStack_118;
  undefined8 local_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 local_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  double local_d0;
  double dStack_c8;
  double local_c0;
  long local_a8;
  
  bVar2 = false;
  local_a8 = *_DAT_1e01cbd68;
  if (param_2 == 0) goto LAB_18277c5f8;
  lVar11 = *(long *)(param_1 + 0xd8);
  if (lVar11 == 0) goto LAB_18277c5f8;
  lVar4 = _CGXCursorInstanceGetCursorIntersector(*(undefined4 *)(lVar11 + 0x3c),param_3);
  if (__ZZ46WSCACursorIntersectorSerializationSPIAvailableE4once != -1) {
    func_0x000188076560(&__ZZ46WSCACursorIntersectorSerializationSPIAvailableE4once,
                        &___block_literal_global_19563);
  }
  puVar13 = _DAT_1e0164d78;
  if ((__ZZ46WSCACursorIntersectorSerializationSPIAvailableE30serializer_functions_available ==
       '\x01') && (*(int *)(lVar11 + 0x40) != *(int *)(lVar11 + 0x80))) {
    lVar5 = _CGXCursorInstanceGetCursorIntersector
                      (*(undefined4 *)(lVar11 + 0x3c),*(undefined8 *)(lVar11 + 0x50));
    if (*(long *)(lVar11 + 0x50) == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = *(int *)(*(long *)(lVar11 + 0x50) + 0x60);
    }
    if (iVar3 == *(int *)(lVar11 + 0x88)) {
      *(undefined4 *)(lVar11 + 0x80) = *(undefined4 *)(lVar11 + 0x40);
      puVar13 = _DAT_1e0164d78;
    }
    else {
      if ((__ZN7cgdebugL26intersector_notify_enabledE & 1) == 0) {
        _WSNotifyMenuBarAgentLegacyCursorDataDidChange(*(undefined4 *)(lVar11 + 0x40),lVar5 != 0);
      }
      *(undefined4 *)(lVar11 + 0x80) = *(undefined4 *)(lVar11 + 0x40);
      *(bool *)(lVar11 + 0x84) = lVar5 != 0;
      *(int *)(lVar11 + 0x88) = iVar3;
      puVar13 = _DAT_1e0164d78;
    }
  }
  _DAT_1e0164d78 = puVar13;
  if (lVar4 == 0) {
    bVar2 = false;
    goto LAB_18277c5f8;
  }
  uStack_228 = 0;
  local_230 = 0.0;
  local_218 = 0.0;
  dStack_220 = 0.0;
  dStack_248 = 0.0;
  local_250 = 0.0;
  local_238 = 0.0;
  dStack_240 = 0.0;
  dStack_258 = 0.0;
  local_260 = 0;
  dStack_200 = (double)puVar13[1];
  local_208 = *puVar13;
  dStack_1f0 = (double)puVar13[3];
  local_1f8 = (double)puVar13[2];
  local_210 = 0.0;
  local_1e8 = INFINITY;
  if (((__ZN7cgdebugL42cursor_intersection_result_override_alwaysE & 1) == 0) &&
     ((__ZN7cgdebugL41cursor_intersection_result_override_neverE & 1) == 0)) {
    if (__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE4once != -1) {
      func_0x000188076560(&__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE4once,
                          &___block_literal_global_9_19523);
    }
    if (__ZZL46QuartzCoreContentIntersectorFunctionsAvailablevE31intersector_functions_available ==
        '\x01') {
      dStack_148 = _DAT_1e0164d90[1];
      local_150 = *_DAT_1e0164d90;
      local_138 = _DAT_1e0164d90[3];
      dStack_140 = _DAT_1e0164d90[2];
      iVar3 = _WSGetSoftCursorBoundsInLayerSpace(param_2,&local_150);
      if (((iVar3 != 0) && (lVar5 = *(long *)(param_2 + 0x18), lVar5 != 0)) &&
         (lVar5 = *(long *)(lVar5 + 0x2d0 + *(long *)(lVar5 + 0x638) * 0x1b0), lVar5 != 0)) {
        dVar25 = 0.0;
        dVar28 = 0.0;
        if (*(long *)(param_1 + 0xd8) != 0) {
          dVar28 = (double)*(float *)(*(long *)(param_1 + 0xd8) + 0x3c);
        }
        local_168 = -dVar28;
        uStack_178 = 0;
        uStack_170 = 0;
        local_160 = 0;
        uStack_158 = 0;
        dStack_128 = 0.0;
        uStack_120 = 0;
        uStack_108 = 0;
        local_110 = 0;
        local_1c0 = -(dVar28 * local_150);
        dStack_1b8 = (dStack_148 + local_138) * dVar28;
        local_1e0 = 1.0;
        dStack_1d8 = 0.0;
        local_1d0 = 0;
        dStack_1c8 = 1.0;
        local_180 = dVar28;
        local_130 = dVar28;
        dStack_118 = local_168;
        func_0x00018807e420(&local_180,&local_130,&local_1e0);
        dStack_268 = *(double *)(param_2 + 0x710);
        local_270 = *(double *)(param_2 + 0x708);
        __ZNK9CGXWindow25layer_to_window_transformEv(&local_130,param_2);
        dStack_1b8 = (double)uStack_108;
        local_1c0 = (double)local_110;
        uStack_1a8 = uStack_f8;
        uStack_1b0 = uStack_100;
        uStack_198 = uStack_e8;
        local_1a0 = local_f0;
        uStack_188 = uStack_d8;
        uStack_190 = uStack_e0;
        dStack_1d8 = dStack_128;
        local_1e0 = local_130;
        dStack_1c8 = dStack_118;
        local_1d0 = uStack_120;
        uVar14 = SUB84(local_d0,0);
        uVar15 = (undefined4)((ulong)local_d0 >> 0x20);
        dVar16 = dStack_c8;
        dVar26 = local_c0;
        if (__ZZL38gainmap_layer_info_functions_availablevE4once != -1) goto LAB_18277c684;
        do {
          if (__ZZL38gainmap_layer_info_functions_availablevE9available == '\x01') {
            plVar6 = (long *)_WSCAGainMapLayerInfoAllocate(1);
            if (plVar6 != (long *)0x0) {
              lVar12 = *plVar6;
              pcVar7 = (code *)__ZL63getCARenderUpdateGetGainMapIntersectionWithContentInfoSymbolLocv
                                         ();
              if (pcVar7 == (code *)0x0) goto LAB_18277c670;
              iVar3 = (*pcVar7)(lVar5,&local_180,lVar4,(ulong)&local_260 | 8,lVar12);
              if (iVar3 != 0) {
                if (__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE4once != -1) {
                  func_0x000188076560(&__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE4once,
                                      &___block_literal_global_14853);
                }
                pdVar10 = (double *)(puVar13 + 3);
                pdVar9 = (double *)(puVar13 + 2);
                pdVar8 = (double *)(puVar13 + 1);
                if (__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE9available == '\x01') {
                  lVar12 = *plVar6;
                  if (lVar12 != 0) {
                    pdVar10 = (double *)(lVar12 + 0x28);
                    pdVar9 = (double *)(lVar12 + 0x20);
                    puVar13 = (undefined8 *)(lVar12 + 0x10);
                    pdVar8 = (double *)(lVar12 + 0x18);
                  }
                }
                local_270 = (double)CONCAT44(uVar15,uVar14) + (double)(float)local_270;
                dStack_268 = dVar16 + (double)(float)dStack_268;
                dVar16 = dVar26 + dVar25;
                dVar26 = *pdVar10;
                dVar27 = *pdVar9;
                uVar1 = *puVar13;
                dVar17 = *pdVar8;
                if ((__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE9available == '\x01') &&
                   (*plVar6 != 0)) {
                  dVar25 = (double)*(float *)(*plVar6 + 0xc);
                }
                dStack_128 = (double)uStack_178;
                local_130 = local_180;
                dStack_118 = local_168;
                uStack_120 = uStack_170;
                uStack_108 = uStack_158;
                local_110 = local_160;
                dVar18 = dVar17;
                dVar20 = dVar27;
                dVar22 = dVar26;
                dVar23 = (double)func_0x00018807ed80(&local_130);
                dVar19 = dVar18;
                dVar21 = dVar20;
                uStack_228 = __ZL39CAContentIntersectorGetTopLevelRectFuncP20CAContentIntersector
                                       (lVar4);
                dVar24 = dVar20 - dVar25 * dVar28;
                local_238 = 0.0;
                if (0.0 <= dVar24) {
                  local_238 = dVar24;
                }
                dStack_248 = dVar23 + (dVar20 - local_238) * 0.5;
                dStack_240 = dVar18 - dVar22;
                local_260 = CONCAT35(local_260._5_3_,0x100000001);
                local_238 = local_238 + dStack_248;
                uStack_108 = dStack_1b8;
                local_110 = local_1c0;
                uStack_f8 = uStack_1a8;
                uStack_100 = uStack_1b0;
                uStack_e8 = uStack_198;
                local_f0 = local_1a0;
                uStack_d8 = uStack_188;
                uStack_e0 = uStack_190;
                dStack_128 = dStack_1d8;
                local_130 = local_1e0;
                dStack_118 = dStack_1c8;
                uStack_120 = local_1d0;
                dVar23 = dVar26;
                local_230 = dStack_240;
                dStack_220 = dVar19;
                local_218 = dVar21;
                local_210 = dVar22;
                local_d0 = local_270;
                dStack_c8 = dStack_268;
                local_c0 = dVar16;
                local_208 = func_0x00018807e290((int)uVar1,&local_130);
                dStack_200 = dVar17;
                local_1f8 = dVar27;
                dStack_1f0 = dVar23;
                local_1e8 = dVar25;
              }
            }
            if (__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE4once != -1) {
              func_0x000188076560(&__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE4once,
                                  &___block_literal_global_14853);
            }
            if ((plVar6 == (long *)0x0) ||
               (__ZZ38WSCAGainMapLayerInfoFunctionsAvailableE9available == '\0')) break;
            pcVar7 = (code *)__ZL49getCARenderUpdateGainMapLayerInfoDestroySymbolLocv();
            if (pcVar7 != (code *)0x0) goto code_r0x00018277c54c;
          }
          else {
            dStack_128 = _DAT_1e0164d10[1];
            local_130 = *_DAT_1e0164d10;
            pcVar7 = (code *)__ZL59getCARenderUpdateGetGainMapIntersectionWithContentSymbolLocv();
            if (pcVar7 != (code *)0x0) {
              iVar3 = (*pcVar7)(lVar5,&local_180,lVar4,&local_130);
              if (iVar3 != 0) {
                local_260 = CONCAT44(local_260._4_4_,1);
                local_250 = dStack_128;
                dStack_258 = local_130;
              }
              break;
            }
          }
LAB_18277c670:
          func_0x00018806c340();
          func_0x00018807b4a0("%s");
          uVar14 = extraout_s0;
          uVar15 = extraout_var;
          dVar16 = extraout_var_00;
LAB_18277c684:
          func_0x000188076560(&__ZZL38gainmap_layer_info_functions_availablevE4once,
                              &___block_literal_global_23);
        } while( true );
      }
    }
  }
  goto LAB_18277c5dc;
code_r0x00018277c54c:
  (*pcVar7)(plVar6,1);
LAB_18277c5dc:
  __ZN17WSCACursorManager30centerhud_intersection_changedERK28WSCACursorIntersectionResultPK12WSCursorData
            (lVar11,&local_260,param_1);
  bVar2 = (int)local_260 != 0;
LAB_18277c5f8:
  if (*_DAT_1e01cbd68 == local_a8) {
    return;
  }
  lVar11 = func_0x00018806c140(bVar2);
  lVar11 = *(long *)(lVar11 + 0xd8);
  if ((lVar11 != 0) && (*(char *)(lVar11 + 0x84) == '\x01')) {
    if ((__ZN7cgdebugL26intersector_notify_enabledE & 1) == 0) {
      _WSNotifyMenuBarAgentLegacyCursorDataDidChange(*(undefined4 *)(lVar11 + 0x40),0);
    }
    *(undefined1 *)(lVar11 + 0x84) = 0;
    *(undefined4 *)(lVar11 + 0x88) = 0;
    *(undefined4 *)(lVar11 + 0x80) = 0;
  }
  return;
}

