
undefined8 * __ZN2CA6Render12GainMapLayerD1Ev(undefined8 *param_1)

{
  DAT_1ed9f3358 = DAT_1ed9f3358 + -1;
  *param_1 = &DAT_1e2cef0a8;
  if (*(int *)((long)param_1 + 0xc) < 0) {
    __ZN2CA6Render7Encoder11ObjectCache10invalidateEPKNS0_6ObjectE(param_1);
  }
  return param_1;
}

