	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWPassthroughView hitTest:withEvent:]
"-[MWPassthroughView hitTest:withEvent:]": ; @"\01-[MWPassthroughView hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, x19
	csel	x19, xzr, x0, eq
	mov	x0, x19
	bl	_objc_retainAutoreleaseReturnValue
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow initialize]
"+[MWPassthroughWindow initialize]":    ; @"\01+[MWPassthroughWindow initialize]"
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
	mov	x19, x0
Lloh4:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh5:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	cmp	x19, x0
	b.eq	LBB1_2
; %bb.1:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB1_2:
Lloh6:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh7:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.3@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.3@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, __windowedIDs@PAGE
	ldr	x8, [x9, __windowedIDs@PAGEOFF]
	str	x0, [x9, __windowedIDs@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp40
	brk	#0xc471
Ltmp40:
	b	_objc_release
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow sharedInstance]
"+[MWPassthroughWindow sharedInstance]": ; @"\01+[MWPassthroughWindow sharedInstance]"
	.cfi_startproc
; %bb.0:
Lloh10:
	adrp	x8, __sharedInstance@PAGE
Lloh11:
	ldr	x0, [x8, __sharedInstance@PAGEOFF]
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpLdr	Lloh10, Lloh11
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow activeWindowScene]
"+[MWPassthroughWindow activeWindowScene]": ; @"\01+[MWPassthroughWindow activeWindowScene]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #432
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
Lloh12:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh13:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh14:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh15:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGE
Lloh16:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGEOFF]
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh18:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh20:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB3_12
; %bb.1:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh22:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh23:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh24:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x28
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB3_11
; %bb.2:
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.15@PAGE
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGE
Lloh25:
	adrp	x23, l__unnamed_nsarray_@PAGE
Lloh26:
	add	x23, x23, l__unnamed_nsarray_@PAGEOFF
LBB3_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_4 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x25, [x20, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
LBB3_4:                                 ;   Parent Loop BB3_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB3_6
; %bb.5:                                ;   in Loop: Header=BB3_4 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB3_6:                                 ;   in Loop: Header=BB3_4 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x27, lsl #3]
	bl	_NSSelectorFromString
	mov	x22, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB3_9
; %bb.7:                                ;   in Loop: Header=BB3_4 Depth=2
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB3_28
; %bb.8:                                ;   in Loop: Header=BB3_4 Depth=2
	mov	x0, x22
	bl	_objc_release
LBB3_9:                                 ;   in Loop: Header=BB3_4 Depth=2
	add	x27, x27, #1
	subs	x24, x24, #1
	b.ne	LBB3_4
; %bb.10:                               ;   in Loop: Header=BB3_3 Depth=1
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x23
	mov	x1, x28
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB3_3
LBB3_11:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	b	LBB3_13
LBB3_12:
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh28:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
LBB3_13:
Lloh29:
	adrp	x0, l__unnamed_cfstring_.19@PAGE
Lloh30:
	add	x0, x0, l__unnamed_cfstring_.19@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	add	x2, sp, #32
	add	x3, sp, #160
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x1, x28
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB3_27
; %bb.14:
	mov	x24, x0
	stp	x21, x28, [sp, #8]              ; 16-byte Folded Spill
	mov	x22, #0                         ; =0x0
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
	mov	x21, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGE
LBB3_15:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_16 Depth 2
	mov	x28, #0                         ; =0x0
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh34:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
LBB3_16:                                ;   Parent Loop BB3_15 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB3_18
; %bb.17:                               ;   in Loop: Header=BB3_16 Depth=2
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB3_18:                                ;   in Loop: Header=BB3_16 Depth=2
	ldr	x8, [sp, #40]
	ldr	x26, [x8, x28, lsl #3]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB3_24
; %bb.19:                               ;   in Loop: Header=BB3_16 Depth=2
	cbz	x23, LBB3_21
; %bb.20:                               ;   in Loop: Header=BB3_16 Depth=2
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_isKindOfClass
	tst	w0, #0x1
	mov	w8, #2                          ; =0x2
	csel	x20, x8, xzr, ne
	b	LBB3_22
LBB3_21:                                ;   in Loop: Header=BB3_16 Depth=2
	mov	x20, #0                         ; =0x0
LBB3_22:                                ;   in Loop: Header=BB3_16 Depth=2
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	cmp	x0, #0
	cinc	x20, x20, eq
	cmp	x20, x21
	b.le	LBB3_24
; %bb.23:                               ;   in Loop: Header=BB3_16 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x26, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x26
	mov	x21, x20
LBB3_24:                                ;   in Loop: Header=BB3_16 Depth=2
	add	x28, x28, #1
	subs	x24, x24, #1
	b.ne	LBB3_16
; %bb.25:                               ;   in Loop: Header=BB3_15 Depth=1
	add	x2, sp, #32
	add	x3, sp, #160
	ldp	x1, x0, [sp, #16]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB3_15
; %bb.26:
	ldr	x21, [sp, #8]                   ; 8-byte Folded Reload
	b	LBB3_28
LBB3_27:
	mov	x22, #0                         ; =0x0
LBB3_28:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh35:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh36:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh37:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB3_30
; %bb.29:
	mov	x0, x22
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp41
	brk	#0xc471
Ltmp41:
	b	_objc_autoreleaseReturnValue
LBB3_30:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdrGotLdr	Lloh12, Lloh13, Lloh14
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdrGotLdr	Lloh35, Lloh36, Lloh37
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow followsSceneRotation]
"+[MWPassthroughWindow followsSceneRotation]": ; @"\01+[MWPassthroughWindow followsSceneRotation]"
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
Lloh38:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh39:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	cmp	x20, #1
	b.ne	LBB4_2
; %bb.1:
	mov	w21, #1                         ; =0x1
	b	LBB4_9
LBB4_2:
Lloh44:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGE
Lloh45:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGEOFF]
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh49:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB4_5
; %bb.3:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh50:
	adrp	x0, l__unnamed_cfstring_.31@PAGE
Lloh51:
	add	x0, x0, l__unnamed_cfstring_.31@PAGEOFF
	bl	_NSSelectorFromString
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB4_6
; %bb.4:
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #1
	cset	w21, hi
	b	LBB4_7
LBB4_5:
	mov	w21, #0                         ; =0x0
	b	LBB4_8
LBB4_6:
	mov	w21, #0                         ; =0x0
LBB4_7:
	mov	x0, x20
	bl	_objc_release
LBB4_8:
	mov	x0, x19
	bl	_objc_release
LBB4_9:
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdrp	Lloh38, Lloh40
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdrp	Lloh44, Lloh46
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow systemInterfaceOrientation]
"+[MWPassthroughWindow systemInterfaceOrientation]": ; @"\01+[MWPassthroughWindow systemInterfaceOrientation]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	mov	x21, x0
Lloh56:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGE
Lloh57:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.4@PAGEOFF]
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	mov	x20, x0
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.35@PAGE
Lloh61:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.35@PAGEOFF]
Ltmp2:
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp3:
; %bb.2:
	tbz	w0, #0, LBB5_5
; %bb.3:
Ltmp4:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
Ltmp5:
; %bb.4:
	mov	x19, x0
	sub	x8, x0, #5
	cmn	x8, #5
	b.ls	LBB5_6
	b	LBB5_12
LBB5_5:
	mov	x19, #0                         ; =0x0
LBB5_6:
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh63:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Ltmp7:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp8:
; %bb.7:
	mov	x21, x0
	cbz	x0, LBB5_10
; %bb.8:
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp9:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp10:
; %bb.9:
	mov	x19, x0
	b	LBB5_11
LBB5_10:
	mov	w19, #1                         ; =0x1
LBB5_11:
	mov	x0, x21
	bl	_objc_release
LBB5_12:
	mov	x0, x20
	bl	_objc_release
LBB5_13:
	sub	x8, x19, #1
	cmp	x8, #4
	csinc	x0, x19, xzr, lo
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB5_14:
Ltmp11:
	b	LBB5_16
LBB5_15:
Ltmp6:
	mov	x19, #0                         ; =0x0
LBB5_16:
	cmp	w1, #1
	b.ne	LBB5_18
; %bb.17:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_13
LBB5_18:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdrp	Lloh56, Lloh58
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh64, Lloh65
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp5-Ltmp0                    ;   Call between Ltmp0 and Ltmp5
	.uleb128 Ltmp6-Lfunc_begin0             ;     jumps to Ltmp6
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp10-Ltmp7                   ;   Call between Ltmp7 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp10              ;   Call between Ltmp10 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp42:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp42
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow contentHolder]
"+[MWPassthroughWindow contentHolder]": ; @"\01+[MWPassthroughWindow contentHolder]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB6_3
; %bb.1:
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh69:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB6_4
; %bb.2:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	b	LBB6_5
LBB6_3:
	mov	x20, #0                         ; =0x0
	b	LBB6_9
LBB6_4:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
LBB6_5:
	mov	x0, x22
	bl	_objc_release
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x8, x0
	mov	x0, x21
	cbz	w8, LBB6_8
; %bb.6:
	adrp	x23, __holder@PAGE
	ldr	x0, [x23, __holder@PAGEOFF]
	cbnz	x0, LBB6_8
; %bb.7:
Lloh74:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.48@PAGE
Lloh75:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.48@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh77:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh79:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	ldr	x8, [x23, __holder@PAGEOFF]
	str	x0, [x23, __holder@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh80:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.53@PAGE
Lloh81:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.53@PAGEOFF]
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh83:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x23, __holder@PAGEOFF]
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x2, [x23, __holder@PAGEOFF]
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x0, [x23, __holder@PAGEOFF]
LBB6_8:
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB6_9:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp43
	brk	#0xc471
Ltmp43:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpAdrp	Lloh80, Lloh82
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function +[MWPassthroughWindow layoutContentHolder]
lCPI7_0:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI7_1:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI7_2:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"+[MWPassthroughWindow layoutContentHolder]": ; @"\01+[MWPassthroughWindow layoutContentHolder]"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #272
	stp	d11, d10, [sp, #144]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
	add	x29, sp, #256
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x22, x0
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, __holder@PAGE
	ldr	x8, [x24, __holder@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.eq	LBB7_33
; %bb.1:
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh93:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp12:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp13:
; %bb.2:
	mov	x20, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp15:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp16:
; %bb.3:
	mov	x21, x0
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh97:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp17:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp18:
; %bb.4:
	tbz	w0, #0, LBB7_6
; %bb.5:
Ltmp19:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp20:
	b	LBB7_7
LBB7_6:
	mov	w0, #1                          ; =0x1
LBB7_7:
	sub	x8, x0, #5
	cmn	x8, #4
	csinc	x23, x0, xzr, hs
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp22:
	mov	x0, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp23:
; %bb.8:
	mov.16b	v8, v2
	fcmp	d2, #0.0
	b.ls	LBB7_32
; %bb.9:
	mov.16b	v9, v3
	fcmp	d3, #0.0
	b.ls	LBB7_32
; %bb.10:
	cmp	x20, #2
	cset	w8, gt
	cmp	x23, #3
	cset	w9, lt
	eor	w8, w8, w9
	cmp	w8, #0
	fcsel	d10, d8, d9, ne
	fcsel	d11, d9, d8, ne
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp25:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp26:
; %bb.11:
	fabd	d2, d2, d10
	fmov	d4, #0.50000000
	fcmp	d2, d4
	fabd	d2, d3, d11
	fccmp	d2, d4, #0, le
	b.le	LBB7_13
LBB7_12:
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Ltmp27:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp28:
	b	LBB7_15
LBB7_13:
	fcmp	d0, #0.0
	b.ne	LBB7_12
; %bb.14:
	fcmp	d1, #0.0
	b.ne	LBB7_12
LBB7_15:
	adrp	x25, _layoutContentHolder.lastSys@PAGE
	ldr	x8, [x25, _layoutContentHolder.lastSys@PAGEOFF]
	adrp	x26, _layoutContentHolder.lastWin@PAGE
	adrp	x27, _layoutContentHolder.lastScreen.0@PAGE
	adrp	x28, _layoutContentHolder.lastScreen.1@PAGE
	cmp	x20, x8
	b.ne	LBB7_19
; %bb.16:
	ldr	x8, [x26, _layoutContentHolder.lastWin@PAGEOFF]
	cmp	x23, x8
	b.ne	LBB7_19
; %bb.17:
	ldr	d0, [x27, _layoutContentHolder.lastScreen.0@PAGEOFF]
	fcmp	d8, d0
	b.ne	LBB7_19
; %bb.18:
	ldr	d0, [x28, _layoutContentHolder.lastScreen.1@PAGEOFF]
	fcmp	d9, d0
	b.eq	LBB7_32
LBB7_19:
	ldr	x0, [x24, __holder@PAGEOFF]
Lloh104:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh105:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #80]
	ldr	q0, [x8, #32]
	str	q0, [sp, #112]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh107:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp29:
	add	x2, sp, #80
	mov	x1, x22
	bl	_objc_msgSend
Ltmp30:
; %bb.20:
	ldr	x0, [x24, __holder@PAGEOFF]
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp31:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp32:
; %bb.21:
	fmov	d1, #0.50000000
	fmul	d0, d10, d1
	fmul	d1, d11, d1
	ldr	x0, [x24, __holder@PAGEOFF]
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp33:
	bl	_objc_msgSend
Ltmp34:
; %bb.22:
Lloh112:
	adrp	x8, lCPI7_0@PAGE
Lloh113:
	ldr	d0, [x8, lCPI7_0@PAGEOFF]
	mov.16b	v1, v0
	cmp	x20, #2
	b.eq	LBB7_26
; %bb.23:
	cmp	x20, #3
	b.ne	LBB7_25
; %bb.24:
Lloh114:
	adrp	x8, lCPI7_1@PAGE
Lloh115:
	ldr	d1, [x8, lCPI7_1@PAGEOFF]
	b	LBB7_26
LBB7_25:
	cmp	x20, #4
Lloh116:
	adrp	x8, lCPI7_2@PAGE
Lloh117:
	ldr	d1, [x8, lCPI7_2@PAGEOFF]
	movi.2d	v2, #0000000000000000
	fcsel	d1, d1, d2, eq
LBB7_26:
	cmp	x23, #2
	b.eq	LBB7_30
; %bb.27:
	cmp	x23, #3
	b.ne	LBB7_29
; %bb.28:
Lloh118:
	adrp	x8, lCPI7_1@PAGE
Lloh119:
	ldr	d0, [x8, lCPI7_1@PAGEOFF]
	b	LBB7_30
LBB7_29:
	cmp	x23, #4
Lloh120:
	adrp	x8, lCPI7_2@PAGE
Lloh121:
	ldr	d0, [x8, lCPI7_2@PAGEOFF]
	movi.2d	v2, #0000000000000000
	fcsel	d0, d0, d2, eq
LBB7_30:
	fsub	d0, d1, d0
	add	x8, sp, #32
	bl	_CGAffineTransformMakeRotation
	ldr	x0, [x24, __holder@PAGEOFF]
	ldp	q0, q1, [sp, #32]
	stp	q0, q1, [sp, #80]
	ldr	q0, [sp, #64]
	str	q0, [sp, #112]
Ltmp35:
	add	x2, sp, #80
	mov	x1, x22
	bl	_objc_msgSend
Ltmp36:
; %bb.31:
	str	x20, [x25, _layoutContentHolder.lastSys@PAGEOFF]
	str	x23, [x26, _layoutContentHolder.lastWin@PAGEOFF]
	str	d8, [x27, _layoutContentHolder.lastScreen.0@PAGEOFF]
	str	d9, [x28, _layoutContentHolder.lastScreen.1@PAGEOFF]
Ltmp37:
	stp	d8, d9, [sp, #16]
	stp	x20, x23, [sp]
Lloh122:
	adrp	x0, l__unnamed_cfstring_.78@PAGE
Lloh123:
	add	x0, x0, l__unnamed_cfstring_.78@PAGEOFF
	bl	_rl_log
Ltmp38:
LBB7_32:
	mov	x0, x21
	bl	_objc_release
LBB7_33:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB7_34:
Ltmp24:
	b	LBB7_38
LBB7_35:
Ltmp14:
	b	LBB7_38
LBB7_36:
Ltmp21:
	b	LBB7_38
LBB7_37:
Ltmp39:
LBB7_38:
	cmp	w1, #1
	b.ne	LBB7_40
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_33
LBB7_40:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdrGot	Lloh104, Lloh105
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdd	Lloh122, Lloh123
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp12-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin1            ;     jumps to Ltmp14
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp20-Ltmp15                  ;   Call between Ltmp15 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin1            ;     jumps to Ltmp21
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp22-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.uleb128 Ltmp24-Lfunc_begin1            ;     jumps to Ltmp24
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp25-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp38-Ltmp25                  ;   Call between Ltmp25 and Ltmp38
	.uleb128 Ltmp39-Lfunc_begin1            ;     jumps to Ltmp39
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp38-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Lfunc_end1-Ltmp38              ;   Call between Ltmp38 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp44:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp44
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow screenBoundsForView:]
"+[MWPassthroughWindow screenBoundsForView:]": ; @"\01+[MWPassthroughWindow screenBoundsForView:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh127:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, LBB8_3
; %bb.1:
Lloh128:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGE
Lloh129:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB8_3
; %bb.2:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB8_4
LBB8_3:
	mov	x0, x22
	bl	_objc_retain
LBB8_4:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGE
Lloh131:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGEOFF]
	cmp	x21, #0
	csel	x0, x8, x21, eq
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh133:
	add	x8, x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF
Lloh134:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh135:
	add	x9, x9, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh137:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow setSharedInstance:]
"+[MWPassthroughWindow setSharedInstance:]": ; @"\01+[MWPassthroughWindow setSharedInstance:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh138:
	adrp	x0, __sharedInstance@PAGE
Lloh139:
	add	x0, x0, __sharedInstance@PAGEOFF
	b	_objc_storeStrong
	.loh AdrpAdd	Lloh138, Lloh139
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow keyboardWindow]
"+[MWPassthroughWindow keyboardWindow]": ; @"\01+[MWPassthroughWindow keyboardWindow]"
	.cfi_startproc
; %bb.0:
Lloh140:
	adrp	x8, __keyboardWindow@PAGE
Lloh141:
	ldr	x0, [x8, __keyboardWindow@PAGEOFF]
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpLdr	Lloh140, Lloh141
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow setKeyboardWindow:]
"+[MWPassthroughWindow setKeyboardWindow:]": ; @"\01+[MWPassthroughWindow setKeyboardWindow:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh142:
	adrp	x0, __keyboardWindow@PAGE
Lloh143:
	add	x0, x0, __keyboardWindow@PAGEOFF
	b	_objc_storeStrong
	.loh AdrpAdd	Lloh142, Lloh143
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow init]
"-[MWPassthroughWindow init]":          ; @"\01-[MWPassthroughWindow init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x0
Lloh144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB12_2
; %bb.1:
Lloh148:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGE
Lloh149:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGEOFF]
	stp	x20, x8, [sp, #16]
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	add	x0, sp, #16
	mov	x2, x19
	bl	_objc_msgSendSuper2
	mov	x20, x0
	b	LBB12_3
LBB12_2:
Lloh152:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGE
Lloh153:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
Lloh158:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGE
Lloh159:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGEOFF]
	stp	x20, x8, [sp]
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB12_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdrp	Lloh144, Lloh146
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdrp	Lloh152, Lloh154
	.loh AdrpLdr	Lloh152, Lloh153
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWPassthroughWindow initWithNoRotation]
lCPI13_0:
	.quad	0x4012d97c7f3321d2              ; double 4.7123889803846897
lCPI13_1:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWPassthroughWindow initWithNoRotation]": ; @"\01-[MWPassthroughWindow initWithNoRotation]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh163:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB13_2
; %bb.1:
Lloh164:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGE
Lloh165:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGEOFF]
	stp	x20, x8, [x29, #-64]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	sub	x0, x29, #64
	mov	x2, x19
	bl	_objc_msgSendSuper2
	mov	x20, x0
	cbnz	x20, LBB13_3
	b	LBB13_8
LBB13_2:
Lloh168:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGE
Lloh169:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.86@PAGEOFF]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
Lloh174:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGE
Lloh175:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGEOFF]
	stp	x20, x8, [x29, #-80]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	sub	x0, x29, #80
	bl	_objc_msgSendSuper2
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB13_8
LBB13_3:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh179:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB13_8
; %bb.4:
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh181:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB13_6
; %bb.5:
	mov	x21, x0
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cmp	x22, #3
Lloh184:
	adrp	x8, lCPI13_0@PAGE
Lloh185:
	ldr	d0, [x8, lCPI13_0@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d0, d1, eq
	cmp	x22, #4
Lloh186:
	adrp	x8, lCPI13_1@PAGE
Lloh187:
	ldr	d1, [x8, lCPI13_1@PAGEOFF]
	fcsel	d0, d1, d0, eq
	b	LBB13_7
LBB13_6:
	movi.2d	v0, #0000000000000000
LBB13_7:
	add	x8, sp, #48
	bl	_CGAffineTransformMakeRotation
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	x2, sp
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
LBB13_8:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdrp	Lloh168, Lloh170
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdrp	Lloh184, Lloh186
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh188, Lloh189
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow hitTest:withEvent:]
"-[MWPassthroughWindow hitTest:withEvent:]": ; @"\01-[MWPassthroughWindow hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh194:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGE
Lloh195:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_.89@PAGEOFF]
	stp	x0, x8, [sp]
Lloh196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh197:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, x19
	csel	x19, xzr, x0, eq
	mov	x0, x19
	bl	_objc_retainAutoreleaseReturnValue
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow setOrientationTracking:]
"-[MWPassthroughWindow setOrientationTracking:]": ; @"\01-[MWPassthroughWindow setOrientationTracking:]"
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
	tbz	w2, #0, LBB15_4
; %bb.1:
Lloh198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh199:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	eor	w21, w0, #0x1
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	w0, w21
	b.eq	LBB15_8
; %bb.2:
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w20, #0, LBB15_6
; %bb.3:
Lloh206:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh207:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh212:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh213:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh217:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
Lloh218:
	adrp	x8, _UIDeviceOrientationDidChangeNotification@GOTPAGE
Lloh219:
	ldr	x8, [x8, _UIDeviceOrientationDidChangeNotification@GOTPAGEOFF]
Lloh220:
	ldr	x4, [x8]
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x2, x19
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
	b	LBB15_7
LBB15_4:
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	w0, LBB15_8
; %bb.5:
Lloh225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh226:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
LBB15_6:
Lloh227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh228:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh231:
	adrp	x8, _UIDeviceOrientationDidChangeNotification@GOTPAGE
Lloh232:
	ldr	x8, [x8, _UIDeviceOrientationDidChangeNotification@GOTPAGEOFF]
Lloh233:
	ldr	x3, [x8]
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x2, x19
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh236:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh237:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	bl	_objc_msgSend
LBB15_7:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp45
	brk	#0xc471
Ltmp45:
	b	_objc_release
LBB15_8:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpAdrp	Lloh198, Lloh200
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdrGotLdr	Lloh218, Lloh219, Lloh220
	.loh AdrpAdrp	Lloh216, Lloh218
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpAdrp	Lloh212, Lloh214
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpAdrp	Lloh206, Lloh208
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdrp	Lloh236, Lloh238
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdrGotLdr	Lloh231, Lloh232, Lloh233
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpAdrp	Lloh227, Lloh229
	.loh AdrpLdr	Lloh227, Lloh228
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWPassthroughWindow deviceOrientationDidChange:]
lCPI16_0:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
lCPI16_1:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI16_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI16_3:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWPassthroughWindow deviceOrientationDidChange:]": ; @"\01-[MWPassthroughWindow deviceOrientationDidChange:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB16_10
; %bb.1:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB16_10
; %bb.2:
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh247:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh249:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #1
	b.eq	LBB16_7
; %bb.3:
	cmp	x0, #4
	b.eq	LBB16_6
; %bb.4:
	cmp	x0, #3
	b.ne	LBB16_9
; %bb.5:
Lloh250:
	adrp	x8, lCPI16_1@PAGE
Lloh251:
	ldr	d0, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_8
LBB16_6:
Lloh252:
	adrp	x8, lCPI16_0@PAGE
Lloh253:
	ldr	d0, [x8, lCPI16_0@PAGEOFF]
	b	LBB16_8
LBB16_7:
	movi.2d	v0, #0000000000000000
LBB16_8:
Lloh254:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh255:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh256:
	adrp	x9, lCPI16_2@PAGE
Lloh257:
	ldr	d1, [x9, lCPI16_2@PAGEOFF]
	str	d1, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___50-[MWPassthroughWindow deviceOrientationDidChange:]_block_invoke"@PAGE
	add	x16, x16, "___50-[MWPassthroughWindow deviceOrientationDidChange:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh258:
	adrp	x8, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGE
Lloh259:
	add	x8, x8, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
	str	d0, [sp, #40]
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh261:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
Lloh262:
	adrp	x8, lCPI16_3@PAGE
Lloh263:
	ldr	d0, [x8, lCPI16_3@PAGEOFF]
	movi.2d	v1, #0000000000000000
	mov	x3, sp
	mov	x2, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
LBB16_9:
	mov	x0, x21
	bl	_objc_release
LBB16_10:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpAdrp	Lloh260, Lloh262
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __50-[MWPassthroughWindow deviceOrientationDidChange:]_block_invoke
"___50-[MWPassthroughWindow deviceOrientationDidChange:]_block_invoke": ; @"__50-[MWPassthroughWindow deviceOrientationDidChange:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	d0, [x0, #40]
	add	x8, sp, #48
	bl	_CGAffineTransformMakeRotation
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	x2, sp
	bl	_objc_msgSend
Lloh266:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh267:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh269:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdrp	Lloh266, Lloh268
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh264, Lloh265
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s ; -- Begin function __copy_helper_block_e8_32s
	.globl	___copy_helper_block_e8_32s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s
	.p2align	2
___copy_helper_block_e8_32s:            ; @__copy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s ; -- Begin function __destroy_helper_block_e8_32s
	.globl	___destroy_helper_block_e8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s
	.p2align	2
___destroy_helper_block_e8_32s:         ; @__destroy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow isWindowed:]
"+[MWPassthroughWindow isWindowed:]":   ; @"\01+[MWPassthroughWindow isWindowed:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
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
	mov	x0, x2
Lloh272:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh273:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh274:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB20_12
; %bb.1:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
Lloh275:
	adrp	x8, __windowedIDs@PAGE
Lloh276:
	ldr	x0, [x8, __windowedIDs@PAGEOFF]
	bl	_objc_retain
	mov	x20, x0
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh278:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB20_9
; %bb.2:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.120@PAGE
LBB20_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_4 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x23, [x25, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
LBB20_4:                                ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB20_6
; %bb.5:                                ;   in Loop: Header=BB20_4 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB20_6:                                ;   in Loop: Header=BB20_4 Depth=2
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB20_10
; %bb.7:                                ;   in Loop: Header=BB20_4 Depth=2
	add	x26, x26, #1
	subs	x22, x22, #1
	b.ne	LBB20_4
; %bb.8:                                ;   in Loop: Header=BB20_3 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB20_3
LBB20_9:
	mov	w21, #0                         ; =0x0
	b	LBB20_11
LBB20_10:
	mov	w21, #1                         ; =0x1
LBB20_11:
	mov	x0, x20
	bl	_objc_release
	b	LBB20_13
LBB20_12:
	mov	w21, #0                         ; =0x0
LBB20_13:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh279:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh280:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh281:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_15
; %bb.14:
	mov	x0, x21
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
LBB20_15:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh272, Lloh273, Lloh274
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpLdrGotLdr	Lloh279, Lloh280, Lloh281
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow addWindowedId:]
"+[MWPassthroughWindow addWindowedId:]": ; @"\01+[MWPassthroughWindow addWindowedId:]"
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB21_3
; %bb.1:
	adrp	x20, __windowedIDs@PAGE
	ldr	x0, [x20, __windowedIDs@PAGEOFF]
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh283:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB21_3
; %bb.2:
	ldr	x0, [x20, __windowedIDs@PAGEOFF]
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB21_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp46
	brk	#0xc471
Ltmp46:
	b	_objc_release
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow removeWindowedId:]
"+[MWPassthroughWindow removeWindowedId:]": ; @"\01+[MWPassthroughWindow removeWindowedId:]"
	.cfi_startproc
; %bb.0:
	cbz	x2, LBB22_2
; %bb.1:
Lloh286:
	adrp	x8, __windowedIDs@PAGE
Lloh287:
	ldr	x0, [x8, __windowedIDs@PAGEOFF]
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh289:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
	b	_objc_msgSend
LBB22_2:
	ret
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdrp	Lloh286, Lloh288
	.loh AdrpLdr	Lloh286, Lloh287
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWPassthroughWindow notifyUpdateLayers]
"+[MWPassthroughWindow notifyUpdateLayers]": ; @"\01+[MWPassthroughWindow notifyUpdateLayers]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #240]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #256]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #272]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #288]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #304]            ; 16-byte Folded Spill
	add	x29, sp, #304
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
	mov	x20, x0
Lloh290:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh291:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh292:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh294:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB23_11
; %bb.1:
Lloh295:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh296:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
Lloh297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh298:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh300:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh302:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB23_10
; %bb.2:
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x27, _OBJC_SELECTOR_REFERENCES_.135@PAGE
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
LBB23_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB23_4 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x24, [x27, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
LBB23_4:                                ;   Parent Loop BB23_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB23_6
; %bb.5:                                ;   in Loop: Header=BB23_4 Depth=2
	mov	x0, x21
	bl	_objc_enumerationMutation
LBB23_6:                                ;   in Loop: Header=BB23_4 Depth=2
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB23_8
; %bb.7:                                ;   in Loop: Header=BB23_4 Depth=2
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
LBB23_8:                                ;   in Loop: Header=BB23_4 Depth=2
	add	x20, x20, #1
	subs	x23, x23, #1
	b.ne	LBB23_4
; %bb.9:                                ;   in Loop: Header=BB23_3 Depth=1
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB23_3
LBB23_10:
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
LBB23_11:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh303:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh304:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh305:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB23_13
; %bb.12:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB23_13:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpLdrGotLdr	Lloh290, Lloh291, Lloh292
	.loh AdrpLdr	Lloh301, Lloh302
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpLdr	Lloh297, Lloh298
	.loh AdrpLdr	Lloh295, Lloh296
	.loh AdrpLdrGotLdr	Lloh303, Lloh304, Lloh305
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow initOrientation]
"-[MWPassthroughWindow initOrientation]": ; @"\01-[MWPassthroughWindow initOrientation]"
	.cfi_startproc
; %bb.0:
Lloh306:
	adrp	x8, _OBJC_IVAR_$_MWPassthroughWindow._initOrientation@PAGE
Lloh307:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWPassthroughWindow._initOrientation@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh306, Lloh307
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow setInitOrientation:]
"-[MWPassthroughWindow setInitOrientation:]": ; @"\01-[MWPassthroughWindow setInitOrientation:]"
	.cfi_startproc
; %bb.0:
Lloh308:
	adrp	x8, _OBJC_IVAR_$_MWPassthroughWindow._initOrientation@PAGE
Lloh309:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWPassthroughWindow._initOrientation@PAGEOFF]
	add	x8, x0, x8
	str	x2, [x8]
	ret
	.loh AdrpLdr	Lloh308, Lloh309
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow trackingOrientation]
"-[MWPassthroughWindow trackingOrientation]": ; @"\01-[MWPassthroughWindow trackingOrientation]"
	.cfi_startproc
; %bb.0:
Lloh310:
	adrp	x8, _OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation@PAGE
Lloh311:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh310, Lloh311
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWPassthroughWindow setTrackingOrientation:]
"-[MWPassthroughWindow setTrackingOrientation:]": ; @"\01-[MWPassthroughWindow setTrackingOrientation:]"
	.cfi_startproc
; %bb.0:
Lloh312:
	adrp	x8, _OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation@PAGE
Lloh313:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh312, Lloh313
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,__sharedInstance,8,3 ; @_sharedInstance
.zerofill __DATA,__bss,__windowedIDs,8,3 ; @_windowedIDs
.zerofill __DATA,__bss,__keyboardWindow,8,3 ; @_keyboardWindow
.zerofill __DATA,__bss,__holder,8,3     ; @_holder
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_MWPassthroughView ; @"OBJC_CLASS_$_MWPassthroughView"
	.p2align	3, 0x0
_OBJC_CLASS_$_MWPassthroughView:
	.quad	_OBJC_METACLASS_$_MWPassthroughView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_MWPassthroughView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_MWPassthroughView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"hitTest:withEvent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"MWPassthroughView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_MWPassthroughView"
__OBJC_METACLASS_RO_$_MWPassthroughView:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_MWPassthroughView ; @"OBJC_METACLASS_$_MWPassthroughView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_MWPassthroughView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_MWPassthroughView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@40@0:8{CGPoint=dd}16@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_MWPassthroughView"
__OBJC_$_INSTANCE_METHODS_MWPassthroughView:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWPassthroughView hitTest:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_MWPassthroughView"
__OBJC_CLASS_RO_$_MWPassthroughView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_MWPassthroughView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_MWPassthroughWindow ; @"OBJC_CLASS_$_MWPassthroughWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_MWPassthroughWindow:
	.quad	_OBJC_METACLASS_$_MWPassthroughWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_MWPassthroughWindow@AUTH(da,25080,addr)

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.3
_OBJC_SELECTOR_REFERENCES_.3:
	.quad	l_OBJC_METH_VAR_NAME_.2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.4"
_OBJC_CLASSLIST_REFERENCES_$_.4:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"windowSceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_
	.quad	l__unnamed_cfstring_.11

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.16"
_OBJC_CLASSLIST_REFERENCES_$_.16:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.24"
_OBJC_CLASSLIST_REFERENCES_$_.24:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"userInterfaceIdiom"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"connectedWindowScenes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.31
l__unnamed_cfstring_.31:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.30
	.quad	21                              ; 0x15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.32:               ; @OBJC_METH_VAR_NAME_.32
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.33
_OBJC_SELECTOR_REFERENCES_.33:
	.quad	l_OBJC_METH_VAR_NAME_.32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.34:               ; @OBJC_METH_VAR_NAME_.34
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.35
_OBJC_SELECTOR_REFERENCES_.35:
	.quad	l_OBJC_METH_VAR_NAME_.34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"rootViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.48"
_OBJC_CLASSLIST_REFERENCES_$_.48:
	.quad	_OBJC_CLASS_$_MWPassthroughView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.53"
_OBJC_CLASSLIST_REFERENCES_$_.53:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"layoutContentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"systemInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

.zerofill __DATA,__bss,_layoutContentHolder.lastSys,8,3 ; @layoutContentHolder.lastSys
.zerofill __DATA,__bss,_layoutContentHolder.lastWin,8,3 ; @layoutContentHolder.lastWin
.zerofill __DATA,__bss,_layoutContentHolder.lastScreen.0,8,3 ; @layoutContentHolder.lastScreen.0
.zerofill __DATA,__bss,_layoutContentHolder.lastScreen.1,8,3 ; @layoutContentHolder.lastScreen.1
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"[MilkyWayReborn] content holder: system orientation %ld, window orientation %ld, screen %.0fx%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	97                              ; 0x61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.83"
_OBJC_CLASSLIST_REFERENCES_$_.83:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.86"
_OBJC_CLASSLIST_REFERENCES_$_.86:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_.89"
l_OBJC_CLASSLIST_SUP_REFS_$_.89:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"trackingOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"setTrackingOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.98"
_OBJC_CLASSLIST_REFERENCES_$_.98:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.99:               ; @OBJC_METH_VAR_NAME_.99
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.100
_OBJC_SELECTOR_REFERENCES_.100:
	.quad	l_OBJC_METH_VAR_NAME_.99

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"deviceOrientationDidChange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.102
_OBJC_SELECTOR_REFERENCES_.102:
	.quad	l_OBJC_METH_VAR_NAME_.101

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"removeObserver:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"endGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"object"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.115"
_OBJC_CLASSLIST_REFERENCES_$_.115:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_48_e8_32s_e5_v8?0l" ; @"__block_descriptor_48_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_48_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_48_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.116
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.126
_OBJC_SELECTOR_REFERENCES_.126:
	.quad	l_OBJC_METH_VAR_NAME_.125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"contentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.133"
_OBJC_CLASSLIST_REFERENCES_$_.133:
	.quad	_OBJC_CLASS_$_MWWindowView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"updateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.private_extern	_OBJC_IVAR_$_MWPassthroughWindow._initOrientation ; @"OBJC_IVAR_$_MWPassthroughWindow._initOrientation"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWPassthroughWindow._initOrientation
	.p2align	2, 0x0
_OBJC_IVAR_$_MWPassthroughWindow._initOrientation:
	.long	16                              ; 0x10

	.private_extern	_OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation ; @"OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation"
	.globl	_OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation
	.p2align	2, 0x0
_OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.136:                 ; @OBJC_CLASS_NAME_.136
	.asciz	"MWPassthroughWindow"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.137:              ; @OBJC_METH_VAR_NAME_.137
	.asciz	"initialize"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.138:              ; @OBJC_METH_VAR_TYPE_.138
	.asciz	"v16@0:8"

l_OBJC_METH_VAR_TYPE_.139:              ; @OBJC_METH_VAR_TYPE_.139
	.asciz	"@16@0:8"

l_OBJC_METH_VAR_TYPE_.140:              ; @OBJC_METH_VAR_TYPE_.140
	.asciz	"B16@0:8"

l_OBJC_METH_VAR_TYPE_.141:              ; @OBJC_METH_VAR_TYPE_.141
	.asciz	"q16@0:8"

l_OBJC_METH_VAR_TYPE_.142:              ; @OBJC_METH_VAR_TYPE_.142
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.143:              ; @OBJC_METH_VAR_NAME_.143
	.asciz	"setSharedInstance:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.144:              ; @OBJC_METH_VAR_TYPE_.144
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.145:              ; @OBJC_METH_VAR_NAME_.145
	.asciz	"keyboardWindow"

l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"setKeyboardWindow:"

l_OBJC_METH_VAR_NAME_.147:              ; @OBJC_METH_VAR_NAME_.147
	.asciz	"isWindowed:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.148:              ; @OBJC_METH_VAR_TYPE_.148
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"addWindowedId:"

l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"removeWindowedId:"

l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"notifyUpdateLayers"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_CLASS_METHODS_MWPassthroughWindow"
__OBJC_$_CLASS_METHODS_MWPassthroughWindow:
	.long	24                              ; 0x18
	.long	15                              ; 0xf
	.quad	l_OBJC_METH_VAR_NAME_.137
	.quad	l_OBJC_METH_VAR_TYPE_.138
	.quad	"+[MWPassthroughWindow initialize]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.40
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"+[MWPassthroughWindow sharedInstance]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.36
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"+[MWPassthroughWindow activeWindowScene]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.46
	.quad	l_OBJC_METH_VAR_TYPE_.140
	.quad	"+[MWPassthroughWindow followsSceneRotation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.62
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"+[MWPassthroughWindow systemInterfaceOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.127
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"+[MWPassthroughWindow contentHolder]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.60
	.quad	l_OBJC_METH_VAR_TYPE_.138
	.quad	"+[MWPassthroughWindow layoutContentHolder]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.64
	.quad	l_OBJC_METH_VAR_TYPE_.142
	.quad	"+[MWPassthroughWindow screenBoundsForView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.143
	.quad	l_OBJC_METH_VAR_TYPE_.144
	.quad	"+[MWPassthroughWindow setSharedInstance:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.145
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"+[MWPassthroughWindow keyboardWindow]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.144
	.quad	"+[MWPassthroughWindow setKeyboardWindow:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.147
	.quad	l_OBJC_METH_VAR_TYPE_.148
	.quad	"+[MWPassthroughWindow isWindowed:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.149
	.quad	l_OBJC_METH_VAR_TYPE_.144
	.quad	"+[MWPassthroughWindow addWindowedId:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.150
	.quad	l_OBJC_METH_VAR_TYPE_.144
	.quad	"+[MWPassthroughWindow removeWindowedId:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.151
	.quad	l_OBJC_METH_VAR_TYPE_.138
	.quad	"+[MWPassthroughWindow notifyUpdateLayers]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_MWPassthroughWindow"
__OBJC_METACLASS_RO_$_MWPassthroughWindow:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.136
	.quad	__OBJC_$_CLASS_METHODS_MWPassthroughWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_MWPassthroughWindow ; @"OBJC_METACLASS_$_MWPassthroughWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_MWPassthroughWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_MWPassthroughWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"init"

l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"initWithNoRotation"

l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"setOrientationTracking:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.156:              ; @OBJC_METH_VAR_TYPE_.156
	.asciz	"v20@0:8B16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"initOrientation"

l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"setInitOrientation:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.159:              ; @OBJC_METH_VAR_TYPE_.159
	.asciz	"v24@0:8q16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_MWPassthroughWindow"
__OBJC_$_INSTANCE_METHODS_MWPassthroughWindow:
	.long	24                              ; 0x18
	.long	9                               ; 0x9
	.quad	l_OBJC_METH_VAR_NAME_.153
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"-[MWPassthroughWindow init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.154
	.quad	l_OBJC_METH_VAR_TYPE_.139
	.quad	"-[MWPassthroughWindow initWithNoRotation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWPassthroughWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.155
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.quad	"-[MWPassthroughWindow setOrientationTracking:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.101
	.quad	l_OBJC_METH_VAR_TYPE_.144
	.quad	"-[MWPassthroughWindow deviceOrientationDidChange:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.157
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"-[MWPassthroughWindow initOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.158
	.quad	l_OBJC_METH_VAR_TYPE_.159
	.quad	"-[MWPassthroughWindow setInitOrientation:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.92
	.quad	l_OBJC_METH_VAR_TYPE_.140
	.quad	"-[MWPassthroughWindow trackingOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.94
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.quad	"-[MWPassthroughWindow setTrackingOrientation:]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"_trackingOrientation"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.161:              ; @OBJC_METH_VAR_TYPE_.161
	.asciz	"B"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"_initOrientation"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.163:              ; @OBJC_METH_VAR_TYPE_.163
	.asciz	"q"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_MWPassthroughWindow"
__OBJC_$_INSTANCE_VARIABLES_MWPassthroughWindow:
	.long	32                              ; 0x20
	.long	2                               ; 0x2
	.quad	_OBJC_IVAR_$_MWPassthroughWindow._trackingOrientation
	.quad	l_OBJC_METH_VAR_NAME_.160
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWPassthroughWindow._initOrientation
	.quad	l_OBJC_METH_VAR_NAME_.162
	.quad	l_OBJC_METH_VAR_TYPE_.163
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"initOrientation"

l_OBJC_PROP_NAME_ATTR_.164:             ; @OBJC_PROP_NAME_ATTR_.164
	.asciz	"Tq,N,V_initOrientation"

l_OBJC_PROP_NAME_ATTR_.165:             ; @OBJC_PROP_NAME_ATTR_.165
	.asciz	"trackingOrientation"

l_OBJC_PROP_NAME_ATTR_.166:             ; @OBJC_PROP_NAME_ATTR_.166
	.asciz	"TB,N,V_trackingOrientation"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_MWPassthroughWindow"
__OBJC_$_PROP_LIST_MWPassthroughWindow:
	.long	16                              ; 0x10
	.long	2                               ; 0x2
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.164
	.quad	l_OBJC_PROP_NAME_ATTR_.165
	.quad	l_OBJC_PROP_NAME_ATTR_.166

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_MWPassthroughWindow"
__OBJC_CLASS_RO_$_MWPassthroughWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	24                              ; 0x18
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.136
	.quad	__OBJC_$_INSTANCE_METHODS_MWPassthroughWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_MWPassthroughWindow
	.quad	0
	.quad	__OBJC_$_PROP_LIST_MWPassthroughWindow

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_MWPassthroughView
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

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
l_rl_cn_0:
	.asciz	"MWPassthroughView"
l_rl_sn_0:
	.asciz	"UIView"
l_rl_cn_1:
	.asciz	"MWPassthroughWindow"
l_rl_sn_1:
	.asciz	"UIWindow"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_MWPassthroughView
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_MWPassthroughWindow
.subsections_via_symbols
