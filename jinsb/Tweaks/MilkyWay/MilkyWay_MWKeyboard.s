	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_keyboard_scene_view         ; -- Begin function mw_keyboard_scene_view
	.p2align	2
_mw_keyboard_scene_view:                ; @mw_keyboard_scene_view
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #336]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #352]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #368]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #384]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #400]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #416]            ; 16-byte Folded Spill
	add	x29, sp, #416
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
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov.16b	v8, v1
	mov.16b	v9, v0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
Ltmp0:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_mw_scene_manager
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	mov	x19, x0
Lloh3:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh4:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2:
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp3:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh6:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp4:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp5:
; %bb.3:
	str	x20, [sp, #32]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB0_12
; %bb.4:
Ltmp7:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp8:
; %bb.5:
	mov	x20, x0
	cbz	x0, LBB0_13
; %bb.6:
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp9:
	mov	x0, x20
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	w2, #1                          ; =0x1
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp10:
; %bb.7:
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp11:
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp12:
; %bb.8:
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp14:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp15:
; %bb.9:
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh14:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp17:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp18:
; %bb.10:
	tbz	w0, #0, LBB0_14
; %bb.11:
Ltmp19:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp20:
	b	LBB0_15
LBB0_12:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_59
LBB0_13:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_58
LBB0_14:
	str	xzr, [sp, #8]                   ; 8-byte Folded Spill
LBB0_15:
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	cbz	x8, LBB0_55
; %bb.16:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x9, [sp, #8]                    ; 8-byte Folded Reload
	cbz	x9, LBB0_19
; %bb.17:
	cmp	x9, x8
	b.eq	LBB0_19
; %bb.18:
	stp	x8, x9, [sp, #160]
	add	x2, sp, #160
	mov	w3, #2                          ; =0x2
	b	LBB0_20
LBB0_19:
	str	x8, [sp, #152]
	add	x2, sp, #152
	mov	w3, #1                          ; =0x1
LBB0_20:
Lloh15:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh16:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh18:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
Ltmp21:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp22:
; %bb.21:
	mov	x19, x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp23:
	add	x2, sp, #80
	add	x3, sp, #176
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp24:
; %bb.22:
	mov	x27, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	cbz	x0, LBB0_50
; %bb.23:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #64]              ; 16-byte Folded Spill
LBB0_24:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_25 Depth 2
	mov	x25, #0                         ; =0x0
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh22:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh24:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh26:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh28:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh30:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh32:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
LBB0_25:                                ;   Parent Loop BB0_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB0_27
; %bb.26:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp26:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp27:
LBB0_27:                                ;   in Loop: Header=BB0_25 Depth=2
	ldr	x8, [sp, #88]
	ldr	x26, [x8, x25, lsl #3]
Ltmp28:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x26
	mov	x1, x21
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp29:
; %bb.28:                               ;   in Loop: Header=BB0_25 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x26, x0
Ltmp31:
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp32:
; %bb.29:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_31
; %bb.30:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp33:
	mov	x0, x26
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp34:
LBB0_31:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp35:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp36:
; %bb.32:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_34
; %bb.33:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp37:
	mov	x0, x26
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp38:
LBB0_34:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp39:
	mov	x0, x26
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp40:
; %bb.35:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_37
; %bb.36:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp41:
	mov	x0, x26
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp42:
LBB0_37:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp43:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp44:
; %bb.38:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_40
; %bb.39:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp45:
	mov	x0, x26
	mov	x1, x23
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp46:
LBB0_40:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp47:
	mov	x0, x26
	mov	x1, x28
	bl	_objc_opt_respondsToSelector
Ltmp48:
; %bb.41:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp49:
	mov	x0, x26
	mov	x1, x28
	mov	w2, #4                          ; =0x4
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp50:
LBB0_43:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp51:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp52:
; %bb.44:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_46
; %bb.45:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp53:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_msgSend
Ltmp54:
LBB0_46:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp56:
	mov	x0, x26
	bl	_objc_release
Ltmp57:
; %bb.47:                               ;   in Loop: Header=BB0_25 Depth=2
	add	x25, x25, #1
	subs	x27, x27, #1
	b.ne	LBB0_25
; %bb.48:                               ;   in Loop: Header=BB0_24 Depth=1
Ltmp58:
	add	x2, sp, #80
	add	x3, sp, #176
	ldp	x1, x19, [sp, #56]              ; 16-byte Folded Reload
	mov	x0, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp59:
; %bb.49:                               ;   in Loop: Header=BB0_24 Depth=1
	mov	x27, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	cbnz	x0, LBB0_24
	b	LBB0_51
LBB0_50:
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
LBB0_51:
Ltmp61:
	mov	x0, x19
	bl	_objc_release
Ltmp62:
; %bb.52:
Ltmp63:
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	mov	x0, x19
	mov	x1, x28
	mov	w2, #4                          ; =0x4
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp64:
; %bb.53:
Ltmp73:
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp74:
; %bb.54:
	ldp	x9, x8, [sp, #16]               ; 16-byte Folded Reload
	str	x9, [x8]
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_retain
LBB0_55:
Ltmp75:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp76:
; %bb.56:
Ltmp77:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp78:
; %bb.57:
	ldr	x20, [sp, #16]                  ; 8-byte Folded Reload
LBB0_58:
Ltmp79:
	mov	x0, x20
	bl	_objc_release
Ltmp80:
LBB0_59:
Ltmp81:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp82:
LBB0_60:
Ltmp83:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp84:
; %bb.61:
	ldur	x8, [x29, #-112]
Lloh33:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh34:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh35:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_63
; %bb.62:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #416]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #400]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #384]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #368]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #352]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #336]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #320]              ; 16-byte Folded Reload
	add	sp, sp, #432
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp295
	brk	#0xc471
Ltmp295:
	b	_objc_autoreleaseReturnValue
LBB0_63:
	bl	___stack_chk_fail
LBB0_64:
Ltmp16:
	b	LBB0_72
LBB0_65:
Ltmp25:
	b	LBB0_72
LBB0_66:
Ltmp65:
	b	LBB0_72
LBB0_67:
Ltmp13:
	b	LBB0_72
LBB0_68:
Ltmp6:
	b	LBB0_72
LBB0_69:
Ltmp60:
	b	LBB0_72
LBB0_70:
Ltmp30:
	b	LBB0_72
LBB0_71:
Ltmp55:
LBB0_72:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB0_79
; %bb.73:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp66:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp67:
; %bb.74:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp68:
	str	x0, [sp]
Lloh36:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh37:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp69:
; %bb.75:
Ltmp71:
	mov	x0, x19
	bl	_objc_release
Ltmp72:
; %bb.76:
	bl	_objc_end_catch
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_60
LBB0_77:
Ltmp70:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB0_79
LBB0_78:
Ltmp85:
	mov	x19, x0
LBB0_79:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdrp	Lloh29, Lloh31
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh27, Lloh29
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpAdrp	Lloh25, Lloh27
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdrp	Lloh23, Lloh25
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdrp	Lloh21, Lloh23
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdrGotLdr	Lloh33, Lloh34, Lloh35
	.loh AdrpAdd	Lloh36, Lloh37
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp3-Ltmp0                    ;   Call between Ltmp0 and Ltmp3
	.uleb128 Ltmp6-Lfunc_begin0             ;     jumps to Ltmp6
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp5-Ltmp4                    ;   Call between Ltmp4 and Ltmp5
	.uleb128 Ltmp6-Lfunc_begin0             ;     jumps to Ltmp6
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp12-Ltmp7                   ;   Call between Ltmp7 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin0            ;     jumps to Ltmp13
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp20-Ltmp17                  ;   Call between Ltmp17 and Ltmp20
	.uleb128 Ltmp65-Lfunc_begin0            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp24-Ltmp21                  ;   Call between Ltmp21 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp29-Ltmp26                  ;   Call between Ltmp26 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin0            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp29-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp31-Ltmp29                  ;   Call between Ltmp29 and Ltmp31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp54-Ltmp31                  ;   Call between Ltmp31 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin0            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp59-Ltmp58                  ;   Call between Ltmp58 and Ltmp59
	.uleb128 Ltmp60-Lfunc_begin0            ;     jumps to Ltmp60
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp62-Ltmp61                  ;   Call between Ltmp61 and Ltmp62
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin0            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp74-Ltmp73                  ;   Call between Ltmp73 and Ltmp74
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp84-Ltmp75                  ;   Call between Ltmp75 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp66-Ltmp84                  ;   Call between Ltmp84 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp68-Ltmp67                  ;   Call between Ltmp67 and Ltmp68
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.uleb128 Ltmp70-Lfunc_begin0            ;     jumps to Ltmp70
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp72-Ltmp71                  ;   Call between Ltmp71 and Ltmp72
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Lfunc_end0-Ltmp72              ;   Call between Ltmp72 and Lfunc_end0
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
Ltmp296:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp296
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_scene_manager
_mw_scene_manager:                      ; @mw_scene_manager
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh38:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh39:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh40:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
Lloh41:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh42:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
Ltmp86:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp87:
; %bb.1:
	mov	x20, x0
Lloh45:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh46:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
Ltmp88:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp89:
; %bb.2:
	mov	x21, x0
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh50:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
Ltmp90:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp91:
; %bb.3:
	tbz	w0, #0, LBB1_8
; %bb.4:
Ltmp93:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.5:
	mov	x22, x0
	cbz	x0, LBB1_7
; %bb.6:
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp95:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp96:
LBB1_7:
	mov	x0, x22
	bl	_objc_release
LBB1_8:
	mov	x0, x21
	bl	_objc_release
LBB1_9:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp98:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.10:
	mov	x21, x0
	cbz	x0, LBB1_12
; %bb.11:
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp100:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp101:
LBB1_12:
	mov	x0, x21
	bl	_objc_release
LBB1_13:
Lloh57:
	adrp	x0, l__unnamed_cfstring_.142@PAGE
Lloh58:
	add	x0, x0, l__unnamed_cfstring_.142@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x21, x0
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.144@PAGE
Lloh60:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.144@PAGEOFF]
Ltmp103:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp104:
; %bb.14:
	tbz	w0, #0, LBB1_19
; %bb.15:
Ltmp106:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.16:
	mov	x21, x0
	cbz	x0, LBB1_18
; %bb.17:
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp108:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp109:
LBB1_18:
	mov	x0, x21
	bl	_objc_release
LBB1_19:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh64:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp111:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp112:
; %bb.20:
	mov	x22, x0
	cbz	x0, LBB1_30
; %bb.21:
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_@PAGE
LBB1_22:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_23 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
LBB1_23:                                ;   Parent Loop BB1_22 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB1_25
; %bb.24:                               ;   in Loop: Header=BB1_23 Depth=2
Ltmp113:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp114:
LBB1_25:                                ;   in Loop: Header=BB1_23 Depth=2
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x27, lsl #3]
Ltmp115:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp116:
; %bb.26:                               ;   in Loop: Header=BB1_23 Depth=2
	tbnz	w0, #0, LBB1_31
; %bb.27:                               ;   in Loop: Header=BB1_23 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB1_23
; %bb.28:                               ;   in Loop: Header=BB1_22 Depth=1
Ltmp117:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp118:
; %bb.29:                               ;   in Loop: Header=BB1_22 Depth=1
	mov	x22, x0
	cbnz	x0, LBB1_22
LBB1_30:
	mov	x21, #0                         ; =0x0
	b	LBB1_32
LBB1_31:
	mov	x0, x24
	bl	_objc_retain
	mov	x21, x0
LBB1_32:
Ltmp119:
	mov	x0, x20
	bl	_objc_release
Ltmp120:
; %bb.33:
Ltmp121:
	mov	x0, x20
	bl	_objc_release
Ltmp122:
; %bb.34:
Ltmp123:
	mov	x0, x19
	bl	_objc_release
Ltmp124:
; %bb.35:
	ldur	x8, [x29, #-88]
Lloh65:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh66:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh67:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_37
; %bb.36:
	mov	x0, x21
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp297
	brk	#0xc471
Ltmp297:
	b	_objc_autoreleaseReturnValue
LBB1_37:
	bl	___stack_chk_fail
LBB1_38:
Ltmp97:
	b	LBB1_46
LBB1_39:
Ltmp110:
	b	LBB1_41
LBB1_40:
Ltmp105:
LBB1_41:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.42:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_19
LBB1_43:
Ltmp102:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.44:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_13
LBB1_45:
Ltmp92:
LBB1_46:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.47:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_9
LBB1_48:
Ltmp125:
LBB1_49:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdrp	Lloh41, Lloh43
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdrGotLdr	Lloh38, Lloh39, Lloh40
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh45, Lloh47
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdrGotLdr	Lloh65, Lloh66, Lloh67
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp86-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp88-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp91-Ltmp88                  ;   Call between Ltmp88 and Ltmp91
	.uleb128 Ltmp92-Lfunc_begin1            ;     jumps to Ltmp92
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp93-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp96-Ltmp93                  ;   Call between Ltmp93 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin1            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp98-Ltmp96                  ;   Call between Ltmp96 and Ltmp98
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp98-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp101-Ltmp98                 ;   Call between Ltmp98 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin1           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp101-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Ltmp103-Ltmp101                ;   Call between Ltmp101 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin1           ; >> Call Site 8 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin1           ;     jumps to Ltmp105
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp106-Lfunc_begin1           ; >> Call Site 9 <<
	.uleb128 Ltmp109-Ltmp106                ;   Call between Ltmp106 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin1           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin1           ; >> Call Site 10 <<
	.uleb128 Ltmp111-Ltmp109                ;   Call between Ltmp109 and Ltmp111
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin1           ; >> Call Site 11 <<
	.uleb128 Ltmp118-Ltmp111                ;   Call between Ltmp111 and Ltmp118
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin1           ; >> Call Site 12 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp119-Lfunc_begin1           ; >> Call Site 13 <<
	.uleb128 Ltmp124-Ltmp119                ;   Call between Ltmp119 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin1           ; >> Call Site 14 <<
	.uleb128 Lfunc_end1-Ltmp124             ;   Call between Ltmp124 and Lfunc_end1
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
Ltmp298:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp298
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_keyboard_attach             ; -- Begin function mw_keyboard_attach
	.p2align	2
_mw_keyboard_attach:                    ; @mw_keyboard_attach
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh68:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh69:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh70:
	ldr	x8, [x8]
	str	x8, [sp, #88]
	bl	_objc_retain
	mov	x19, x0
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Ltmp126:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.1:
	mov	x20, x0
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp128:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp129:
; %bb.2:
	mov	x21, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB2_49
; %bb.3:
Lloh75:
	adrp	x8, _mw_keyboard_attach.once@PAGE
Lloh76:
	ldr	x8, [x8, _mw_keyboard_attach.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB2_54
; %bb.4:
	; InlineAsm Start
	; InlineAsm End
LBB2_5:
	mov	x0, x21
	bl	_mw_keyboard_detach
Ltmp132:
	mov	x0, x20
	bl	_mw_scene_manager
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.6:
	mov	x22, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp135:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp136:
; %bb.7:
	mov	x23, x0
	cbz	x0, LBB2_42
; %bb.8:
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp137:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp138:
; %bb.9:
	mov	x24, x0
	cbnz	x0, LBB2_13
; %bb.10:
Lloh81:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.54@PAGE
Lloh82:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.54@PAGEOFF]
Ltmp139:
	bl	_objc_alloc_init
Ltmp140:
; %bb.11:
	mov	x24, x0
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp141:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp142:
; %bb.12:
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh86:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp143:
	mov	x0, x19
	mov	x2, x24
	bl	_objc_msgSend
Ltmp144:
LBB2_13:
Lloh87:
	adrp	x8, l__unnamed_cfstring_.61@PAGE
Lloh88:
	add	x8, x8, l__unnamed_cfstring_.61@PAGEOFF
Lloh89:
	adrp	x9, l__unnamed_cfstring_.64@PAGE
Lloh90:
	add	x9, x9, l__unnamed_cfstring_.64@PAGEOFF
	stp	x8, x9, [sp, #40]
	stp	x23, x22, [sp, #64]
Lloh91:
	adrp	x8, l__unnamed_cfstring_.67@PAGE
Lloh92:
	add	x8, x8, l__unnamed_cfstring_.67@PAGEOFF
	str	x8, [sp, #56]
	str	x24, [sp, #80]
Lloh93:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGE
Lloh94:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGEOFF]
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp146:
	add	x2, sp, #64
	add	x3, sp, #40
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.14:
	mov	x25, x0
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh98:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp148:
	bl	_objc_msgSend
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp149:
; %bb.15:
Ltmp150:
	mov	x0, x25
	bl	_objc_release
Ltmp151:
; %bb.16:
Lloh99:
	adrp	x8, _mw_attached@PAGE
Lloh100:
	ldr	x0, [x8, _mw_attached@PAGEOFF]
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh102:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
Ltmp152:
	mov	x1, x27
	ldr	x2, [sp, #24]                   ; 8-byte Folded Reload
	mov	x3, x21
	bl	_objc_msgSend
Ltmp153:
; %bb.17:
Ltmp154:
	mov	x0, x22
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_mw_list
Ltmp155:
; %bb.18:
Ltmp157:
Lloh103:
	adrp	x0, l__unnamed_cfstring_.77@PAGE
Lloh104:
	add	x0, x0, l__unnamed_cfstring_.77@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp158:
; %bb.19:
Ltmp160:
	mov	x26, x0
Lloh105:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh106:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp161:
; %bb.20:
	cbz	x26, LBB2_44
; %bb.21:
	mov	x28, x0
	cbz	x0, LBB2_44
; %bb.22:
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp164:
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
Ltmp165:
; %bb.23:
	tbnz	w0, #0, LBB2_25
; %bb.24:
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp166:
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
Ltmp167:
LBB2_25:
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp169:
	mov	x0, x20
	mov	x2, x26
	mov	x3, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp170:
; %bb.26:
	mov	x26, x0
	cbz	x0, LBB2_37
; %bb.27:
Ltmp171:
Lloh113:
	adrp	x3, l__unnamed_cfstring_.92@PAGE
Lloh114:
	add	x3, x3, l__unnamed_cfstring_.92@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Ltmp172:
; %bb.28:
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp173:
Lloh117:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh118:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp174:
; %bb.29:
	mov	x28, x0
	mov	x25, x0
	cbnz	x0, LBB2_32
; %bb.30:
Lloh119:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh120:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
Ltmp175:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp176:
; %bb.31:
	mov	x25, x0
LBB2_32:
Ltmp177:
Lloh123:
	adrp	x3, l__unnamed_cfstring_.103@PAGE
Lloh124:
	add	x3, x3, l__unnamed_cfstring_.103@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
Ltmp178:
; %bb.33:
	cbnz	x28, LBB2_35
; %bb.34:
Ltmp179:
	mov	x0, x25
	bl	_objc_release
Ltmp180:
LBB2_35:
Ltmp181:
	mov	x0, x28
	bl	_objc_release
Ltmp182:
; %bb.36:
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp183:
Lloh127:
	adrp	x3, l__unnamed_cfstring_.95@PAGE
Lloh128:
	add	x3, x3, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp184:
LBB2_37:
	strb	wzr, [sp, #39]
Ltmp186:
Lloh129:
	adrp	x1, l_.str.106@PAGE
Lloh130:
	add	x1, x1, l_.str.106@PAGEOFF
	add	x2, sp, #39
	mov	x0, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #0                          ; =0x0
	bl	_rl_ivar_bytes
Ltmp187:
; %bb.38:
	ldrb	w8, [sp, #39]
	tbnz	w8, #0, LBB2_40
; %bb.39:
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp188:
	mov	x0, x26
	mov	x2, x20
	bl	_objc_msgSend
Ltmp189:
LBB2_40:
Ltmp190:
	stp	x21, x26, [sp]
Lloh133:
	adrp	x0, l__unnamed_cfstring_.111@PAGE
Lloh134:
	add	x0, x0, l__unnamed_cfstring_.111@PAGEOFF
	bl	_rl_log
Ltmp191:
; %bb.41:
Ltmp193:
	mov	x0, x26
	bl	_objc_release
Ltmp194:
	b	LBB2_45
LBB2_42:
Ltmp203:
	stp	x21, x22, [sp]
Lloh135:
	adrp	x0, l__unnamed_cfstring_.51@PAGE
Lloh136:
	add	x0, x0, l__unnamed_cfstring_.51@PAGEOFF
	bl	_rl_log
Ltmp204:
; %bb.43:
	mov	x0, x22
	bl	_objc_release
	b	LBB2_49
LBB2_44:
Ltmp162:
Lloh137:
	adrp	x0, l__unnamed_cfstring_.83@PAGE
Lloh138:
	add	x0, x0, l__unnamed_cfstring_.83@PAGEOFF
	bl	_rl_log
Ltmp163:
LBB2_45:
Ltmp195:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp196:
; %bb.46:
Ltmp197:
	mov	x0, x24
	bl	_objc_release
Ltmp198:
; %bb.47:
Ltmp199:
	mov	x0, x23
	bl	_objc_release
Ltmp200:
; %bb.48:
Ltmp201:
	mov	x0, x22
	bl	_objc_release
Ltmp202:
LBB2_49:
Ltmp213:
	mov	x0, x21
	bl	_objc_release
Ltmp214:
; %bb.50:
Ltmp215:
	mov	x0, x20
	bl	_objc_release
Ltmp216:
; %bb.51:
Ltmp217:
	mov	x0, x19
	bl	_objc_release
Ltmp218:
; %bb.52:
	ldr	x8, [sp, #88]
Lloh139:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh140:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh141:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_55
; %bb.53:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB2_54:
Ltmp130:
	bl	_mw_keyboard_attach.cold.1
Ltmp131:
	b	LBB2_5
LBB2_55:
	bl	___stack_chk_fail
LBB2_56:
Ltmp159:
	b	LBB2_64
LBB2_57:
Ltmp192:
	b	LBB2_64
LBB2_58:
Ltmp134:
	b	LBB2_64
LBB2_59:
Ltmp185:
	b	LBB2_64
LBB2_60:
Ltmp145:
	b	LBB2_64
LBB2_61:
Ltmp205:
	b	LBB2_64
LBB2_62:
Ltmp168:
	b	LBB2_64
LBB2_63:
Ltmp156:
LBB2_64:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB2_71
; %bb.65:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp206:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp207:
; %bb.66:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp208:
	stp	x21, x0, [sp]
Lloh142:
	adrp	x0, l__unnamed_cfstring_.114@PAGE
Lloh143:
	add	x0, x0, l__unnamed_cfstring_.114@PAGEOFF
	bl	_rl_log
Ltmp209:
; %bb.67:
Ltmp211:
	mov	x0, x22
	bl	_objc_release
Ltmp212:
; %bb.68:
	bl	_objc_end_catch
	b	LBB2_49
LBB2_69:
Ltmp210:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB2_71
LBB2_70:
Ltmp219:
	mov	x22, x0
LBB2_71:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdrGotLdr	Lloh68, Lloh69, Lloh70
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpAdrp	Lloh93, Lloh95
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpAdrp	Lloh99, Lloh101
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpAdrp	Lloh119, Lloh121
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpLdrGotLdr	Lloh139, Lloh140, Lloh141
	.loh AdrpAdd	Lloh142, Lloh143
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp126-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp126                ;   Call between Ltmp126 and Ltmp129
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp132-Ltmp129                ;   Call between Ltmp129 and Ltmp132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin2           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.uleb128 Ltmp205-Lfunc_begin2           ;     jumps to Ltmp205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp144-Ltmp137                ;   Call between Ltmp137 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp149-Ltmp146                ;   Call between Ltmp146 and Ltmp149
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp155-Ltmp152                ;   Call between Ltmp152 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin2           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp160-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp167-Ltmp160                ;   Call between Ltmp160 and Ltmp167
	.uleb128 Ltmp168-Lfunc_begin2           ;     jumps to Ltmp168
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp169-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp178-Ltmp169                ;   Call between Ltmp169 and Ltmp178
	.uleb128 Ltmp185-Lfunc_begin2           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp182-Ltmp179                ;   Call between Ltmp179 and Ltmp182
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp183-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp184-Ltmp183                ;   Call between Ltmp183 and Ltmp184
	.uleb128 Ltmp185-Lfunc_begin2           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp191-Ltmp186                ;   Call between Ltmp186 and Ltmp191
	.uleb128 Ltmp192-Lfunc_begin2           ;     jumps to Ltmp192
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp193-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Ltmp204-Ltmp203                ;   Call between Ltmp203 and Ltmp204
	.uleb128 Ltmp205-Lfunc_begin2           ;     jumps to Ltmp205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp204-Lfunc_begin2           ; >> Call Site 18 <<
	.uleb128 Ltmp162-Ltmp204                ;   Call between Ltmp204 and Ltmp162
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin2           ; >> Call Site 19 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp168-Lfunc_begin2           ;     jumps to Ltmp168
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin2           ; >> Call Site 20 <<
	.uleb128 Ltmp131-Ltmp195                ;   Call between Ltmp195 and Ltmp131
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin2           ; >> Call Site 21 <<
	.uleb128 Ltmp206-Ltmp131                ;   Call between Ltmp131 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin2           ; >> Call Site 22 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp207-Lfunc_begin2           ; >> Call Site 23 <<
	.uleb128 Ltmp208-Ltmp207                ;   Call between Ltmp207 and Ltmp208
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp208-Lfunc_begin2           ; >> Call Site 24 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp210-Lfunc_begin2           ;     jumps to Ltmp210
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin2           ; >> Call Site 25 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.uleb128 Ltmp219-Lfunc_begin2           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin2           ; >> Call Site 26 <<
	.uleb128 Lfunc_end2-Ltmp212             ;   Call between Ltmp212 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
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
Ltmp299:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp299
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __mw_keyboard_attach_block_invoke
___mw_keyboard_attach_block_invoke:     ; @__mw_keyboard_attach_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
Lloh145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _mw_attached@PAGE
	ldr	x8, [x9, _mw_attached@PAGEOFF]
	str	x0, [x9, _mw_attached@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh148:
	adrp	x0, l__unnamed_cfstring_.39@PAGE
Lloh149:
	add	x0, x0, l__unnamed_cfstring_.39@PAGEOFF
Lloh150:
	adrp	x1, l__unnamed_cfstring_.42@PAGE
Lloh151:
	add	x1, x1, l__unnamed_cfstring_.42@PAGEOFF
Lloh152:
	adrp	x3, _orig_tracking@PAGE
Lloh153:
	add	x3, x3, _orig_tracking@PAGEOFF
	adrp	x16, _mw_tracking@PAGE
	add	x16, x16, _mw_tracking@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_mw_hook
Lloh154:
	adrp	x0, l__unnamed_cfstring_.45@PAGE
Lloh155:
	add	x0, x0, l__unnamed_cfstring_.45@PAGEOFF
Lloh156:
	adrp	x1, l__unnamed_cfstring_.48@PAGE
Lloh157:
	add	x1, x1, l__unnamed_cfstring_.48@PAGEOFF
Lloh158:
	adrp	x3, _orig_shell@PAGE
Lloh159:
	add	x3, x3, _orig_shell@PAGEOFF
	adrp	x16, _mw_shell@PAGE
	add	x16, x16, _mw_shell@PAGEOFF
	paciza	x16
	mov	x2, x16
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp300
	brk	#0xc471
Ltmp300:
	b	_mw_hook
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdrp	Lloh144, Lloh146
	.loh AdrpLdr	Lloh144, Lloh145
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_hook
_mw_hook:                               ; @mw_hook
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x21, x3
	mov	x22, x2
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	_rl_NSClassFromString
	mov	x23, x0
	mov	x0, x20
	bl	_NSSelectorFromString
	cbz	x23, LBB4_3
; %bb.1:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x24
	bl	_rl_class_getInstanceMethod
	cbz	x0, LBB4_3
; %bb.2:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x22
	mov	x3, x21
	bl	_MSHookMessageEx
	b	LBB4_4
LBB4_3:
	stp	x19, x20, [sp]
Lloh160:
	adrp	x0, l__unnamed_cfstring_.147@PAGE
Lloh161:
	add	x0, x0, l__unnamed_cfstring_.147@PAGEOFF
	bl	_rl_log
LBB4_4:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp301
	brk	#0xc471
Ltmp301:
	b	_objc_release
	.loh AdrpAdd	Lloh160, Lloh161
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_tracking
_mw_tracking:                           ; @mw_tracking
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
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_mw_host
	tbz	w0, #0, LBB5_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB5_3
LBB5_2:
Lloh162:
	adrp	x8, _orig_tracking@PAGE
Lloh163:
	ldr	x8, [x8, _orig_tracking@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	mov	x21, x0
LBB5_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh162, Lloh163
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_shell
_mw_shell:                              ; @mw_shell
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
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_mw_host
	tbz	w0, #0, LBB6_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB6_3
LBB6_2:
Lloh164:
	adrp	x8, _orig_shell@PAGE
Lloh165:
	ldr	x8, [x8, _orig_shell@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	mov	x21, x0
LBB6_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh164, Lloh165
	.cfi_endproc
                                        ; -- End function
	.globl	_mw_keyboard_detach             ; -- Begin function mw_keyboard_detach
	.p2align	2
_mw_keyboard_detach:                    ; @mw_keyboard_detach
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB7_18
; %bb.1:
	adrp	x22, _mw_attached@PAGE
	ldr	x0, [x22, _mw_attached@PAGEOFF]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh167:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB7_18
; %bb.2:
	mov	x20, x0
	ldr	x0, [x22, _mw_attached@PAGEOFF]
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Ltmp220:
Lloh170:
	adrp	x2, l__unnamed_cfstring_.92@PAGE
Lloh171:
	add	x2, x2, l__unnamed_cfstring_.92@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp221:
; %bb.3:
Ltmp223:
	mov	x22, x0
Lloh172:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh173:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp224:
; %bb.4:
	mov	x23, x0
	cbz	x22, LBB7_12
; %bb.5:
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp225:
Lloh176:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh177:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp226:
; %bb.6:
Ltmp227:
	mov	x24, x0
Lloh178:
	adrp	x2, l__unnamed_cfstring_.67@PAGE
Lloh179:
	add	x2, x2, l__unnamed_cfstring_.67@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp228:
; %bb.7:
	mov	x25, x0
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh181:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
Ltmp229:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp230:
; %bb.8:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	cbz	w26, LBB7_12
; %bb.9:
Lloh182:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh183:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
Ltmp231:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp232:
; %bb.10:
	mov	x24, x0
	cmp	x23, x0
	csel	x2, xzr, x23, eq
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp233:
Lloh188:
	adrp	x3, l__unnamed_cfstring_.95@PAGE
Lloh189:
	add	x3, x3, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
Ltmp234:
; %bb.11:
	mov	x0, x24
	bl	_objc_release
LBB7_12:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB7_13:
Ltmp239:
Lloh190:
	adrp	x2, l__unnamed_cfstring_.64@PAGE
Lloh191:
	add	x2, x2, l__unnamed_cfstring_.64@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp240:
; %bb.14:
Ltmp241:
	mov	x22, x0
Lloh192:
	adrp	x2, l__unnamed_cfstring_.61@PAGE
Lloh193:
	add	x2, x2, l__unnamed_cfstring_.61@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp242:
; %bb.15:
Ltmp243:
	mov	x21, x0
	mov	x0, x22
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_mw_list
Ltmp244:
; %bb.16:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB7_17:
	mov	x0, x20
	bl	_objc_release
LBB7_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp302
	brk	#0xc471
Ltmp302:
	b	_objc_release
LBB7_19:
Ltmp222:
	b	LBB7_25
LBB7_20:
Ltmp245:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB7_30
; %bb.21:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp246:
	stp	x19, x0, [sp]
Lloh194:
	adrp	x0, l__unnamed_cfstring_.114@PAGE
Lloh195:
	add	x0, x0, l__unnamed_cfstring_.114@PAGEOFF
	bl	_rl_log
Ltmp247:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_17
LBB7_23:
Ltmp248:
	b	LBB7_29
LBB7_24:
Ltmp235:
LBB7_25:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB7_30
; %bb.26:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp236:
	stp	x19, x0, [sp]
Lloh196:
	adrp	x0, l__unnamed_cfstring_.123@PAGE
Lloh197:
	add	x0, x0, l__unnamed_cfstring_.123@PAGEOFF
	bl	_rl_log
Ltmp237:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_13
LBB7_28:
Ltmp238:
LBB7_29:
	mov	x22, x0
	bl	_objc_end_catch
LBB7_30:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpAdrp	Lloh182, Lloh184
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh196, Lloh197
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp220-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp220
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp221-Ltmp220                ;   Call between Ltmp220 and Ltmp221
	.uleb128 Ltmp222-Lfunc_begin3           ;     jumps to Ltmp222
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp223-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp230-Ltmp223                ;   Call between Ltmp223 and Ltmp230
	.uleb128 Ltmp235-Lfunc_begin3           ;     jumps to Ltmp235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp230-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp231-Ltmp230                ;   Call between Ltmp230 and Ltmp231
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp231-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp234-Ltmp231                ;   Call between Ltmp231 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin3           ;     jumps to Ltmp235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp239-Ltmp234                ;   Call between Ltmp234 and Ltmp239
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp239-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp244-Ltmp239                ;   Call between Ltmp239 and Ltmp244
	.uleb128 Ltmp245-Lfunc_begin3           ;     jumps to Ltmp245
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp244-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp246-Ltmp244                ;   Call between Ltmp244 and Ltmp246
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp247-Ltmp246                ;   Call between Ltmp246 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin3           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp236-Ltmp247                ;   Call between Ltmp247 and Ltmp236
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp237-Ltmp236                ;   Call between Ltmp236 and Ltmp237
	.uleb128 Ltmp238-Lfunc_begin3           ;     jumps to Ltmp238
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Lfunc_end3-Ltmp237             ;   Call between Ltmp237 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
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
Ltmp303:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp303
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_list
_mw_list:                               ; @mw_list
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #256]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #272]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #288]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #320]            ; 16-byte Folded Spill
	add	x29, sp, #320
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
	mov	x21, x2
	mov	x20, x1
Lloh198:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh199:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh200:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp249:
Lloh203:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh204:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp250:
; %bb.1:
	mov	x23, x0
	cbz	x0, LBB8_27
; %bb.2:
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
LBB8_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_4 Depth 2
	mov	x28, #0                         ; =0x0
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh206:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh208:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh210:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
LBB8_4:                                 ;   Parent Loop BB8_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB8_6
; %bb.5:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp251:
Lloh211:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh212:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	bl	_objc_enumerationMutation
Ltmp252:
LBB8_6:                                 ;   in Loop: Header=BB8_4 Depth=2
	ldr	x8, [sp, #40]
	ldr	x22, [x8, x28, lsl #3]
Ltmp253:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp254:
; %bb.7:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp255:
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
Ltmp256:
; %bb.8:                                ;   in Loop: Header=BB8_4 Depth=2
	mov	x25, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x24, x0
Ltmp257:
	bl	_rl_object_getClass
Ltmp258:
; %bb.9:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp259:
	mov	x1, x25
	bl	_rl_class_getInstanceVariable
Ltmp260:
; %bb.10:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	x0, LBB8_13
; %bb.11:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp261:
	bl	_rl_ivar_getOffset
Ltmp262:
; %bb.12:                               ;   in Loop: Header=BB8_4 Depth=2
	ldr	x0, [x24, x0]
	bl	_objc_retain
	mov	x25, x0
	b	LBB8_14
LBB8_13:                                ;   in Loop: Header=BB8_4 Depth=2
	mov	x25, #0                         ; =0x0
LBB8_14:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp264:
	mov	x0, x24
	bl	_objc_release
Ltmp265:
; %bb.15:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	x25, LBB8_23
; %bb.16:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	w21, LBB8_19
; %bb.17:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp270:
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp271:
; %bb.18:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp272:
	mov	x0, x25
	bl	_objc_release
Ltmp273:
	b	LBB8_24
LBB8_19:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp266:
	mov	x0, x25
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp267:
; %bb.20:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp268:
	mov	x0, x25
	bl	_objc_release
Ltmp269:
	b	LBB8_24
LBB8_21:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp263:
	cmp	w1, #1
	b.ne	LBB8_41
; %bb.22:                               ;   in Loop: Header=BB8_4 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB8_23:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp274:
	str	x22, [sp]
Lloh213:
	adrp	x0, l__unnamed_cfstring_.165@PAGE
Lloh214:
	add	x0, x0, l__unnamed_cfstring_.165@PAGEOFF
	bl	_rl_log
Ltmp275:
LBB8_24:                                ;   in Loop: Header=BB8_4 Depth=2
	add	x28, x28, #1
	subs	x23, x23, #1
	b.ne	LBB8_4
; %bb.25:                               ;   in Loop: Header=BB8_3 Depth=1
Ltmp276:
	add	x2, sp, #32
	add	x3, sp, #96
Lloh215:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh216:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp277:
; %bb.26:                               ;   in Loop: Header=BB8_3 Depth=1
	mov	x23, x0
	cbnz	x0, LBB8_3
LBB8_27:
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh218:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh220:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
	cmp	w21, #0
	csel	x24, x22, x23, ne
Ltmp278:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp279:
; %bb.28:
	tbz	w0, #0, LBB8_31
; %bb.29:
	cbz	w21, LBB8_34
; %bb.30:
Ltmp288:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
Ltmp289:
	b	LBB8_35
LBB8_31:
Ltmp280:
	mov	x0, x24
	bl	_NSStringFromSelector
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp281:
; %bb.32:
Ltmp282:
	mov	x21, x0
	str	x0, [sp]
Lloh221:
	adrp	x0, l__unnamed_cfstring_.174@PAGE
Lloh222:
	add	x0, x0, l__unnamed_cfstring_.174@PAGEOFF
	bl	_rl_log
Ltmp283:
; %bb.33:
Ltmp284:
	mov	x0, x21
	bl	_objc_release
Ltmp285:
	b	LBB8_35
LBB8_34:
Ltmp286:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
Ltmp287:
LBB8_35:
Ltmp290:
	mov	x0, x20
	bl	_objc_release
Ltmp291:
; %bb.36:
Ltmp292:
	mov	x0, x19
	bl	_objc_release
Ltmp293:
; %bb.37:
	ldur	x8, [x29, #-96]
Lloh223:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh224:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh225:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_39
; %bb.38:
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	retab
LBB8_39:
	bl	___stack_chk_fail
LBB8_40:
Ltmp294:
LBB8_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdrGotLdr	Lloh198, Lloh199, Lloh200
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdrp	Lloh207, Lloh209
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpAdrp	Lloh205, Lloh207
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpAdrp	Lloh217, Lloh219
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpLdrGotLdr	Lloh223, Lloh224, Lloh225
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp249-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp249
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp254-Ltmp249                ;   Call between Ltmp249 and Ltmp254
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp256-Ltmp255                ;   Call between Ltmp255 and Ltmp256
	.uleb128 Ltmp263-Lfunc_begin4           ;     jumps to Ltmp263
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp256-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp257-Ltmp256                ;   Call between Ltmp256 and Ltmp257
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp257-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp262-Ltmp257                ;   Call between Ltmp257 and Ltmp262
	.uleb128 Ltmp263-Lfunc_begin4           ;     jumps to Ltmp263
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp262-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp264-Ltmp262                ;   Call between Ltmp262 and Ltmp264
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp264-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp269-Ltmp264                ;   Call between Ltmp264 and Ltmp269
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp274-Ltmp269                ;   Call between Ltmp269 and Ltmp274
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp293-Ltmp274                ;   Call between Ltmp274 and Ltmp293
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp293-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Lfunc_end4-Ltmp293             ;   Call between Ltmp293 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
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
Ltmp304:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp304
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_keyboard_detach_all         ; -- Begin function mw_keyboard_detach_all
	.p2align	2
_mw_keyboard_detach_all:                ; @mw_keyboard_detach_all
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #272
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
Lloh226:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh227:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh228:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
Lloh229:
	adrp	x8, _mw_attached@PAGE
Lloh230:
	ldr	x0, [x8, _mw_attached@PAGEOFF]
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh236:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB9_7
; %bb.1:
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
LBB9_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB9_3 Depth 2
	mov	x23, #0                         ; =0x0
LBB9_3:                                 ;   Parent Loop BB9_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB9_5
; %bb.4:                                ;   in Loop: Header=BB9_3 Depth=2
	mov	x0, x19
	bl	_objc_enumerationMutation
LBB9_5:                                 ;   in Loop: Header=BB9_3 Depth=2
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	_mw_keyboard_detach
	add	x23, x23, #1
	subs	x21, x21, #1
	b.ne	LBB9_3
; %bb.6:                                ;   in Loop: Header=BB9_2 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x21, x0
	cbnz	x0, LBB9_2
LBB9_7:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-56]
Lloh237:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh238:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh239:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_9
; %bb.8:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB9_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpAdrp	Lloh229, Lloh231
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdrGotLdr	Lloh226, Lloh227, Lloh228
	.loh AdrpLdrGotLdr	Lloh237, Lloh238, Lloh239
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_host
_mw_host:                               ; @mw_host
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
Lloh240:
	adrp	x8, _mw_attached@PAGE
Lloh241:
	ldr	x0, [x8, _mw_attached@PAGEOFF]
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	bl	_objc_msgSend
	mov	w20, #0                         ; =0x0
	cbz	x19, LBB10_3
; %bb.1:
	cbz	x0, LBB10_3
; %bb.2:
	mov	x0, x19
	bl	_objc_opt_class
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
Lloh246:
	adrp	x2, l__unnamed_cfstring_.152@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.152@PAGEOFF
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB10_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdrp	Lloh240, Lloh242
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_keyboard_attach.cold.1
_mw_keyboard_attach.cold.1:             ; @mw_keyboard_attach.cold.1
	.cfi_startproc
; %bb.0:
Lloh248:
	adrp	x0, _mw_keyboard_attach.once@PAGE
Lloh249:
	add	x0, x0, _mw_keyboard_attach.once@PAGEOFF
Lloh250:
	adrp	x1, ___block_literal_global@PAGE
Lloh251:
	add	x1, x1, ___block_literal_global@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpAdd	Lloh248, Lloh249
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"existingSceneHandleForScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"newSceneViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"setContentReferenceSize:withContentOrientation:andContainerOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setSceneResizesHostedContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"_sceneView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"setActive:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"setVisible:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"setOcclusionState:inSteadyState:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"_updateReferenceSize:andOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"setDisplayMode:animationFactory:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"_refresh"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[MilkyWay] keyboard: no scene view: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

.zerofill __DATA,__bss,_mw_keyboard_attach.once,8,3 ; @mw_keyboard_attach.once
	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.33
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___mw_keyboard_attach_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.34"
_OBJC_CLASSLIST_REFERENCES_$_.34:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

.zerofill __DATA,__bss,_mw_attached,8,3 ; @mw_attached
	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"SBKeyboardFocusCoordinator"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"shouldAllowInteractionTrackingKeyboardFocusUpdateForWindow:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	59                              ; 0x3b

.zerofill __DATA,__bss,_orig_tracking,8,3 ; @orig_tracking
	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"_systemShellAllowsInteractionTrackingKeyboardFocusUpdateForWindow:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	66                              ; 0x42

.zerofill __DATA,__bss,_orig_shell,8,3  ; @orig_shell
	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"[MilkyWay] keyboard: no scene handle for %@ (manager %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"keyboardPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.54"
_OBJC_CLASSLIST_REFERENCES_$_.54:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setKeyboardPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__cstring,cstring_literals
l_.str.60:                              ; @.str.60
	.asciz	"handle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.61
l__unnamed_cfstring_.61:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.60
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.63:                              ; @.str.63
	.asciz	"manager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.64
l__unnamed_cfstring_.64:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.63
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.66:                              ; @.str.66
	.asciz	"path"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.67
l__unnamed_cfstring_.67:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.66
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.68"
_OBJC_CLASSLIST_REFERENCES_$_.68:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"_UISceneEventDeferringExtension"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.76
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"_UISceneEventDeferringHostComponent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.82:                              ; @.str.82
	.asciz	"[MilkyWay] keyboard: UIKit has no event deferring for scenes here"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.83
l__unnamed_cfstring_.83:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.82
	.quad	65                              ; 0x41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"conformsToExtension:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"addExtension:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"componentForExtension:ofClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__cstring,cstring_literals
l_.str.91:                              ; @.str.91
	.asciz	"component"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.92
l__unnamed_cfstring_.92:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.91
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"_firstResponderTrackingSelectionPath"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	36                              ; 0x24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"valueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.98"
_OBJC_CLASSLIST_REFERENCES_$_.98:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.99:               ; @OBJC_METH_VAR_NAME_.99
	.asciz	"null"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.100
_OBJC_SELECTOR_REFERENCES_.100:
	.quad	l_OBJC_METH_VAR_NAME_.99

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"previousPath"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__cstring,cstring_literals
l_.str.106:                             ; @.str.106
	.asciz	"_flags"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"sceneDidActivate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"[MilkyWay] keyboard: ready for %@ (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	38                              ; 0x26

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.asciz	"[MilkyWay] keyboard: %@: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	27                              ; 0x1b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"isEqual:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"[MilkyWay] restore keyboard path: %@: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"allKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.128"
_OBJC_CLASSLIST_REFERENCES_$_.128:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.131"
_OBJC_CLASSLIST_REFERENCES_$_.131:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"sceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"delegate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"SBSceneManagerCoordinator"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	25                              ; 0x19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.143:              ; @OBJC_METH_VAR_NAME_.143
	.asciz	"mainDisplaySceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.144
_OBJC_SELECTOR_REFERENCES_.144:
	.quad	l_OBJC_METH_VAR_NAME_.143

	.section	__TEXT,__cstring,cstring_literals
l_.str.146:                             ; @.str.146
	.asciz	"[MilkyWay] keyboard: no -[%@ %@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.147
l__unnamed_cfstring_.147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.146
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"MWPassthrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.152
l__unnamed_cfstring_.152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.151
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"_externalApplicationSceneHandles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"_externalForegroundApplicationSceneHandles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	42                              ; 0x2a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.157
	.quad	l__unnamed_cfstring_.160

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"[MilkyWay] keyboard: no %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"_addReportedForegroundExternalApplicationSceneHandle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"_removeReportedForegroundExternalApplicationSceneHandle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"[MilkyWay] keyboard: no -[SBSceneManager %@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	44                              ; 0x2c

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

.subsections_via_symbols
