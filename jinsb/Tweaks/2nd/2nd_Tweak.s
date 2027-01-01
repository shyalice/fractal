	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly
	.linker_option "-framework", "CydiaSubstrate"


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logosLocalCtor_f1ecb8a2
__logosLocalCtor_f1ecb8a2:              ; @_logosLocalCtor_f1ecb8a2
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh0:
	adrp	x0, l_.str.4@PAGE
Lloh1:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
	mov	x19, x0
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh4:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
Lloh5:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh8:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
Lloh9:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Lloh12:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
Lloh13:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Lloh16:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
Lloh17:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh18:
	adrp	x0, ___block_literal_global@PAGE
Lloh19:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh20:
	adrp	x0, l_.str.12@PAGE
Lloh21:
	add	x0, x0, l_.str.12@PAGEOFF
Lloh22:
	adrp	x1, ___block_literal_global.14@PAGE
Lloh23:
	add	x1, x1, ___block_literal_global.14@PAGEOFF
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_rl_pref_changed
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$
__logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh26:
	adrp	x8, _trackedTimeViews@PAGE
Lloh27:
	ldr	x0, [x8, _trackedTimeViews@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB1_5
; %bb.1:
	mov	x0, x22
	bl	_isClock
	tbnz	w0, #0, LBB1_5
; %bb.2:
	cbz	x22, LBB1_4
; %bb.3:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Lloh32:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB1_5
LBB1_4:
Lloh34:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
Lloh35:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
LBB1_5:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh34, Lloh35
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$setText$
__logos_method$TimeDisplay$STUIStatusBarStringView$setText$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$setText$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	bl	_isClock
	cbz	w0, LBB2_2
; %bb.1:
	mov	x0, x20
	bl	_applyTimeString
	b	LBB2_3
LBB2_2:
Lloh36:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
Lloh37:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
LBB2_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_release
	.loh AdrpLdr	Lloh36, Lloh37
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$
__logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_isClock
	cbz	w0, LBB3_2
; %bb.1:
	mov	x0, x20
	bl	_applyTimeString
	b	LBB3_3
LBB3_2:
Lloh40:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
Lloh41:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
LBB3_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_release
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh40, Lloh41
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow
__logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
Lloh42:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
Lloh43:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF]
	blraaz	x8
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB4_3
; %bb.1:
	mov	x20, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	cmp	x21, #2
	b.ne	LBB4_3
; %bb.2:
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh49:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_release
LBB4_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh48, Lloh49
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_f1ecb8a2_block_invoke
____logosLocalCtor_f1ecb8a2_block_invoke: ; @___logosLocalCtor_f1ecb8a2_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x21, _timeRefreshTimer@PAGE
	ldr	x8, [x21, _timeRefreshTimer@PAGEOFF]
	cbz	x8, LBB5_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB5_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh50:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh51:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	ldr	x8, [x21, _timeRefreshTimer@PAGEOFF]
	str	x0, [x21, _timeRefreshTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, _timeRefreshTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #51712                      ; =0xca00
	movk	w2, #15258, lsl #16
	mov	w3, #49664                      ; =0xc200
	movk	w3, #3051, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _timeRefreshTimer@PAGEOFF]
Lloh52:
	adrp	x0, ___block_literal_global.102@PAGE
Lloh53:
	add	x0, x0, ___block_literal_global.102@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_jinsb_timer_handler
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _timeRefreshTimer@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
	b	_dispatch_resume
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpLdrGot	Lloh50, Lloh51
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_f1ecb8a2_block_invoke_2
____logosLocalCtor_f1ecb8a2_block_invoke_2: ; @___logosLocalCtor_f1ecb8a2_block_invoke_2
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _lastPlain@PAGE
	ldr	x0, [x8, _lastPlain@PAGEOFF]
	str	xzr, [x8, _lastPlain@PAGEOFF]
	bl	_objc_release
	adrp	x8, _lastBucket@PAGE
	mov	x9, #-1                         ; =0xffffffffffffffff
	str	x9, [x8, _lastBucket@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_tickRefresh
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tickRefresh
_tickRefresh:                           ; @tickRefresh
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
	add	x29, sp, #336
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh54:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh55:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh56:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_loadSettings
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGEOFF]
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	bl	_objc_msgSend
	adrp	x8, _secondsShown@PAGE
	ldrb	w8, [x8, _secondsShown@PAGEOFF]
	cmp	w8, #0
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d1, x8
	fmov	d2, #1.00000000
	fcsel	d1, d2, d1, ne
	fdiv	d0, d0, d1
	fcvtms	x8, d0
	adrp	x19, _lastPlain@PAGE
	ldr	x10, [x19, _lastPlain@PAGEOFF]
	adrp	x9, _lastBucket@PAGE
	cbz	x10, LBB7_2
; %bb.1:
	ldr	x10, [x9, _lastBucket@PAGEOFF]
	cmp	x10, x8
	b.eq	LBB7_17
LBB7_2:
	str	x8, [x9, _lastBucket@PAGEOFF]
	mov	x0, x20
	bl	_buildTimeStringAtDate
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x19, _lastPlain@PAGEOFF]
	cbz	x2, LBB7_4
; %bb.3:
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_16
LBB7_4:
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
Lloh67:
	adrp	x0, _lastPlain@PAGE
Lloh68:
	add	x0, x0, _lastPlain@PAGEOFF
	str	x22, [sp]                       ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_storeStrong
	str	x21, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
Lloh69:
	adrp	x8, _trackedTimeViews@PAGE
Lloh70:
	ldr	x0, [x8, _trackedTimeViews@PAGEOFF]
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB7_15
; %bb.5:
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
LBB7_6:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_7 Depth 2
	mov	x27, #0                         ; =0x0
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh76:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh78:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh80:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh82:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh84:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
LBB7_7:                                 ;   Parent Loop BB7_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB7_9
; %bb.8:                                ;   in Loop: Header=BB7_7 Depth=2
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB7_9:                                 ;   in Loop: Header=BB7_7 Depth=2
	ldr	x8, [sp, #56]
	ldr	x19, [x8, x27, lsl #3]
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB7_11
; %bb.10:                               ;   in Loop: Header=BB7_7 Depth=2
	bl	_objc_release
	b	LBB7_12
LBB7_11:                                ;   in Loop: Header=BB7_7 Depth=2
	mov	x0, x19
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	_objc_release
	cbz	x24, LBB7_13
LBB7_12:                                ;   in Loop: Header=BB7_7 Depth=2
	mov	x0, x19
	mov	x1, x28
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
LBB7_13:                                ;   in Loop: Header=BB7_7 Depth=2
	add	x27, x27, #1
	subs	x25, x25, #1
	b.ne	LBB7_7
; %bb.14:                               ;   in Loop: Header=BB7_6 Depth=1
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x25, x0
	cbnz	x0, LBB7_6
LBB7_15:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldp	x21, x20, [sp, #8]              ; 16-byte Folded Reload
	ldr	x22, [sp]                       ; 8-byte Folded Reload
LBB7_16:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB7_17:
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh85:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh86:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh87:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_19
; %bb.18:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB7_19:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdrp	Lloh57, Lloh59
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdrGotLdr	Lloh54, Lloh55, Lloh56
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpAdrp	Lloh69, Lloh71
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh81, Lloh83
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpAdrp	Lloh79, Lloh81
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdrp	Lloh75, Lloh77
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdrGotLdr	Lloh85, Lloh86, Lloh87
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function isClock
_isClock:                               ; @isClock
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_objc_retain
	mov	x19, x0
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh89:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #4
	b.lo	LBB8_2
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #20
	b.ls	LBB8_3
LBB8_2:
	mov	w20, #0                         ; =0x0
	b	LBB8_6
LBB8_3:
Lloh90:
	adrp	x8, _isClock.once@PAGE
Lloh91:
	ldr	x8, [x8, _isClock.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB8_7
; %bb.4:
	; InlineAsm Start
	; InlineAsm End
LBB8_5:
Lloh92:
	adrp	x8, _isClock.re@PAGE
Lloh93:
	ldr	x21, [x8, _isClock.re@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x5, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
LBB8_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB8_7:
	bl	_isClock.cold.1
	b	LBB8_5
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __isClock_block_invoke
___isClock_block_invoke:                ; @__isClock_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh96:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh97:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Lloh100:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh101:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _isClock.re@PAGE
	ldr	x8, [x9, _isClock.re@PAGEOFF]
	str	x0, [x9, _isClock.re@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_release
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdrp	Lloh96, Lloh98
	.loh AdrpLdr	Lloh96, Lloh97
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function applyTimeString
_applyTimeString:                       ; @applyTimeString
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_objc_retain
	mov	x19, x0
	bl	_objc_autoreleasePoolPush
	mov	x20, x0
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	mov	x0, x19
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	adrp	x21, _trackedTimeViews@PAGE
	ldr	x0, [x21, _trackedTimeViews@PAGEOFF]
	cbnz	x0, LBB10_2
; %bb.1:
Lloh108:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _trackedTimeViews@PAGEOFF]
	str	x0, [x21, _trackedTimeViews@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _trackedTimeViews@PAGEOFF]
LBB10_2:
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_autoreleasePoolPop
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_release
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdrp	Lloh108, Lloh110
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh112, Lloh113
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function buildTimeString
_buildTimeString:                       ; @buildTimeString
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	bl	_loadSettings
Lloh114:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGE
Lloh115:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGEOFF]
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_buildTimeStringAtDate
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp9
	brk	#0xc471
Ltmp9:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdrp	Lloh114, Lloh116
	.loh AdrpLdr	Lloh114, Lloh115
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function loadSettings
_loadSettings:                          ; @loadSettings
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-96]!             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
Lloh118:
	adrp	x20, l_.str.12@PAGE
Lloh119:
	add	x20, x20, l_.str.12@PAGEOFF
Lloh120:
	adrp	x1, l_.str.47@PAGE
Lloh121:
	add	x1, x1, l_.str.47@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh122:
	adrp	x1, l_.str.48@PAGE
Lloh123:
	add	x1, x1, l_.str.48@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh125:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB12_2
; %bb.1:
Lloh126:
	adrp	x0, _hour@PAGE
Lloh127:
	add	x0, x0, _hour@PAGEOFF
	mov	x1, x19
	bl	_objc_storeStrong
LBB12_2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB12_4
; %bb.3:
Lloh128:
	adrp	x0, _date@PAGE
Lloh129:
	add	x0, x0, _date@PAGEOFF
	mov	x1, x20
	bl	_objc_storeStrong
LBB12_4:
Lloh130:
	adrp	x21, l_.str.12@PAGE
Lloh131:
	add	x21, x21, l_.str.12@PAGEOFF
Lloh132:
	adrp	x1, l_.str.49@PAGE
Lloh133:
	add	x1, x1, l_.str.49@PAGEOFF
	mov	x0, x21
	bl	_rl_pref_double
	mov.16b	v8, v0
Lloh134:
	adrp	x1, l_.str.50@PAGE
Lloh135:
	add	x1, x1, l_.str.50@PAGEOFF
	mov	x0, x21
	bl	_rl_pref_double
	fmov	d1, #4.00000000
	fcmp	d8, d1
	b.lt	LBB12_6
; %bb.5:
	adrp	x8, _fontSize1@PAGE
	str	d8, [x8, _fontSize1@PAGEOFF]
LBB12_6:
	fcmp	d0, d1
	b.lt	LBB12_8
; %bb.7:
	adrp	x8, _fontSize2@PAGE
	str	d0, [x8, _fontSize2@PAGEOFF]
LBB12_8:
Lloh136:
	adrp	x0, l_.str.12@PAGE
Lloh137:
	add	x0, x0, l_.str.12@PAGEOFF
Lloh138:
	adrp	x1, l_.str.51@PAGE
Lloh139:
	add	x1, x1, l_.str.51@PAGEOFF
	bl	_rl_pref_choice
	cmp	w0, #3
	b.hi	LBB12_10
; %bb.9:
Lloh140:
	adrp	x8, l_switch.table.loadSettings@PAGE
Lloh141:
	add	x8, x8, l_switch.table.loadSettings@PAGEOFF
	ldr	x8, [x8, w0, uxtw #3]
	b	LBB12_11
LBB12_10:
Lloh142:
	adrp	x8, _UIFontWeightSemibold@GOTPAGE
Lloh143:
	ldr	x8, [x8, _UIFontWeightSemibold@GOTPAGEOFF]
LBB12_11:
	ldr	d0, [x8]
Lloh144:
	adrp	x8, _timeWeight@PAGE
	str	d0, [x8, _timeWeight@PAGEOFF]
Lloh145:
	adrp	x8, _hour@PAGE
Lloh146:
	ldr	x24, [x8, _hour@PAGEOFF]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGEOFF]
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh148:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Lloh149:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh150:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh152:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	mov	x0, x24
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x26, #9223372036854775807       ; =0x7fffffffffffffff
	cmp	x0, x26
	b.ne	LBB12_13
; %bb.12:
Lloh153:
	adrp	x8, _date@PAGE
Lloh154:
	ldr	x24, [x8, _date@PAGEOFF]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGEOFF]
Lloh155:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh156:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	cmp	x0, x26
	cset	w8, ne
	adrp	x9, _secondsShown@PAGE
	strb	w8, [x9, _secondsShown@PAGEOFF]
	mov	x0, x22
	bl	_objc_release
	b	LBB12_14
LBB12_13:
	adrp	x8, _secondsShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _secondsShown@PAGEOFF]
LBB12_14:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp10
	brk	#0xc471
Ltmp10:
	b	_objc_release
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpAdd	Lloh136, Lloh137
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpLdrGot	Lloh142, Lloh143
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpAdrp	Lloh145, Lloh147
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpAdrp	Lloh144, Lloh145
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpLdr	Lloh153, Lloh154
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function buildTimeStringAtDate
_buildTimeStringAtDate:                 ; @buildTimeStringAtDate
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh157:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh158:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh159:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh160:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGE
Lloh161:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGEOFF]
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh163:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x27, _buildTimeStringAtDate.formatter1@PAGE
	ldr	x8, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
	adrp	x26, _buildTimeStringAtDate.formatter2@PAGE
	adrp	x25, _buildTimeStringAtDate.formatterHour@PAGE
	adrp	x23, _buildTimeStringAtDate.formatterDate@PAGE
	cbz	x8, LBB13_3
; %bb.1:
Lloh168:
	adrp	x8, _buildTimeStringAtDate.formatterLocale@PAGE
Lloh169:
	ldr	x2, [x8, _buildTimeStringAtDate.formatterLocale@PAGEOFF]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh171:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB13_3
; %bb.2:
Lloh172:
	adrp	x8, _buildTimeStringAtDate.formatterTimeZone@PAGE
Lloh173:
	ldr	x2, [x8, _buildTimeStringAtDate.formatterTimeZone@PAGEOFF]
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_4
LBB13_3:
Lloh174:
	adrp	x0, _buildTimeStringAtDate.formatterLocale@PAGE
Lloh175:
	add	x0, x0, _buildTimeStringAtDate.formatterLocale@PAGEOFF
	mov	x1, x19
	bl	_objc_storeStrong
Lloh176:
	adrp	x0, _buildTimeStringAtDate.formatterTimeZone@PAGE
Lloh177:
	add	x0, x0, _buildTimeStringAtDate.formatterTimeZone@PAGEOFF
	mov	x1, x21
	bl	_objc_storeStrong
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGEOFF]
	bl	_objc_alloc_init
	ldr	x8, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
	str	x0, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGEOFF]
	bl	_objc_alloc_init
	ldr	x8, [x26, _buildTimeStringAtDate.formatter2@PAGEOFF]
	str	x0, [x26, _buildTimeStringAtDate.formatter2@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh179:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x0, [x26, _buildTimeStringAtDate.formatter2@PAGEOFF]
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x0, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh181:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x26, _buildTimeStringAtDate.formatter2@PAGEOFF]
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x25, _buildTimeStringAtDate.formatterHour@PAGEOFF]
	str	xzr, [x25, _buildTimeStringAtDate.formatterHour@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x23, _buildTimeStringAtDate.formatterDate@PAGEOFF]
	str	xzr, [x23, _buildTimeStringAtDate.formatterDate@PAGEOFF]
	bl	_objc_release
LBB13_4:
	str	x21, [sp, #16]                  ; 8-byte Folded Spill
	ldr	x0, [x25, _buildTimeStringAtDate.formatterHour@PAGEOFF]
	adrp	x24, _hour@PAGE
	ldr	x2, [x24, _hour@PAGEOFF]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh183:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.76@PAGE
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.78@PAGE
	tbnz	w0, #0, LBB13_6
; %bb.5:
	ldr	x2, [x24, _hour@PAGEOFF]
	ldr	x0, [x27, _buildTimeStringAtDate.formatter1@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.76@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x24, _hour@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x25, _buildTimeStringAtDate.formatterHour@PAGEOFF]
	str	x0, [x25, _buildTimeStringAtDate.formatterHour@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB13_6:
	ldr	x0, [x23, _buildTimeStringAtDate.formatterDate@PAGEOFF]
	adrp	x24, _date@PAGE
	ldr	x2, [x24, _date@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_8
; %bb.7:
	ldr	x2, [x24, _date@PAGEOFF]
	ldr	x0, [x26, _buildTimeStringAtDate.formatter2@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.76@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x24, _date@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x23, _buildTimeStringAtDate.formatterDate@PAGEOFF]
	str	x0, [x23, _buildTimeStringAtDate.formatterDate@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB13_8:
	adrp	x26, _buildTimeStringAtDate.attributes1@PAGE
	ldr	x8, [x26, _buildTimeStringAtDate.attributes1@PAGEOFF]
	adrp	x20, _fontSize1@PAGE
Lloh184:
	adrp	x24, _NSFontAttributeName@GOTPAGE
Lloh185:
	ldr	x24, [x24, _NSFontAttributeName@GOTPAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.79@PAGE
	adrp	x27, _OBJC_SELECTOR_REFERENCES_.81@PAGE
	ldr	d0, [x20, _fontSize1@PAGEOFF]
	adrp	x28, _buildTimeStringAtDate.attributesSize1@PAGE
	adrp	x23, _timeWeight@PAGE
	adrp	x25, _buildTimeStringAtDate.attributesWeight@PAGE
	cbz	x8, LBB13_11
; %bb.9:
	ldr	d2, [x28, _buildTimeStringAtDate.attributesSize1@PAGEOFF]
	ldr	d1, [x23, _timeWeight@PAGEOFF]
	fcmp	d2, d0
	b.ne	LBB13_12
; %bb.10:
	ldr	d2, [x25, _buildTimeStringAtDate.attributesWeight@PAGEOFF]
	fcmp	d2, d1
	b.ne	LBB13_12
	b	LBB13_13
LBB13_11:
	ldr	d1, [x23, _timeWeight@PAGEOFF]
LBB13_12:
	ldr	x8, [x24]
	str	x8, [sp, #40]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.79@PAGEOFF]
	ldr	x1, [x27, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #48]
Lloh186:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGE
Lloh187:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGEOFF]
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #40
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x26, _buildTimeStringAtDate.attributes1@PAGEOFF]
	str	x0, [x26, _buildTimeStringAtDate.attributes1@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	d0, [x20, _fontSize1@PAGEOFF]
	str	d0, [x28, _buildTimeStringAtDate.attributesSize1@PAGEOFF]
	ldr	d0, [x23, _timeWeight@PAGEOFF]
	str	d0, [x25, _buildTimeStringAtDate.attributesWeight@PAGEOFF]
LBB13_13:
	adrp	x25, _buildTimeStringAtDate.attributes2@PAGE
	ldr	x8, [x25, _buildTimeStringAtDate.attributes2@PAGEOFF]
	adrp	x20, _fontSize2@PAGE
	ldr	d0, [x20, _fontSize2@PAGEOFF]
	adrp	x23, _buildTimeStringAtDate.attributesSize2@PAGE
	cbz	x8, LBB13_15
; %bb.14:
	ldr	d1, [x23, _buildTimeStringAtDate.attributesSize2@PAGEOFF]
	fcmp	d1, d0
	b.eq	LBB13_16
LBB13_15:
	ldr	x8, [x24]
	str	x8, [sp, #24]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.79@PAGEOFF]
Lloh190:
	adrp	x8, _UIFontWeightRegular@GOTPAGE
Lloh191:
	ldr	x8, [x8, _UIFontWeightRegular@GOTPAGEOFF]
Lloh192:
	ldr	d1, [x8]
	ldr	x1, [x27, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #32]
Lloh193:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGE
Lloh194:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGEOFF]
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	add	x2, sp, #32
	add	x3, sp, #24
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, _buildTimeStringAtDate.attributes2@PAGEOFF]
	str	x0, [x25, _buildTimeStringAtDate.attributes2@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	d0, [x20, _fontSize2@PAGEOFF]
	str	d0, [x23, _buildTimeStringAtDate.attributesSize2@PAGEOFF]
LBB13_16:
	mov	x28, x19
	adrp	x20, _buildTimeStringAtDate.newline@PAGE
	ldr	x8, [x20, _buildTimeStringAtDate.newline@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGE
	cbnz	x8, LBB13_18
; %bb.17:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGEOFF]
	bl	_objc_alloc
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Lloh199:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh200:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	bl	_objc_msgSend
	ldr	x8, [x20, _buildTimeStringAtDate.newline@PAGEOFF]
	str	x0, [x20, _buildTimeStringAtDate.newline@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB13_18:
Lloh201:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh202:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_alloc_init
	mov	x22, x0
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGEOFF]
	bl	_objc_alloc
	mov	x23, x0
Lloh203:
	adrp	x8, _buildTimeStringAtDate.formatter1@PAGE
Lloh204:
	ldr	x0, [x8, _buildTimeStringAtDate.formatter1@PAGEOFF]
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh206:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x1, x24
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x3, [x26, _buildTimeStringAtDate.attributes1@PAGEOFF]
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh208:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	mov	x0, x23
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
	mov	x23, x0
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh210:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
	mov	x0, x22
	mov	x1, x27
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x2, [x20, _buildTimeStringAtDate.newline@PAGEOFF]
	mov	x0, x22
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGEOFF]
	bl	_objc_alloc
	mov	x23, x0
Lloh211:
	adrp	x8, _buildTimeStringAtDate.formatter2@PAGE
Lloh212:
	ldr	x0, [x8, _buildTimeStringAtDate.formatter2@PAGEOFF]
	mov	x1, x24
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	_objc_release
Lloh213:
	adrp	x8, _buildTimeStringAtDate.attributes2@PAGE
Lloh214:
	ldr	x3, [x8, _buildTimeStringAtDate.attributes2@PAGEOFF]
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldr	x8, [sp, #56]
Lloh215:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh216:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh217:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_20
; %bb.19:
	mov	x0, x22
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp11
	brk	#0xc471
Ltmp11:
	b	_objc_autoreleaseReturnValue
LBB13_20:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpAdrp	Lloh164, Lloh166
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpAdrp	Lloh160, Lloh162
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdrGotLdr	Lloh157, Lloh158, Lloh159
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdrp	Lloh168, Lloh170
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdrGot	Lloh184, Lloh185
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdrp	Lloh186, Lloh188
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpAdrp	Lloh193, Lloh195
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdrGotLdr	Lloh190, Lloh191, Lloh192
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdrGotLdr	Lloh215, Lloh216, Lloh217
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdrp	Lloh203, Lloh205
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __startRefreshTimer_block_invoke
___startRefreshTimer_block_invoke:      ; @__startRefreshTimer_block_invoke
	.cfi_startproc
; %bb.0:
	b	_tickRefresh
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function isClock.cold.1
_isClock.cold.1:                        ; @isClock.cold.1
	.cfi_startproc
; %bb.0:
Lloh218:
	adrp	x0, _isClock.once@PAGE
Lloh219:
	add	x0, x0, _isClock.once@PAGEOFF
Lloh220:
	adrp	x1, ___block_literal_global.27@PAGE
Lloh221:
	add	x1, x1, ___block_literal_global.27@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpAdd	Lloh218, Lloh219
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"HH:mm"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	5                               ; 0x5

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @hour
_hour:
	.quad	l__unnamed_cfstring_

	.section	__TEXT,__cstring,cstring_literals
l_.str.2:                               ; @.str.2
	.asciz	"E dd/MM/yyyy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.3
l__unnamed_cfstring_.3:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.2
	.quad	12                              ; 0xc

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @date
_date:
	.quad	l__unnamed_cfstring_.3

.zerofill __DATA,__bss,_trackedTimeViews,8,3 ; @trackedTimeViews
.zerofill __DATA,__bss,_lastPlain,8,3   ; @lastPlain
.zerofill __DATA,__bss,_timeRefreshTimer,8,3 ; @timeRefreshTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"STUIStatusBarStringView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"applyStyleAttributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$setText$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$setText$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"setAttributedText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"didMoveToWindow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow"
	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.11
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_f1ecb8a2_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.12:                              ; @.str.12
	.asciz	"2nd"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.14
___block_literal_global.14:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_f1ecb8a2_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @lastBucket
_lastBucket:
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"text"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"\n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"rangeOfString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

.zerofill __DATA,__bss,_isClock.re,8,3  ; @isClock.re
.zerofill __DATA,__bss,_isClock.once,8,3 ; @isClock.once
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.27
___block_literal_global.27:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___isClock_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSRegularExpression

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"^[\\p{L}.\\p{Z}]{0,8}\\d{1,2}[:.]\\d{2}([:.]\\d{2})?[\\p{L}.\\p{Z}]{0,8}$"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.29
	.quad	66                              ; 0x42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"regularExpressionWithPattern:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"numberOfMatchesInString:options:range:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.39"
_OBJC_CLASSLIST_REFERENCES_$_.39:
	.quad	_OBJC_CLASS_$_NSHashTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"weakObjectsHashTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.44"
_OBJC_CLASSLIST_REFERENCES_$_.44:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"timeFormat"

l_.str.48:                              ; @.str.48
	.asciz	"dateFormat"

l_.str.49:                              ; @.str.49
	.asciz	"timeSize"

l_.str.50:                              ; @.str.50
	.asciz	"dateSize"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @fontSize1
_fontSize1:
	.quad	0x402e000000000000              ; double 15

	.p2align	3, 0x0                          ; @fontSize2
_fontSize2:
	.quad	0x4020000000000000              ; double 8

	.section	__TEXT,__cstring,cstring_literals
l_.str.51:                              ; @.str.51
	.asciz	"timeWeight"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @timeWeight
_timeWeight:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.52"
_OBJC_CLASSLIST_REFERENCES_$_.52:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"sSA"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"characterSetWithCharactersInString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"rangeOfCharacterFromSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

.zerofill __DATA,__bss,_secondsShown,1,0 ; @secondsShown
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatter1,8,3 ; @buildTimeStringAtDate.formatter1
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatter2,8,3 ; @buildTimeStringAtDate.formatter2
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatterHour,8,3 ; @buildTimeStringAtDate.formatterHour
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatterDate,8,3 ; @buildTimeStringAtDate.formatterDate
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatterLocale,8,3 ; @buildTimeStringAtDate.formatterLocale
.zerofill __DATA,__bss,_buildTimeStringAtDate.formatterTimeZone,8,3 ; @buildTimeStringAtDate.formatterTimeZone
.zerofill __DATA,__bss,_buildTimeStringAtDate.attributes1,8,3 ; @buildTimeStringAtDate.attributes1
.zerofill __DATA,__bss,_buildTimeStringAtDate.attributes2,8,3 ; @buildTimeStringAtDate.attributes2
.zerofill __DATA,__bss,_buildTimeStringAtDate.attributesSize1,8,3 ; @buildTimeStringAtDate.attributesSize1
.zerofill __DATA,__bss,_buildTimeStringAtDate.attributesSize2,8,3 ; @buildTimeStringAtDate.attributesSize2
.zerofill __DATA,__bss,_buildTimeStringAtDate.attributesWeight,8,3 ; @buildTimeStringAtDate.attributesWeight
.zerofill __DATA,__bss,_buildTimeStringAtDate.newline,8,3 ; @buildTimeStringAtDate.newline
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.60"
_OBJC_CLASSLIST_REFERENCES_$_.60:
	.quad	_OBJC_CLASS_$_NSLocale

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"currentLocale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_NSTimeZone

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"defaultTimeZone"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"isEqual:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.68"
_OBJC_CLASSLIST_REFERENCES_$_.68:
	.quad	_OBJC_CLASS_$_NSDateFormatter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"setLocale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"setTimeZone:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.75:               ; @OBJC_METH_VAR_NAME_.75
	.asciz	"setDateFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.76
_OBJC_SELECTOR_REFERENCES_.76:
	.quad	l_OBJC_METH_VAR_NAME_.75

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.77:               ; @OBJC_METH_VAR_NAME_.77
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.78
_OBJC_SELECTOR_REFERENCES_.78:
	.quad	l_OBJC_METH_VAR_NAME_.77

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.79"
_OBJC_CLASSLIST_REFERENCES_$_.79:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.82"
_OBJC_CLASSLIST_REFERENCES_$_.82:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.85"
_OBJC_CLASSLIST_REFERENCES_$_.85:
	.quad	_OBJC_CLASS_$_NSAttributedString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"initWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.88"
_OBJC_CLASSLIST_REFERENCES_$_.88:
	.quad	_OBJC_CLASS_$_NSMutableAttributedString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"stringFromDate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"initWithString:attributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"appendAttributedString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.97:               ; @OBJC_METH_VAR_NAME_.97
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.98
_OBJC_SELECTOR_REFERENCES_.98:
	.quad	l_OBJC_METH_VAR_NAME_.97

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.99:               ; @OBJC_METH_VAR_NAME_.99
	.asciz	"numberOfLines"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.100
_OBJC_SELECTOR_REFERENCES_.100:
	.quad	l_OBJC_METH_VAR_NAME_.99

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.102
___block_literal_global.102:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___startRefreshTimer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_f1ecb8a2
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.loadSettings
l_switch.table.loadSettings:
	.quad	_UIFontWeightRegular
	.quad	_UIFontWeightMedium
	.quad	_UIFontWeightSemibold
	.quad	_UIFontWeightBold

	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "CoreMotion"
	.linker_option "-framework", "CoreLocation"
	.linker_option "-framework", "_LocationEssentials"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-framework", "UIUtilities"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"2nd"
.subsections_via_symbols
