	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly
	.linker_option "-framework", "CydiaSubstrate"


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_windowDidClose              ; -- Begin function mw_windowDidClose
	.p2align	2
_mw_windowDidClose:                     ; @mw_windowDidClose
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
	bl	_objc_retain
	mov	x19, x0
	adrp	x22, __activeAssertions@PAGE
	ldr	x0, [x22, __activeAssertions@PAGEOFF]
Lloh0:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB0_3
; %bb.1:
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh3:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB0_3
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
LBB0_3:
	ldr	x0, [x22, __activeAssertions@PAGEOFF]
Lloh4:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	bl	_mw_hasManagedScenes
	tbnz	w0, #0, LBB0_7
; %bb.4:
Lloh6:
	adrp	x8, _mwLaunchTimers@PAGE
Lloh7:
	ldr	x0, [x8, _mwLaunchTimers@PAGEOFF]
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB0_6
; %bb.5:
Lloh10:
	adrp	x0, _mwSceneOwner@PAGE
Lloh11:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_hooks_set_owner_active
LBB0_6:
	bl	_mw_stopFollowingDisplay
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh13:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
LBB0_7:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp419
	brk	#0xc471
Ltmp419:
	b	_objc_release
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_hasManagedScenes
_mw_hasManagedScenes:                   ; @mw_hasManagedScenes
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
Lloh18:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh19:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB1_3
; %bb.1:
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh25:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB1_4
; %bb.2:
	mov	w21, #1                         ; =0x1
	b	LBB1_5
LBB1_3:
	mov	w21, #0                         ; =0x0
	b	LBB1_6
LBB1_4:
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x22
	bl	_objc_release
LBB1_5:
	mov	x0, x20
	bl	_objc_release
LBB1_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh26, Lloh27
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_stopFollowingDisplay
_mw_stopFollowingDisplay:               ; @mw_stopFollowingDisplay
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
	adrp	x19, _mw_displayTimer@PAGE
	ldr	x0, [x19, _mw_displayTimer@PAGEOFF]
	cbz	x0, LBB2_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _mw_displayTimer@PAGEOFF]
	str	xzr, [x19, _mw_displayTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp420
	brk	#0xc471
Ltmp420:
	b	_objc_release
LBB2_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_createWindowForApp
lCPI3_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_createWindowForApp
	.p2align	2
_mw_createWindowForApp:                 ; @mw_createWindowForApp
	.cfi_startproc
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
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	cbz	x19, LBB3_11
; %bb.1:
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	tbz	w8, #0, LBB3_11
; %bb.2:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh29:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
	tbnz	w23, #0, LBB3_11
; %bb.3:
	bl	_mw_installSceneHooks
	bl	_mw_setupPassthroughWindowIfNeeded
Lloh32:
	adrp	x8, _mwGeneration@PAGE
Lloh33:
	ldr	x8, [x8, _mwGeneration@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	stp	x19, x20, [sp]
Lloh34:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh35:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x20, #0
	csel	x23, x19, x20, eq
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh37:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh39:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x1, x25
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB3_9
; %bb.4:
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	bl	_mw_followActiveDisplay
	bl	_mw_hasManagedScenes
	cbz	w0, LBB3_8
; %bb.5:
	adrp	x24, _mw_displayTimer@PAGE
	ldr	x8, [x24, _mw_displayTimer@PAGEOFF]
	cbnz	x8, LBB3_8
; %bb.6:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB3_8
; %bb.7:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh48:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh49:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x22
	bl	_dispatch_source_create
	ldr	x8, [x24, _mw_displayTimer@PAGEOFF]
	str	x0, [x24, _mw_displayTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x22, [x24, _mw_displayTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x22
	mov	w2, #51712                      ; =0xca00
	movk	w2, #15258, lsl #16
	mov	w3, #49664                      ; =0xc200
	movk	w3, #3051, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x22, [x24, _mw_displayTimer@PAGEOFF]
Lloh50:
	adrp	x0, ___block_literal_global.244@PAGE
Lloh51:
	add	x0, x0, ___block_literal_global.244@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_jinsb_timer_handler
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x24, _mw_displayTimer@PAGEOFF]
	bl	_dispatch_resume
LBB3_8:
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x22, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x8, sp, #32
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #32]
Lloh52:
	adrp	x9, lCPI3_0@PAGE
Lloh53:
	ldr	d0, [x9, lCPI3_0@PAGEOFF]
	str	d0, [sp, #40]
	add	x8, x8, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh54:
	adrp	x8, "___block_descriptor_64_e8_32s40s48s_e5_v8?0l"@PAGE
Lloh55:
	add	x8, x8, "___block_descriptor_64_e8_32s40s48s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #48]
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x8, [sp, #88]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #64]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #72]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #80]
	add	x0, sp, #32
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	_dispatch_after
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #80]
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	ldr	x0, [sp, #64]
	bl	_objc_release
	b	LBB3_10
LBB3_9:
Lloh56:
	adrp	x0, l__unnamed_cfstring_.25@PAGE
Lloh57:
	add	x0, x0, l__unnamed_cfstring_.25@PAGEOFF
	bl	_rl_log
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	mov	x2, x19
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x23
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB3_10:
	mov	x0, x21
	bl	_objc_release
LBB3_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpLdrGot	Lloh48, Lloh49
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdd	Lloh56, Lloh57
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_installSceneHooks
_mw_installSceneHooks:                  ; @mw_installSceneHooks
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	adrp	x8, _mw_installSceneHooks.installed@PAGE
	ldrb	w9, [x8, _mw_installSceneHooks.installed@PAGEOFF]
	tbnz	w9, #0, LBB4_16
; %bb.1:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _mw_installSceneHooks.installed@PAGEOFF]
Lloh60:
	adrp	x0, _mwSceneOwner@PAGE
Lloh61:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	bl	_rl_hook_owner_scope
	mov	x19, x0
Ltmp0:
Lloh62:
	adrp	x0, l_.str.263@PAGE
Lloh63:
	add	x0, x0, l_.str.263@PAGEOFF
	bl	_rl_getClass
Ltmp1:
; %bb.2:
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Ltmp2:
Lloh66:
	adrp	x3, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh67:
	add	x3, x3, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	adrp	x16, __logos_method$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGE
	add	x16, x16, __logos_method$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp3:
; %bb.3:
Ltmp5:
Lloh68:
	adrp	x0, l_.str.266@PAGE
Lloh69:
	add	x0, x0, l_.str.266@PAGEOFF
	bl	_rl_getClass
Ltmp6:
; %bb.4:
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp7:
Lloh72:
	adrp	x3, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh73:
	add	x3, x3, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	adrp	x16, __logos_method$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
	add	x16, x16, __logos_method$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp8:
; %bb.5:
Ltmp10:
Lloh74:
	adrp	x0, l_.str.269@PAGE
Lloh75:
	add	x0, x0, l_.str.269@PAGEOFF
	bl	_rl_getClass
Ltmp11:
; %bb.6:
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh77:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
Ltmp12:
Lloh78:
	adrp	x3, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGE
Lloh79:
	add	x3, x3, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGEOFF
	adrp	x16, __logos_method$MWSceneHooks$SBApplication$_didExitWithContext$@PAGE
	add	x16, x16, __logos_method$MWSceneHooks$SBApplication$_didExitWithContext$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp13:
; %bb.7:
Ltmp15:
Lloh80:
	adrp	x0, l_.str.272@PAGE
Lloh81:
	add	x0, x0, l_.str.272@PAGEOFF
	bl	_rl_getClass
Ltmp16:
; %bb.8:
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh83:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp17:
Lloh84:
	adrp	x3, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh85:
	add	x3, x3, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	adrp	x16, __logos_method$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
	add	x16, x16, __logos_method$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp18:
; %bb.9:
Ltmp20:
Lloh86:
	adrp	x0, l_.str.275@PAGE
Lloh87:
	add	x0, x0, l_.str.275@PAGEOFF
	bl	_rl_getClass
Ltmp21:
; %bb.10:
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp22:
Lloh90:
	adrp	x3, __logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGE
Lloh91:
	add	x3, x3, __logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGEOFF
	adrp	x16, __logos_method$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGE
	add	x16, x16, __logos_method$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp23:
; %bb.11:
Ltmp25:
Lloh92:
	adrp	x0, l_.str.269@PAGE
Lloh93:
	add	x0, x0, l_.str.269@PAGEOFF
	bl	_rl_getClass
Ltmp26:
; %bb.12:
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
Ltmp27:
Lloh96:
	adrp	x3, __logos_orig$MWScaleHooks$SBApplication$isMedusaCapable@PAGE
Lloh97:
	add	x3, x3, __logos_orig$MWScaleHooks$SBApplication$isMedusaCapable@PAGEOFF
	adrp	x16, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable@PAGE
	add	x16, x16, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp28:
; %bb.13:
	mov	w20, #0                         ; =0x0
LBB4_14:
Ltmp30:
	mov	x0, x19
	bl	_rl_hook_owner_scope
Ltmp31:
; %bb.15:
	cbnz	w20, LBB4_17
LBB4_16:
Lloh98:
	adrp	x0, _mwSceneOwner@PAGE
Lloh99:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	mov	w1, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp421
	brk	#0xc471
Ltmp421:
	b	_rl_hooks_set_owner_active
LBB4_17:
Ltmp33:
	bl	_objc_exception_rethrow
Ltmp34:
; %bb.18:
	brk	#0x1
LBB4_19:
Ltmp35:
	mov	x19, x0
	b	LBB4_21
LBB4_20:
Ltmp32:
	mov	x19, x0
	cbz	w20, LBB4_22
LBB4_21:
Ltmp36:
	bl	_objc_end_catch
Ltmp37:
LBB4_22:
	mov	x0, x19
	bl	__Unwind_Resume
LBB4_23:
Ltmp38:
	bl	_objc_terminate
LBB4_24:
Ltmp29:
	b	LBB4_30
LBB4_25:
Ltmp24:
	b	LBB4_30
LBB4_26:
Ltmp19:
	b	LBB4_30
LBB4_27:
Ltmp14:
	b	LBB4_30
LBB4_28:
Ltmp9:
	b	LBB4_30
LBB4_29:
Ltmp4:
LBB4_30:
	bl	_objc_begin_catch
	mov	w20, #1                         ; =0x1
	b	LBB4_14
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpAdd	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpAdd	Lloh98, Lloh99
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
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
	.uleb128 Ltmp4-Lfunc_begin0             ;     jumps to Ltmp4
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp5-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp8-Ltmp5                    ;   Call between Ltmp5 and Ltmp8
	.uleb128 Ltmp9-Lfunc_begin0             ;     jumps to Ltmp9
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp13-Ltmp10                  ;   Call between Ltmp10 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp23-Ltmp20                  ;   Call between Ltmp20 and Ltmp23
	.uleb128 Ltmp24-Lfunc_begin0            ;     jumps to Ltmp24
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp25-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp28-Ltmp25                  ;   Call between Ltmp25 and Ltmp28
	.uleb128 Ltmp29-Lfunc_begin0            ;     jumps to Ltmp29
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp33-Ltmp31                  ;   Call between Ltmp31 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp34-Ltmp33                  ;   Call between Ltmp33 and Ltmp34
	.uleb128 Ltmp35-Lfunc_begin0            ;     jumps to Ltmp35
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin0            ;     jumps to Ltmp38
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Lfunc_end0-Ltmp37              ;   Call between Ltmp37 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_setupPassthroughWindowIfNeeded
_mw_setupPassthroughWindowIfNeeded:     ; @mw_setupPassthroughWindowIfNeeded
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_objc_release
	cbz	x19, LBB5_2
; %bb.1:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
LBB5_2:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc_init
	mov	x19, x0
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.327@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.327@PAGEOFF]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh107:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh109:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.333@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.333@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB5_4
; %bb.3:
Lloh114:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.334@PAGE
Lloh115:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.334@PAGEOFF]
	bl	_objc_alloc_init
	mov	x22, x0
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.336@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.336@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Lloh118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.337@PAGE
Lloh119:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.337@PAGEOFF]
	bl	_objc_alloc_init
	mov	x23, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.327@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB5_4:
Lloh124:
	adrp	x8, _UIWindowLevelStatusBar@GOTPAGE
Lloh125:
	ldr	x8, [x8, _UIWindowLevelStatusBar@GOTPAGEOFF]
Lloh126:
	ldr	d0, [x8]
	mov	x8, #-4591138345127510016       ; =0xc049000000000000
	fmov	d1, x8
	fadd	d0, d0, d1
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.343@PAGE
Lloh128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.343@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh133:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh134:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp422
	brk	#0xc471
Ltmp422:
	b	_objc_release
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdrGotLdr	Lloh124, Lloh125, Lloh126
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_followActiveDisplay
_mw_followActiveDisplay:                ; @mw_followActiveDisplay
	.cfi_startproc
; %bb.0:
	pacibsp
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
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh136:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x19, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB6_3
; %bb.1:
Lloh139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh140:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cmp	x21, x20
	b.eq	LBB6_3
; %bb.2:
Lloh141:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh142:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Lloh143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.235@PAGE
Lloh144:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.235@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.237@PAGE
Lloh146:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.237@PAGEOFF]
	bl	_objc_msgSend
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh148:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	str	x20, [sp]
Lloh149:
	adrp	x0, l__unnamed_cfstring_.240@PAGE
Lloh150:
	add	x0, x0, l__unnamed_cfstring_.240@PAGEOFF
	bl	_rl_log
LBB6_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp423
	brk	#0xc471
Ltmp423:
	b	_objc_release
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpLdr	Lloh141, Lloh142
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __mw_createWindowForApp_block_invoke
lCPI7_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___mw_createWindowForApp_block_invoke:  ; @__mw_createWindowForApp_block_invoke
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #464
	stp	x28, x27, [sp, #368]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #384]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #400]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #416]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #432]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #448]            ; 16-byte Folded Spill
	add	x29, sp, #448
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
Lloh151:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh152:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh153:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB7_161
; %bb.1:
	mov	x10, x0
	ldr	x8, [x0, #56]
Lloh154:
	adrp	x9, _mwGeneration@PAGE
Lloh155:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB7_161
; %bb.2:
Lloh156:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh157:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	str	x10, [sp, #64]                  ; 8-byte Folded Spill
	ldr	x2, [x10, #32]
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh159:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp39:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp40:
; %bb.3:
	mov	x20, x0
	str	x0, [sp]
Lloh160:
	adrp	x0, l__unnamed_cfstring_.32@PAGE
Lloh161:
	add	x0, x0, l__unnamed_cfstring_.32@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB7_7
LBB7_4:
Lloh162:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh163:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh165:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov	x2, x20
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_retain
	mov	x19, x0
Lloh166:
	adrp	x0, l__unnamed_cfstring_.253@PAGE
Lloh167:
	add	x0, x0, l__unnamed_cfstring_.253@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB7_19
; %bb.5:
	mov	x20, x0
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh169:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh171:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	cbz	w0, LBB7_16
; %bb.6:
	mov	x0, x20
	bl	_objc_alloc
Lloh172:
	adrp	x3, l__unnamed_cfstring_.260@PAGE
Lloh173:
	add	x3, x3, l__unnamed_cfstring_.260@PAGEOFF
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	b	LBB7_18
LBB7_7:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #40]
	cbz	x2, LBB7_10
; %bb.8:
Lloh174:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh175:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Ltmp41:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp42:
; %bb.9:
	mov	x20, x0
	str	x0, [sp]
Lloh176:
	adrp	x0, l__unnamed_cfstring_.35@PAGE
Lloh177:
	add	x0, x0, l__unnamed_cfstring_.35@PAGEOFF
	bl	_rl_log
	cbnz	x20, LBB7_4
LBB7_10:
	ldr	x22, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x8, [x22, #32]!
	str	x8, [sp]
Lloh178:
	adrp	x0, l__unnamed_cfstring_.38@PAGE
Lloh179:
	add	x0, x0, l__unnamed_cfstring_.38@PAGEOFF
	bl	_rl_log
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh181:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp274:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp275:
; %bb.11:
	mov	x21, x0
	ldr	x2, [x22]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Ltmp276:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp277:
; %bb.12:
	mov	x20, x0
	ldr	x19, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x2, [x19, #40]
	cbnz	x2, LBB7_14
; %bb.13:
	ldr	x2, [x19, #32]
LBB7_14:
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x0, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh186:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh187:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
	ldur	x8, [x29, #-96]
Lloh190:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh191:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh192:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_163
; %bb.15:
	ldp	x29, x30, [sp, #448]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #432]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #416]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #400]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #384]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #368]            ; 16-byte Folded Reload
	add	sp, sp, #464
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp424
	brk	#0xc471
Ltmp424:
	b	_mw_windowDidClose
LBB7_16:
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.262@PAGE
Lloh194:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.262@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	cbz	w0, LBB7_19
; %bb.17:
	mov	x0, x20
	bl	_objc_alloc
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
LBB7_18:
	mov	x21, x0
	b	LBB7_20
LBB7_19:
	mov	x21, #0                         ; =0x0
LBB7_20:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	mov	x0, x19
	bl	_objc_release
	str	x21, [sp]
Lloh195:
	adrp	x0, l__unnamed_cfstring_.43@PAGE
Lloh196:
	add	x0, x0, l__unnamed_cfstring_.43@PAGEOFF
	bl	_rl_log
	cbz	x21, LBB7_49
; %bb.21:
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp43:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp44:
; %bb.22:
	ldr	x19, [sp, #48]                  ; 8-byte Folded Reload
	cbz	x19, LBB7_48
; %bb.23:
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh200:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB7_48
; %bb.24:
Ltmp45:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp46:
; %bb.25:
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Ltmp47:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp48:
; %bb.26:
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh204:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	str	x0, [sp]
Lloh205:
	adrp	x0, l__unnamed_cfstring_.52@PAGE
Lloh206:
	add	x0, x0, l__unnamed_cfstring_.52@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB7_45
; %bb.27:
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh208:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x21
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB7_45
; %bb.28:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	bl	_objc_retain
	mov	x26, x0
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp49:
	add	x2, sp, #144
	add	x3, sp, #224
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp50:
; %bb.29:
	mov	x28, x0
	cbz	x0, LBB7_43
; %bb.30:
	ldr	x8, [sp, #160]
	ldr	x23, [x8]
LBB7_31:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_32 Depth 2
	mov	x19, #0                         ; =0x0
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh212:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh214:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh216:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
LBB7_32:                                ;   Parent Loop BB7_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB7_34
; %bb.33:                               ;   in Loop: Header=BB7_32 Depth=2
Ltmp51:
	mov	x0, x26
	bl	_objc_enumerationMutation
Ltmp52:
LBB7_34:                                ;   in Loop: Header=BB7_32 Depth=2
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x19, lsl #3]
Ltmp53:
	mov	x0, x21
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp54:
; %bb.35:                               ;   in Loop: Header=BB7_32 Depth=2
	mov	x27, x0
	cbz	x0, LBB7_39
; %bb.36:                               ;   in Loop: Header=BB7_32 Depth=2
Ltmp55:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp56:
; %bb.37:                               ;   in Loop: Header=BB7_32 Depth=2
Ltmp57:
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp58:
; %bb.38:                               ;   in Loop: Header=BB7_32 Depth=2
Ltmp59:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
Ltmp60:
LBB7_39:                                ;   in Loop: Header=BB7_32 Depth=2
Ltmp61:
	mov	x0, x27
	bl	_objc_release
Ltmp62:
; %bb.40:                               ;   in Loop: Header=BB7_32 Depth=2
	add	x19, x19, #1
	subs	x28, x28, #1
	b.ne	LBB7_32
; %bb.41:                               ;   in Loop: Header=BB7_31 Depth=1
Ltmp63:
	add	x2, sp, #144
	add	x3, sp, #224
	mov	x0, x26
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp64:
; %bb.42:                               ;   in Loop: Header=BB7_31 Depth=1
	mov	x28, x0
	cbnz	x0, LBB7_31
LBB7_43:
Ltmp65:
	mov	x0, x26
	bl	_objc_release
Ltmp66:
; %bb.44:
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
LBB7_45:
Ltmp67:
	mov	x0, x19
	bl	_objc_release
Ltmp68:
; %bb.46:
Ltmp69:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp70:
; %bb.47:
	ldr	x19, [sp, #48]                  ; 8-byte Folded Reload
LBB7_48:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Ltmp71:
	mov	x0, x19
	bl	_objc_release
Ltmp72:
	b	LBB7_51
LBB7_49:
Lloh217:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh218:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp73:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp74:
; %bb.50:
	mov	x22, x0
	cbz	x0, LBB7_136
LBB7_51:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #48]
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Ltmp75:
	bl	_objc_msgSend
Ltmp76:
; %bb.52:
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Ltmp77:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp78:
; %bb.53:
Lloh225:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGE
Lloh226:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGEOFF]
Ltmp79:
	bl	_objc_alloc
Ltmp80:
; %bb.54:
	ldp	x4, x19, [sp, #56]              ; 16-byte Folded Reload
	ldr	x3, [x19, #32]!
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh228:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp81:
	mov	x2, x22
	bl	_objc_msgSend
Ltmp82:
; %bb.55:
Ltmp83:
	mov	x24, x0
Lloh229:
	adrp	x0, l__unnamed_cfstring_.75@PAGE
Lloh230:
	add	x0, x0, l__unnamed_cfstring_.75@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp84:
; %bb.56:
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh232:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp85:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp86:
; %bb.57:
	mov	x20, x0
	ldr	x2, [x19]
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh234:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp87:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp88:
; %bb.58:
Ltmp89:
	mov	x0, x20
	bl	_objc_release
Ltmp90:
; %bb.59:
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Ltmp91:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp92:
; %bb.60:
	mov	x20, x0
	mov	x25, x0
	cbnz	x0, LBB7_62
; %bb.61:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x25, [x8, #32]
LBB7_62:
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Ltmp93:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.63:
	mov	x27, x0
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
Ltmp95:
	mov	x2, x25
	bl	_objc_msgSend
Ltmp96:
; %bb.64:
Ltmp97:
	mov	x0, x27
	bl	_objc_release
Ltmp98:
; %bb.65:
Ltmp99:
	mov	x0, x20
	bl	_objc_release
Ltmp100:
; %bb.66:
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp101:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.67:
	mov	x20, x0
	cbnz	x0, LBB7_69
; %bb.68:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x0, [x8, #48]
LBB7_69:
	bl	_objc_retain
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp103:
	mov	x0, x20
	bl	_objc_release
Ltmp104:
; %bb.70:
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp105:
	bl	_objc_msgSend
Ltmp106:
; %bb.71:
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp107:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
Ltmp108:
; %bb.72:
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x19, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x2, [x19, #32]!
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp109:
	bl	_objc_msgSend
Ltmp110:
; %bb.73:
Lloh249:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh250:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	ldr	x2, [x19]
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh252:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Ltmp111:
	bl	_objc_msgSend
Ltmp112:
; %bb.74:
	ldr	x8, [x19]
Ltmp113:
	str	x8, [sp]
Lloh253:
	adrp	x0, l__unnamed_cfstring_.94@PAGE
Lloh254:
	add	x0, x0, l__unnamed_cfstring_.94@PAGEOFF
	bl	_rl_log
Ltmp114:
; %bb.75:
Ltmp115:
Lloh255:
	adrp	x0, l__unnamed_cfstring_.75@PAGE
Lloh256:
	add	x0, x0, l__unnamed_cfstring_.75@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp116:
; %bb.76:
Ltmp118:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.77:
	mov	x20, x0
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Ltmp120:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp121:
; %bb.78:
Ltmp123:
	mov	x26, x0
	mov	x0, x20
	bl	_objc_release
Ltmp124:
; %bb.79:
	str	wzr, [sp, #140]
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh258:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
Ltmp125:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp126:
; %bb.80:
	tbz	w0, #0, LBB7_89
; %bb.81:
Lloh259:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGE
Lloh260:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGEOFF]
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh262:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp127:
	mov	x0, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp128:
; %bb.82:
	mov	x25, x0
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh264:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp129:
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.83:
Ltmp131:
	mov	x20, x0
	mov	x0, x25
	bl	_objc_release
Ltmp132:
; %bb.84:
Lloh265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh266:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp133:
	mov	x0, x20
	mov	x2, x23
	bl	_objc_msgSend
Ltmp134:
; %bb.85:
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp135:
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
Ltmp136:
; %bb.86:
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
Ltmp137:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp138:
; %bb.87:
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp139:
	add	x2, sp, #140
	mov	x0, x20
	bl	_objc_msgSend
Ltmp140:
; %bb.88:
Ltmp142:
	mov	x0, x20
	bl	_objc_release
Ltmp143:
LBB7_89:
	ldr	w8, [sp, #140]
	cmp	w8, #0
	b.gt	LBB7_105
; %bb.90:
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh274:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
Ltmp144:
	mov	x0, x26
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp145:
; %bb.91:
	tbz	w0, #0, LBB7_105
; %bb.92:
Ltmp146:
	mov	x0, x26
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.93:
	mov	x25, x0
	cbz	x0, LBB7_104
; %bb.94:
Ltmp148:
	mov	x0, x25
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp149:
; %bb.95:
	tbz	w0, #0, LBB7_104
; %bb.96:
Lloh275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGE
Lloh276:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGEOFF]
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp151:
	mov	x0, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp152:
; %bb.97:
	mov	x27, x0
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp153:
	mov	x0, x20
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.98:
Ltmp155:
	mov	x20, x0
	mov	x0, x27
	bl	_objc_release
Ltmp156:
; %bb.99:
Lloh281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp157:
	mov	x0, x20
	mov	x2, x23
	bl	_objc_msgSend
Ltmp158:
; %bb.100:
Lloh283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp159:
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Ltmp160:
; %bb.101:
Lloh285:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh286:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
Ltmp161:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp162:
; %bb.102:
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp163:
	add	x2, sp, #140
	mov	x0, x20
	bl	_objc_msgSend
Ltmp164:
; %bb.103:
Ltmp166:
	mov	x0, x20
	bl	_objc_release
Ltmp167:
LBB7_104:
Ltmp168:
	mov	x0, x25
	bl	_objc_release
Ltmp169:
LBB7_105:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	ldr	w9, [sp, #140]
Ltmp170:
	stp	x8, x9, [sp]
Lloh289:
	adrp	x0, l__unnamed_cfstring_.114@PAGE
Lloh290:
	add	x0, x0, l__unnamed_cfstring_.114@PAGEOFF
	bl	_rl_log
Ltmp171:
; %bb.106:
	ldr	w8, [sp, #140]
	cmp	w8, #1
	b.lt	LBB7_134
; %bb.107:
Ltmp175:
Lloh291:
	adrp	x0, l__unnamed_cfstring_.117@PAGE
Lloh292:
	add	x0, x0, l__unnamed_cfstring_.117@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp176:
; %bb.108:
Ltmp178:
	mov	x25, x0
Lloh293:
	adrp	x0, l__unnamed_cfstring_.120@PAGE
Lloh294:
	add	x0, x0, l__unnamed_cfstring_.120@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp179:
; %bb.109:
Ltmp181:
	mov	x20, x0
Lloh295:
	adrp	x0, l__unnamed_cfstring_.123@PAGE
Lloh296:
	add	x0, x0, l__unnamed_cfstring_.123@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp182:
; %bb.110:
	mov	x23, x0
	cbz	x25, LBB7_135
; %bb.111:
	cbz	x20, LBB7_135
; %bb.112:
	cbz	x23, LBB7_135
; %bb.113:
	ldr	w2, [sp, #140]
Lloh297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh298:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp186:
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.114:
	mov	x27, x0
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh300:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
Ltmp189:
	mov	x0, x20
	mov	w2, #7                          ; =0x7
	mov	w3, #43                         ; =0x2b
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp190:
; %bb.115:
Ltmp192:
	mov	x28, x0
	mov	x0, x23
	bl	_objc_alloc
Ltmp193:
; %bb.116:
	mov	x20, x0
	str	x28, [sp, #216]
Lloh301:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh302:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh303:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh304:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
Ltmp194:
	add	x2, sp, #216
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp195:
; %bb.117:
	mov	x25, x0
Lloh305:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh306:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
Ltmp196:
Lloh307:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh308:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	mov	x0, x20
	mov	x3, x27
	mov	x4, x25
	bl	_objc_msgSend
Ltmp197:
; %bb.118:
Ltmp199:
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
Ltmp200:
; %bb.119:
	str	xzr, [sp, #128]
Lloh309:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh310:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp201:
	add	x2, sp, #128
	mov	x0, x23
	bl	_objc_msgSend
Ltmp202:
; %bb.120:
	mov	x20, x0
	ldr	x0, [sp, #128]
	bl	_objc_retain
	mov	x25, x0
	cbz	w20, LBB7_141
; %bb.121:
Lloh311:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh312:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp205:
	mov	x0, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp206:
; %bb.122:
	adrp	x19, __activeAssertions@PAGE
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
	cbnz	x0, LBB7_126
; %bb.123:
Lloh313:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGE
Lloh314:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGEOFF]
Ltmp207:
	bl	_objc_opt_new
Ltmp208:
; %bb.124:
	ldr	x8, [x19, __activeAssertions@PAGEOFF]
	str	x0, [x19, __activeAssertions@PAGEOFF]
Ltmp209:
	mov	x0, x8
	bl	_objc_release
Ltmp210:
; %bb.125:
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
LBB7_126:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x3, [x8, #32]
Lloh315:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.142@PAGE
Lloh316:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.142@PAGEOFF]
Ltmp211:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp212:
; %bb.127:
	ldr	w8, [sp, #140]
Ltmp213:
	stp	x8, x23, [sp]
Lloh317:
	adrp	x0, l__unnamed_cfstring_.145@PAGE
Lloh318:
	add	x0, x0, l__unnamed_cfstring_.145@PAGEOFF
	bl	_rl_log
Ltmp214:
; %bb.128:
	str	wzr, [sp, #124]
Lloh319:
	adrp	x19, _mach_task_self_@GOTPAGE
Lloh320:
	ldr	x19, [x19, _mach_task_self_@GOTPAGEOFF]
	ldr	w0, [x19]
	ldr	w1, [sp, #140]
Ltmp216:
	add	x2, sp, #124
	bl	_task_for_pid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp217:
; %bb.129:
	cbnz	w0, LBB7_142
; %bb.130:
	ldr	w8, [sp, #124]
	cbz	w8, LBB7_142
; %bb.131:
Ltmp224:
	mov	x0, x8
	bl	_task_resume
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp225:
; %bb.132:
	ldr	w8, [sp, #140]
Ltmp226:
	stp	x8, x0, [sp]
Lloh321:
	adrp	x0, l__unnamed_cfstring_.148@PAGE
Lloh322:
	add	x0, x0, l__unnamed_cfstring_.148@PAGEOFF
	bl	_rl_log
Ltmp227:
; %bb.133:
	ldr	w0, [x19]
	ldr	w1, [sp, #124]
Ltmp228:
	bl	_mach_port_deallocate
Ltmp229:
	b	LBB7_145
LBB7_134:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
Ltmp172:
	str	x8, [sp]
Lloh323:
	adrp	x0, l__unnamed_cfstring_.163@PAGE
Lloh324:
	add	x0, x0, l__unnamed_cfstring_.163@PAGEOFF
	bl	_rl_log
Ltmp173:
	b	LBB7_149
LBB7_135:
	cmp	x23, #0
	cset	w8, ne
	cmp	x20, #0
	cset	w9, ne
	cmp	x25, #0
	cset	w10, ne
Ltmp183:
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
Lloh325:
	adrp	x0, l__unnamed_cfstring_.160@PAGE
Lloh326:
	add	x0, x0, l__unnamed_cfstring_.160@PAGEOFF
	bl	_rl_log
Ltmp184:
	b	LBB7_149
LBB7_136:
	ldr	x23, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x8, [x23, #32]!
	str	x8, [sp]
Lloh327:
	adrp	x0, l__unnamed_cfstring_.67@PAGE
Lloh328:
	add	x0, x0, l__unnamed_cfstring_.67@PAGEOFF
	bl	_rl_log
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh329:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh330:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp264:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp265:
; %bb.137:
	mov	x22, x0
	ldr	x2, [x23]
Lloh331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Ltmp266:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp267:
; %bb.138:
	mov	x20, x0
	ldr	x19, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x2, [x19, #40]
	cbnz	x2, LBB7_140
; %bb.139:
	ldr	x2, [x19, #32]
LBB7_140:
Lloh333:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh334:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x0, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh335:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh336:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh337:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh338:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
	bl	_mw_windowDidClose
	mov	x22, #0                         ; =0x0
	b	LBB7_158
LBB7_141:
	ldr	w8, [sp, #140]
Ltmp203:
	stp	x8, x25, [sp]
Lloh339:
	adrp	x0, l__unnamed_cfstring_.157@PAGE
Lloh340:
	add	x0, x0, l__unnamed_cfstring_.157@PAGEOFF
	bl	_rl_log
Ltmp204:
	b	LBB7_145
LBB7_142:
	ldr	w8, [sp, #140]
Ltmp218:
	stp	x8, x0, [sp]
Lloh341:
	adrp	x0, l__unnamed_cfstring_.151@PAGE
Lloh342:
	add	x0, x0, l__unnamed_cfstring_.151@PAGEOFF
	bl	_rl_log
Ltmp219:
; %bb.143:
	ldr	w0, [sp, #140]
Ltmp220:
	mov	w1, #19                         ; =0x13
	bl	_kill
Ltmp221:
; %bb.144:
	ldr	w8, [sp, #140]
Ltmp222:
	str	x8, [sp]
Lloh343:
	adrp	x0, l__unnamed_cfstring_.154@PAGE
Lloh344:
	add	x0, x0, l__unnamed_cfstring_.154@PAGEOFF
	bl	_rl_log
Ltmp223:
LBB7_145:
Ltmp238:
	mov	x0, x25
	bl	_objc_release
Ltmp239:
; %bb.146:
Ltmp240:
	mov	x0, x23
	bl	_objc_release
Ltmp241:
; %bb.147:
Ltmp242:
	mov	x0, x28
	bl	_objc_release
Ltmp243:
; %bb.148:
Ltmp244:
	mov	x0, x27
	bl	_objc_release
Ltmp245:
LBB7_149:
Ltmp246:
	mov	x0, x26
	bl	_objc_release
Ltmp247:
LBB7_150:
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp248:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp249:
; %bb.151:
	mov	x20, x0
	add	x25, sp, #72
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x25
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #72]
Lloh345:
	adrp	x8, lCPI7_0@PAGE
Lloh346:
	ldr	d0, [x8, lCPI7_0@PAGEOFF]
	str	d0, [sp, #80]
	add	x8, x25, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke_2@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh347:
	adrp	x8, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGE
Lloh348:
	add	x8, x8, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #88]
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #56]
	stp	x24, x8, [sp, #104]
	mov	x0, x24
	bl	_objc_retain
	mov	x19, x0
Ltmp250:
	add	x0, sp, #72
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp251:
; %bb.152:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x20
	mov	x2, x24
	bl	_dispatch_after
Ltmp252:
	mov	x0, x24
	bl	_objc_release
Ltmp253:
; %bb.153:
Ltmp254:
	mov	x0, x20
	bl	_objc_release
Ltmp255:
; %bb.154:
	ldur	x0, [x25, #32]
Ltmp256:
	bl	_objc_release
Ltmp257:
; %bb.155:
Ltmp258:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp259:
; %bb.156:
Ltmp260:
	mov	x0, x19
	bl	_objc_release
Ltmp261:
; %bb.157:
Ltmp262:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp263:
LBB7_158:
Ltmp268:
	mov	x0, x21
	bl	_objc_release
Ltmp269:
; %bb.159:
Ltmp270:
	mov	x0, x22
	bl	_objc_release
Ltmp271:
; %bb.160:
Ltmp272:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp273:
LBB7_161:
	ldur	x8, [x29, #-96]
Lloh349:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh350:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh351:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_163
; %bb.162:
	ldp	x29, x30, [sp, #448]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #432]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #416]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #400]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #384]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #368]            ; 16-byte Folded Reload
	add	sp, sp, #464
	retab
LBB7_163:
	bl	___stack_chk_fail
LBB7_164:
Ltmp150:
	b	LBB7_178
LBB7_165:
Ltmp191:
	b	LBB7_178
LBB7_166:
Ltmp188:
	b	LBB7_178
LBB7_167:
Ltmp165:
	b	LBB7_178
LBB7_168:
Ltmp230:
	b	LBB7_178
LBB7_169:
Ltmp180:
	b	LBB7_178
LBB7_170:
Ltmp177:
	b	LBB7_178
LBB7_171:
Ltmp198:
	b	LBB7_178
LBB7_172:
Ltmp185:
	b	LBB7_178
LBB7_173:
Ltmp215:
	b	LBB7_178
LBB7_174:
Ltmp117:
	b	LBB7_178
LBB7_175:
Ltmp122:
	b	LBB7_178
LBB7_176:
Ltmp174:
	b	LBB7_178
LBB7_177:
Ltmp141:
LBB7_178:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB7_185
; %bb.179:
	mov	x0, x23
	bl	_objc_begin_catch
Ltmp231:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp232:
; %bb.180:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp233:
	str	x0, [sp]
Lloh352:
	adrp	x0, l__unnamed_cfstring_.166@PAGE
Lloh353:
	add	x0, x0, l__unnamed_cfstring_.166@PAGEOFF
	bl	_rl_log
Ltmp234:
; %bb.181:
Ltmp236:
	mov	x0, x20
	bl	_objc_release
Ltmp237:
; %bb.182:
	bl	_objc_end_catch
	b	LBB7_150
LBB7_183:
Ltmp235:
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB7_185
LBB7_184:
Ltmp278:
	mov	x23, x0
LBB7_185:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh151, Lloh152, Lloh153
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpAdrp	Lloh156, Lloh158
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdrp	Lloh162, Lloh164
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdrp	Lloh168, Lloh170
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdrGotLdr	Lloh190, Lloh191, Lloh192
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdrp	Lloh186, Lloh188
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpAdd	Lloh205, Lloh206
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdrp	Lloh213, Lloh215
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdrp	Lloh211, Lloh213
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdrp	Lloh249, Lloh251
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpAdrp	Lloh259, Lloh261
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdrp	Lloh275, Lloh277
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpAdd	Lloh293, Lloh294
	.loh AdrpAdd	Lloh295, Lloh296
	.loh AdrpLdr	Lloh297, Lloh298
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpLdr	Lloh303, Lloh304
	.loh AdrpAdrp	Lloh301, Lloh303
	.loh AdrpLdr	Lloh301, Lloh302
	.loh AdrpAdd	Lloh307, Lloh308
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpLdr	Lloh309, Lloh310
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpLdr	Lloh313, Lloh314
	.loh AdrpLdr	Lloh315, Lloh316
	.loh AdrpAdd	Lloh317, Lloh318
	.loh AdrpLdrGot	Lloh319, Lloh320
	.loh AdrpAdd	Lloh321, Lloh322
	.loh AdrpAdd	Lloh323, Lloh324
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdd	Lloh327, Lloh328
	.loh AdrpLdr	Lloh331, Lloh332
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpAdrp	Lloh335, Lloh337
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpAdd	Lloh339, Lloh340
	.loh AdrpAdd	Lloh341, Lloh342
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpAdd	Lloh347, Lloh348
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpLdrGotLdr	Lloh349, Lloh350, Lloh351
	.loh AdrpAdd	Lloh352, Lloh353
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
	.uleb128 Ltmp39-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp41-Ltmp40                  ;   Call between Ltmp40 and Ltmp41
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp41-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp42-Ltmp41                  ;   Call between Ltmp41 and Ltmp42
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp42-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp274-Ltmp42                 ;   Call between Ltmp42 and Ltmp274
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin1           ; >> Call Site 5 <<
	.uleb128 Ltmp275-Ltmp274                ;   Call between Ltmp274 and Ltmp275
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp275-Lfunc_begin1           ; >> Call Site 6 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp276-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Ltmp277-Ltmp276                ;   Call between Ltmp276 and Ltmp277
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin1           ; >> Call Site 8 <<
	.uleb128 Ltmp43-Ltmp277                 ;   Call between Ltmp277 and Ltmp43
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp45-Ltmp44                  ;   Call between Ltmp44 and Ltmp45
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp48-Ltmp45                  ;   Call between Ltmp45 and Ltmp48
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp70-Ltmp49                  ;   Call between Ltmp49 and Ltmp70
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp71-Ltmp70                  ;   Call between Ltmp70 and Ltmp71
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp102-Ltmp71                 ;   Call between Ltmp71 and Ltmp102
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp102-Lfunc_begin1           ; >> Call Site 16 <<
	.uleb128 Ltmp103-Ltmp102                ;   Call between Ltmp102 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin1           ; >> Call Site 17 <<
	.uleb128 Ltmp114-Ltmp103                ;   Call between Ltmp103 and Ltmp114
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin1           ; >> Call Site 18 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp117-Lfunc_begin1           ;     jumps to Ltmp117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin1           ; >> Call Site 19 <<
	.uleb128 Ltmp121-Ltmp118                ;   Call between Ltmp118 and Ltmp121
	.uleb128 Ltmp122-Lfunc_begin1           ;     jumps to Ltmp122
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp123-Lfunc_begin1           ; >> Call Site 20 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin1           ; >> Call Site 21 <<
	.uleb128 Ltmp126-Ltmp125                ;   Call between Ltmp125 and Ltmp126
	.uleb128 Ltmp174-Lfunc_begin1           ;     jumps to Ltmp174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin1           ; >> Call Site 22 <<
	.uleb128 Ltmp130-Ltmp127                ;   Call between Ltmp127 and Ltmp130
	.uleb128 Ltmp141-Lfunc_begin1           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp131-Lfunc_begin1           ; >> Call Site 23 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp133-Lfunc_begin1           ; >> Call Site 24 <<
	.uleb128 Ltmp140-Ltmp133                ;   Call between Ltmp133 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin1           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin1           ; >> Call Site 25 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin1           ; >> Call Site 26 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp174-Lfunc_begin1           ;     jumps to Ltmp174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin1           ; >> Call Site 27 <<
	.uleb128 Ltmp149-Ltmp146                ;   Call between Ltmp146 and Ltmp149
	.uleb128 Ltmp150-Lfunc_begin1           ;     jumps to Ltmp150
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp151-Lfunc_begin1           ; >> Call Site 28 <<
	.uleb128 Ltmp154-Ltmp151                ;   Call between Ltmp151 and Ltmp154
	.uleb128 Ltmp165-Lfunc_begin1           ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp155-Lfunc_begin1           ; >> Call Site 29 <<
	.uleb128 Ltmp156-Ltmp155                ;   Call between Ltmp155 and Ltmp156
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp157-Lfunc_begin1           ; >> Call Site 30 <<
	.uleb128 Ltmp164-Ltmp157                ;   Call between Ltmp157 and Ltmp164
	.uleb128 Ltmp165-Lfunc_begin1           ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin1           ; >> Call Site 31 <<
	.uleb128 Ltmp169-Ltmp166                ;   Call between Ltmp166 and Ltmp169
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp170-Lfunc_begin1           ; >> Call Site 32 <<
	.uleb128 Ltmp171-Ltmp170                ;   Call between Ltmp170 and Ltmp171
	.uleb128 Ltmp174-Lfunc_begin1           ;     jumps to Ltmp174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp175-Lfunc_begin1           ; >> Call Site 33 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin1           ;     jumps to Ltmp177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp178-Lfunc_begin1           ; >> Call Site 34 <<
	.uleb128 Ltmp179-Ltmp178                ;   Call between Ltmp178 and Ltmp179
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp181-Lfunc_begin1           ; >> Call Site 35 <<
	.uleb128 Ltmp182-Ltmp181                ;   Call between Ltmp181 and Ltmp182
	.uleb128 Ltmp185-Lfunc_begin1           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin1           ; >> Call Site 36 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.uleb128 Ltmp188-Lfunc_begin1           ;     jumps to Ltmp188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp189-Lfunc_begin1           ; >> Call Site 37 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin1           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp192-Lfunc_begin1           ; >> Call Site 38 <<
	.uleb128 Ltmp197-Ltmp192                ;   Call between Ltmp192 and Ltmp197
	.uleb128 Ltmp198-Lfunc_begin1           ;     jumps to Ltmp198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin1           ; >> Call Site 39 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin1           ; >> Call Site 40 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp215-Lfunc_begin1           ;     jumps to Ltmp215
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin1           ; >> Call Site 41 <<
	.uleb128 Ltmp205-Ltmp202                ;   Call between Ltmp202 and Ltmp205
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp205-Lfunc_begin1           ; >> Call Site 42 <<
	.uleb128 Ltmp208-Ltmp205                ;   Call between Ltmp205 and Ltmp208
	.uleb128 Ltmp215-Lfunc_begin1           ;     jumps to Ltmp215
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp209-Lfunc_begin1           ; >> Call Site 43 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin1           ; >> Call Site 44 <<
	.uleb128 Ltmp214-Ltmp211                ;   Call between Ltmp211 and Ltmp214
	.uleb128 Ltmp215-Lfunc_begin1           ;     jumps to Ltmp215
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp216-Lfunc_begin1           ; >> Call Site 45 <<
	.uleb128 Ltmp229-Ltmp216                ;   Call between Ltmp216 and Ltmp229
	.uleb128 Ltmp230-Lfunc_begin1           ;     jumps to Ltmp230
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp172-Lfunc_begin1           ; >> Call Site 46 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp174-Lfunc_begin1           ;     jumps to Ltmp174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp183-Lfunc_begin1           ; >> Call Site 47 <<
	.uleb128 Ltmp184-Ltmp183                ;   Call between Ltmp183 and Ltmp184
	.uleb128 Ltmp185-Lfunc_begin1           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp184-Lfunc_begin1           ; >> Call Site 48 <<
	.uleb128 Ltmp264-Ltmp184                ;   Call between Ltmp184 and Ltmp264
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp264-Lfunc_begin1           ; >> Call Site 49 <<
	.uleb128 Ltmp265-Ltmp264                ;   Call between Ltmp264 and Ltmp265
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp265-Lfunc_begin1           ; >> Call Site 50 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin1           ; >> Call Site 51 <<
	.uleb128 Ltmp267-Ltmp266                ;   Call between Ltmp266 and Ltmp267
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin1           ; >> Call Site 52 <<
	.uleb128 Ltmp203-Ltmp267                ;   Call between Ltmp267 and Ltmp203
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin1           ; >> Call Site 53 <<
	.uleb128 Ltmp204-Ltmp203                ;   Call between Ltmp203 and Ltmp204
	.uleb128 Ltmp215-Lfunc_begin1           ;     jumps to Ltmp215
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp218-Lfunc_begin1           ; >> Call Site 54 <<
	.uleb128 Ltmp223-Ltmp218                ;   Call between Ltmp218 and Ltmp223
	.uleb128 Ltmp230-Lfunc_begin1           ;     jumps to Ltmp230
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp238-Lfunc_begin1           ; >> Call Site 55 <<
	.uleb128 Ltmp249-Ltmp238                ;   Call between Ltmp238 and Ltmp249
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin1           ; >> Call Site 56 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp250-Lfunc_begin1           ; >> Call Site 57 <<
	.uleb128 Ltmp273-Ltmp250                ;   Call between Ltmp250 and Ltmp273
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin1           ; >> Call Site 58 <<
	.uleb128 Ltmp231-Ltmp273                ;   Call between Ltmp273 and Ltmp231
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp231-Lfunc_begin1           ; >> Call Site 59 <<
	.uleb128 Ltmp232-Ltmp231                ;   Call between Ltmp231 and Ltmp232
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp232-Lfunc_begin1           ; >> Call Site 60 <<
	.uleb128 Ltmp233-Ltmp232                ;   Call between Ltmp232 and Ltmp233
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp233-Lfunc_begin1           ; >> Call Site 61 <<
	.uleb128 Ltmp234-Ltmp233                ;   Call between Ltmp233 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin1           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin1           ; >> Call Site 62 <<
	.uleb128 Ltmp237-Ltmp236                ;   Call between Ltmp236 and Ltmp237
	.uleb128 Ltmp278-Lfunc_begin1           ;     jumps to Ltmp278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin1           ; >> Call Site 63 <<
	.uleb128 Lfunc_end1-Ltmp237             ;   Call between Ltmp237 and Lfunc_end1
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
Ltmp425:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp425
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __mw_createWindowForApp_block_invoke_2
___mw_createWindowForApp_block_invoke_2: ; @__mw_createWindowForApp_block_invoke_2
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_7
; %bb.1:
	mov	x19, x0
	ldr	x8, [x0, #40]
Lloh354:
	adrp	x9, _mwGeneration@PAGE
Lloh355:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB8_7
; %bb.2:
	ldr	x0, [x19, #32]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB8_7
; %bb.3:
	ldr	x0, [x19, #32]
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh361:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
	bl	_objc_msgSend
Lloh362:
	adrp	x0, _mwSceneOwner@PAGE
Lloh363:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	bl	_rl_hook_owner_scope
	mov	x20, x0
	ldr	x0, [x19, #32]
Ltmp279:
	bl	_mw_keyboard_attach
Ltmp280:
; %bb.4:
	mov	w19, #0                         ; =0x0
LBB8_5:
Ltmp282:
	mov	x0, x20
	bl	_rl_hook_owner_scope
Ltmp283:
; %bb.6:
	cbnz	w19, LBB8_8
LBB8_7:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB8_8:
Ltmp285:
	bl	_objc_exception_rethrow
Ltmp286:
; %bb.9:
	brk	#0x1
LBB8_10:
Ltmp287:
	mov	x19, x0
	b	LBB8_12
LBB8_11:
Ltmp284:
	mov	x8, x19
	mov	x19, x0
	cbz	w8, LBB8_13
LBB8_12:
Ltmp288:
	bl	_objc_end_catch
Ltmp289:
LBB8_13:
	mov	x0, x19
	bl	__Unwind_Resume
LBB8_14:
Ltmp290:
	bl	_objc_terminate
LBB8_15:
Ltmp281:
	bl	_objc_begin_catch
	mov	w19, #1                         ; =0x1
	b	LBB8_5
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp279-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp279
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp279-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp280-Ltmp279                ;   Call between Ltmp279 and Ltmp280
	.uleb128 Ltmp281-Lfunc_begin2           ;     jumps to Ltmp281
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp282-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp283-Ltmp282                ;   Call between Ltmp282 and Ltmp283
	.uleb128 Ltmp284-Lfunc_begin2           ;     jumps to Ltmp284
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp285-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.uleb128 Ltmp287-Lfunc_begin2           ;     jumps to Ltmp287
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp288-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp289-Ltmp288                ;   Call between Ltmp288 and Ltmp289
	.uleb128 Ltmp290-Lfunc_begin2           ;     jumps to Ltmp290
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp289-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Lfunc_end2-Ltmp289             ;   Call between Ltmp289 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
	.private_extern	___copy_helper_block_e8_32s40s48s ; -- Begin function __copy_helper_block_e8_32s40s48s
	.globl	___copy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s48s
	.p2align	2
___copy_helper_block_e8_32s40s48s:      ; @__copy_helper_block_e8_32s40s48s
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
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x0, [x19, #40]
	bl	_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp426
	brk	#0xc471
Ltmp426:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s48s ; -- Begin function __destroy_helper_block_e8_32s40s48s
	.globl	___destroy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s48s
	.p2align	2
___destroy_helper_block_e8_32s40s48s:   ; @__destroy_helper_block_e8_32s40s48s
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
	ldr	x0, [x0, #48]
	bl	_objc_release
	ldr	x0, [x19, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp427
	brk	#0xc471
Ltmp427:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_02b9838f
lCPI13_0:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI13_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
lCPI13_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_02b9838f:              ; @_logosLocalCtor_02b9838f
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1104
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
Lloh364:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh365:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh366:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	bl	_objc_autoreleasePoolPush
	mov	x19, x0
Lloh367:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGE
Lloh368:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGEOFF]
	bl	_objc_opt_new
	adrp	x9, __activeAssertions@PAGE
	ldr	x8, [x9, __activeAssertions@PAGEOFF]
	str	x0, [x9, __activeAssertions@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh369:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh370:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Lloh373:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGE
Lloh374:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh376:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp]
Lloh379:
	adrp	x0, l__unnamed_cfstring_.179@PAGE
Lloh380:
	add	x0, x0, l__unnamed_cfstring_.179@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh381:
	adrp	x0, l_.str.185@PAGE
Lloh382:
	add	x0, x0, l_.str.185@PAGEOFF
	bl	_rl_getClass
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Lloh385:
	adrp	x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh386:
	add	x3, x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh387:
	adrp	x0, l_.str.188@PAGE
Lloh388:
	add	x0, x0, l_.str.188@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh389:
	adrp	x8, lCPI13_0@PAGE
Lloh390:
	ldr	d0, [x8, lCPI13_0@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #72]
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #72
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #72]
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #72
	mov	x0, x20
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #72]
Lloh395:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh396:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #72
	mov	x0, x20
	bl	_rl_class_addMethod
Lloh397:
	adrp	x0, l_.str.196@PAGE
Lloh398:
	add	x0, x0, l_.str.196@PAGEOFF
	bl	_rl_getClass
	mov	x22, x0
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh400:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
Lloh401:
	adrp	x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh402:
	add	x3, x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh404:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
Lloh405:
	adrp	x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGE
Lloh406:
	add	x3, x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x22
	mov	x1, x21
	bl	_MSHookMessageEx
Lloh407:
	adrp	x8, lCPI13_1@PAGE
Lloh408:
	ldr	d0, [x8, lCPI13_1@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #72]
	strb	wzr, [sp, #76]
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh410:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #72
	mov	x0, x22
	mov	x1, x23
	bl	_rl_class_addMethod
Lloh411:
	adrp	x0, l_.str.203@PAGE
Lloh412:
	add	x0, x0, l_.str.203@PAGEOFF
	bl	_rl_getClass
	mov	x22, x0
Lloh413:
	adrp	x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh414:
	add	x3, x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh415:
	adrp	x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGE
Lloh416:
	add	x3, x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x22
	mov	x1, x21
	bl	_MSHookMessageEx
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #72]
	strb	wzr, [sp, #76]
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #72
	mov	x0, x22
	mov	x1, x23
	bl	_rl_class_addMethod
Lloh417:
	adrp	x0, l_.str.204@PAGE
Lloh418:
	add	x0, x0, l_.str.204@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
	bl	_rl_object_getClass
	mov	x21, x0
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh420:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Lloh421:
	adrp	x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh422:
	add	x3, x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh424:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Lloh425:
	adrp	x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh426:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh427:
	adrp	x0, l_.str.209@PAGE
Lloh428:
	add	x0, x0, l_.str.209@PAGEOFF
	bl	_rl_getClass
	mov	x21, x0
	bl	_rl_object_getClass
	mov	x22, x0
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Lloh431:
	adrp	x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh432:
	add	x3, x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Lloh433:
	adrp	x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh434:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x22
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh435:
	adrp	x0, l_.str.212@PAGE
Lloh436:
	add	x0, x0, l_.str.212@PAGEOFF
Lloh437:
	adrp	x1, ___block_literal_global@PAGE
Lloh438:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_native_lifecycle
Lloh439:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.214@PAGE
Lloh440:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.214@PAGEOFF]
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.216@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.216@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh444:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Lloh447:
	adrp	x2, l__unnamed_cfstring_.221@PAGE
Lloh448:
	add	x2, x2, l__unnamed_cfstring_.221@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	cbz	w22, LBB13_2
; %bb.1:
Lloh449:
	adrp	x8, _mwGeneration@PAGE
Lloh450:
	ldr	x22, [x8, _mwGeneration@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x8, sp, #32
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #32]
Lloh451:
	adrp	x9, lCPI13_2@PAGE
Lloh452:
	ldr	d0, [x9, lCPI13_2@PAGEOFF]
	str	d0, [sp, #40]
	add	x8, x8, #16
	adrp	x16, ____logosLocalCtor_02b9838f_block_invoke_2@PAGE
	add	x16, x16, ____logosLocalCtor_02b9838f_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh453:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh454:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #48]
	str	x22, [sp, #64]
	add	x0, sp, #32
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB13_2:
	mov	x0, x19
	bl	_objc_autoreleasePoolPop
	ldur	x8, [x29, #-56]
Lloh455:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh456:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh457:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_4
; %bb.3:
	add	sp, sp, #1104
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB13_4:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh447, Lloh448
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpAdrp	Lloh439, Lloh441
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpAdrp	Lloh407, Lloh409
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpAdd	Lloh405, Lloh406
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdd	Lloh401, Lloh402
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdrp	Lloh389, Lloh391
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpAdrp	Lloh373, Lloh375
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh369, Lloh371
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpLdrGotLdr	Lloh364, Lloh365, Lloh366
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpLdrGotLdr	Lloh455, Lloh456, Lloh457
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$
__logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$: ; @"_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh458:
	adrp	x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh459:
	ldr	x8, [x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF]
	blraaz	x8
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_2
; %bb.1:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp428
	brk	#0xc471
Ltmp428:
	b	_mw_setupPassthroughWindowIfNeeded
LBB14_2:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh458, Lloh459
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_bundleIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_sceneIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap
__logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap: ; @"_logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap"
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
	bl	_objc_retain
	mov	x19, x0
	bl	_rl_object_getClass
Lloh460:
	adrp	x1, l_.str.353@PAGE
Lloh461:
	add	x1, x1, l_.str.353@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB17_2
; %bb.1:
	bl	_rl_ivar_getOffset
	ldr	x0, [x19, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB17_3
LBB17_2:
	mov	x20, #0                         ; =0x0
LBB17_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp429
	brk	#0xc471
Ltmp429:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh460, Lloh461
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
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
Lloh462:
	adrp	x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh463:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	bl	_mw_attachLongPress
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh462, Lloh463
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow"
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
Lloh464:
	adrp	x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGE
Lloh465:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow@PAGEOFF]
	blraaz	x8
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_3
; %bb.1:
Lloh466:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh467:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB19_3
; %bb.2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp430
	brk	#0xc471
Ltmp430:
	b	_mw_attachLongPress
LBB19_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpLdr	Lloh466, Lloh467
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$
lCPI20_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB20_19
; %bb.1:
	pacibsp
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
Lloh468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.376@PAGE
Lloh469:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.376@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB20_18
; %bb.2:
Lloh470:
	adrp	x0, l__unnamed_cfstring_.379@PAGE
Lloh471:
	add	x0, x0, l__unnamed_cfstring_.379@PAGEOFF
	bl	_rl_log
Lloh472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.381@PAGE
Lloh473:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.381@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB20_5
; %bb.3:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB20_5
; %bb.4:
	mov	x19, x0
	str	x0, [sp]
Lloh474:
	adrp	x0, l__unnamed_cfstring_.384@PAGE
Lloh475:
	add	x0, x0, l__unnamed_cfstring_.384@PAGEOFF
	bl	_rl_log
	b	LBB20_6
LBB20_5:
	mov	x0, x20
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh476:
	adrp	x0, l__unnamed_cfstring_.384@PAGE
Lloh477:
	add	x0, x0, l__unnamed_cfstring_.384@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB20_18
LBB20_6:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh478:
	adrp	x0, l__unnamed_cfstring_.387@PAGE
Lloh479:
	add	x0, x0, l__unnamed_cfstring_.387@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB20_17
; %bb.7:
Lloh480:
	adrp	x0, l__unnamed_cfstring_.75@PAGE
Lloh481:
	add	x0, x0, l__unnamed_cfstring_.75@PAGEOFF
	bl	_rl_NSClassFromString
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh483:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh487:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB20_15
; %bb.8:
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.389@PAGE
Lloh489:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.389@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB20_15
; %bb.9:
Lloh490:
	adrp	x8, _mwGeneration@PAGE
Lloh491:
	ldr	x26, [x8, _mwGeneration@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh492:
	adrp	x9, lCPI20_0@PAGE
Lloh493:
	ldr	d0, [x9, lCPI20_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, ____logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$_block_invoke@PAGE
	add	x16, x16, ____logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh494:
	adrp	x8, "___block_descriptor_56_e8_32s40s_e5_v8?0l"@PAGE
Lloh495:
	add	x8, x8, "___block_descriptor_56_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	str	x26, [sp, #72]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #56]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #64]
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x26
	bl	_dispatch_async
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
Lloh496:
	adrp	x0, l__unnamed_cfstring_.395@PAGE
Lloh497:
	add	x0, x0, l__unnamed_cfstring_.395@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB20_14
; %bb.10:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh498:
	adrp	x0, l__unnamed_cfstring_.398@PAGE
Lloh499:
	add	x0, x0, l__unnamed_cfstring_.398@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh501:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB20_13
; %bb.11:
Lloh502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh503:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB20_13
; %bb.12:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB20_13:
	mov	x0, x24
	bl	_objc_release
LBB20_14:
	ldr	x0, [sp, #64]
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
	b	LBB20_16
LBB20_15:
	str	x20, [sp]
Lloh504:
	adrp	x0, l__unnamed_cfstring_.392@PAGE
Lloh505:
	add	x0, x0, l__unnamed_cfstring_.392@PAGEOFF
	bl	_rl_log
LBB20_16:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB20_17:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB20_18:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
LBB20_19:
	ret
	.loh AdrpLdr	Lloh468, Lloh469
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpAdd	Lloh494, Lloh495
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpAdd	Lloh504, Lloh505
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$
__logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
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
Lloh506:
	adrp	x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh507:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	bl	_mw_attachLongPress
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh506, Lloh507
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$didMoveToWindow
__logos_method$_ungrouped$SBAppSwitcherPageView$didMoveToWindow: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$didMoveToWindow"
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
Lloh508:
	adrp	x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGE
Lloh509:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow@PAGEOFF]
	blraaz	x8
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB22_3
; %bb.1:
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB22_3
; %bb.2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp431
	brk	#0xc471
Ltmp431:
	b	_mw_attachLongPress
LBB22_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdr	Lloh510, Lloh511
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$
lCPI23_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB23_16
; %bb.1:
	pacibsp
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
	mov	x19, x0
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.376@PAGE
Lloh513:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.376@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB23_15
; %bb.2:
Lloh514:
	adrp	x0, l__unnamed_cfstring_.405@PAGE
Lloh515:
	add	x0, x0, l__unnamed_cfstring_.405@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh516:
	adrp	x0, l__unnamed_cfstring_.408@PAGE
Lloh517:
	add	x0, x0, l__unnamed_cfstring_.408@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB23_14
; %bb.3:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh518:
	adrp	x0, l__unnamed_cfstring_.387@PAGE
Lloh519:
	add	x0, x0, l__unnamed_cfstring_.387@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB23_13
; %bb.4:
Lloh520:
	adrp	x0, l__unnamed_cfstring_.75@PAGE
Lloh521:
	add	x0, x0, l__unnamed_cfstring_.75@PAGEOFF
	bl	_rl_NSClassFromString
Lloh522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh523:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh526:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh527:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB23_12
; %bb.5:
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.389@PAGE
Lloh529:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.389@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	cbz	w0, LBB23_12
; %bb.6:
Lloh530:
	adrp	x8, _mwGeneration@PAGE
Lloh531:
	ldr	x26, [x8, _mwGeneration@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh532:
	adrp	x9, lCPI23_0@PAGE
Lloh533:
	ldr	d0, [x9, lCPI23_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, ____logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$_block_invoke@PAGE
	add	x16, x16, ____logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh534:
	adrp	x8, "___block_descriptor_56_e8_32s40s_e5_v8?0l"@PAGE
Lloh535:
	add	x8, x8, "___block_descriptor_56_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	str	x26, [sp, #72]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #56]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #64]
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x26
	bl	_dispatch_async
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
Lloh536:
	adrp	x0, l__unnamed_cfstring_.395@PAGE
Lloh537:
	add	x0, x0, l__unnamed_cfstring_.395@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB23_11
; %bb.7:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh538:
	adrp	x0, l__unnamed_cfstring_.398@PAGE
Lloh539:
	add	x0, x0, l__unnamed_cfstring_.398@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh541:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_10
; %bb.8:
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh543:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_10
; %bb.9:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB23_10:
	mov	x0, x24
	bl	_objc_release
LBB23_11:
	ldr	x0, [sp, #64]
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
LBB23_12:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB23_13:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB23_14:
	mov	x0, x19
	bl	_objc_release
LBB23_15:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
LBB23_16:
	ret
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh542, Lloh543
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBIconView$applicationShortcutItems
__logos_method$_ungrouped$SBIconView$applicationShortcutItems: ; @"_logos_method$_ungrouped$SBIconView$applicationShortcutItems"
	.cfi_startproc
; %bb.0:
	pacibsp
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
	mov	x20, x0
Lloh544:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh545:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh546:
	ldr	x8, [x8]
	str	x8, [sp, #8]
Lloh547:
	adrp	x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh548:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	tbz	w8, #0, LBB24_7
; %bb.1:
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh550:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbnz	w0, #0, LBB24_3
; %bb.2:
Lloh551:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.412@PAGE
Lloh552:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.412@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_7
LBB24_3:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB24_7
; %bb.4:
	mov	x20, x0
Lloh553:
	adrp	x0, l__unnamed_cfstring_.415@PAGE
Lloh554:
	add	x0, x0, l__unnamed_cfstring_.415@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB24_8
; %bb.5:
	bl	_objc_alloc_init
	mov	x21, x0
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.420@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.420@PAGEOFF]
Lloh557:
	adrp	x2, l__unnamed_cfstring_.418@PAGE
Lloh558:
	add	x2, x2, l__unnamed_cfstring_.418@PAGEOFF
	bl	_objc_msgSend
Lloh559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.422@PAGE
Lloh560:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.422@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.424@PAGE
Lloh562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.424@PAGEOFF]
Lloh563:
	adrp	x2, l__unnamed_cfstring_.176@PAGE
Lloh564:
	add	x2, x2, l__unnamed_cfstring_.176@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x19, LBB24_9
; %bb.6:
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB24_10
LBB24_7:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB24_12
LBB24_8:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB24_11
LBB24_9:
	str	x21, [sp]
Lloh567:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh568:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
	mov	x2, sp
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB24_10:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
LBB24_11:
	mov	x0, x20
	bl	_objc_release
LBB24_12:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #8]
Lloh571:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh572:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh573:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB24_14
; %bb.13:
	mov	x0, x22
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp432
	brk	#0xc471
Ltmp432:
	b	_objc_autoreleaseReturnValue
LBB24_14:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpLdrGotLdr	Lloh544, Lloh545, Lloh546
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdrp	Lloh567, Lloh569
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdrGotLdr	Lloh571, Lloh572, Lloh573
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_3
; %bb.1:
Lloh574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh575:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Lloh578:
	adrp	x2, l__unnamed_cfstring_.176@PAGE
Lloh579:
	add	x2, x2, l__unnamed_cfstring_.176@PAGEOFF
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB25_3
; %bb.2:
	mov	x0, x20
	bl	_mw_openInWindow
	b	LBB25_4
LBB25_3:
Lloh580:
	adrp	x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh581:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
LBB25_4:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp433
	brk	#0xc471
Ltmp433:
	b	_objc_release
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpLdr	Lloh580, Lloh581
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$
__logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$: ; @"_logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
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
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	bl	_mw_handleShortcut
	tbz	w0, #0, LBB26_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB26_3
LBB26_2:
Lloh582:
	adrp	x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh583:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
	mov	x21, x0
LBB26_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh582, Lloh583
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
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
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	_mw_handleShortcut
	tbnz	w0, #0, LBB27_2
; %bb.1:
Lloh584:
	adrp	x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh585:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
LBB27_2:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp434
	brk	#0xc471
Ltmp434:
	b	_objc_release
	.loh AdrpLdr	Lloh584, Lloh585
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_02b9838f_block_invoke
____logosLocalCtor_02b9838f_block_invoke: ; @___logosLocalCtor_02b9838f_block_invoke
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
	sub	sp, sp, #1040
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
Lloh586:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh587:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh588:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh589:
	adrp	x8, _mwGeneration@PAGE
	ldr	x9, [x8, _mwGeneration@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _mwGeneration@PAGEOFF]
Lloh590:
	adrp	x8, _mwEnabled@PAGE
	strb	w1, [x8, _mwEnabled@PAGEOFF]
	cbz	w1, LBB28_2
; %bb.1:
	bl	_mw_runtimeActivate
	b	LBB28_44
LBB28_2:
Lloh591:
	adrp	x0, _mwSceneOwner@PAGE
Lloh592:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	bl	_rl_hooks_set_owner_active
	bl	_mw_stopFollowingDisplay
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	adrp	x21, _mwLaunchTimers@PAGE
	ldr	x0, [x21, _mwLaunchTimers@PAGEOFF]
Lloh593:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh594:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh596:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	add	x2, sp, #320
	sub	x3, x29, #224
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB28_9
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #336]
	ldr	x23, [x8]
LBB28_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_5 Depth 2
	mov	x24, #0                         ; =0x0
LBB28_5:                                ;   Parent Loop BB28_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB28_7
; %bb.6:                                ;   in Loop: Header=BB28_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB28_7:                                ;   in Loop: Header=BB28_5 Depth=2
	ldr	x8, [sp, #328]
	ldr	x0, [x8, x24, lsl #3]
	bl	_dispatch_source_cancel
	add	x24, x24, #1
	subs	x22, x22, #1
	b.ne	LBB28_5
; %bb.8:                                ;   in Loop: Header=BB28_4 Depth=1
	add	x2, sp, #320
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB28_4
LBB28_9:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _mwLaunchTimers@PAGEOFF]
Lloh597:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh598:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
Lloh599:
	adrp	x8, _mwGestures@PAGE
Lloh600:
	ldr	x0, [x8, _mwGestures@PAGEOFF]
Lloh601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x22, x0
	add	x2, sp, #256
	add	x3, sp, #768
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB28_18
; %bb.10:
	mov	x23, x0
	ldr	x8, [sp, #272]
	ldr	x20, [x8]
Lloh603:
	adrp	x24, l_.str.360@PAGE
Lloh604:
	add	x24, x24, l_.str.360@PAGEOFF
LBB28_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_12 Depth 2
	mov	x25, #0                         ; =0x0
Lloh605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh606:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Lloh607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh608:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
LBB28_12:                               ;   Parent Loop BB28_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB28_14
; %bb.13:                               ;   in Loop: Header=BB28_12 Depth=2
	mov	x0, x22
	bl	_objc_enumerationMutation
LBB28_14:                               ;   in Loop: Header=BB28_12 Depth=2
	ldr	x8, [sp, #264]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, LBB28_16
; %bb.15:                               ;   in Loop: Header=BB28_12 Depth=2
	mov	x0, x28
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x24
	mov	x2, #0                          ; =0x0
	mov	w3, #769                        ; =0x301
	bl	_rl_objc_setAssociatedObject
LBB28_16:                               ;   in Loop: Header=BB28_12 Depth=2
	mov	x0, x28
	bl	_objc_release
	add	x25, x25, #1
	subs	x23, x23, #1
	b.ne	LBB28_12
; %bb.17:                               ;   in Loop: Header=BB28_11 Depth=1
	add	x2, sp, #256
	add	x3, sp, #768
	mov	x0, x22
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB28_11
LBB28_18:
	mov	x0, x22
	bl	_objc_release
Lloh609:
	adrp	x8, _mwGestures@PAGE
Lloh610:
	ldr	x0, [x8, _mwGestures@PAGEOFF]
	ldr	x20, [sp, #56]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
Lloh611:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh612:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh614:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh616:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x25, [sp, #16]                  ; 8-byte Folded Reload
	mov	x1, x25
	bl	_objc_msgSend
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh618:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh620:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
	bl	_objc_msgSend
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh622:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
Lloh623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh624:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
	add	x2, sp, #192
	add	x3, sp, #640
	mov	x0, x25
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB28_27
; %bb.19:
	mov	x27, x0
	ldr	x8, [sp, #208]
	ldr	x20, [x8]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGE
LBB28_20:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_21 Depth 2
	mov	x26, #0                         ; =0x0
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh626:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
LBB28_21:                               ;   Parent Loop BB28_20 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB28_23
; %bb.22:                               ;   in Loop: Header=BB28_21 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB28_23:                               ;   in Loop: Header=BB28_21 Depth=2
	ldr	x8, [sp, #200]
	ldr	x21, [x8, x26, lsl #3]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB28_25
; %bb.24:                               ;   in Loop: Header=BB28_21 Depth=2
	mov	x0, x21
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB28_25:                               ;   in Loop: Header=BB28_21 Depth=2
	add	x26, x26, #1
	subs	x27, x27, #1
	b.ne	LBB28_21
; %bb.26:                               ;   in Loop: Header=BB28_20 Depth=1
	add	x2, sp, #192
	add	x3, sp, #640
	mov	x0, x25
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x27, x0
	cbnz	x0, LBB28_20
LBB28_27:
	mov	x0, x25
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_retain
	mov	x25, x0
	add	x2, sp, #128
	add	x3, sp, #512
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB28_34
; %bb.28:
	mov	x26, x0
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
LBB28_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_30 Depth 2
	mov	x22, #0                         ; =0x0
Lloh627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh628:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
Lloh629:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh630:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
LBB28_30:                               ;   Parent Loop BB28_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB28_32
; %bb.31:                               ;   in Loop: Header=BB28_30 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB28_32:                               ;   in Loop: Header=BB28_30 Depth=2
	ldr	x8, [sp, #136]
	ldr	x21, [x8, x22, lsl #3]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x28
	mov	x2, x21
	bl	_objc_msgSend
	add	x22, x22, #1
	subs	x26, x26, #1
	b.ne	LBB28_30
; %bb.33:                               ;   in Loop: Header=BB28_29 Depth=1
	add	x2, sp, #128
	add	x3, sp, #512
	mov	x0, x25
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB28_29
LBB28_34:
	mov	x0, x25
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
Lloh631:
	adrp	x8, __activeAssertions@PAGE
Lloh632:
	ldr	x0, [x8, __activeAssertions@PAGEOFF]
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #64
	add	x3, sp, #384
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB28_43
; %bb.35:
	mov	x26, x0
	ldr	x8, [sp, #80]
	ldr	x20, [x8]
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.2@PAGE
LBB28_36:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_37 Depth 2
	mov	x23, #0                         ; =0x0
	ldr	x27, [x22, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
LBB28_37:                               ;   Parent Loop BB28_36 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB28_39
; %bb.38:                               ;   in Loop: Header=BB28_37 Depth=2
	mov	x0, x21
	bl	_objc_enumerationMutation
LBB28_39:                               ;   in Loop: Header=BB28_37 Depth=2
	ldr	x8, [sp, #72]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB28_41
; %bb.40:                               ;   in Loop: Header=BB28_37 Depth=2
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
LBB28_41:                               ;   in Loop: Header=BB28_37 Depth=2
	add	x23, x23, #1
	subs	x26, x26, #1
	b.ne	LBB28_37
; %bb.42:                               ;   in Loop: Header=BB28_36 Depth=1
	add	x2, sp, #64
	add	x3, sp, #384
	mov	x0, x21
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB28_36
LBB28_43:
	mov	x0, x21
	bl	_objc_release
Lloh633:
	adrp	x8, __activeAssertions@PAGE
Lloh634:
	ldr	x0, [x8, __activeAssertions@PAGEOFF]
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	bl	_mw_keyboard_detach_all
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x20, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh636:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh638:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB28_44:
	ldur	x8, [x29, #-96]
Lloh639:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh640:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh641:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_46
; %bb.45:
	mov	w0, #1                          ; =0x1
	add	sp, sp, #1040
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB28_46:
	bl	___stack_chk_fail
	.loh AdrpAdrp	Lloh589, Lloh590
	.loh AdrpLdrGotLdr	Lloh586, Lloh587, Lloh588
	.loh AdrpLdr	Lloh595, Lloh596
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpAdrp	Lloh599, Lloh601
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpAdrp	Lloh605, Lloh607
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpAdrp	Lloh611, Lloh613
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpAdrp	Lloh627, Lloh629
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpLdrGotLdr	Lloh639, Lloh640, Lloh641
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_02b9838f_block_invoke_2
____logosLocalCtor_02b9838f_block_invoke_2: ; @___logosLocalCtor_02b9838f_block_invoke_2
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh642:
	adrp	x9, _mwGeneration@PAGE
Lloh643:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB29_3
; %bb.2:
Ltmp291:
	bl	_mw_runtimeActivate
Ltmp292:
LBB29_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB29_4:
Ltmp293:
	bl	_objc_begin_catch
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp435
	brk	#0xc471
Ltmp435:
	b	_objc_end_catch
	.loh AdrpLdr	Lloh642, Lloh643
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp291-Lfunc_begin3           ; >> Call Site 1 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp293-Lfunc_begin3           ;     jumps to Ltmp293
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp292-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Lfunc_end3-Ltmp292             ;   Call between Ltmp292 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp436:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp436
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_runtimeActivate
_mw_runtimeActivate:                    ; @mw_runtimeActivate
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
Lloh644:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh645:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh646:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB30_11
; %bb.1:
Lloh647:
	adrp	x0, l_.str.196@PAGE
Lloh648:
	add	x0, x0, l_.str.196@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB30_3
; %bb.2:
Lloh651:
	adrp	x0, l_.str.203@PAGE
Lloh652:
	add	x0, x0, l_.str.203@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x19, x20
LBB30_3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
Lloh653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh654:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB30_10
; %bb.4:
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
LBB30_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB30_6 Depth 2
	mov	x23, #0                         ; =0x0
LBB30_6:                                ;   Parent Loop BB30_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB30_8
; %bb.7:                                ;   in Loop: Header=BB30_6 Depth=2
	mov	x0, x19
	bl	_objc_enumerationMutation
LBB30_8:                                ;   in Loop: Header=BB30_6 Depth=2
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	_mw_attachLongPress
	add	x23, x23, #1
	subs	x21, x21, #1
	b.ne	LBB30_6
; %bb.9:                                ;   in Loop: Header=BB30_5 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x21, x0
	cbnz	x0, LBB30_5
LBB30_10:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB30_11:
	ldur	x8, [x29, #-56]
Lloh655:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh656:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh657:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_13
; %bb.12:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB30_13:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh644, Lloh645, Lloh646
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdrGotLdr	Lloh655, Lloh656, Lloh657
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_startFollowingDisplay_block_invoke
___mw_startFollowingDisplay_block_invoke: ; @__mw_startFollowingDisplay_block_invoke
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
Lloh658:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh659:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh660:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_mw_hasManagedScenes
	cbz	w0, LBB31_24
; %bb.1:
Ltmp294:
	bl	_mw_followActiveDisplay
Ltmp295:
; %bb.2:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh662:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp296:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp297:
; %bb.3:
	mov	x19, x0
	cbz	x0, LBB31_23
; %bb.4:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh664:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp298:
	bl	_objc_msgSend
Ltmp299:
; %bb.5:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh666:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp300:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp301:
; %bb.6:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh668:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
Ltmp302:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp303:
; %bb.7:
	mov	x22, x0
Lloh669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh670:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
Ltmp304:
	bl	_objc_msgSend
Ltmp305:
; %bb.8:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh671:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh672:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp306:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp307:
; %bb.9:
	mov	x23, x0
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	cbz	x0, LBB31_21
; %bb.10:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x27, _OBJC_SELECTOR_REFERENCES_.250@PAGE
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGE
LBB31_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB31_12 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x24, [x27, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
LBB31_12:                               ;   Parent Loop BB31_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB31_14
; %bb.13:                               ;   in Loop: Header=BB31_12 Depth=2
Ltmp309:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp310:
LBB31_14:                               ;   in Loop: Header=BB31_12 Depth=2
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.70@PAGEOFF]
Ltmp311:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp312:
; %bb.15:                               ;   in Loop: Header=BB31_12 Depth=2
Ltmp313:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp314:
; %bb.16:                               ;   in Loop: Header=BB31_12 Depth=2
	tbz	w0, #0, LBB31_18
; %bb.17:                               ;   in Loop: Header=BB31_12 Depth=2
Ltmp315:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp316:
LBB31_18:                               ;   in Loop: Header=BB31_12 Depth=2
	add	x20, x20, #1
	subs	x23, x23, #1
	b.ne	LBB31_12
; %bb.19:                               ;   in Loop: Header=BB31_11 Depth=1
Ltmp318:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp319:
; %bb.20:                               ;   in Loop: Header=BB31_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB31_11
LBB31_21:
Ltmp321:
	mov	x0, x21
	bl	_objc_release
Ltmp322:
; %bb.22:
Ltmp323:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp324:
LBB31_23:
Ltmp325:
	mov	x0, x19
	bl	_objc_release
Ltmp326:
LBB31_24:
	ldur	x8, [x29, #-96]
Lloh673:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh674:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh675:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB31_26
; %bb.25:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB31_26:
	bl	___stack_chk_fail
LBB31_27:
Ltmp327:
LBB31_28:
	bl	__Unwind_Resume
LBB31_29:
Ltmp308:
	cbz	w1, LBB31_28
	b	LBB31_33
LBB31_30:
Ltmp320:
	b	LBB31_32
LBB31_31:
Ltmp317:
LBB31_32:
	mov	x8, x1
	cbz	w8, LBB31_28
LBB31_33:
	cmp	w1, #1
	b.ne	LBB31_28
; %bb.34:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB31_24
	.loh AdrpLdrGotLdr	Lloh658, Lloh659, Lloh660
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh669, Lloh670
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpLdrGotLdr	Lloh673, Lloh674, Lloh675
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp294-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp294
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp305-Ltmp294                ;   Call between Ltmp294 and Ltmp305
	.uleb128 Ltmp308-Lfunc_begin4           ;     jumps to Ltmp308
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp305-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp306-Ltmp305                ;   Call between Ltmp305 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.uleb128 Ltmp308-Lfunc_begin4           ;     jumps to Ltmp308
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp309-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp316-Ltmp309                ;   Call between Ltmp309 and Ltmp316
	.uleb128 Ltmp317-Lfunc_begin4           ;     jumps to Ltmp317
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp318-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp319-Ltmp318                ;   Call between Ltmp318 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin4           ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp326-Ltmp321                ;   Call between Ltmp321 and Ltmp326
	.uleb128 Ltmp327-Lfunc_begin4           ;     jumps to Ltmp327
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Lfunc_end4-Ltmp326             ;   Call between Ltmp326 and Lfunc_end4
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
Ltmp437:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp437
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$
__logos_method$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$: ; @"_logos_method$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	bl	_mw_hasManagedScenes
	tbz	w0, #0, LBB32_9
; %bb.1:
Lloh676:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh677:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh678:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh679:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh680:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.281@PAGE
Lloh681:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.281@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	cbz	w0, LBB32_11
; %bb.2:
Lloh682:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.283@PAGE
Lloh683:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
Ltmp328:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp329:
; %bb.3:
	mov	x25, x0
	cbz	x0, LBB32_10
; %bb.4:
Lloh684:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh685:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp330:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp331:
; %bb.5:
	tbz	w0, #0, LBB32_10
; %bb.6:
Ltmp332:
	mov	x0, x25
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp333:
; %bb.7:
Lloh686:
	adrp	x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh687:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
Ltmp334:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x25
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
Ltmp335:
; %bb.8:
	mov	x0, x25
	bl	_objc_release
	b	LBB32_12
LBB32_9:
Lloh688:
	adrp	x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh689:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
	b	LBB32_13
LBB32_10:
	mov	x0, x25
	bl	_objc_release
LBB32_11:
Lloh690:
	adrp	x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh691:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
LBB32_12:
	mov	x0, x24
	bl	_objc_release
LBB32_13:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp438
	brk	#0xc471
Ltmp438:
	b	_objc_release
LBB32_14:
Ltmp336:
	cmp	w1, #1
	b.ne	LBB32_16
; %bb.15:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB32_11
LBB32_16:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh678, Lloh679
	.loh AdrpAdrp	Lloh676, Lloh678
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpLdr	Lloh690, Lloh691
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp328-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp328
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp328-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp335-Ltmp328                ;   Call between Ltmp328 and Ltmp335
	.uleb128 Ltmp336-Lfunc_begin5           ;     jumps to Ltmp336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp335             ;   Call between Ltmp335 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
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
Ltmp439:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp439
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$
__logos_method$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$: ; @"_logos_method$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$"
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
	sub	sp, sp, #624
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
	mov	x22, x2
	mov	x19, x1
	mov	x21, x0
Lloh692:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh693:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh694:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	cbz	x2, LBB33_36
; %bb.1:
	bl	_mw_hasManagedScenes
	cbz	w0, LBB33_36
; %bb.2:
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
Lloh695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh700:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh701:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh702:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB33_13
; %bb.3:
	mov	x26, x0
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.294@PAGE
Lloh703:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh704:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
LBB33_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB33_5 Depth 2
	mov	x23, #0                         ; =0x0
	mov	x20, x8
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.294@PAGEOFF]
LBB33_5:                                ;   Parent Loop BB33_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB33_7
; %bb.6:                                ;   in Loop: Header=BB33_5 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB33_7:                                ;   in Loop: Header=BB33_5 Depth=2
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x23, lsl #3]
	bl	_objc_retainAutorelease
	mov	x1, x27
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x28, x0
	bl	_rl_object_getClass
	mov	x1, x24
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB33_9
; %bb.8:                                ;   in Loop: Header=BB33_5 Depth=2
	bl	_rl_ivar_getOffset
	ldr	x0, [x28, x0]
	bl	_objc_retain
	mov	x24, x0
	b	LBB33_10
LBB33_9:                                ;   in Loop: Header=BB33_5 Depth=2
	mov	x24, #0                         ; =0x0
LBB33_10:                               ;   in Loop: Header=BB33_5 Depth=2
	mov	x0, x28
	bl	_objc_release
	cbnz	x24, LBB33_15
; %bb.11:                               ;   in Loop: Header=BB33_5 Depth=2
	add	x23, x23, #1
	subs	x26, x26, #1
	b.ne	LBB33_5
; %bb.12:                               ;   in Loop: Header=BB33_4 Depth=1
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	mov	x8, x20
	cbnz	x0, LBB33_4
LBB33_13:
Lloh705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh706:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB33_33
; %bb.14:
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB33_33
LBB33_15:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #96
	add	x3, sp, #352
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB33_23
; %bb.16:
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.298@PAGE
LBB33_17:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB33_18 Depth 2
	mov	x23, #0                         ; =0x0
	ldr	x27, [x20, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
LBB33_18:                               ;   Parent Loop BB33_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB33_20
; %bb.19:                               ;   in Loop: Header=BB33_18 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB33_20:                               ;   in Loop: Header=BB33_18 Depth=2
	ldr	x8, [sp, #104]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x24
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	cbnz	w0, LBB33_32
; %bb.21:                               ;   in Loop: Header=BB33_18 Depth=2
	add	x23, x23, #1
	subs	x26, x26, #1
	b.ne	LBB33_18
; %bb.22:                               ;   in Loop: Header=BB33_17 Depth=1
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB33_17
LBB33_23:
	mov	x0, x25
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh709:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh710:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #224
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB33_31
; %bb.24:
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.223@PAGE
LBB33_25:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB33_26 Depth 2
	mov	x23, #0                         ; =0x0
	ldr	x27, [x20, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
LBB33_26:                               ;   Parent Loop BB33_25 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB33_28
; %bb.27:                               ;   in Loop: Header=BB33_26 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB33_28:                               ;   in Loop: Header=BB33_26 Depth=2
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x27
	mov	x2, x24
	bl	_objc_msgSend
	cbnz	w0, LBB33_37
; %bb.29:                               ;   in Loop: Header=BB33_26 Depth=2
	add	x23, x23, #1
	subs	x26, x26, #1
	b.ne	LBB33_26
; %bb.30:                               ;   in Loop: Header=BB33_25 Depth=1
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB33_25
LBB33_31:
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	b	LBB33_35
LBB33_32:
	str	x28, [sp]
Lloh711:
	adrp	x0, l__unnamed_cfstring_.301@PAGE
Lloh712:
	add	x0, x0, l__unnamed_cfstring_.301@PAGEOFF
	b	LBB33_38
LBB33_33:
Lloh713:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh714:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh716:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB33_35
; %bb.34:
Lloh717:
	adrp	x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh718:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	b	LBB33_39
LBB33_35:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB33_36:
Lloh719:
	adrp	x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh720:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	blraaz	x8
	b	LBB33_40
LBB33_37:
	str	x28, [sp]
Lloh721:
	adrp	x0, l__unnamed_cfstring_.304@PAGE
Lloh722:
	add	x0, x0, l__unnamed_cfstring_.304@PAGEOFF
LBB33_38:
	bl	_rl_log
Lloh723:
	adrp	x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh724:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB33_39:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB33_40:
	ldur	x8, [x29, #-96]
Lloh725:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh726:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh727:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB33_42
; %bb.41:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB33_42:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh692, Lloh693, Lloh694
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpAdrp	Lloh695, Lloh697
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpLdrGotLdr	Lloh725, Lloh726, Lloh727
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$MWSceneHooks$SBApplication$_didExitWithContext$
__logos_method$MWSceneHooks$SBApplication$_didExitWithContext$: ; @"_logos_method$MWSceneHooks$SBApplication$_didExitWithContext$"
	.cfi_startproc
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
	mov	x21, x1
	mov	x24, x0
Lloh728:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh729:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh730:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	bl	_mw_hasManagedScenes
	tbz	w0, #0, LBB34_15
; %bb.1:
Lloh731:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh732:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh734:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh736:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x0, x24
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB34_14
; %bb.2:
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB34_13
; %bb.3:
	stp	x24, x21, [sp, #8]              ; 16-byte Folded Spill
	str	x19, [sp, #24]                  ; 8-byte Folded Spill
Lloh737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh739:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh740:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_mw_keyboard_detach
Lloh743:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh744:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh747:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh748:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh750:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	_objc_release
Lloh751:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh752:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB34_12
; %bb.4:
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
LBB34_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB34_6 Depth 2
	mov	x19, #0                         ; =0x0
Lloh753:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh754:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
Lloh755:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh756:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
LBB34_6:                                ;   Parent Loop BB34_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB34_8
; %bb.7:                                ;   in Loop: Header=BB34_6 Depth=2
	mov	x0, x24
	bl	_objc_enumerationMutation
LBB34_8:                                ;   in Loop: Header=BB34_6 Depth=2
	ldr	x8, [sp, #40]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x20
	mov	x1, x27
	mov	x2, x23
	bl	_objc_msgSend
	cbz	w0, LBB34_10
; %bb.9:                                ;   in Loop: Header=BB34_6 Depth=2
	mov	x0, x22
	mov	x1, x28
	mov	x2, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
LBB34_10:                               ;   in Loop: Header=BB34_6 Depth=2
	add	x19, x19, #1
	subs	x26, x26, #1
	b.ne	LBB34_6
; %bb.11:                               ;   in Loop: Header=BB34_5 Depth=1
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB34_5
LBB34_12:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_mw_windowDidClose
	ldp	x21, x19, [sp, #16]             ; 16-byte Folded Reload
	ldr	x24, [sp, #8]                   ; 8-byte Folded Reload
LBB34_13:
	mov	x0, x23
	bl	_objc_release
LBB34_14:
Lloh757:
	adrp	x8, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGE
Lloh758:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGEOFF]
	mov	x0, x24
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
	mov	x0, x22
	bl	_objc_release
	b	LBB34_16
LBB34_15:
Lloh759:
	adrp	x8, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGE
Lloh760:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$@PAGEOFF]
	mov	x0, x24
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
LBB34_16:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh761:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh762:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh763:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB34_18
; %bb.17:
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	retab
LBB34_18:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh728, Lloh729, Lloh730
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdrp	Lloh731, Lloh733
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpLdr	Lloh751, Lloh752
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpLdr	Lloh747, Lloh748
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpAdrp	Lloh743, Lloh745
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpAdrp	Lloh739, Lloh741
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpAdrp	Lloh753, Lloh755
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpLdrGotLdr	Lloh761, Lloh762, Lloh763
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$
__logos_method$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$: ; @"_logos_method$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #416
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
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
Lloh764:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh765:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh766:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	tbnz	w2, #0, LBB35_53
; %bb.1:
	bl	_mw_hasManagedScenes
	cbz	w0, LBB35_53
; %bb.2:
Lloh767:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh768:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh769:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh770:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp337:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.3:
	mov	x22, x0
Lloh771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh772:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
Ltmp339:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.4:
	mov	x23, x0
Lloh773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh774:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	cbz	x0, LBB35_6
; %bb.5:
	mov	x0, x23
	bl	_objc_release
	b	LBB35_8
LBB35_6:
Lloh775:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh776:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
Ltmp341:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp342:
; %bb.7:
	mov	x26, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB35_52
LBB35_8:
Lloh777:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh778:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
Ltmp343:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp344:
; %bb.9:
	tbz	w0, #0, LBB35_50
; %bb.10:
Ltmp345:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp346:
; %bb.11:
	mov	x23, x0
	cbz	x0, LBB35_51
; %bb.12:
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.312@PAGE
Lloh780:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.312@PAGEOFF]
Ltmp348:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp349:
; %bb.13:
	tbz	w0, #0, LBB35_16
; %bb.14:
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
Ltmp350:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp351:
; %bb.15:
	mov	x24, x0
	cbnz	x0, LBB35_23
LBB35_16:
Lloh783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh784:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
Ltmp352:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp353:
; %bb.17:
	tbz	w0, #0, LBB35_51
; %bb.18:
Lloh785:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh786:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
Ltmp355:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp356:
; %bb.19:
	mov	x26, x0
Lloh787:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh788:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
Ltmp357:
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
Ltmp358:
; %bb.20:
	tbz	w0, #0, LBB35_57
; %bb.21:
Ltmp359:
	mov	x0, x26
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.22:
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x24, LBB35_51
LBB35_23:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Ltmp362:
	mov	x0, x22
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp363:
; %bb.24:
	mov	x25, x0
Lloh789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh790:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp364:
	add	x2, sp, #80
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp365:
; %bb.25:
	mov	x27, x0
	cbz	x0, LBB35_35
; %bb.26:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB35_27:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_28 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
LBB35_28:                               ;   Parent Loop BB35_27 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB35_30
; %bb.29:                               ;   in Loop: Header=BB35_28 Depth=2
Ltmp366:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp367:
LBB35_30:                               ;   in Loop: Header=BB35_28 Depth=2
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x22, lsl #3]
Ltmp368:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp369:
; %bb.31:                               ;   in Loop: Header=BB35_28 Depth=2
	cbnz	w0, LBB35_56
; %bb.32:                               ;   in Loop: Header=BB35_28 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB35_28
; %bb.33:                               ;   in Loop: Header=BB35_27 Depth=1
Ltmp371:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp372:
; %bb.34:                               ;   in Loop: Header=BB35_27 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
	cbnz	x0, LBB35_27
LBB35_35:
Ltmp377:
	mov	x0, x25
	bl	_objc_release
Ltmp378:
; %bb.36:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh791:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh792:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
Ltmp379:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp380:
; %bb.37:
Ltmp381:
	mov	x25, x0
	add	x2, sp, #16
	add	x3, sp, #144
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp382:
; %bb.38:
	mov	x27, x0
	cbz	x0, LBB35_48
; %bb.39:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB35_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_41 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
LBB35_41:                               ;   Parent Loop BB35_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB35_43
; %bb.42:                               ;   in Loop: Header=BB35_41 Depth=2
Ltmp383:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp384:
LBB35_43:                               ;   in Loop: Header=BB35_41 Depth=2
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x22, lsl #3]
Ltmp385:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp386:
; %bb.44:                               ;   in Loop: Header=BB35_41 Depth=2
	cbnz	w0, LBB35_58
; %bb.45:                               ;   in Loop: Header=BB35_41 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB35_41
; %bb.46:                               ;   in Loop: Header=BB35_40 Depth=1
Ltmp388:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp389:
; %bb.47:                               ;   in Loop: Header=BB35_40 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
	cbnz	x0, LBB35_40
LBB35_48:
Ltmp402:
	mov	x0, x25
	bl	_objc_release
Ltmp403:
; %bb.49:
Ltmp404:
	mov	x0, x24
	bl	_objc_release
Ltmp405:
	b	LBB35_51
LBB35_50:
	mov	x23, #0                         ; =0x0
LBB35_51:
Ltmp406:
	mov	x0, x23
	bl	_objc_release
Ltmp407:
LBB35_52:
Ltmp408:
	mov	x0, x22
	bl	_objc_release
Ltmp409:
LBB35_53:
Lloh793:
	adrp	x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh794:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp410:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
Ltmp411:
LBB35_54:
	ldur	x8, [x29, #-96]
Lloh795:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh796:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh797:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB35_63
; %bb.55:
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB35_56:
Lloh798:
	adrp	x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh799:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp374:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp375:
	b	LBB35_59
LBB35_57:
	mov	x0, x26
	bl	_objc_release
	b	LBB35_51
LBB35_58:
Lloh800:
	adrp	x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh801:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp391:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp392:
LBB35_59:
Ltmp394:
	mov	x0, x25
	bl	_objc_release
Ltmp395:
; %bb.60:
Ltmp396:
	mov	x0, x24
	bl	_objc_release
Ltmp397:
; %bb.61:
Ltmp398:
	mov	x0, x23
	bl	_objc_release
Ltmp399:
; %bb.62:
Ltmp400:
	mov	x0, x22
	bl	_objc_release
Ltmp401:
	b	LBB35_54
LBB35_63:
	bl	___stack_chk_fail
LBB35_64:
Ltmp390:
	b	LBB35_74
LBB35_65:
Ltmp373:
	b	LBB35_74
LBB35_66:
Ltmp393:
	b	LBB35_71
LBB35_67:
Ltmp361:
	b	LBB35_71
LBB35_68:
Ltmp376:
	b	LBB35_71
LBB35_69:
Ltmp354:
	b	LBB35_71
LBB35_70:
Ltmp347:
LBB35_71:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	b	LBB35_74
LBB35_72:
Ltmp387:
	b	LBB35_74
LBB35_73:
Ltmp370:
LBB35_74:
	cmp	w1, #1
	b.ne	LBB35_77
; %bb.75:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	b	LBB35_52
LBB35_76:
Ltmp412:
LBB35_77:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh764, Lloh765, Lloh766
	.loh AdrpLdr	Lloh769, Lloh770
	.loh AdrpAdrp	Lloh767, Lloh769
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpLdr	Lloh791, Lloh792
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpLdrGotLdr	Lloh795, Lloh796, Lloh797
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh800, Lloh801
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp337-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp337
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp337-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp340-Ltmp337                ;   Call between Ltmp337 and Ltmp340
	.uleb128 Ltmp412-Lfunc_begin6           ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp340-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp341-Ltmp340                ;   Call between Ltmp340 and Ltmp341
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp341-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp342-Ltmp341                ;   Call between Ltmp341 and Ltmp342
	.uleb128 Ltmp412-Lfunc_begin6           ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp342-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp343-Ltmp342                ;   Call between Ltmp342 and Ltmp343
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp343-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp346-Ltmp343                ;   Call between Ltmp343 and Ltmp346
	.uleb128 Ltmp347-Lfunc_begin6           ;     jumps to Ltmp347
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp348-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp353-Ltmp348                ;   Call between Ltmp348 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin6           ;     jumps to Ltmp354
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp360-Ltmp355                ;   Call between Ltmp355 and Ltmp360
	.uleb128 Ltmp361-Lfunc_begin6           ;     jumps to Ltmp361
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp360-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp362-Ltmp360                ;   Call between Ltmp360 and Ltmp362
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp362-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp365-Ltmp362                ;   Call between Ltmp362 and Ltmp365
	.uleb128 Ltmp376-Lfunc_begin6           ;     jumps to Ltmp376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp366-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp369-Ltmp366                ;   Call between Ltmp366 and Ltmp369
	.uleb128 Ltmp370-Lfunc_begin6           ;     jumps to Ltmp370
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp371-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp372-Ltmp371                ;   Call between Ltmp371 and Ltmp372
	.uleb128 Ltmp373-Lfunc_begin6           ;     jumps to Ltmp373
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp377-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp378-Ltmp377                ;   Call between Ltmp377 and Ltmp378
	.uleb128 Ltmp412-Lfunc_begin6           ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp379-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp382-Ltmp379                ;   Call between Ltmp379 and Ltmp382
	.uleb128 Ltmp393-Lfunc_begin6           ;     jumps to Ltmp393
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp383-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Ltmp386-Ltmp383                ;   Call between Ltmp383 and Ltmp386
	.uleb128 Ltmp387-Lfunc_begin6           ;     jumps to Ltmp387
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin6           ; >> Call Site 16 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp390-Lfunc_begin6           ;     jumps to Ltmp390
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp402-Lfunc_begin6           ; >> Call Site 17 <<
	.uleb128 Ltmp411-Ltmp402                ;   Call between Ltmp402 and Ltmp411
	.uleb128 Ltmp412-Lfunc_begin6           ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin6           ; >> Call Site 18 <<
	.uleb128 Ltmp375-Ltmp374                ;   Call between Ltmp374 and Ltmp375
	.uleb128 Ltmp376-Lfunc_begin6           ;     jumps to Ltmp376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp375-Lfunc_begin6           ; >> Call Site 19 <<
	.uleb128 Ltmp391-Ltmp375                ;   Call between Ltmp375 and Ltmp391
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp391-Lfunc_begin6           ; >> Call Site 20 <<
	.uleb128 Ltmp392-Ltmp391                ;   Call between Ltmp391 and Ltmp392
	.uleb128 Ltmp393-Lfunc_begin6           ;     jumps to Ltmp393
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp394-Lfunc_begin6           ; >> Call Site 21 <<
	.uleb128 Ltmp401-Ltmp394                ;   Call between Ltmp394 and Ltmp401
	.uleb128 Ltmp412-Lfunc_begin6           ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin6           ; >> Call Site 22 <<
	.uleb128 Lfunc_end6-Ltmp401             ;   Call between Ltmp401 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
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
Ltmp440:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp440
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$MWSceneHooks$FBSceneLayerManager$_setLayers$
__logos_method$MWSceneHooks$FBSceneLayerManager$_setLayers$: ; @"_logos_method$MWSceneHooks$FBSceneLayerManager$_setLayers$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh802:
	adrp	x8, __logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGE
Lloh803:
	ldr	x8, [x8, __logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$@PAGEOFF]
	blraaz	x8
	bl	_mw_hasManagedScenes
	cbz	w0, LBB36_2
; %bb.1:
Lloh804:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh805:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh807:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp441
	brk	#0xc471
Ltmp441:
	b	_objc_msgSend
LBB36_2:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpAdrp	Lloh804, Lloh806
	.loh AdrpLdr	Lloh804, Lloh805
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$MWScaleHooks$SBApplication$isMedusaCapable
__logos_method$MWScaleHooks$SBApplication$isMedusaCapable: ; @"_logos_method$MWScaleHooks$SBApplication$isMedusaCapable"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-64]!             ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x19, x1
	mov	x20, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	tbz	w8, #0, LBB37_7
; %bb.1:
	bl	_CFAbsoluteTimeGetCurrent
	mov.16b	v8, v0
	adrp	x21, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.checked@PAGE
	ldr	d0, [x21, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.checked@PAGEOFF]
	fsub	d1, d8, d0
	fcmp	d0, #0.0
	fmov	d0, #10.00000000
	fccmp	d1, d0, #0, ne
	adrp	x22, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs@PAGE
	b.le	LBB37_3
; %bb.2:
Lloh808:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.319@PAGE
Lloh809:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.319@PAGEOFF]
Lloh810:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.324@PAGE
Lloh811:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
Lloh812:
	adrp	x2, l__unnamed_cfstring_.322@PAGE
Lloh813:
	add	x2, x2, l__unnamed_cfstring_.322@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs@PAGEOFF]
	str	x0, [x22, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	str	d8, [x21, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.checked@PAGEOFF]
LBB37_3:
	ldr	x8, [x22, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs@PAGEOFF]
	cbz	x8, LBB37_7
; %bb.4:
Lloh814:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh815:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x22, __logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs@PAGEOFF]
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh817:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB37_6
; %bb.5:
	mov	x22, x0
Lloh818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB37_6:
	mov	x0, x21
	bl	_objc_release
LBB37_7:
Lloh820:
	adrp	x8, __logos_orig$MWScaleHooks$SBApplication$isMedusaCapable@PAGE
Lloh821:
	ldr	x2, [x8, __logos_orig$MWScaleHooks$SBApplication$isMedusaCapable@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp442
	brk	#0xc471
Ltmp442:
	braaz	x2
	.loh AdrpAdd	Lloh812, Lloh813
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpAdrp	Lloh808, Lloh810
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpLdr	Lloh814, Lloh815
	.loh AdrpLdr	Lloh818, Lloh819
	.loh AdrpLdr	Lloh820, Lloh821
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_bundleIDFromLayout
_mw_bundleIDFromLayout:                 ; @mw_bundleIDFromLayout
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
Lloh822:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh823:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh824:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB38_27
; %bb.1:
Lloh825:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh826:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB38_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh827:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh828:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB38_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.218@PAGE
LBB38_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB38_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
LBB38_5:                                ;   Parent Loop BB38_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB38_7
; %bb.6:                                ;   in Loop: Header=BB38_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB38_7:                                ;   in Loop: Header=BB38_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB38_9
; %bb.8:                                ;   in Loop: Header=BB38_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB38_15
LBB38_9:                                ;   in Loop: Header=BB38_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB38_5
; %bb.10:                               ;   in Loop: Header=BB38_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB38_4
LBB38_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB38_12:
Lloh829:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh830:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB38_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh831:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh832:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB38_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB38_31
LBB38_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB38_30
LBB38_16:
	mov	x0, x20
	bl	_objc_release
LBB38_17:
Lloh833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh834:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB38_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB38_23
LBB38_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh835:
	adrp	x1, l_.str.353@PAGE
Lloh836:
	add	x1, x1, l_.str.353@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB38_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB38_22
LBB38_21:
	mov	x20, #0                         ; =0x0
LBB38_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB38_27
LBB38_23:
Lloh837:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh838:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB38_28
; %bb.24:
Lloh841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh842:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh844:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB38_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB38_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB38_29
LBB38_27:
	mov	x23, #0                         ; =0x0
	b	LBB38_32
LBB38_28:
	mov	x23, #0                         ; =0x0
LBB38_29:
	mov	x0, x21
LBB38_30:
	bl	_objc_release
LBB38_31:
	mov	x0, x20
	bl	_objc_release
LBB38_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh845:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh846:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh847:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB38_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp443
	brk	#0xc471
Ltmp443:
	b	_objc_autoreleaseReturnValue
LBB38_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh822, Lloh823, Lloh824
	.loh AdrpLdr	Lloh825, Lloh826
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpLdr	Lloh843, Lloh844
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpLdrGotLdr	Lloh845, Lloh846, Lloh847
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_sceneIDFromLayout
_mw_sceneIDFromLayout:                  ; @mw_sceneIDFromLayout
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
Lloh848:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh849:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh850:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB39_27
; %bb.1:
Lloh851:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh852:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh853:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh854:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB39_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.359@PAGE
LBB39_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB39_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB39_5:                                ;   Parent Loop BB39_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB39_7
; %bb.6:                                ;   in Loop: Header=BB39_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB39_7:                                ;   in Loop: Header=BB39_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_9
; %bb.8:                                ;   in Loop: Header=BB39_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB39_15
LBB39_9:                                ;   in Loop: Header=BB39_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB39_5
; %bb.10:                               ;   in Loop: Header=BB39_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB39_4
LBB39_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB39_12:
Lloh855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh856:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh857:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh858:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB39_31
LBB39_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB39_30
LBB39_16:
	mov	x0, x20
	bl	_objc_release
LBB39_17:
Lloh859:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh860:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB39_23
LBB39_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh861:
	adrp	x1, l_.str.353@PAGE
Lloh862:
	add	x1, x1, l_.str.353@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB39_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB39_22
LBB39_21:
	mov	x20, #0                         ; =0x0
LBB39_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB39_27
LBB39_23:
Lloh863:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh864:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh865:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh866:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB39_28
; %bb.24:
Lloh867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh868:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh869:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh870:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB39_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB39_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB39_29
LBB39_27:
	mov	x23, #0                         ; =0x0
	b	LBB39_32
LBB39_28:
	mov	x23, #0                         ; =0x0
LBB39_29:
	mov	x0, x21
LBB39_30:
	bl	_objc_release
LBB39_31:
	mov	x0, x20
	bl	_objc_release
LBB39_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh871:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh872:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh873:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB39_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp444
	brk	#0xc471
Ltmp444:
	b	_objc_autoreleaseReturnValue
LBB39_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh848, Lloh849, Lloh850
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpLdr	Lloh855, Lloh856
	.loh AdrpLdr	Lloh857, Lloh858
	.loh AdrpLdr	Lloh859, Lloh860
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpLdr	Lloh865, Lloh866
	.loh AdrpLdr	Lloh863, Lloh864
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpLdrGotLdr	Lloh871, Lloh872, Lloh873
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_attachLongPress
_mw_attachLongPress:                    ; @mw_attachLongPress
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
Lloh874:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh875:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh876:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB40_18
; %bb.1:
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	tbz	w8, #0, LBB40_18
; %bb.2:
Lloh877:
	adrp	x1, l_.str.360@PAGE
Lloh878:
	add	x1, x1, l_.str.360@PAGEOFF
	mov	x0, x19
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbnz	x20, LBB40_18
; %bb.3:
Lloh879:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh880:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB40_18
; %bb.4:
Lloh881:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.361@PAGE
Lloh882:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.361@PAGEOFF]
	bl	_objc_alloc
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.363@PAGE
Lloh884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.363@PAGEOFF]
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
	mov	x20, x0
Lloh885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.365@PAGE
Lloh886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.365@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Lloh887:
	adrp	x1, l_.str.360@PAGE
Lloh888:
	add	x1, x1, l_.str.360@PAGEOFF
	mov	x0, x19
	mov	x2, x20
	mov	w3, #769                        ; =0x301
	bl	_rl_objc_setAssociatedObject
	adrp	x28, _mwGestures@PAGE
	ldr	x0, [x28, _mwGestures@PAGEOFF]
	cbnz	x0, LBB40_6
; %bb.5:
Lloh889:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.366@PAGE
Lloh890:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.366@PAGEOFF]
Lloh891:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh892:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x28, _mwGestures@PAGEOFF]
	str	x0, [x28, _mwGestures@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x28, _mwGestures@PAGEOFF]
LBB40_6:
Lloh893:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh894:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #64
	b.lo	LBB40_17
; %bb.7:
	str	x20, [sp]                       ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	ldr	x0, [x28, _mwGestures@PAGEOFF]
Lloh895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh896:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
Lloh897:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh898:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB40_16
; %bb.8:
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x20, [x8]
LBB40_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_10 Depth 2
	mov	x22, #0                         ; =0x0
Lloh899:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh900:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Lloh901:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh902:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
LBB40_10:                               ;   Parent Loop BB40_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB40_12
; %bb.11:                               ;   in Loop: Header=BB40_10 Depth=2
	mov	x0, x21
	bl	_objc_enumerationMutation
LBB40_12:                               ;   in Loop: Header=BB40_10 Depth=2
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	_objc_release
	cbnz	x27, LBB40_14
; %bb.13:                               ;   in Loop: Header=BB40_10 Depth=2
	ldr	x0, [x28, _mwGestures@PAGEOFF]
	mov	x1, x25
	mov	x2, x26
	bl	_objc_msgSend
LBB40_14:                               ;   in Loop: Header=BB40_10 Depth=2
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB40_10
; %bb.15:                               ;   in Loop: Header=BB40_9 Depth=1
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB40_9
LBB40_16:
	mov	x0, x21
	bl	_objc_release
	ldr	x20, [sp]                       ; 8-byte Folded Reload
LBB40_17:
	ldr	x0, [x28, _mwGestures@PAGEOFF]
Lloh903:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
Lloh904:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB40_18:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh905:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh906:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh907:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB40_20
; %bb.19:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB40_20:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh874, Lloh875, Lloh876
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpLdr	Lloh879, Lloh880
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpLdr	Lloh891, Lloh892
	.loh AdrpAdrp	Lloh889, Lloh891
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpLdr	Lloh897, Lloh898
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpLdr	Lloh901, Lloh902
	.loh AdrpAdrp	Lloh899, Lloh901
	.loh AdrpLdr	Lloh899, Lloh900
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpLdrGotLdr	Lloh905, Lloh906, Lloh907
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_findAppLayout
_mw_findAppLayout:                      ; @mw_findAppLayout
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
	bl	_objc_retain
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB41_5
; %bb.1:
Lloh908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.381@PAGE
Lloh909:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.381@PAGEOFF]
Lloh910:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh911:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
	mov	x22, x19
LBB41_2:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB41_4
; %bb.3:                                ;   in Loop: Header=BB41_2 Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB41_6
LBB41_4:                                ;   in Loop: Header=BB41_2 Depth=1
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x23
	cbnz	x23, LBB41_2
	b	LBB41_7
LBB41_5:
	mov	x23, #0                         ; =0x0
	b	LBB41_7
LBB41_6:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
LBB41_7:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp445
	brk	#0xc471
Ltmp445:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh910, Lloh911
	.loh AdrpAdrp	Lloh908, Lloh910
	.loh AdrpLdr	Lloh908, Lloh909
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$_block_invoke
____logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$_block_invoke: ; @"___logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$_block_invoke"
	.cfi_startproc
; %bb.0:
	ldr	x8, [x0, #48]
Lloh912:
	adrp	x9, _mwGeneration@PAGE
Lloh913:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB42_2
; %bb.1:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	_mw_createWindowForApp
LBB42_2:
	ret
	.loh AdrpLdr	Lloh912, Lloh913
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s ; -- Begin function __copy_helper_block_e8_32s40s
	.globl	___copy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s
	.p2align	2
___copy_helper_block_e8_32s40s:         ; @__copy_helper_block_e8_32s40s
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
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp446
	brk	#0xc471
Ltmp446:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s ; -- Begin function __destroy_helper_block_e8_32s40s
	.globl	___destroy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s
	.p2align	2
___destroy_helper_block_e8_32s40s:      ; @__destroy_helper_block_e8_32s40s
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
	ldr	x0, [x0, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp447
	brk	#0xc471
Ltmp447:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$_block_invoke
____logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$_block_invoke: ; @"___logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$_block_invoke"
	.cfi_startproc
; %bb.0:
	ldr	x8, [x0, #48]
Lloh914:
	adrp	x9, _mwGeneration@PAGE
Lloh915:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB45_2
; %bb.1:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	_mw_createWindowForApp
LBB45_2:
	ret
	.loh AdrpLdr	Lloh914, Lloh915
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_openInWindow
lCPI46_0:
	.long	838860800                       ; 0x32000000
	.long	48                              ; 0x30
lCPI46_1:
	.long	536870912                       ; 0x20000000
	.long	32                              ; 0x20
lCPI46_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_openInWindow:                       ; @mw_openInWindow
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	sub	sp, sp, #192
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
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB46_8
; %bb.1:
Lloh916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh917:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB46_8
; %bb.2:
	adrp	x21, _mwLaunchTimers@PAGE
	ldr	x0, [x21, _mwLaunchTimers@PAGEOFF]
Lloh918:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh919:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbnz	x20, LBB46_8
; %bb.3:
	bl	_mw_installSceneHooks
	ldr	x8, [x21, _mwLaunchTimers@PAGEOFF]
	cbnz	x8, LBB46_5
; %bb.4:
Lloh920:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGE
Lloh921:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.140@PAGEOFF]
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _mwLaunchTimers@PAGEOFF]
	str	x0, [x21, _mwLaunchTimers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB46_5:
	str	x19, [sp]
Lloh924:
	adrp	x0, l__unnamed_cfstring_.435@PAGE
Lloh925:
	add	x0, x0, l__unnamed_cfstring_.435@PAGEOFF
	bl	_rl_log
Lloh926:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.436@PAGE
Lloh927:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.436@PAGEOFF]
Lloh928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh929:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh930:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh931:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	sub	x22, x29, #80
	stp	xzr, x22, [x29, #-80]
Lloh932:
	adrp	x8, lCPI46_0@PAGE
Lloh933:
	ldr	d0, [x8, lCPI46_0@PAGEOFF]
	stur	d0, [x29, #-64]
	add	x8, x22, #24
	adrp	x16, ___Block_byref_object_copy_@PAGE
	add	x16, x16, ___Block_byref_object_copy_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-56]
	add	x8, x22, #32
	adrp	x16, ___Block_byref_object_dispose_@PAGE
	add	x16, x16, ___Block_byref_object_dispose_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-48]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh934:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh935:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	stur	x0, [x29, #-40]
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x20, [x8, #40]
	mov	x0, #0                          ; =0x0
	mov	x1, #0                          ; =0x0
	bl	_dispatch_walltime
	mov	x1, x0
	mov	x0, x20
	mov	w2, #41728                      ; =0xa300
	movk	w2, #4577, lsl #16
	mov	x3, #0                          ; =0x0
	bl	_dispatch_source_set_timer
	ldur	x8, [x29, #-72]
	ldr	x2, [x8, #40]
	ldr	x0, [x21, _mwLaunchTimers@PAGEOFF]
Lloh936:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.142@PAGE
Lloh937:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.142@PAGEOFF]
Ltmp413:
	mov	x3, x19
	bl	_objc_msgSend
Ltmp414:
; %bb.6:
	add	x8, sp, #64
	stp	xzr, x8, [sp, #64]
Lloh938:
	adrp	x9, lCPI46_1@PAGE
Lloh939:
	ldr	d0, [x9, lCPI46_1@PAGEOFF]
	str	d0, [sp, #80]
	str	wzr, [sp, #88]
	ldur	x9, [x29, #-72]
	ldr	x20, [x9, #40]
	add	x9, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh940:
	adrp	x10, lCPI46_2@PAGE
Lloh941:
	ldr	d0, [x10, lCPI46_2@PAGEOFF]
	str	d0, [sp, #16]
	add	x9, x9, #16
Lloh942:
	adrp	x10, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGE
Lloh943:
	add	x10, x10, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGEOFF
	adrp	x16, ___mw_openInWindow_block_invoke@PAGE
	add	x16, x16, ___mw_openInWindow_block_invoke@PAGEOFF
	pacia	x16, x9
	stp	x16, x10, [sp, #24]
	stp	x22, x8, [sp, #48]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #40]
Ltmp416:
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp417:
; %bb.7:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_jinsb_timer_handler
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x0, [x8, #40]
	bl	_dispatch_resume
	ldr	x0, [sp, #40]
	bl	_objc_release
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldur	x0, [x29, #-40]
	bl	_objc_release
LBB46_8:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB46_9:
Ltmp418:
	mov	x19, x0
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	b	LBB46_11
LBB46_10:
Ltmp415:
	mov	x19, x0
LBB46_11:
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh920, Lloh922
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpLdrGot	Lloh934, Lloh935
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpLdr	Lloh930, Lloh931
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpAdrp	Lloh926, Lloh928
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpAdd	Lloh942, Lloh943
	.loh AdrpAdrp	Lloh940, Lloh942
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpLdr	Lloh938, Lloh939
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table46:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp413-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp413
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp414-Ltmp413                ;   Call between Ltmp413 and Ltmp414
	.uleb128 Ltmp415-Lfunc_begin7           ;     jumps to Ltmp415
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp414-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp416-Ltmp414                ;   Call between Ltmp414 and Ltmp416
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp416-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp417-Ltmp416                ;   Call between Ltmp416 and Ltmp417
	.uleb128 Ltmp418-Lfunc_begin7           ;     jumps to Ltmp418
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp417-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Lfunc_end7-Ltmp417             ;   Call between Ltmp417 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __Block_byref_object_copy_
___Block_byref_object_copy_:            ; @__Block_byref_object_copy_
	.cfi_startproc
; %bb.0:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __Block_byref_object_dispose_
___Block_byref_object_dispose_:         ; @__Block_byref_object_dispose_
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #40]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_openInWindow_block_invoke
___mw_openInWindow_block_invoke:        ; @__mw_openInWindow_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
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
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB49_3
; %bb.1:
	mov	x19, x0
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	cbz	x0, LBB49_3
; %bb.2:
	bl	_dispatch_source_testcancel
	cbz	x0, LBB49_4
LBB49_3:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB49_4:
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w9, w9, #1
	str	w9, [x8, #24]
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	cmp	w8, #21
	b.lt	LBB49_8
; %bb.5:
	ldr	x8, [x19, #32]
	str	x8, [sp]
Lloh944:
	adrp	x0, l__unnamed_cfstring_.443@PAGE
Lloh945:
	add	x0, x0, l__unnamed_cfstring_.443@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
	adrp	x20, _mwLaunchTimers@PAGE
	ldr	x0, [x20, _mwLaunchTimers@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh947:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	_objc_release
	bl	_mw_hasManagedScenes
	tbnz	w0, #0, LBB49_3
; %bb.6:
	ldr	x0, [x20, _mwLaunchTimers@PAGEOFF]
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB49_3
; %bb.7:
Lloh950:
	adrp	x0, _mwSceneOwner@PAGE
Lloh951:
	add	x0, x0, _mwSceneOwner@PAGEOFF
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp448
	brk	#0xc471
Ltmp448:
	b	_rl_hooks_set_owner_active
LBB49_8:
Lloh952:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh953:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB49_12
; %bb.9:
Lloh956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh957:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB49_12
; %bb.10:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB49_12
; %bb.11:
	mov	x21, x0
	ldr	x8, [x19, #32]
	stp	x0, x8, [sp]
Lloh958:
	adrp	x0, l__unnamed_cfstring_.446@PAGE
Lloh959:
	add	x0, x0, l__unnamed_cfstring_.446@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
Lloh960:
	adrp	x8, _mwLaunchTimers@PAGE
Lloh961:
	ldr	x0, [x8, _mwLaunchTimers@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	_mw_createWindowForApp
	mov	x0, x21
	bl	_objc_release
LBB49_12:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp449
	brk	#0xc471
Ltmp449:
	b	_objc_release
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdrp	Lloh952, Lloh954
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdrp	Lloh960, Lloh962
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpAdd	Lloh958, Lloh959
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40r48r ; -- Begin function __copy_helper_block_e8_32s40r48r
	.globl	___copy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40r48r
	.p2align	2
___copy_helper_block_e8_32s40r48r:      ; @__copy_helper_block_e8_32s40r48r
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
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x1, [x19, #40]
	add	x0, x20, #40
	mov	w2, #8                          ; =0x8
	bl	__Block_object_assign
	ldr	x1, [x19, #48]
	add	x0, x20, #48
	mov	w2, #8                          ; =0x8
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp450
	brk	#0xc471
Ltmp450:
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40r48r ; -- Begin function __destroy_helper_block_e8_32s40r48r
	.globl	___destroy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40r48r
	.p2align	2
___destroy_helper_block_e8_32s40r48r:   ; @__destroy_helper_block_e8_32s40r48r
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
	ldr	x0, [x0, #48]
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #40]
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp451
	brk	#0xc471
Ltmp451:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_handleShortcut
lCPI52_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_handleShortcut:                     ; @mw_handleShortcut
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	adrp	x8, _mwEnabled@PAGE
	ldrb	w8, [x8, _mwEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB52_5
; %bb.1:
Lloh964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh965:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB52_5
; %bb.2:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh966:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh967:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Lloh968:
	adrp	x2, l__unnamed_cfstring_.176@PAGE
Lloh969:
	add	x2, x2, l__unnamed_cfstring_.176@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB52_5
; %bb.3:
	cbz	x20, LBB52_7
; %bb.4:
	mov	x0, x20
	bl	_objc_retain
	b	LBB52_8
LBB52_5:
	mov	w21, #0                         ; =0x0
LBB52_6:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB52_7:
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB52_8:
	mov	x21, x0
Lloh972:
	adrp	x8, _mwGeneration@PAGE
Lloh973:
	ldr	x23, [x8, _mwGeneration@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh974:
	adrp	x9, lCPI52_0@PAGE
Lloh975:
	ldr	d0, [x9, lCPI52_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
Lloh976:
	adrp	x9, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGE
Lloh977:
	add	x9, x9, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGEOFF
	adrp	x16, ___mw_handleShortcut_block_invoke@PAGE
	add	x16, x16, ___mw_handleShortcut_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #16]
	stp	x21, x23, [sp, #32]
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	mov	x0, sp
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_dispatch_async
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	w21, #1                         ; =0x1
	b	LBB52_6
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpAdd	Lloh968, Lloh969
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdd	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpLdr	Lloh972, Lloh973
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_handleShortcut_block_invoke
___mw_handleShortcut_block_invoke:      ; @__mw_handleShortcut_block_invoke
	.cfi_startproc
; %bb.0:
	ldr	x8, [x0, #40]
Lloh978:
	adrp	x9, _mwGeneration@PAGE
Lloh979:
	ldr	x9, [x9, _mwGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB53_2
; %bb.1:
	ldr	x0, [x0, #32]
	b	_mw_openInWindow
LBB53_2:
	ret
	.loh AdrpLdr	Lloh978, Lloh979
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,__activeAssertions,8,3 ; @_activeAssertions
.zerofill __DATA,__bss,_mw_displayTimer,8,3 ; @mw_displayTimer
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

.zerofill __DATA,__bss,_mwLaunchTimers,8,3 ; @mwLaunchTimers
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,_mwSceneOwner,1,0 ; @mwSceneOwner
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"setOrientationTracking:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__DATA,__data
_mwEnabled:                             ; @mwEnabled
	.byte	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_MWBackgrounderManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"isForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

.zerofill __DATA,__bss,_mwGeneration,8,3 ; @mwGeneration
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[MilkyWayReborn] Creating window for %@ (scene: %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setForegroundSceneID:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setForeground:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.20"
_OBJC_CLASSLIST_REFERENCES_$_.20:
	.quad	_OBJC_CLASS_$_MWSceneHelper

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"wakeUpScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"[MilkyWayReborn] ERROR: No host window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.25
l__unnamed_cfstring_.25:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.24
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"sleepScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"getFBScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__cstring,cstring_literals
l_.str.31:                              ; @.str.31
	.asciz	"[MilkyWayReborn] Scene lookup result: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.32
l__unnamed_cfstring_.32:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.31
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.34:                              ; @.str.34
	.asciz	"[MilkyWayReborn] Scene retry with sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.35
l__unnamed_cfstring_.35:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.34
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.37:                              ; @.str.37
	.asciz	"[MilkyWayReborn] ERROR: Could not find FBScene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.38
l__unnamed_cfstring_.38:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.37
	.quad	53                              ; 0x35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"setSceneForeground:foreground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__cstring,cstring_literals
l_.str.42:                              ; @.str.42
	.asciz	"[MilkyWayReborn] Container created: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.43
l__unnamed_cfstring_.43:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.42
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"layerManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"layers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__TEXT,__cstring,cstring_literals
l_.str.51:                              ; @.str.51
	.asciz	"[MilkyWayReborn] Scene layers count: %lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.52
l__unnamed_cfstring_.52:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.51
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"_createHostViewForLayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"createLayerHostView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__cstring,cstring_literals
l_.str.66:                              ; @.str.66
	.asciz	"[MilkyWayReborn] ERROR: Could not create content view for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.67
l__unnamed_cfstring_.67:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.66
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.70"
_OBJC_CLASSLIST_REFERENCES_$_.70:
	.quad	_OBJC_CLASS_$_MWWindowView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"initWithContentView:identifier:scene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"SBApplicationController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"applicationWithBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"displayName"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"titleLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"contentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"layoutContentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"addWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"startKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"[MilkyWayReborn] Window created successfully for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.94
l__unnamed_cfstring_.94:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.93
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"pid"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.97"
_OBJC_CLASSLIST_REFERENCES_$_.97:
	.quad	_OBJC_CLASS_$_NSInvocation

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"methodSignatureForSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"invocationWithMethodSignature:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"setSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"setTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"invoke"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"getReturnValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"processState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.asciz	"[MilkyWayReborn] App %@ PID: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"RBSTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"RBSLegacyAttribute"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"RBSAssertion"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"targetWithPid:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"attributeWithReason:flags:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"MilkyWayReborn keeping app alive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.131"
_OBJC_CLASSLIST_REFERENCES_$_.131:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"initWithExplanation:target:attributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"acquireWithError:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"setProcessAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.140"
_OBJC_CLASSLIST_REFERENCES_$_.140:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.141:              ; @OBJC_METH_VAR_NAME_.141
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.142
_OBJC_SELECTOR_REFERENCES_.142:
	.quad	l_OBJC_METH_VAR_NAME_.141

	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"[MilkyWayReborn] RBSAssertion acquired AND retained for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	66                              ; 0x42

	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"[MilkyWayReborn] task_resume(%d) = %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"[MilkyWayReborn] task_for_pid(%d) failed: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"[MilkyWayReborn] Sent SIGCONT to %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"[MilkyWayReborn] RBSAssertion FAILED for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"[MilkyWayReborn] RBS classes missing: target=%d attr=%d assertion=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"[MilkyWayReborn] Could not get PID for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"[MilkyWayReborn] RBSAssertion exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.166
l__unnamed_cfstring_.166:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.165
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"updateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"layoutSubviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.172
_OBJC_SELECTOR_REFERENCES_.172:
	.quad	l_OBJC_METH_VAR_NAME_.171

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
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
	.quad	l_.str.173
	.quad	256                             ; 0x100

	.private_extern	"___block_descriptor_64_e8_32s40s48s_e5_v8?0l" ; @"__block_descriptor_64_e8_32s40s48s_e5_v8\01?0l"
	.globl	"___block_descriptor_64_e8_32s40s48s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_64_e8_32s40s48s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_64_e8_32s40s48s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	64                              ; 0x40
	.quad	___copy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	l_.str.173
	.quad	768                             ; 0x300

	.section	__TEXT,__cstring,cstring_literals
l_.str.175:                             ; @.str.175
	.asciz	"com.milkyway.reborn.openwindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.176
l__unnamed_cfstring_.176:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.175
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.178:                             ; @.str.178
	.asciz	"[MilkyWayReborn] Loaded (iOS %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.179
l__unnamed_cfstring_.179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.178
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.180"
_OBJC_CLASSLIST_REFERENCES_$_.180:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"systemVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"SpringBoard"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"applicationDidFinishLaunching:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$,8,3 ; @"_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.188:                             ; @.str.188
	.asciz	"SBAppLayout"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"mw_bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"mw_sceneIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"rolesToLayoutItemsMap"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"SBFluidSwitcherItemContainer"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_.197

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.199:              ; @OBJC_METH_VAR_NAME_.199
	.asciz	"didMoveToWindow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.200
_OBJC_SELECTOR_REFERENCES_.200:
	.quad	l_OBJC_METH_VAR_NAME_.199

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow,8,3 ; @"_logos_orig$_ungrouped$SBFluidSwitcherItemContainer$didMoveToWindow"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"mw_longPressAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.202
_OBJC_SELECTOR_REFERENCES_.202:
	.quad	l_OBJC_METH_VAR_NAME_.201

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"SBAppSwitcherPageView"

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow,8,3 ; @"_logos_orig$_ungrouped$SBAppSwitcherPageView$didMoveToWindow"
l_.str.204:                             ; @.str.204
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"applicationShortcutItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBIconView$applicationShortcutItems,8,3 ; @"_logos_orig$_ungrouped$SBIconView$applicationShortcutItems"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"activateShortcut:withBundleIdentifier:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.208
_OBJC_SELECTOR_REFERENCES_.208:
	.quad	l_OBJC_METH_VAR_NAME_.207

.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"SBHIconViewApplicationShortcutsContextMenuProvider"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"shouldActivateApplicationShortcutItem:atIndex:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$,8,3 ; @"_logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"MilkyWay"

l_.str.213:                             ; @.str.213
	.asciz	"B12@?0B8"

	.private_extern	"___block_descriptor_32_e8_B12?0B8l" ; @"__block_descriptor_32_e8_B12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_B12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_B12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_B12?0B8l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.213
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_02b9838f_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_B12?0B8l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.214"
_OBJC_CLASSLIST_REFERENCES_$_.214:
	.quad	_OBJC_CLASS_$_NSBundle

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.215:              ; @OBJC_METH_VAR_NAME_.215
	.asciz	"mainBundle"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.216
_OBJC_SELECTOR_REFERENCES_.216:
	.quad	l_OBJC_METH_VAR_NAME_.215

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"com.apple.springboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.221
l__unnamed_cfstring_.221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.220
	.quad	21                              ; 0x15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.223
_OBJC_SELECTOR_REFERENCES_.223:
	.quad	l_OBJC_METH_VAR_NAME_.222

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.space	1

	.private_extern	"___block_descriptor_40_e5_v8?0l" ; @"__block_descriptor_40_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	l_.str.173
	.quad	l_OBJC_LAYOUT_BITMAP_

.zerofill __DATA,__bss,_mwGestures,8,3  ; @mwGestures
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"foregroundBundleIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.225
_OBJC_SELECTOR_REFERENCES_.225:
	.quad	l_OBJC_METH_VAR_NAME_.224

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"foregroundSceneIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.227
_OBJC_SELECTOR_REFERENCES_.227:
	.quad	l_OBJC_METH_VAR_NAME_.226

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.229
_OBJC_SELECTOR_REFERENCES_.229:
	.quad	l_OBJC_METH_VAR_NAME_.228

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.231
_OBJC_SELECTOR_REFERENCES_.231:
	.quad	l_OBJC_METH_VAR_NAME_.230

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.233
_OBJC_SELECTOR_REFERENCES_.233:
	.quad	l_OBJC_METH_VAR_NAME_.232

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.235
_OBJC_SELECTOR_REFERENCES_.235:
	.quad	l_OBJC_METH_VAR_NAME_.234

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.237
_OBJC_SELECTOR_REFERENCES_.237:
	.quad	l_OBJC_METH_VAR_NAME_.236

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"[MilkyWayReborn] Host window moved to the active display scene %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	65                              ; 0x41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.173
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.244
___block_literal_global.244:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___mw_startFollowingDisplay_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.245:              ; @OBJC_METH_VAR_NAME_.245
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.246
_OBJC_SELECTOR_REFERENCES_.246:
	.quad	l_OBJC_METH_VAR_NAME_.245

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.247:              ; @OBJC_METH_VAR_NAME_.247
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.248
_OBJC_SELECTOR_REFERENCES_.248:
	.quad	l_OBJC_METH_VAR_NAME_.247

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"followContentOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.250
_OBJC_SELECTOR_REFERENCES_.250:
	.quad	l_OBJC_METH_VAR_NAME_.249

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.asciz	"_UISceneLayerHostContainerView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"initWithScene:debugDescription:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"instancesRespondToSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"MilkyWayReborn"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.261:              ; @OBJC_METH_VAR_NAME_.261
	.asciz	"initWithScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.262
_OBJC_SELECTOR_REFERENCES_.262:
	.quad	l_OBJC_METH_VAR_NAME_.261

.zerofill __DATA,__bss,_mw_installSceneHooks.installed,1,0 ; @mw_installSceneHooks.installed
	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"FBScene"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"updateSettings:withTransitionContext:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.265
_OBJC_SELECTOR_REFERENCES_.265:
	.quad	l_OBJC_METH_VAR_NAME_.264

.zerofill __DATA,__bss,__logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$,8,3 ; @"_logos_orig$MWSceneHooks$FBScene$updateSettings$withTransitionContext$completion$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"UIMutableApplicationSceneSettings"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"setDeactivationReasons:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.268
_OBJC_SELECTOR_REFERENCES_.268:
	.quad	l_OBJC_METH_VAR_NAME_.267

.zerofill __DATA,__bss,__logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$,8,3 ; @"_logos_orig$MWSceneHooks$UIMutableApplicationSceneSettings$setDeactivationReasons$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"SBApplication"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"_didExitWithContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

.zerofill __DATA,__bss,__logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$,8,3 ; @"_logos_orig$MWSceneHooks$SBApplication$_didExitWithContext$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"_UISceneHostingActivationStateHostComponent"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"setForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.274
_OBJC_SELECTOR_REFERENCES_.274:
	.quad	l_OBJC_METH_VAR_NAME_.273

.zerofill __DATA,__bss,__logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$,8,3 ; @"_logos_orig$MWSceneHooks$_UISceneHostingActivationStateHostComponent$setForeground$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"FBSceneLayerManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"_setLayers:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

.zerofill __DATA,__bss,__logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$,8,3 ; @"_logos_orig$MWSceneHooks$FBSceneLayerManager$_setLayers$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"isMedusaCapable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

.zerofill __DATA,__bss,__logos_orig$MWScaleHooks$SBApplication$isMedusaCapable,8,3 ; @"_logos_orig$MWScaleHooks$SBApplication$isMedusaCapable"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.280:              ; @OBJC_METH_VAR_NAME_.280
	.asciz	"shouldKeepForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.281
_OBJC_SELECTOR_REFERENCES_.281:
	.quad	l_OBJC_METH_VAR_NAME_.280

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.283
_OBJC_SELECTOR_REFERENCES_.283:
	.quad	l_OBJC_METH_VAR_NAME_.282

	.section	__TEXT,__cstring,cstring_literals
l_.str.285:                             ; @.str.285
	.asciz	"_identifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.286
l__unnamed_cfstring_.286:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.285
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.288:                             ; @.str.288
	.asciz	"_sceneIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.289
l__unnamed_cfstring_.289:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.288
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.291:                             ; @.str.291
	.asciz	"_bundleIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.292
l__unnamed_cfstring_.292:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.291
	.quad	17                              ; 0x11

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.286
	.quad	l__unnamed_cfstring_.289
	.quad	l__unnamed_cfstring_.292

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.293:              ; @OBJC_METH_VAR_NAME_.293
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.294
_OBJC_SELECTOR_REFERENCES_.294:
	.quad	l_OBJC_METH_VAR_NAME_.293

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"identifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.296
_OBJC_SELECTOR_REFERENCES_.296:
	.quad	l_OBJC_METH_VAR_NAME_.295

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.298
_OBJC_SELECTOR_REFERENCES_.298:
	.quad	l_OBJC_METH_VAR_NAME_.297

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched bundleID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched sceneID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"removeWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.306
_OBJC_SELECTOR_REFERENCES_.306:
	.quad	l_OBJC_METH_VAR_NAME_.305

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"stopKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"hostScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.311:              ; @OBJC_METH_VAR_NAME_.311
	.asciz	"persistentIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.312
_OBJC_SELECTOR_REFERENCES_.312:
	.quad	l_OBJC_METH_VAR_NAME_.311

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.314
_OBJC_SELECTOR_REFERENCES_.314:
	.quad	l_OBJC_METH_VAR_NAME_.313

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"identityToken"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.316
_OBJC_SELECTOR_REFERENCES_.316:
	.quad	l_OBJC_METH_VAR_NAME_.315

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"notifyUpdateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.318
_OBJC_SELECTOR_REFERENCES_.318:
	.quad	l_OBJC_METH_VAR_NAME_.317

.zerofill __DATA,__bss,__logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs,8,3 ; @"_logos_method$MWScaleHooks$SBApplication$isMedusaCapable.prefs"
.zerofill __DATA,__bss,__logos_method$MWScaleHooks$SBApplication$isMedusaCapable.checked,8,3 ; @"_logos_method$MWScaleHooks$SBApplication$isMedusaCapable.checked"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.319"
_OBJC_CLASSLIST_REFERENCES_$_.319:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.321:                             ; @.str.321
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.322
l__unnamed_cfstring_.322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.321
	.quad	67                              ; 0x43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.324
_OBJC_SELECTOR_REFERENCES_.324:
	.quad	l_OBJC_METH_VAR_NAME_.323

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.326
_OBJC_SELECTOR_REFERENCES_.326:
	.quad	l_OBJC_METH_VAR_NAME_.325

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.327"
_OBJC_CLASSLIST_REFERENCES_$_.327:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.329
_OBJC_SELECTOR_REFERENCES_.329:
	.quad	l_OBJC_METH_VAR_NAME_.328

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.333
_OBJC_SELECTOR_REFERENCES_.333:
	.quad	l_OBJC_METH_VAR_NAME_.332

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.334"
_OBJC_CLASSLIST_REFERENCES_$_.334:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.335:              ; @OBJC_METH_VAR_NAME_.335
	.asciz	"setRootViewController:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.336
_OBJC_SELECTOR_REFERENCES_.336:
	.quad	l_OBJC_METH_VAR_NAME_.335

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.337"
_OBJC_CLASSLIST_REFERENCES_$_.337:
	.quad	_OBJC_CLASS_$_MWPassthroughView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"setView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.339
_OBJC_SELECTOR_REFERENCES_.339:
	.quad	l_OBJC_METH_VAR_NAME_.338

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.341
_OBJC_SELECTOR_REFERENCES_.341:
	.quad	l_OBJC_METH_VAR_NAME_.340

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.342:              ; @OBJC_METH_VAR_NAME_.342
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.343
_OBJC_SELECTOR_REFERENCES_.343:
	.quad	l_OBJC_METH_VAR_NAME_.342

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"setSharedInstance:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.345
_OBJC_SELECTOR_REFERENCES_.345:
	.quad	l_OBJC_METH_VAR_NAME_.344

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"[MilkyWayReborn] Passthrough window created at RUNTIME (no respring)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	68                              ; 0x44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"allItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.350
_OBJC_SELECTOR_REFERENCES_.350:
	.quad	l_OBJC_METH_VAR_NAME_.349

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"centerItem"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"_rolesToLayoutItemsMap"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"allValues"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.355
_OBJC_SELECTOR_REFERENCES_.355:
	.quad	l_OBJC_METH_VAR_NAME_.354

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.357
_OBJC_SELECTOR_REFERENCES_.357:
	.quad	l_OBJC_METH_VAR_NAME_.356

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"uniqueIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.359
_OBJC_SELECTOR_REFERENCES_.359:
	.quad	l_OBJC_METH_VAR_NAME_.358

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"mw_gr"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.361"
_OBJC_CLASSLIST_REFERENCES_$_.361:
	.quad	_OBJC_CLASS_$_UILongPressGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.363
_OBJC_SELECTOR_REFERENCES_.363:
	.quad	l_OBJC_METH_VAR_NAME_.362

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.364:              ; @OBJC_METH_VAR_NAME_.364
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.365
_OBJC_SELECTOR_REFERENCES_.365:
	.quad	l_OBJC_METH_VAR_NAME_.364

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.366"
_OBJC_CLASSLIST_REFERENCES_$_.366:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.374
_OBJC_SELECTOR_REFERENCES_.374:
	.quad	l_OBJC_METH_VAR_NAME_.373

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.375:              ; @OBJC_METH_VAR_NAME_.375
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.376
_OBJC_SELECTOR_REFERENCES_.376:
	.quad	l_OBJC_METH_VAR_NAME_.375

	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"[MilkyWayReborn] Long press detected on SBFluidSwitcherItemContainer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	68                              ; 0x44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.380:              ; @OBJC_METH_VAR_NAME_.380
	.asciz	"appLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.381
_OBJC_SELECTOR_REFERENCES_.381:
	.quad	l_OBJC_METH_VAR_NAME_.380

	.section	__TEXT,__cstring,cstring_literals
l_.str.383:                             ; @.str.383
	.asciz	"[MilkyWayReborn] appLayout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.384
l__unnamed_cfstring_.384:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.383
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.386:                             ; @.str.386
	.asciz	"[MilkyWayReborn] bundleID: %@, sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.387
l__unnamed_cfstring_.387:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.386
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.388:              ; @OBJC_METH_VAR_NAME_.388
	.asciz	"isRunning"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.389
_OBJC_SELECTOR_REFERENCES_.389:
	.quad	l_OBJC_METH_VAR_NAME_.388

	.section	__TEXT,__cstring,cstring_literals
l_.str.391:                             ; @.str.391
	.asciz	"[MilkyWayReborn] App not running: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.392
l__unnamed_cfstring_.392:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.391
	.quad	36                              ; 0x24

	.private_extern	"___block_descriptor_56_e8_32s40s_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_56_e8_32s40s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.173
	.quad	512                             ; 0x200

	.section	__TEXT,__cstring,cstring_literals
l_.str.394:                             ; @.str.394
	.asciz	"SBMainSwitcherViewController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.395
l__unnamed_cfstring_.395:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.394
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.397:                             ; @.str.397
	.asciz	"SBAppLayout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.398
l__unnamed_cfstring_.398:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.397
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"_dismissSwitcherNoninteractivelyToAppLayout:dismissFloatingSwitcher:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.400
_OBJC_SELECTOR_REFERENCES_.400:
	.quad	l_OBJC_METH_VAR_NAME_.399

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"homeScreenAppLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.asciz	"[MilkyWayReborn] Long press detected on SBAppSwitcherPageView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.407:                             ; @.str.407
	.asciz	"[MilkyWayReborn] appLayout from superview walk: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.408
l__unnamed_cfstring_.408:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.407
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"applicationBundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"applicationBundleIdentifierForShortcuts"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.412
_OBJC_SELECTOR_REFERENCES_.412:
	.quad	l_OBJC_METH_VAR_NAME_.411

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"SBSApplicationShortcutItem"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"Open in Window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"setLocalizedTitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.420
_OBJC_SELECTOR_REFERENCES_.420:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.421:              ; @OBJC_METH_VAR_NAME_.421
	.asciz	"setBundleIdentifierToLaunch:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.422
_OBJC_SELECTOR_REFERENCES_.422:
	.quad	l_OBJC_METH_VAR_NAME_.421

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.423:              ; @OBJC_METH_VAR_NAME_.423
	.asciz	"setType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.424
_OBJC_SELECTOR_REFERENCES_.424:
	.quad	l_OBJC_METH_VAR_NAME_.423

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"arrayByAddingObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.429:              ; @OBJC_METH_VAR_NAME_.429
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	"[MilkyWayReborn] Open in Window shortcut for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.435
l__unnamed_cfstring_.435:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.434
	.quad	47                              ; 0x2f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.436"
_OBJC_CLASSLIST_REFERENCES_$_.436:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.439:              ; @OBJC_METH_VAR_NAME_.439
	.asciz	"launchApplicationWithIdentifier:suspended:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.440
_OBJC_SELECTOR_REFERENCES_.440:
	.quad	l_OBJC_METH_VAR_NAME_.439

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"[MilkyWayReborn] Timed out waiting for scene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"[MilkyWayReborn] Scene found: %@ for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	39                              ; 0x27

	.private_extern	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40r48r_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40r48r_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	l_.str.173
	.quad	288                             ; 0x120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.447:              ; @OBJC_METH_VAR_NAME_.447
	.asciz	"bundleIdentifierToLaunch"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.448
_OBJC_SELECTOR_REFERENCES_.448:
	.quad	l_OBJC_METH_VAR_NAME_.447

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"removeAllObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.451:              ; @OBJC_METH_VAR_NAME_.451
	.asciz	"removeGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.452
_OBJC_SELECTOR_REFERENCES_.452:
	.quad	l_OBJC_METH_VAR_NAME_.451

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.453:              ; @OBJC_METH_VAR_NAME_.453
	.asciz	"stopAllKeepAlive"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.454
_OBJC_SELECTOR_REFERENCES_.454:
	.quad	l_OBJC_METH_VAR_NAME_.453

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"closeButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_02b9838f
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
	.asciz	"MilkyWay"
.subsections_via_symbols
