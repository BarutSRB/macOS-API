
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopover_setPositioningRectAutoresizingMask___18b0df958
               (undefined1 param_1 [16],undefined1 param_2 [16],undefined8 param_3,
               undefined8 param_4,long param_5,undefined8 param_6,undefined8 param_7)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  
  *(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectAutoresizingMask) = param_7;
  *(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) =
       *(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) | 2;
  puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceRect);
  puVar2 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
  uVar5 = *puVar2;
  uVar4 = puVar2[3];
  uVar3 = puVar2[2];
  puVar1[1] = puVar2[1];
  *puVar1 = uVar5;
  puVar1[3] = uVar4;
  puVar1[2] = uVar3;
  puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceBounds);
  uVar3 = func_0x0001900457e0(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView));
  *puVar1 = uVar3;
  puVar1[1] = uVar5;
  puVar1[2] = param_3;
  puVar1[3] = param_4;
  return;
}

