	.build_version macos, 15, 0	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_native_shared                  ; -- Begin function native_shared
	.p2align	2
_native_shared:                         ; @native_shared
	.cfi_startproc
; %bb.0:
	br	x0
	.cfi_endproc
                                        ; -- End function
	.globl	_native_construct               ; -- Begin function native_construct
	.p2align	2
_native_construct:                      ; @native_construct
	.cfi_startproc
; %bb.0:
	mov	x4, x0
	mov	x8, x3
	mov	x0, x1
	mov	x1, x2
	br	x4
	.cfi_endproc
                                        ; -- End function
	.globl	_native_tile                    ; -- Begin function native_tile
	.p2align	2
_native_tile:                           ; @native_tile
	.cfi_startproc
; %bb.0:
	str	x20, [sp, #-32]!                ; 8-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w20, -32
	mov	x20, x1
	blr	x2
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldr	x20, [sp], #32                  ; 8-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_native_release                 ; -- Begin function native_release
	.p2align	2
_native_release:                        ; @native_release
	.cfi_startproc
; %bb.0:
	br	x1
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
