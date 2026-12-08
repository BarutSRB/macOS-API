	.build_version macos, 27, 2	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCfd ; -- Begin function $s13SwiftABICheck20ForeignWindowManagerCfd
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCfd
	.p2align	2
_$s13SwiftABICheck20ForeignWindowManagerCfd: ; @"$s13SwiftABICheck20ForeignWindowManagerCfd"
; %bb.0:
	mov	x0, x20
	ret
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCfD ; -- Begin function $s13SwiftABICheck20ForeignWindowManagerCfD
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCfD
	.p2align	2
_$s13SwiftABICheck20ForeignWindowManagerCfD: ; @"$s13SwiftABICheck20ForeignWindowManagerCfD"
; %bb.0:
	mov	x0, x20
	mov	w1, #16                         ; =0x10
	mov	w2, #7                          ; =0x7
	b	_swift_deallocClassInstance
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCACycfC ; -- Begin function $s13SwiftABICheck20ForeignWindowManagerCACycfC
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCACycfC
	.p2align	2
_$s13SwiftABICheck20ForeignWindowManagerCACycfC: ; @"$s13SwiftABICheck20ForeignWindowManagerCACycfC"
; %bb.0:
	mov	x0, x20
	mov	w1, #16                         ; =0x10
	mov	w2, #7                          ; =0x7
	b	_swift_allocObject
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCACycfc ; -- Begin function $s13SwiftABICheck20ForeignWindowManagerCACycfc
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCACycfc
	.p2align	2
_$s13SwiftABICheck20ForeignWindowManagerCACycfc: ; @"$s13SwiftABICheck20ForeignWindowManagerCACycfc"
; %bb.0:
	mov	x0, x20
	ret
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck4testyySVKF ; -- Begin function $s13SwiftABICheck4testyySVKF
	.globl	_$s13SwiftABICheck4testyySVKF
	.p2align	2
_$s13SwiftABICheck4testyySVKF:          ; @"$s13SwiftABICheck4testyySVKF"
	.cfi_startproc
; %bb.0:
	str	x22, [sp, #-48]!                ; 8-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w22, -48
	mov	x19, x21
	mov	x22, x0
	bl	_$s13SwiftABICheck20ForeignWindowManagerCMa
	mov	x20, x0
	bl	_$s13WindowManagerAAC6sharedABvgZ
	mov	x20, x0
	mov	x0, x22
	mov	x21, x19
	bl	_$s13WindowManagerAAC017synchronouslyTileA0yyAA0aB21TilingPositionRequestVKF
	mov	x19, x21
	mov	x0, x20
	bl	_swift_release
	mov	x21, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldr	x22, [sp], #48                  ; 8-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCMa ; -- Begin function $s13SwiftABICheck20ForeignWindowManagerCMa
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCMa
	.p2align	2
_$s13SwiftABICheck20ForeignWindowManagerCMa: ; @"$s13SwiftABICheck20ForeignWindowManagerCMa"
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh0:
	adrp	x0, _$s13SwiftABICheck20ForeignWindowManagerCMf@PAGE+24
Lloh1:
	add	x0, x0, _$s13SwiftABICheck20ForeignWindowManagerCMf@PAGEOFF+24
	bl	_objc_opt_self
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
	.section	__TEXT,__swift5_entry,regular,no_dead_strip
	.p2align	2, 0x0                          ; @"\01l_entry_point"
l_entry_point:
	.long	_main-l_entry_point
	.long	0                               ; 0x0

	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCMm ; @"$s13SwiftABICheck20ForeignWindowManagerCMm"
	.section	__DATA,__data
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCMm
	.p2align	3, 0x0
_$s13SwiftABICheck20ForeignWindowManagerCMm:
	.quad	_OBJC_METACLASS_$__TtCs12_SwiftObject
	.quad	_OBJC_METACLASS_$__TtCs12_SwiftObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__METACLASS_DATA__TtC13SwiftABICheck20ForeignWindowManager

	.section	__TEXT,__objc_classname,cstring_literals
	.p2align	4, 0x0                          ; @.str.41._TtC13SwiftABICheck20ForeignWindowManager
l_.str.41._TtC13SwiftABICheck20ForeignWindowManager:
	.asciz	"_TtC13SwiftABICheck20ForeignWindowManager"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @_METACLASS_DATA__TtC13SwiftABICheck20ForeignWindowManager
__METACLASS_DATA__TtC13SwiftABICheck20ForeignWindowManager:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.long	0                               ; 0x0
	.quad	0
	.quad	l_.str.41._TtC13SwiftABICheck20ForeignWindowManager
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.p2align	3, 0x0                          ; @_DATA__TtC13SwiftABICheck20ForeignWindowManager
__DATA__TtC13SwiftABICheck20ForeignWindowManager:
	.long	128                             ; 0x80
	.long	16                              ; 0x10
	.long	16                              ; 0x10
	.long	0                               ; 0x0
	.quad	0
	.quad	l_.str.41._TtC13SwiftABICheck20ForeignWindowManager
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__TEXT,__const
l_.str.13.SwiftABICheck:                ; @.str.13.SwiftABICheck
	.asciz	"SwiftABICheck"

	.private_extern	_$s13SwiftABICheckMXM   ; @"$s13SwiftABICheckMXM"
	.section	__TEXT,__constg_swiftt
	.globl	_$s13SwiftABICheckMXM
	.weak_definition	_$s13SwiftABICheckMXM
	.p2align	2, 0x0
_$s13SwiftABICheckMXM:
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	l_.str.13.SwiftABICheck-_$s13SwiftABICheckMXM-8

	.section	__TEXT,__const
	.p2align	4, 0x0                          ; @.str.20.ForeignWindowManager
l_.str.20.ForeignWindowManager:
	.asciz	"ForeignWindowManager"

	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCMn ; @"$s13SwiftABICheck20ForeignWindowManagerCMn"
	.section	__TEXT,__constg_swiftt
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCMn
	.p2align	2, 0x0
_$s13SwiftABICheck20ForeignWindowManagerCMn:
	.long	2147483728                      ; 0x80000050
	.long	_$s13SwiftABICheckMXM-_$s13SwiftABICheck20ForeignWindowManagerCMn-4
	.long	l_.str.20.ForeignWindowManager-_$s13SwiftABICheck20ForeignWindowManagerCMn-8
	.long	_$s13SwiftABICheck20ForeignWindowManagerCMa-_$s13SwiftABICheck20ForeignWindowManagerCMn-12
	.long	_$s13SwiftABICheck20ForeignWindowManagerCMF-_$s13SwiftABICheck20ForeignWindowManagerCMn-16
	.long	0                               ; 0x0
	.long	3                               ; 0x3
	.long	11                              ; 0xb
	.long	1                               ; 0x1
	.long	0                               ; 0x0
	.long	10                              ; 0xa
	.long	10                              ; 0xa
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	_$s13SwiftABICheck20ForeignWindowManagerCACycfC-_$s13SwiftABICheck20ForeignWindowManagerCMn-56

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @"$s13SwiftABICheck20ForeignWindowManagerCMf"
_$s13SwiftABICheck20ForeignWindowManagerCMf:
	.quad	0
	.quad	_$s13SwiftABICheck20ForeignWindowManagerCfD
	.quad	_$sBoWV
	.quad	_$s13SwiftABICheck20ForeignWindowManagerCMm
	.quad	_OBJC_CLASS_$__TtCs12_SwiftObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__DATA__TtC13SwiftABICheck20ForeignWindowManager+2
	.long	2                               ; 0x2
	.long	0                               ; 0x0
	.long	16                              ; 0x10
	.short	7                               ; 0x7
	.short	0                               ; 0x0
	.long	112                             ; 0x70
	.long	24                              ; 0x18
	.quad	_$s13SwiftABICheck20ForeignWindowManagerCMn
	.quad	0
	.quad	_$s13SwiftABICheck20ForeignWindowManagerCACycfC

	.private_extern	"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC" ; @"symbolic _____ 13SwiftABICheck20ForeignWindowManagerC"
	.section	__TEXT,__swift5_typeref
	.globl	"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC"
	.weak_definition	"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC"
	.p2align	1, 0x0
"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC":
	.byte	1                               ; 0x1
	.long	_$s13SwiftABICheck20ForeignWindowManagerCMn-"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC"-1
	.byte	0                               ; 0x0

	.section	__TEXT,__swift5_fieldmd
	.p2align	2, 0x0                          ; @"$s13SwiftABICheck20ForeignWindowManagerCMF"
_$s13SwiftABICheck20ForeignWindowManagerCMF:
	.long	"_symbolic _____ 13SwiftABICheck20ForeignWindowManagerC"-_$s13SwiftABICheck20ForeignWindowManagerCMF
	.long	0                               ; 0x0
	.short	1                               ; 0x1
	.short	12                              ; 0xc
	.long	0                               ; 0x0

	.private_extern	__swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck"
	.section	__DATA,__const
	.globl	__swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftFoundation

	.private_extern	__swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swift_Builtin_float

	.private_extern	__swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftObjectiveC

	.private_extern	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftCoreFoundation

	.private_extern	__swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftDispatch

	.private_extern	__swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftXPC

	.private_extern	__swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck ; @"_swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck"
	.globl	__swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck
	.weak_definition	__swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck:
	.quad	__swift_FORCE_LOAD_$_swiftIOKit

	.section	__TEXT,__swift5_types
	.p2align	2, 0x0                          ; @"$s13SwiftABICheck20ForeignWindowManagerCHn"
l_$s13SwiftABICheck20ForeignWindowManagerCHn:
	.long	_$s13SwiftABICheck20ForeignWindowManagerCMn-l_$s13SwiftABICheck20ForeignWindowManagerCHn

	.private_extern	___swift_reflection_version ; @__swift_reflection_version
	.section	__TEXT,__const
	.globl	___swift_reflection_version
	.weak_definition	___swift_reflection_version
	.p2align	1, 0x0
___swift_reflection_version:
	.short	3                               ; 0x3

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"objc_classes_$s13SwiftABICheck20ForeignWindowManagerCN"
_objc_classes_$s13SwiftABICheck20ForeignWindowManagerCN:
	.quad	_$s13SwiftABICheck20ForeignWindowManagerCN

	.no_dead_strip	l_entry_point
	.no_dead_strip	l_$s13SwiftABICheck20ForeignWindowManagerCHn
	.no_dead_strip	_$s13SwiftABICheck20ForeignWindowManagerCMF
	.no_dead_strip	___swift_reflection_version
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftDispatch_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftFoundation_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftIOKit_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftObjectiveC_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftXPC_$_SwiftABICheck
	.no_dead_strip	__swift_FORCE_LOAD_$_swift_Builtin_float_$_SwiftABICheck
	.no_dead_strip	_main
	.no_dead_strip	_objc_classes_$s13SwiftABICheck20ForeignWindowManagerCN
	.linker_option "-lswiftFoundation"
	.linker_option "-framework", "Foundation"
	.linker_option "-lswiftCore"
	.linker_option "-lswift_DarwinFoundation3"
	.linker_option "-lswift_DarwinFoundation1"
	.linker_option "-lswift_Builtin_float"
	.linker_option "-lswift_DarwinFoundation2"
	.linker_option "-lswift_StringProcessing"
	.linker_option "-lswift_Concurrency"
	.linker_option "-lswiftSystem"
	.linker_option "-lswiftDarwin"
	.linker_option "-lswiftObservation"
	.linker_option "-lswiftObjectiveC"
	.linker_option "-lswiftCoreFoundation"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-lswiftDispatch"
	.linker_option "-framework", "Combine"
	.linker_option "-framework", "CoreServices"
	.linker_option "-framework", "Security"
	.linker_option "-lswiftXPC"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "DiskArbitration"
	.linker_option "-lswiftIOKit"
	.linker_option "-framework", "IOKit"
	.linker_option "-lobjc"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	100927296

	.globl	_$s13SwiftABICheck20ForeignWindowManagerCACycfCTq
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCACycfCTq
	.alt_entry	_$s13SwiftABICheck20ForeignWindowManagerCACycfCTq
_$s13SwiftABICheck20ForeignWindowManagerCACycfCTq = _$s13SwiftABICheck20ForeignWindowManagerCMn+52
	.globl	_$s13SwiftABICheck20ForeignWindowManagerCN
	.private_extern	_$s13SwiftABICheck20ForeignWindowManagerCN
	.alt_entry	_$s13SwiftABICheck20ForeignWindowManagerCN
_$s13SwiftABICheck20ForeignWindowManagerCN = _$s13SwiftABICheck20ForeignWindowManagerCMf+24
	.weak_reference __swift_FORCE_LOAD_$_swiftFoundation
	.weak_reference __swift_FORCE_LOAD_$_swift_Builtin_float
	.weak_reference __swift_FORCE_LOAD_$_swiftObjectiveC
	.weak_reference __swift_FORCE_LOAD_$_swiftCoreFoundation
	.weak_reference __swift_FORCE_LOAD_$_swiftDispatch
	.weak_reference __swift_FORCE_LOAD_$_swiftXPC
	.weak_reference __swift_FORCE_LOAD_$_swiftIOKit
.subsections_via_symbols
