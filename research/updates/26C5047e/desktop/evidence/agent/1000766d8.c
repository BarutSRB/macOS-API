
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x000100076798) */
/* WARNING: Removing unreachable block (ram,0x000100076730) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x00010007697c */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_1000766d8(void)

{
  undefined8 *puVar1;
  uint *puVar2;
  undefined *puVar3;
  undefined *puVar4;
  code *pcVar5;
  DispatchPredicate DVar6;
  AutoreleaseFrequency AVar7;
  bool bVar8;
  pid_t pVar9;
  undefined8 uVar10;
  long lVar11;
  DispatchQoS this;
  undefined8 uVar12;
  undefined8 uVar13;
  OS_dispatch_queue *pOVar14;
  Dictionary<undefined,undefined> DVar15;
  Dictionary<undefined,undefined> DVar16;
  ID IVar17;
  ID IVar18;
  long lVar19;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  char *pcVar20;
  void *pvVar21;
  long extraout_x8;
  long extraout_x8_00;
  undefined8 *puVar22;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x8_04;
  code *extraout_x8_05;
  long extraout_x9;
  long extraout_x9_00;
  code *extraout_x9_01;
  long extraout_x16;
  long extraout_x16_00;
  long extraout_x16_01;
  long unaff_x20;
  Attributes unaff_x23;
  DispatchQoS unaff_x24;
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  String SVar25;
  String SVar26;
  String SVar27;
  String SVar28;
  String SVar29;
  undefined1 auVar30 [12];
  objc_super aoStack_848 [128];
  undefined1 local_30 [24];
  undefined8 uStack_18;
  undefined8 local_10;
  
  auVar23 = FUN_1000145bc();
  uVar10 = _swift_getObjectType();
  DVar6 = Dispatch::DispatchPredicate::typeMetadataAccessor();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(extraout_x8 + 0x40));
  FUN_10001409c();
  puVar22 = (undefined8 *)(extraout_x9 - extraout_x8_00);
  AVar7 = (extension_Dispatch)::__C::OS_dispatch_queue::AutoreleaseFrequency::typeMetadataAccessor()
  ;
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(extraout_x8_01 + 0x40));
  FUN_10001409c();
  Attributes::_typeMetadataAccessor();
  FUN_100014444();
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(extraout_x16_01 + 0x40));
  FUN_10001409c();
  lVar11 = FUN_100033698();
  (*(code *)PTR____chkstk_darwin_1005dd428)(*(undefined8 *)(*(long *)(lVar11 + -8) + 0x40));
  FUN_10001409c();
  FUN_10008f924();
  this.unknown = (undefined *)FUN_1000146f8();
  Dispatch::DispatchQoS::get_userInteractive(this);
  FUN_10008f914();
  FUN_10008e4a8(&DAT_1005fc568,PTR__typeMetadataAccessor_1005dc388,
                PTR__Dispatch__Attributes_>Swift__SetAlgebra_1005dc390);
  uVar12 = FUN_100003490(&DAT_1005fc570,&DAT_1004a7290);
  FUN_10008e900(&DAT_1005fc578,&DAT_1005fc570,&DAT_1004a7290);
  uVar13 = FUN_10008f95c();
  Swift::SetAlgebra::_init(uVar13,uVar12);
  (**(code **)(extraout_x16_00 + 0x68))
            (extraout_x9_00 - extraout_x8_02,
             *(undefined4 *)
              PTR___enum_case_for__extension_in_Dispatch____C_OS_dispatch_queue_AutoreleaseFrequency_inherit__extension_in_Dispatch____C_OS_dispatch_queue_AutoreleaseFrequency_Type___>__extension_in_Dispatch____C_OS_dispatch_queue_AutoreleaseFrequency_1005dc398
             ,AVar7.value);
  SVar25.bridgeObject = (void *)0x80000001004fc480;
  SVar25.str = (char *)0xd000000000000033;
  pOVar14 = (extension_Dispatch)::__C::OS_dispatch_queue::___allocating_init
                      (this.unknown,SVar25,unaff_x24,unaff_x23,
                       (AutoreleaseFrequency)(__int8)(extraout_x9_00 - extraout_x8_02));
  *(OS_dispatch_queue **)(unaff_x20 + extraout_x8_03) = pOVar14;
  puVar4 = PTR___protocol_witness_table_for_Swift_String___Swift_Hashable_in_Swift_1005dbe58;
  puVar3 = PTR___type_metadata_for_Swift_String_1005dbe48;
  puVar1 = (undefined8 *)
           (unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::mainQueueState);
  FUN_10006c83c();
  FUN_10008ff50();
  DVar15 = Swift::Dictionary::_init();
  FUN_10006c83c();
  DVar16 = Swift::Dictionary::_init(DVar15.unknown,extraout_x1,puVar3,puVar4);
  *puVar1 = DVar15.unknown;
  puVar1[1] = DVar16.unknown;
  FUN_10008fc00();
  FUN_10006c83c();
  FUN_10008ff50();
  DVar15 = Swift::Dictionary::_init();
  FUN_10006c83c();
  DVar16 = Swift::Dictionary::_init(DVar15.unknown,extraout_x1_00,puVar3,puVar4);
  *(undefined8 *)(unaff_x20 + extraout_x8_04) = DVar15.unknown;
  ((undefined8 *)(unaff_x20 + extraout_x8_04))[1] = DVar16.unknown;
  lVar11 = FUN_10008f47c();
  *(undefined8 *)(lVar11 + 8) = 0;
  auVar24 = _swift_unknownObjectWeakInit(lVar11,0);
  lVar11 = _TtC18WindowManagerAgent27AppKitApplicationConnection::agentWindowPropertiesList;
  FUN_10006c83c(auVar24._0_8_,auVar24._8_8_,&DAT_1005cc460);
  DVar15 = Swift::Dictionary::_init();
  *(undefined **)(unaff_x20 + lVar11) = DVar15.unknown;
  pOVar14 = (extension_Dispatch)::__C::OS_dispatch_queue::get_main
                      ((OS_dispatch_queue *)DVar15.unknown);
  *puVar22 = pOVar14;
  FUN_10008ff28(extraout_x16);
  (*extraout_x9_01)(puVar22,extraout_x1_01,DVar6.value);
  bVar8 = Dispatch::_dispatchPreconditionTest((DispatchPredicate)(__int8)puVar22);
  FUN_1000603b8(*(undefined8 *)(extraout_x16 + 8));
  (*extraout_x8_05)();
  if (!bVar8) {
                    /* WARNING: Does not return */
    pcVar5 = (code *)SoftwareBreakpoint(1,0x100076d40);
    (*pcVar5)();
  }
  *(long *)(unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::bsConnection) =
       auVar23._0_8_;
  uVar12 = FUN_10007510c(0);
  _swift_allocObject(uVar12,0x48,7);
  IVar17 = FUN_10008f908();
  uVar12 = FUN_10008e950(1);
  lVar11 = _TtC18WindowManagerAgent27AppKitApplicationConnection::appInfoCache;
  *(undefined8 *)(unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::appInfoCache) =
       uVar12;
  IVar18 = objc_stub::remoteToken(IVar17);
  objc_stub::realToken(IVar18,local_30);
  uVar12 = FUN_1000a4404(0);
  _swift_allocObject(uVar12,0x40,7);
  uVar12 = FUN_10008f908();
  uVar12 = FUN_1000a3d78(uVar12,local_30._8_8_,local_30._16_8_);
  *(undefined8 *)
   (unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::cgWindowValidator) = uVar12;
  pVar9 = _audit_token_to_pid((audit_token_t *)local_30);
  *(pid_t *)(unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::_processIdentifier)
       = pVar9;
  lVar19 = __LSCopyLSASNForAuditToken(0xfffffffe,local_30);
  pvVar21 = uStack_18;
  if (lVar19 != 0) {
    auVar30 = FUN_10010ca78();
    uVar12 = auVar30._0_8_;
    pvVar21 = uStack_18;
    if ((auVar30._8_4_ & 0xff) != 1) goto LAB_100076b40;
  }
  uVar12 = FUN_100076d40(pVar9,uVar10);
LAB_100076b40:
  lVar19 = _TtC18WindowManagerAgent27AppKitApplicationConnection::_processSerialNumber;
  *(undefined8 *)
   (unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::_processSerialNumber) =
       uVar12;
  objc_stub::remoteToken(IVar17);
  (extension_Foundation)::Swift::String::_bridgeToObjectiveC();
  IVar18 = FUN_10008f8cc();
  IVar18 = objc_stub::hasEntitlement_(IVar18,local_30._0_8_);
  *(char *)(unaff_x20 +
           _TtC18WindowManagerAgent27AppKitApplicationConnection::cachedHasStubsEntitlement) =
       (char)IVar18;
  objc_stub::remoteToken(IVar17);
  (extension_Foundation)::Swift::String::_bridgeToObjectiveC();
  IVar17 = FUN_10008f8cc();
  IVar17 = objc_stub::hasEntitlement_(IVar17,local_30._0_8_);
  *(char *)(unaff_x20 +
           _TtC18WindowManagerAgent27AppKitApplicationConnection::
           cachedHasDesktopWindowOwnerEntitlement) = (char)IVar17;
  lVar19 = *(long *)(unaff_x20 + lVar19);
  local_10 = 0;
  local_30._8_4_ = 0;
  local_30._12_4_ = 0;
  local_30._0_4_ = 0;
  local_30._4_4_ = 0;
  uStack_18._0_4_ = 0;
  uStack_18._4_4_ = 0;
  local_30._16_4_ = 0;
  local_30._20_4_ = 0;
  _swift_retain(*(undefined8 *)(unaff_x20 + lVar11));
  FUN_1000740a4(lVar19,local_30);
  FUN_10008f8cc();
  _swift_release();
  pcVar20 = "4i\x05";
  FUN_10005f9d8(local_30,&DAT_100600030);
  if ((lVar19 == 0) ||
     (lVar11 = *(long *)(lVar19 + _TtCV18WindowManagerAgent7AppInfoP33_BD963C3E427E55DC7AEC76421F3020757Storage
                                  ::displayName + 8), lVar11 == 0)) {
    lVar11 = -0x1900000000000000;
  }
  else {
    _swift_bridgeObjectRetain(lVar11);
  }
  local_30._0_4_ = 0x28;
  local_30._4_4_ = 0;
  local_30._8_4_ = 0;
  local_30._12_4_ = 0xe1000000;
  SVar25 = Swift::CustomStringConvertible::get_description();
  SVar27.bridgeObject = pvVar21;
  SVar27.str = pcVar20;
  Swift::String::append(SVar25,SVar27);
  _swift_bridgeObjectRelease(SVar25.bridgeObject);
  SVar26.bridgeObject = (void *)0xe200000000000000;
  SVar26.str = (char *)0x2029;
  SVar28.bridgeObject = pvVar21;
  SVar28.str = pcVar20;
  Swift::String::append(SVar26,SVar28);
  SVar25 = (String)FUN_10008febc();
  SVar29.bridgeObject = pvVar21;
  SVar29.str = pcVar20;
  Swift::String::append(SVar25,SVar29);
  _swift_bridgeObjectRelease(lVar11);
  _swift_release(lVar19);
  puVar2 = (uint *)(unaff_x20 + _TtC18WindowManagerAgent27AppKitApplicationConnection::_description)
  ;
  *(undefined8 *)puVar2 = local_30._0_8_;
  *(undefined8 *)(puVar2 + 2) = local_30._8_8_;
  IVar17 = _objc_msgSendSuper2(aoStack_848 + 0x80,PTR_s_init_1005f8258);
  FUN_1000145a4(IVar17,auVar23._8_8_);
  return;
}

