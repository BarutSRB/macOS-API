	.build_version macos, 15, 0	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_acquire                        ; -- Begin function acquire
	.p2align	2
_acquire:                               ; @acquire
	.cfi_startproc
; %bb.0:
	br	x0
	.cfi_endproc
                                        ; -- End function
	.globl	_construct                      ; -- Begin function construct
	.p2align	2
_construct:                             ; @construct
	.cfi_startproc
; %bb.0:
	mov	x4, x0
	mov	x8, x3
	mov	x0, x1
	mov	x1, x2
	br	x4
	.cfi_endproc
                                        ; -- End function
	.globl	_invoke                         ; -- Begin function invoke
	.p2align	2
_invoke:                                ; @invoke
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x3
	mov	x8, x0
	ldr	x21, [x3]
	mov	x0, x1
	mov	x20, x2
	blr	x8
	str	x21, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
