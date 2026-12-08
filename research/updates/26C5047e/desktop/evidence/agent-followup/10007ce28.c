
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x00010007cf10) */
/* WARNING: Removing unreachable block (ram,0x00010007ce98) */

void FUN_10007ce28(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  undefined4 param_5,undefined1 param_6)

{
  DispatchWorkItemFlags DVar1;
  OS_dispatch_queue *pOVar2;
  long lVar3;
  void *aBlock;
  DispatchQoS DVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  long extraout_x8;
  long lVar8;
  long extraout_x8_00;
  undefined1 *puVar9;
  undefined1 auStack_c0 [8];
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined4 local_a4;
  DispatchQoS local_a0;
  long local_98;
  undefined *local_90;
  undefined8 local_88;
  code *local_80;
  undefined *puStack_78;
  code *local_70;
  long local_68;
  
  local_b8 = param_3;
  uStack_b0 = param_4;
  local_a4 = param_5;
  DVar1 = Dispatch::DispatchWorkItemFlags::typeMetadataAccessor();
  local_98 = *(long *)(DVar1.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(local_98 + 0x40));
  puVar9 = auStack_c0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_a0 = Dispatch::DispatchQoS::typeMetadataAccessor();
  lVar8 = *(long *)(local_a0.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(lVar8 + 0x40));
  pOVar2 = (OS_dispatch_queue *)
           FUN_100003594(0,&DAT_1005fc770,&PTR__OBJC_CLASS___OS_dispatch_queue_1005db690);
  (extension_Dispatch)::__C::OS_dispatch_queue::get_main(pOVar2);
  lVar3 = _swift_allocObject(&DAT_1005a34e8,0x18,7);
  _swift_unknownObjectWeakInit(lVar3 + 0x10);
  local_68 = _swift_allocObject(&DAT_1005a3ca0,0x3a,7);
  *(long *)(local_68 + 0x10) = lVar3;
  *(undefined8 *)(local_68 + 0x18) = param_1;
  *(undefined8 *)(local_68 + 0x20) = param_2;
  *(undefined8 *)(local_68 + 0x28) = local_b8;
  *(undefined8 *)(local_68 + 0x30) = uStack_b0;
  *(char *)(local_68 + 0x38) = (char)local_a4;
  *(undefined1 *)(local_68 + 0x39) = param_6;
  local_70 = FUN_10008eb84;
  local_90 = PTR___NSConcreteStackBlock_1005db6a0;
  local_88 = DAT_1004a6c88;
  local_80 = FUN_1000035d4;
  puStack_78 = &DAT_1005a3cb8;
  aBlock = __Block_copy(&local_90);
  lVar3 = local_68;
  _swift_bridgeObjectRetain(param_2);
  DVar4.unknown = (undefined *)_swift_release(lVar3);
  Dispatch::DispatchQoS::get_unspecified(DVar4);
  local_90 = PTR___swiftEmptyArrayStorage_1005dc2c8;
  uVar5 = FUN_10008e4a8(&DAT_1005fc150,PTR_typeMetadataAccessor_1005dc358,
                        PTR_Dispatch__Dispatch__DispatchWorkItemFlags_>Swift__SetAlgebra_1005dc360);
  uVar6 = FUN_100003490(&DAT_1005fe860,&DAT_1004aa4e0);
  uVar7 = FUN_10008e900(&DAT_1005fc160,&DAT_1005fe860,&DAT_1004aa4e0);
  Swift::SetAlgebra::_init(puVar9,&local_90,uVar6,uVar7,DVar1.unknown,uVar5);
  (extension_Dispatch)::__C::OS_dispatch_queue::_async
            ((DispatchQoS)0x0,
             (DispatchWorkItemFlags)(puVar9 + -(extraout_x8_00 + 0xfU & 0xfffffffffffffff0)));
  __Block_release(aBlock);
  (**(code **)(local_98 + 8))(puVar9,DVar1.unknown);
  (**(code **)(lVar8 + 8))(puVar9 + -(extraout_x8_00 + 0xfU & 0xfffffffffffffff0),local_a0.unknown);
  return;
}

