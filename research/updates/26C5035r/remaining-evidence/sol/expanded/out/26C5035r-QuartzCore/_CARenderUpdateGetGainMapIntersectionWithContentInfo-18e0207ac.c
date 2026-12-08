
undefined8
_CARenderUpdateGetGainMapIntersectionWithContentInfo
          (long param_1,long param_2,long param_3,long param_4,long param_5)

{
  undefined8 uVar1;
  
  if ((((param_1 == 0) || (param_2 == 0)) || (param_3 == 0)) || ((param_4 == 0 || (param_5 == 0))))
  {
    return 0;
  }
  uVar1 = __ZL28gainmap_content_intersectionPN2CA6Render6UpdateEP17CGAffineTransformP20CAContentIntersectorP7CGPointP18CAGainMapLayerInfo
                    (*(undefined8 *)(param_1 + 0x530));
  return uVar1;
}

