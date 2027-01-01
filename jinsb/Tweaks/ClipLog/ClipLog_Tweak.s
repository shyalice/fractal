	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly
	.linker_option "-framework", "CydiaSubstrate"


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel initWithFrame:]
"-[CLPanel initWithFrame:]":            ; @"\01-[CLPanel initWithFrame:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov.16b	v9, v3
	mov.16b	v8, v2
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #16]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #16
	mov	x1, x25
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh4:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh5:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	mov	x20, x0
Lloh6:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh7:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.3@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.3@PAGEOFF]
	mov	w2, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh13:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x28
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh15:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	x0, x20
	mov	x1, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh17:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #4632796641680687104        ; =0x404b000000000000
	fmov	d10, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x25
	mov.16b	v2, v8
	mov.16b	v3, v10
	bl	_objc_msgSend
	mov	x21, x0
	mov	x1, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_alloc
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	fmov	d1, #-20.00000000
	fadd	d0, d0, d1
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d2, x8
	fmov	d1, #7.00000000
	fmov	d3, #5.00000000
	mov	x1, x25
	bl	_objc_msgSend
	mov	x23, x0
Lloh18:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh19:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	x0, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	fmov	d0, #2.50000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x24
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Lloh28:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGE
Lloh29:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #4641240890982006784        ; =0x4069000000000000
	fmov	d2, x8
	fmov	d0, #18.00000000
	fmov	d1, #18.00000000
	fmov	d3, #28.00000000
	mov	x1, x25
	bl	_objc_msgSend
	mov	x25, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Lloh32:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Lloh34:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGE
Lloh35:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGEOFF]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	fmov	d0, #20.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x25
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
Lloh40:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
Lloh41:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w2, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x8, #-4591701295080931328       ; =0xc047000000000000
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d1, #16.00000000
	fmov	d2, #30.00000000
	fmov	d3, #30.00000000
	mov	x1, x28
	bl	_objc_msgSend
	mov	x0, x27
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh45:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x27
	mov	x2, x19
	mov	x3, x20
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
Lloh48:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh49:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	bl	_objc_alloc
Lloh50:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh51:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
	mov	x28, x0
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	w2, #8                          ; =0x8
	bl	_objc_msgSend
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x0, x21
	mov	x2, x28
	bl	_objc_msgSend
Lloh56:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGE
Lloh57:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #-4590575395174088704       ; =0xc04b000000000000
	fmov	d0, x8
	fadd	d3, d9, d0
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	movi.2d	v0, #0000000000000000
	mov.16b	v1, v10
	mov.16b	v2, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x20, x0
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh63:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
Lloh64:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh65:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d0, x8
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	movi.2d	v0, #0000000000000000
	fmov	d1, #18.00000000
	movi.2d	v2, #0000000000000000
	fmov	d3, #18.00000000
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
LBB0_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdrp	Lloh64, Lloh66
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdrp	Lloh44, Lloh46
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpAdrp	Lloh40, Lloh42
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdrp	Lloh34, Lloh36
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpLdr	Lloh4, Lloh5
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel cl_close:]
"-[CLPanel cl_close:]":                 ; @"\01-[CLPanel cl_close:]"
	.cfi_startproc
; %bb.0:
	b	_clClose
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clClose
lCPI2_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clClose:                               ; @clClose
	.cfi_startproc
; %bb.0:
	adrp	x8, _clOpen@PAGE
	ldrb	w9, [x8, _clOpen@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB2_2
; %bb.1:
	pacibsp
	sub	sp, sp, #208
	stp	d13, d12, [sp, #112]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #128]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
	add	x29, sp, #192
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
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh76:
	adrp	x8, _clWindow@PAGE
Lloh77:
	ldr	x0, [x8, _clWindow@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
	mov	w0, #0                          ; =0x0
	bl	_clPlace
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh78:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
Lloh79:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh80:
	adrp	x9, lCPI2_0@PAGE
Lloh81:
	ldr	d12, [x9, lCPI2_0@PAGEOFF]
	str	d12, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___clClose_block_invoke@PAGE
	add	x16, x16, ___clClose_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh82:
	adrp	x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGE
Lloh83:
	add	x8, x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #72]
	stp	d8, d9, [sp, #80]
	stp	d10, d11, [sp, #96]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d12, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___clClose_block_invoke.433@PAGE
	add	x16, x16, ___clClose_block_invoke.433@PAGEOFF
	pacia	x16, x8
Lloh84:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh85:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x0, [sp, #32]
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh87:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
	bl	_objc_retain
	mov	x21, x0
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [sp, #32]
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #128]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	autibsp
LBB2_2:
	ret
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel gestureRecognizerShouldBegin:]
"-[CLPanel gestureRecognizerShouldBegin:]": ; @"\01-[CLPanel gestureRecognizerShouldBegin:]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh88:
	adrp	x8, _clSwipes@PAGE
Lloh89:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp0:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	mov	x20, x0
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB3_3
; %bb.2:
	mov	w23, #1                         ; =0x1
	b	LBB3_33
LBB3_3:
Ltmp3:
	bl	_clOrientation
Ltmp4:
; %bb.4:
	mov	w23, #0                         ; =0x0
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB3_33
; %bb.5:
	adrp	x24, _clSwipeMode@PAGE
	ldr	w8, [x24, _clSwipeMode@PAGEOFF]
	cmp	w8, #3
	b.eq	LBB3_33
; %bb.6:
	mov	x22, x0
	and	w8, w20, #0x3
Lloh92:
	adrp	x9, _clSwipeIsUp.up@PAGE
Lloh93:
	add	x9, x9, _clSwipeIsUp.up@PAGEOFF
	ldr	w9, [x9, x0, lsl #2]
	cmp	w8, w9
	b.ne	LBB3_32
; %bb.7:
Ltmp6:
	mov	x0, x20
	bl	_clSwipeScreen
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp7:
; %bb.8:
	mov	x20, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp9:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.9:
	mov	x21, x0
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp12:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp13:
; %bb.10:
	mov.16b	v9, v0
	mov.16b	v8, v1
	ldr	w8, [x24, _clSwipeMode@PAGEOFF]
	cbz	w8, LBB3_13
; %bb.11:
Ltmp14:
	mov	x0, x20
	mov	x1, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x22
	bl	_clEdgePoint
Ltmp15:
; %bb.12:
	mov	x23, x0
	b	LBB3_21
LBB3_13:
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp17:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp18:
; %bb.14:
	mov	x22, x0
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp19:
	mov	x0, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x22
	bl	_objc_msgSend
Ltmp20:
; %bb.15:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x22
	bl	_objc_release
Lloh102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp22:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp23:
; %bb.16:
	mov	x23, x0
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp24:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp25:
; %bb.17:
	mov	x24, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp26:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.18:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Ltmp28:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp29:
; %bb.19:
	mov	x24, x0
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Ltmp30:
	mov	x0, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x2, x24
	bl	_objc_msgSend
Ltmp31:
; %bb.20:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB3_21:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB3_33
LBB3_22:
Ltmp21:
	b	LBB3_29
LBB3_23:
Ltmp11:
	b	LBB3_29
LBB3_24:
Ltmp8:
	b	LBB3_29
LBB3_25:
Ltmp16:
	b	LBB3_29
LBB3_26:
Ltmp32:
	b	LBB3_29
LBB3_27:
Ltmp5:
	b	LBB3_29
LBB3_28:
Ltmp2:
LBB3_29:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB3_35
; %bb.30:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp33:
	str	x0, [sp]
Lloh114:
	adrp	x0, l__unnamed_cfstring_.84@PAGE
Lloh115:
	add	x0, x0, l__unnamed_cfstring_.84@PAGEOFF
	bl	_rl_log
Ltmp34:
; %bb.31:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB3_32:
	mov	w23, #0                         ; =0x0
LBB3_33:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB3_34:
Ltmp35:
	mov	x20, x0
	bl	_objc_end_catch
LBB3_35:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdrp	Lloh88, Lloh90
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpAdrp	Lloh102, Lloh104
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpAdd	Lloh114, Lloh115
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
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
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp15-Ltmp12                  ;   Call between Ltmp12 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp20-Ltmp17                  ;   Call between Ltmp17 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin0            ;     jumps to Ltmp21
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp22-Ltmp20                  ;   Call between Ltmp20 and Ltmp22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp27-Ltmp22                  ;   Call between Ltmp22 and Ltmp27
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp27-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp28-Ltmp27                  ;   Call between Ltmp27 and Ltmp28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp31-Ltmp28                  ;   Call between Ltmp28 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp33-Ltmp31                  ;   Call between Ltmp31 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp34-Ltmp33                  ;   Call between Ltmp33 and Ltmp34
	.uleb128 Ltmp35-Lfunc_begin0            ;     jumps to Ltmp35
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Lfunc_end0-Ltmp34              ;   Call between Ltmp34 and Lfunc_end0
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
Ltmp588:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp588
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clOrientation
_clOrientation:                         ; @clOrientation
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp36:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp37:
; %bb.1:
	mov	x19, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp38:
	bl	_objc_msgSend
Ltmp39:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB4_3:
	sub	x8, x20, #1
	cmp	x8, #4
	csinc	x0, x20, xzr, lo
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB4_4:
Ltmp40:
	cmp	w1, #1
	b.ne	LBB4_6
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #1                         ; =0x1
	b	LBB4_3
LBB4_6:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdrp	Lloh116, Lloh118
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh120, Lloh121
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp36-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp39-Ltmp36                  ;   Call between Ltmp36 and Ltmp39
	.uleb128 Ltmp40-Lfunc_begin1            ;     jumps to Ltmp40
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp39-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp39              ;   Call between Ltmp39 and Lfunc_end1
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
Ltmp589:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp589
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clSwipeScreen
_clSwipeScreen:                         ; @clSwipeScreen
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
	mov	x20, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	lsr	x20, x20, #2
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	bl	_objc_msgSend
	cmp	x20, x0
	b.hs	LBB5_2
; %bb.1:
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB5_3
LBB5_2:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh129:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB5_3:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp590
	brk	#0xc471
Ltmp590:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpLdr	Lloh128, Lloh129
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clEdgePoint
_clEdgePoint:                           ; @clEdgePoint
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x20, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x19, x0
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh131:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	mov	x0, x1
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v10, v0
	mov.16b	v11, v1
	mov.16b	v12, v2
	mov.16b	v13, v3
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x0, x22
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x22
	bl	_objc_release
	fsub	d0, d8, d10
	fsub	d1, d9, d11
	fsub	d2, d13, d1
	fsub	d3, d12, d0
	cmp	x20, #2
	fcsel	d4, d1, d2, ne
	fcsel	d5, d0, d3, ne
	cmp	x20, #3
	fcsel	d3, d3, d4, eq
	fcsel	d4, d13, d12, eq
	fcsel	d6, d12, d13, eq
	fcsel	d5, d1, d5, eq
	cmp	x20, #4
	fcsel	d0, d0, d3, eq
	fcsel	d3, d13, d4, eq
	fcsel	d1, d12, d6, eq
	fcsel	d2, d2, d5, eq
Lloh136:
	adrp	x8, _clSwipeMode@PAGE
Lloh137:
	ldr	w8, [x8, _clSwipeMode@PAGEOFF]
	fsub	d3, d3, d2
	cmp	w8, #2
	fcsel	d2, d2, d3, eq
	fcmp	d2, #0.0
	mov	x8, #4631952216750555136        ; =0x4048000000000000
	fmov	d3, x8
	fccmp	d2, d3, #2, ge
	fmov	d2, #20.00000000
	fccmp	d0, d2, #8, ls
	b.ge	LBB6_2
; %bb.1:
	mov	w20, #0                         ; =0x0
	b	LBB6_3
LBB6_2:
	fcmp	d0, d1
	cset	w20, ls
LBB6_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #96             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel gestureRecognizer:shouldReceiveTouch:]
"-[CLPanel gestureRecognizer:shouldReceiveTouch:]": ; @"\01-[CLPanel gestureRecognizer:shouldReceiveTouch:]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x20, x3
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh138:
	adrp	x8, _clSwipes@PAGE
Lloh139:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp41:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp42:
; %bb.1:
	mov	x21, x0
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB7_3
; %bb.2:
	mov	w24, #1                         ; =0x1
	b	LBB7_33
LBB7_3:
Ltmp44:
	bl	_clOrientation
Ltmp45:
; %bb.4:
	mov	w24, #0                         ; =0x0
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB7_33
; %bb.5:
	adrp	x25, _clSwipeMode@PAGE
	ldr	w8, [x25, _clSwipeMode@PAGEOFF]
	cmp	w8, #3
	b.eq	LBB7_33
; %bb.6:
	mov	x23, x0
	and	w8, w21, #0x3
Lloh142:
	adrp	x9, _clSwipeIsUp.up@PAGE
Lloh143:
	add	x9, x9, _clSwipeIsUp.up@PAGEOFF
	ldr	w9, [x9, x0, lsl #2]
	cmp	w8, w9
	b.ne	LBB7_32
; %bb.7:
Ltmp47:
	mov	x0, x21
	bl	_clSwipeScreen
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp48:
; %bb.8:
	mov	x21, x0
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp50:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp51:
; %bb.9:
	mov	x22, x0
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp53:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp54:
; %bb.10:
	mov.16b	v9, v0
	mov.16b	v8, v1
	ldr	w8, [x25, _clSwipeMode@PAGEOFF]
	cbz	w8, LBB7_13
; %bb.11:
Ltmp55:
	mov	x0, x21
	mov	x1, x22
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x23
	bl	_clEdgePoint
Ltmp56:
; %bb.12:
	mov	x24, x0
	b	LBB7_21
LBB7_13:
Lloh148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp58:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp59:
; %bb.14:
	mov	x23, x0
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp60:
	mov	x0, x22
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x23
	bl	_objc_msgSend
Ltmp61:
; %bb.15:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x23
	bl	_objc_release
Lloh152:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh153:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp63:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp64:
; %bb.16:
	mov	x24, x0
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp65:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp66:
; %bb.17:
	mov	x25, x0
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp67:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp68:
; %bb.18:
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Ltmp69:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp70:
; %bb.19:
	mov	x25, x0
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh163:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Ltmp71:
	mov	x0, x23
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x2, x25
	bl	_objc_msgSend
Ltmp72:
; %bb.20:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB7_21:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	b	LBB7_33
LBB7_22:
Ltmp62:
	b	LBB7_29
LBB7_23:
Ltmp52:
	b	LBB7_29
LBB7_24:
Ltmp49:
	b	LBB7_29
LBB7_25:
Ltmp57:
	b	LBB7_29
LBB7_26:
Ltmp73:
	b	LBB7_29
LBB7_27:
Ltmp46:
	b	LBB7_29
LBB7_28:
Ltmp43:
LBB7_29:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB7_35
; %bb.30:
	mov	x0, x21
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp74:
	str	x0, [sp]
Lloh164:
	adrp	x0, l__unnamed_cfstring_.87@PAGE
Lloh165:
	add	x0, x0, l__unnamed_cfstring_.87@PAGEOFF
	bl	_rl_log
Ltmp75:
; %bb.31:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB7_32:
	mov	w24, #0                         ; =0x0
LBB7_33:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB7_34:
Ltmp76:
	mov	x21, x0
	bl	_objc_end_catch
LBB7_35:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpAdrp	Lloh138, Lloh140
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdrp	Lloh152, Lloh154
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpAdd	Lloh164, Lloh165
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp41-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp41
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp41-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp42-Ltmp41                  ;   Call between Ltmp41 and Ltmp42
	.uleb128 Ltmp43-Lfunc_begin2            ;     jumps to Ltmp43
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp44-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp45-Ltmp44                  ;   Call between Ltmp44 and Ltmp45
	.uleb128 Ltmp46-Lfunc_begin2            ;     jumps to Ltmp46
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp47-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp48-Ltmp47                  ;   Call between Ltmp47 and Ltmp48
	.uleb128 Ltmp49-Lfunc_begin2            ;     jumps to Ltmp49
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp50-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp51-Ltmp50                  ;   Call between Ltmp50 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin2            ;     jumps to Ltmp52
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp53-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp56-Ltmp53                  ;   Call between Ltmp53 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin2            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp58-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp61-Ltmp58                  ;   Call between Ltmp58 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin2            ;     jumps to Ltmp62
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp63-Ltmp61                  ;   Call between Ltmp61 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp68-Ltmp63                  ;   Call between Ltmp63 and Ltmp68
	.uleb128 Ltmp73-Lfunc_begin2            ;     jumps to Ltmp73
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin2            ; >> Call Site 10 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin2            ; >> Call Site 11 <<
	.uleb128 Ltmp72-Ltmp69                  ;   Call between Ltmp69 and Ltmp72
	.uleb128 Ltmp73-Lfunc_begin2            ;     jumps to Ltmp73
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp72-Lfunc_begin2            ; >> Call Site 12 <<
	.uleb128 Ltmp74-Ltmp72                  ;   Call between Ltmp72 and Ltmp74
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin2            ; >> Call Site 13 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin2            ;     jumps to Ltmp76
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin2            ; >> Call Site 14 <<
	.uleb128 Lfunc_end2-Ltmp75              ;   Call between Ltmp75 and Lfunc_end2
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
Ltmp591:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp591
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel cl_keyboard:]
"-[CLPanel cl_keyboard:]":              ; @"\01-[CLPanel cl_keyboard:]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB8_2
; %bb.1:
Ltmp77:
	bl	_clShow
Ltmp78:
LBB8_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp592
	brk	#0xc471
Ltmp592:
	b	_objc_release
LBB8_3:
Ltmp79:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB8_7
; %bb.4:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp80:
	str	x0, [sp]
Lloh166:
	adrp	x0, l__unnamed_cfstring_.90@PAGE
Lloh167:
	add	x0, x0, l__unnamed_cfstring_.90@PAGEOFF
	bl	_rl_log
Ltmp81:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB8_2
LBB8_6:
Ltmp82:
	mov	x20, x0
	bl	_objc_end_catch
LBB8_7:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh166, Lloh167
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp77-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp77
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp78-Ltmp77                  ;   Call between Ltmp77 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin3            ;     jumps to Ltmp79
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp78-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp80-Ltmp78                  ;   Call between Ltmp78 and Ltmp80
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin3            ;     jumps to Ltmp82
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp81-Lfunc_begin3            ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp81              ;   Call between Ltmp81 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp593:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp593
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clShow
lCPI9_0:
	.quad	0x4091340000000000              ; double 1101
lCPI9_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI9_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI9_3:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI9_4:
	.quad	0x3fec28f5c28f5c29              ; double 0.88
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clShow:                                ; @clShow
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	d15, d14, [sp, #144]            ; 16-byte Folded Spill
	stp	d13, d12, [sp, #160]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #176]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #192]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_10
; %bb.1:
	adrp	x21, _clOpen@PAGE
	ldrb	w8, [x21, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_3
; %bb.2:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #176]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #160]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp594
	brk	#0xc471
Ltmp594:
	b	_clClose
LBB9_3:
	bl	_clLook
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB9_9
; %bb.4:
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
	bl	_objc_msgSend
	adrp	x23, _clScreen.0@PAGE
	str	d2, [x23, _clScreen.0@PAGEOFF]
	adrp	x24, _clScreen.1@PAGE
	str	d3, [x24, _clScreen.1@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_clOrientation
	adrp	x25, _clTurned@PAGE
	str	x0, [x25, _clTurned@PAGEOFF]
	mov	w0, #1                          ; =0x1
	bl	_clPlace
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	mov	w0, #0                          ; =0x0
	bl	_clPlace
	mov.16b	v12, v0
	mov.16b	v13, v1
	mov.16b	v14, v2
	mov.16b	v15, v3
	adrp	x22, _clWindow@PAGE
	ldr	x0, [x22, _clWindow@PAGEOFF]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.7@PAGE
	adrp	x27, _clPanel@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.435@PAGE
	cbnz	x0, LBB9_6
; %bb.5:
Lloh172:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.454@PAGE
Lloh173:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.454@PAGEOFF]
	bl	_objc_alloc
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x8, [x22, _clWindow@PAGEOFF]
	str	x0, [x22, _clWindow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Lloh178:
	adrp	x8, lCPI9_0@PAGE
Lloh179:
	ldr	d0, [x8, lCPI9_0@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.460@PAGE
Lloh181:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.460@PAGEOFF]
	mov	w2, #19527                      ; =0x4c47
	movk	w2, #67, lsl #16
	bl	_objc_msgSend
Lloh182:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh183:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.462@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.462@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	fmov	d0, #22.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_objc_msgSend
Lloh194:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.463@PAGE
Lloh195:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.463@PAGEOFF]
	bl	_objc_alloc
	ldr	d0, [x23, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d2, d0, d1
	ldr	d0, [x24, _clScreen.1@PAGEOFF]
Lloh196:
	adrp	x8, lCPI9_1@PAGE
Lloh197:
	ldr	d1, [x8, lCPI9_1@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d3, d0
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	bl	_objc_msgSend
	ldr	x8, [x27, _clPanel@PAGEOFF]
	str	x0, [x27, _clPanel@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x2, [x27, _clPanel@PAGEOFF]
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
	ldr	x0, [x22, _clWindow@PAGEOFF]
LBB9_6:
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cmp	x20, x19
	b.eq	LBB9_8
; %bb.7:
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB9_8:
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_objc_msgSend
	bl	_clLayPanel
	ldr	x0, [x27, _clPanel@PAGEOFF]
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _clOpen@PAGEOFF]
	adrp	x8, _clTurn@PAGE
	ldr	w9, [x8, _clTurn@PAGEOFF]
	add	w0, w9, #1
	str	w0, [x8, _clTurn@PAGEOFF]
	bl	_clWatch
	ldr	x0, [x22, _clWindow@PAGEOFF]
	bl	_objc_retain
Lloh210:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
Lloh211:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	add	x8, sp, #64
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #64]
Lloh212:
	adrp	x9, lCPI9_2@PAGE
Lloh213:
	ldr	d0, [x9, lCPI9_2@PAGEOFF]
	str	d0, [sp, #72]
	add	x8, x8, #16
	adrp	x16, ___clShow_block_invoke@PAGE
	add	x16, x16, ___clShow_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh214:
	adrp	x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGE
Lloh215:
	add	x8, x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #80]
	str	x0, [sp, #96]
	stp	d8, d9, [sp, #104]
	stp	d10, d11, [sp, #120]
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh217:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
Lloh218:
	adrp	x8, lCPI9_3@PAGE
Lloh219:
	ldr	d0, [x8, lCPI9_3@PAGEOFF]
Lloh220:
	adrp	x8, lCPI9_4@PAGE
Lloh221:
	ldr	d2, [x8, lCPI9_4@PAGEOFF]
	movi.2d	v1, #0000000000000000
	movi.2d	v3, #0000000000000000
	add	x3, sp, #64
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	d0, [x23, _clScreen.0@PAGEOFF]
	ldr	d1, [x24, _clScreen.1@PAGEOFF]
	ldr	x8, [x25, _clTurned@PAGEOFF]
	stp	d10, d11, [sp, #40]
	stp	d8, d9, [sp, #24]
	str	x8, [sp, #16]
Lloh222:
	adrp	x0, l__unnamed_cfstring_.472@PAGE
Lloh223:
	add	x0, x0, l__unnamed_cfstring_.472@PAGEOFF
	stp	d0, d1, [sp]
	bl	_rl_log
	ldr	x0, [sp, #96]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB9_9:
	mov	x0, x19
	bl	_objc_release
LBB9_10:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #176]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #160]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpAdrp	Lloh196, Lloh198
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpAdrp	Lloh182, Lloh184
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdrp	Lloh176, Lloh178
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdd	Lloh222, Lloh223
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdrp	Lloh218, Lloh220
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh206, Lloh207
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel cl_swiped:]
"-[CLPanel cl_swiped:]":                ; @"\01-[CLPanel cl_swiped:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Ltmp83:
	bl	_clShow
Ltmp84:
LBB10_1:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp595
	brk	#0xc471
Ltmp595:
	b	_objc_release
LBB10_2:
Ltmp85:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB10_6
; %bb.3:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp86:
	str	x0, [sp]
Lloh224:
	adrp	x0, l__unnamed_cfstring_.93@PAGE
Lloh225:
	add	x0, x0, l__unnamed_cfstring_.93@PAGEOFF
	bl	_rl_log
Ltmp87:
; %bb.4:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB10_1
LBB10_5:
Ltmp88:
	mov	x20, x0
	bl	_objc_end_catch
LBB10_6:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh224, Lloh225
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp83-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp83
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin4            ;     jumps to Ltmp85
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp84-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Ltmp86-Ltmp84                  ;   Call between Ltmp84 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin4            ; >> Call Site 4 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp88-Lfunc_begin4            ;     jumps to Ltmp88
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp87-Lfunc_begin4            ; >> Call Site 5 <<
	.uleb128 Lfunc_end4-Ltmp87              ;   Call between Ltmp87 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp596:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp596
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel numberOfSectionsInTableView:]
"-[CLPanel numberOfSectionsInTableView:]": ; @"\01-[CLPanel numberOfSectionsInTableView:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #2                          ; =0x2
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:numberOfRowsInSection:]
"-[CLPanel tableView:numberOfRowsInSection:]": ; @"\01-[CLPanel tableView:numberOfRowsInSection:]"
	.cfi_startproc
; %bb.0:
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh227:
	adrp	x9, _clKept@PAGE
Lloh228:
	add	x9, x9, _clKept@PAGEOFF
Lloh229:
	adrp	x10, _clRecent@PAGE
Lloh230:
	add	x10, x10, _clRecent@PAGEOFF
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	cmp	x3, #0
	csel	x8, x9, x10, eq
	ldr	x0, [x8]
	b	_objc_msgSend
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpLdr	Lloh226, Lloh231
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:titleForHeaderInSection:]
"-[CLPanel tableView:titleForHeaderInSection:]": ; @"\01-[CLPanel tableView:titleForHeaderInSection:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	cbz	x3, LBB13_2
; %bb.1:
Lloh234:
	adrp	x8, _clRecent@PAGE
Lloh235:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	bl	_objc_msgSend
Lloh236:
	adrp	x8, l__unnamed_cfstring_.98@PAGE
Lloh237:
	add	x8, x8, l__unnamed_cfstring_.98@PAGEOFF
Lloh238:
	adrp	x9, l__unnamed_cfstring_.101@PAGE
Lloh239:
	add	x9, x9, l__unnamed_cfstring_.101@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	b	LBB13_3
LBB13_2:
Lloh240:
	adrp	x8, _clKept@PAGE
Lloh241:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_msgSend
Lloh242:
	adrp	x8, l__unnamed_cfstring_.104@PAGE
Lloh243:
	add	x8, x8, l__unnamed_cfstring_.104@PAGEOFF
	cmp	x0, #0
	csel	x0, xzr, x8, eq
LBB13_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp597
	brk	#0xc471
Ltmp597:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpAdd	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:cellForRowAtIndexPath:]
"-[CLPanel tableView:cellForRowAtIndexPath:]": ; @"\01-[CLPanel tableView:cellForRowAtIndexPath:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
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
	mov	x19, x3
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh245:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh246:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh248:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh249:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
Lloh250:
	adrp	x9, l__unnamed_cfstring_.115@PAGE
Lloh251:
	add	x9, x9, l__unnamed_cfstring_.115@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x22, [sp, #24]                  ; 8-byte Folded Spill
	cbz	x0, LBB14_2
; %bb.1:
	mov	x0, x19
	bl	_objc_retain
	b	LBB14_3
LBB14_2:
Lloh254:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.118@PAGE
Lloh255:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.118@PAGEOFF]
	bl	_objc_alloc
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh257:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	mov	w2, #3                          ; =0x3
	mov	x3, x22
	bl	_objc_msgSend
LBB14_3:
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh261:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x0, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
	mov	x0, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Lloh268:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGE
Lloh269:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGEOFF]
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	fmov	d0, #15.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh273:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x24
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x25
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh278:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh279:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
Lloh280:
	adrp	x2, l__unnamed_cfstring_.136@PAGE
Lloh281:
	add	x2, x2, l__unnamed_cfstring_.136@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x22, x0
	cbnz	x0, LBB14_5
; %bb.4:
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGEOFF]
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
LBB14_5:
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbnz	x19, LBB14_7
; %bb.6:
	mov	x0, x22
	bl	_objc_release
LBB14_7:
	mov	x0, x19
	bl	_objc_release
Ltmp89:
Lloh288:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh289:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.8:
	mov	x19, x0
	bl	_objc_release
	cbz	x19, LBB14_23
; %bb.9:
	adrp	x22, _clThumbs@PAGE
	ldr	x20, [x22, _clThumbs@PAGEOFF]
Ltmp92:
Lloh290:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh291:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp93:
; %bb.10:
	mov	x19, x0
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh293:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
Ltmp94:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp95:
; %bb.11:
	mov	x28, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x28, LBB14_35
; %bb.12:
Lloh294:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.144@PAGE
Lloh295:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.144@PAGEOFF]
Ltmp96:
	mov	x0, x21
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp97:
; %bb.13:
	mov	x20, x0
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.146@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.146@PAGEOFF]
Ltmp98:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.14:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.148@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.148@PAGEOFF]
Ltmp101:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp102:
; %bb.15:
	fmov	d2, #1.00000000
	fcmp	d0, #0.0
	b.le	LBB14_18
; %bb.16:
	fcmp	d1, #0.0
	b.le	LBB14_18
; %bb.17:
	fcmp	d0, d1
	fcsel	d2, d1, d0, mi
	mov	x8, #4632515166703976448        ; =0x404a000000000000
	fmov	d3, x8
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	fcmp	d2, d3
	fcsel	d2, d3, d2, gt
LBB14_18:
	cbz	x19, LBB14_33
; %bb.19:
	fmul	d0, d0, d2
	fmul	d1, d1, d2
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
Ltmp104:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp105:
; %bb.20:
	mov	x20, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	_objc_release
	ldr	x22, [x22, _clThumbs@PAGEOFF]
Ltmp106:
Lloh302:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh303:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.21:
	mov	x20, x0
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
Ltmp108:
	mov	x0, x22
	mov	x2, x28
	mov	x3, x20
	bl	_objc_msgSend
Ltmp109:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	b	LBB14_34
LBB14_23:
Ltmp128:
Lloh306:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh307:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp129:
; %bb.24:
	mov	x19, x0
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp130:
	bl	_objc_msgSend
Ltmp131:
; %bb.25:
	mov	x20, x0
	mov	x22, x19
	cmp	x0, #301
	b.lo	LBB14_28
; %bb.26:
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.177@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.177@PAGEOFF]
Ltmp132:
	mov	x0, x19
	mov	w2, #300                        ; =0x12c
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.27:
	mov	x22, x0
LBB14_28:
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh313:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp134:
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
Ltmp135:
; %bb.29:
	cmp	x20, #301
	b.lo	LBB14_31
; %bb.30:
	mov	x0, x22
	bl	_objc_release
LBB14_31:
Ltmp136:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Ltmp137:
; %bb.32:
	mov	x0, x19
	b	LBB14_44
LBB14_33:
	mov	x28, #0                         ; =0x0
LBB14_34:
	mov	x0, x19
	bl	_objc_release
LBB14_35:
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
Ltmp111:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp112:
; %bb.36:
	mov	x19, x0
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp113:
	mov	x2, x28
	bl	_objc_msgSend
Ltmp114:
; %bb.37:
	mov	x0, x19
	bl	_objc_release
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh319:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp115:
Lloh320:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh321:
	add	x2, x2, l__unnamed_cfstring_.159@PAGEOFF
	mov	x0, x24
	mov	x1, x19
	bl	_objc_msgSend
Ltmp116:
; %bb.38:
Lloh322:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGE
Lloh323:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGEOFF]
Lloh324:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGE
Lloh325:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGEOFF]
Ltmp117:
Lloh326:
	adrp	x2, l__unnamed_cfstring_.167@PAGE
Lloh327:
	add	x2, x2, l__unnamed_cfstring_.167@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp118:
; %bb.39:
	mov	x27, x0
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh329:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp119:
	bl	_objc_msgSend
Ltmp120:
; %bb.40:
	mov	x2, x0
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
Ltmp121:
	mov	x0, x22
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp122:
; %bb.41:
	mov	x22, x0
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp123:
	stp	x0, x26, [sp]
Lloh334:
	adrp	x2, l__unnamed_cfstring_.163@PAGE
Lloh335:
	add	x2, x2, l__unnamed_cfstring_.163@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp124:
; %bb.42:
Ltmp125:
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp126:
; %bb.43:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
LBB14_44:
	bl	_objc_release
LBB14_45:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp598
	brk	#0xc471
Ltmp598:
	b	_objc_autoreleaseReturnValue
LBB14_46:
Ltmp103:
	b	LBB14_52
LBB14_47:
Ltmp110:
	b	LBB14_52
LBB14_48:
Ltmp100:
	b	LBB14_52
LBB14_49:
Ltmp91:
	b	LBB14_52
LBB14_50:
Ltmp138:
	b	LBB14_52
LBB14_51:
Ltmp127:
LBB14_52:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_56
; %bb.53:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp139:
	str	x0, [sp]
Lloh336:
	adrp	x0, l__unnamed_cfstring_.180@PAGE
Lloh337:
	add	x0, x0, l__unnamed_cfstring_.180@PAGEOFF
	bl	_rl_log
Ltmp140:
; %bb.54:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB14_45
LBB14_55:
Ltmp141:
	mov	x19, x0
	bl	_objc_end_catch
LBB14_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdrp	Lloh268, Lloh270
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdrp	Lloh282, Lloh284
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdrp	Lloh322, Lloh324
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdd	Lloh336, Lloh337
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp89-Lfunc_begin5            ;   Call between Lfunc_begin5 and Ltmp89
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp90-Ltmp89                  ;   Call between Ltmp89 and Ltmp90
	.uleb128 Ltmp91-Lfunc_begin5            ;     jumps to Ltmp91
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp90-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp92-Ltmp90                  ;   Call between Ltmp90 and Ltmp92
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp92-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp95-Ltmp92                  ;   Call between Ltmp92 and Ltmp95
	.uleb128 Ltmp127-Lfunc_begin5           ;     jumps to Ltmp127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp95-Lfunc_begin5            ; >> Call Site 5 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp96-Lfunc_begin5            ; >> Call Site 6 <<
	.uleb128 Ltmp99-Ltmp96                  ;   Call between Ltmp96 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin5           ;     jumps to Ltmp100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin5            ; >> Call Site 7 <<
	.uleb128 Ltmp101-Ltmp99                 ;   Call between Ltmp99 and Ltmp101
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp101-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp102-Ltmp101                ;   Call between Ltmp101 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin5           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp110-Lfunc_begin5           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp105-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp106-Ltmp105                ;   Call between Ltmp105 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp109-Ltmp106                ;   Call between Ltmp106 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin5           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp128-Ltmp109                ;   Call between Ltmp109 and Ltmp128
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp135-Ltmp128                ;   Call between Ltmp128 and Ltmp135
	.uleb128 Ltmp138-Lfunc_begin5           ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp136-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp137-Ltmp136                ;   Call between Ltmp136 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin5           ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp111-Ltmp137                ;   Call between Ltmp137 and Ltmp111
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp114-Ltmp111                ;   Call between Ltmp111 and Ltmp114
	.uleb128 Ltmp127-Lfunc_begin5           ;     jumps to Ltmp127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp114-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp115-Ltmp114                ;   Call between Ltmp114 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp126-Ltmp115                ;   Call between Ltmp115 and Ltmp126
	.uleb128 Ltmp127-Lfunc_begin5           ;     jumps to Ltmp127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp139-Ltmp126                ;   Call between Ltmp126 and Ltmp139
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp139-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin5           ;     jumps to Ltmp141
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Lfunc_end5-Ltmp140             ;   Call between Ltmp140 and Lfunc_end5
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
Ltmp599:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp599
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clEntry
_clEntry:                               ; @clEntry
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
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
	bl	_objc_msgSend
Lloh340:
	adrp	x8, _clRecent@PAGE
Lloh341:
	add	x8, x8, _clRecent@PAGEOFF
Lloh342:
	adrp	x9, _clKept@PAGE
Lloh343:
	add	x9, x9, _clKept@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x0, [x8]
	bl	_objc_retain
	mov	x20, x0
Lloh344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.659@PAGE
Lloh345:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.659@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x22, x0
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x22, x0
	b.ge	LBB15_2
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x2, x0
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB15_3
LBB15_2:
	mov	x21, #0                         ; =0x0
LBB15_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp600
	brk	#0xc471
Ltmp600:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh348, Lloh349
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clPath
_clPath:                                ; @clPath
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
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh352:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh353:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.661@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.661@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp601
	brk	#0xc471
Ltmp601:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[CLPanel tableView:didSelectRowAtIndexPath:]
lCPI17_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[CLPanel tableView:didSelectRowAtIndexPath:]": ; @"\01-[CLPanel tableView:didSelectRowAtIndexPath:]"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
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
	mov	x20, x3
	mov	x0, x2
Lloh358:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh359:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh360:
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp142:
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp143:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB17_51
; %bb.2:
Lloh361:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh362:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Ltmp144:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp145:
; %bb.3:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Lloh363:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGE
Lloh364:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGEOFF]
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp146:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.4:
	mov	x23, x0
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh368:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp148:
Lloh369:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh370:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp149:
; %bb.5:
	mov	x25, x0
	bl	_objc_release
	cbz	x25, LBB17_26
; %bb.6:
Lloh371:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.662@PAGE
Lloh372:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.662@PAGEOFF]
Ltmp150:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.7:
	mov	x26, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Ltmp152:
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp153:
; %bb.8:
	mov	x25, x0
	mov	x0, x26
	bl	_objc_release
Lloh375:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.665@PAGE
Lloh376:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.665@PAGEOFF]
Ltmp154:
	bl	_objc_alloc
Ltmp155:
; %bb.9:
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.667@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.667@PAGEOFF]
Ltmp156:
	mov	x2, x25
	bl	_objc_msgSend
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp157:
; %bb.10:
Lloh379:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.616@PAGE
Lloh380:
	ldr	x26, [x8, _OBJC_CLASSLIST_REFERENCES_$_.616@PAGEOFF]
Ltmp158:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.11:
	mov	x28, x0
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.669@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.669@PAGEOFF]
Ltmp160:
	mov	x0, x26
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp161:
; %bb.12:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh384:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp162:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp163:
; %bb.13:
	cbz	x0, LBB17_19
; %bb.14:
Ltmp164:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp165:
; %bb.15:
	cmp	x0, #64, lsl #12                ; =262144
	b.hi	LBB17_19
; %bb.16:
Ltmp166:
Lloh385:
	adrp	x2, l__unnamed_cfstring_.573@PAGE
Lloh386:
	add	x2, x2, l__unnamed_cfstring_.573@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp167:
; %bb.17:
	mov	x26, x0
Lloh387:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.671@PAGE
Lloh388:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.671@PAGEOFF]
Ltmp168:
	mov	x0, x23
	mov	x2, x27
	mov	x3, x26
	bl	_objc_msgSend
Ltmp169:
; %bb.18:
	mov	x0, x26
	b	LBB17_34
LBB17_19:
Ltmp170:
Lloh389:
	adrp	x2, l__unnamed_cfstring_.573@PAGE
Lloh390:
	add	x2, x2, l__unnamed_cfstring_.573@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp171:
; %bb.20:
	mov	x28, x0
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Ltmp172:
Lloh393:
	adrp	x2, l__unnamed_cfstring_.498@PAGE
Lloh394:
	add	x2, x2, l__unnamed_cfstring_.498@PAGEOFF
	bl	_objc_msgSend
Ltmp173:
; %bb.21:
	mov	x26, x0
	mov	x0, x28
	bl	_objc_release
	tbz	w26, #0, LBB17_29
; %bb.22:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	cbz	x8, LBB17_35
; %bb.23:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #64]
Lloh395:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGE
Lloh396:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGEOFF]
Lloh397:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.214@PAGE
Lloh398:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.214@PAGEOFF]
Ltmp180:
	add	x2, sp, #64
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp181:
; %bb.24:
	mov	x26, x0
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.673@PAGE
Lloh400:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.673@PAGEOFF]
Ltmp182:
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp183:
; %bb.25:
Ltmp184:
	mov	x0, x26
	bl	_objc_release
Ltmp185:
	b	LBB17_35
LBB17_26:
Ltmp192:
Lloh401:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh402:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp193:
; %bb.27:
	mov	x25, x0
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp194:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp195:
; %bb.28:
	mov	x0, x25
	bl	_objc_release
	b	LBB17_38
LBB17_29:
Lloh405:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.144@PAGE
Lloh406:
	ldr	x28, [x8, _OBJC_CLASSLIST_REFERENCES_$_.144@PAGEOFF]
Ltmp174:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp175:
; %bb.30:
	mov	x26, x0
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.146@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.146@PAGEOFF]
Ltmp176:
	mov	x0, x28
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp177:
; %bb.31:
	mov	x28, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x28, LBB17_33
; %bb.32:
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh410:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp178:
	mov	x0, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp179:
LBB17_33:
	mov	x0, x28
LBB17_34:
	bl	_objc_release
LBB17_35:
Ltmp186:
	mov	x0, x27
	bl	_objc_release
Ltmp187:
; %bb.36:
Ltmp188:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp189:
; %bb.37:
Ltmp190:
	mov	x0, x25
	bl	_objc_release
Ltmp191:
LBB17_38:
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh412:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Ltmp196:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp197:
; %bb.39:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
Ltmp198:
Lloh413:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh414:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp199:
; %bb.40:
	mov	x24, x0
Lloh415:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh416:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
Lloh417:
	adrp	x9, l__unnamed_cfstring_.115@PAGE
Lloh418:
	add	x9, x9, l__unnamed_cfstring_.115@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp200:
	str	x8, [sp]
Lloh419:
	adrp	x0, l__unnamed_cfstring_.678@PAGE
Lloh420:
	add	x0, x0, l__unnamed_cfstring_.678@PAGEOFF
	bl	_rl_log
Ltmp201:
; %bb.41:
Ltmp202:
	mov	x0, x24
	bl	_objc_release
Ltmp203:
; %bb.42:
Ltmp204:
	mov	x0, x23
	bl	_objc_release
Ltmp205:
; %bb.43:
Ltmp206:
	mov	x0, x22
	bl	_objc_release
Ltmp207:
; %bb.44:
Ltmp208:
	bl	_clClose
Ltmp209:
; %bb.45:
Ltmp210:
Lloh421:
	adrp	x0, l_.str.183@PAGE
Lloh422:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh423:
	adrp	x1, l_.str.184@PAGE
Lloh424:
	add	x1, x1, l_.str.184@PAGEOFF
	bl	_rl_pref_bool
Ltmp211:
; %bb.46:
	cbz	w0, LBB17_51
; %bb.47:
Lloh425:
	adrp	x8, _clGeneration@PAGE
Lloh426:
	ldr	x24, [x8, _clGeneration@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #53632                      ; =0xd180
	movk	w1, #2288, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp213:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp214:
; %bb.48:
	mov	x22, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh427:
	adrp	x9, lCPI17_0@PAGE
Lloh428:
	ldr	d0, [x9, lCPI17_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, "___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"@PAGE
	add	x16, x16, "___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh429:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh430:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	str	x24, [sp, #56]
Ltmp215:
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp216:
; %bb.49:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	_dispatch_after
Ltmp225:
	mov	x0, x24
	bl	_objc_release
Ltmp226:
; %bb.50:
Ltmp227:
	mov	x0, x22
	bl	_objc_release
Ltmp228:
LBB17_51:
Ltmp229:
	mov	x0, x21
	bl	_objc_release
Ltmp230:
; %bb.52:
Ltmp231:
	mov	x0, x20
	bl	_objc_release
Ltmp232:
; %bb.53:
Ltmp233:
	mov	x0, x19
	bl	_objc_release
Ltmp234:
; %bb.54:
	ldr	x8, [sp, #72]
Lloh431:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh432:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh433:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_56
; %bb.55:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
LBB17_56:
	bl	___stack_chk_fail
LBB17_57:
Ltmp217:
	b	LBB17_59
LBB17_58:
Ltmp212:
LBB17_59:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB17_66
; %bb.60:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp218:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp219:
; %bb.61:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp220:
	str	x0, [sp]
Lloh434:
	adrp	x0, l__unnamed_cfstring_.188@PAGE
Lloh435:
	add	x0, x0, l__unnamed_cfstring_.188@PAGEOFF
	bl	_rl_log
Ltmp221:
; %bb.62:
Ltmp223:
	mov	x0, x22
	bl	_objc_release
Ltmp224:
; %bb.63:
	bl	_objc_end_catch
	b	LBB17_51
LBB17_64:
Ltmp222:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB17_66
LBB17_65:
Ltmp235:
	mov	x22, x0
LBB17_66:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh358, Lloh359, Lloh360
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpAdrp	Lloh363, Lloh365
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpAdd	Lloh369, Lloh370
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdrp	Lloh395, Lloh397
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdd	Lloh401, Lloh402
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh419, Lloh420
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpLdrGotLdr	Lloh431, Lloh432, Lloh433
	.loh AdrpAdd	Lloh434, Lloh435
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp142-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp142
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp142-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp145-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp146-Ltmp145                ;   Call between Ltmp145 and Ltmp146
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp146-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp149-Ltmp146                ;   Call between Ltmp146 and Ltmp149
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp149-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp150-Ltmp149                ;   Call between Ltmp149 and Ltmp150
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp150-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp153-Ltmp150                ;   Call between Ltmp150 and Ltmp153
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp154-Ltmp153                ;   Call between Ltmp153 and Ltmp154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp161-Ltmp154                ;   Call between Ltmp154 and Ltmp161
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp161-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp162-Ltmp161                ;   Call between Ltmp161 and Ltmp162
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp173-Ltmp162                ;   Call between Ltmp162 and Ltmp173
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp173-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp180-Ltmp173                ;   Call between Ltmp173 and Ltmp180
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp183-Ltmp180                ;   Call between Ltmp180 and Ltmp183
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp184-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp185-Ltmp184                ;   Call between Ltmp184 and Ltmp185
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp192-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Ltmp195-Ltmp192                ;   Call between Ltmp192 and Ltmp195
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin6           ; >> Call Site 16 <<
	.uleb128 Ltmp174-Ltmp195                ;   Call between Ltmp195 and Ltmp174
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp174-Lfunc_begin6           ; >> Call Site 17 <<
	.uleb128 Ltmp177-Ltmp174                ;   Call between Ltmp174 and Ltmp177
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin6           ; >> Call Site 18 <<
	.uleb128 Ltmp178-Ltmp177                ;   Call between Ltmp177 and Ltmp178
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin6           ; >> Call Site 19 <<
	.uleb128 Ltmp179-Ltmp178                ;   Call between Ltmp178 and Ltmp179
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin6           ; >> Call Site 20 <<
	.uleb128 Ltmp186-Ltmp179                ;   Call between Ltmp179 and Ltmp186
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp186-Lfunc_begin6           ; >> Call Site 21 <<
	.uleb128 Ltmp191-Ltmp186                ;   Call between Ltmp186 and Ltmp191
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp196-Lfunc_begin6           ; >> Call Site 22 <<
	.uleb128 Ltmp201-Ltmp196                ;   Call between Ltmp196 and Ltmp201
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin6           ; >> Call Site 23 <<
	.uleb128 Ltmp207-Ltmp202                ;   Call between Ltmp202 and Ltmp207
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp208-Lfunc_begin6           ; >> Call Site 24 <<
	.uleb128 Ltmp211-Ltmp208                ;   Call between Ltmp208 and Ltmp211
	.uleb128 Ltmp212-Lfunc_begin6           ;     jumps to Ltmp212
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp213-Lfunc_begin6           ; >> Call Site 25 <<
	.uleb128 Ltmp216-Ltmp213                ;   Call between Ltmp213 and Ltmp216
	.uleb128 Ltmp217-Lfunc_begin6           ;     jumps to Ltmp217
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp225-Lfunc_begin6           ; >> Call Site 26 <<
	.uleb128 Ltmp234-Ltmp225                ;   Call between Ltmp225 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp234-Lfunc_begin6           ; >> Call Site 27 <<
	.uleb128 Ltmp218-Ltmp234                ;   Call between Ltmp234 and Ltmp218
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin6           ; >> Call Site 28 <<
	.uleb128 Ltmp219-Ltmp218                ;   Call between Ltmp218 and Ltmp219
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp219-Lfunc_begin6           ; >> Call Site 29 <<
	.uleb128 Ltmp220-Ltmp219                ;   Call between Ltmp219 and Ltmp220
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin6           ; >> Call Site 30 <<
	.uleb128 Ltmp221-Ltmp220                ;   Call between Ltmp220 and Ltmp221
	.uleb128 Ltmp222-Lfunc_begin6           ;     jumps to Ltmp222
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin6           ; >> Call Site 31 <<
	.uleb128 Ltmp224-Ltmp223                ;   Call between Ltmp223 and Ltmp224
	.uleb128 Ltmp235-Lfunc_begin6           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin6           ; >> Call Site 32 <<
	.uleb128 Lfunc_end6-Ltmp224             ;   Call between Ltmp224 and Lfunc_end6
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
Ltmp602:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp602
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke
lCPI18_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke": ; @"__45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	ldr	x23, [x0, #32]
Lloh436:
	adrp	x8, _clGeneration@PAGE
Lloh437:
	ldr	x8, [x8, _clGeneration@PAGEOFF]
	cmp	x23, x8
	b.ne	LBB18_4
; %bb.1:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB18_4
; %bb.2:
	mov	x19, #0                         ; =0x0
	mov	x24, #0                         ; =0x0
	mov	x25, sp
	add	x26, x25, #16
Lloh438:
	adrp	x8, lCPI18_0@PAGE
Lloh439:
	ldr	d8, [x8, lCPI18_0@PAGEOFF]
Lloh440:
	adrp	x27, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh441:
	add	x27, x27, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	mov	w28, #23040                     ; =0x5a00
	movk	w28, #610, lsl #16
LBB18_3:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, #0                          ; =0x0
	mov	x1, x19
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x25
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	adrp	x16, ___clPaste_block_invoke@PAGE
	add	x16, x16, ___clPaste_block_invoke@PAGEOFF
	pacia	x16, x26
	stp	x16, x27, [sp, #16]
	str	x23, [sp, #32]
	str	w24, [sp, #40]
	mov	x0, sp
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
	add	x24, x24, #1
	add	x19, x19, x28
	cmp	x24, #4
	b.ne	LBB18_3
LBB18_4:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpLdr	Lloh438, Lloh439
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]
lCPI19_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]": ; @"\01-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #256
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #160]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #176]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #192]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #208]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #224]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #240]            ; 16-byte Folded Spill
	add	x29, sp, #240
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
	mov	x20, x3
	mov	x0, x2
Lloh442:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh443:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh444:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB19_2
; %bb.1:
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x22, x0
Lloh447:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGE
Lloh448:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGEOFF]
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh449:
	adrp	x9, lCPI19_0@PAGE
Lloh450:
	ldr	d8, [x9, lCPI19_0@PAGEOFF]
	str	d8, [sp, #64]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh451:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh452:
	add	x8, x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGEOFF
	stp	x16, x8, [sp, #72]
	mov	x0, x21
	bl	_objc_retain
	mov	x25, x0
	cmp	x22, #0
	cset	w19, eq
	str	x0, [sp, #88]
	strb	w19, [sp, #104]
Lloh453:
	adrp	x8, l__unnamed_cfstring_.207@PAGE
Lloh454:
	add	x8, x8, l__unnamed_cfstring_.207@PAGEOFF
Lloh455:
	adrp	x9, l__unnamed_cfstring_.204@PAGE
Lloh456:
	add	x9, x9, l__unnamed_cfstring_.204@PAGEOFF
	csel	x23, x9, x8, eq
	mov	x0, x28
	bl	_objc_retain
	mov	x26, x0
	str	x0, [sp, #96]
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh458:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
Lloh459:
	adrp	x3, l__unnamed_cfstring_.194@PAGE
Lloh460:
	add	x3, x3, l__unnamed_cfstring_.194@PAGEOFF
	add	x4, sp, #56
	mov	x0, x24
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh461:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGE
Lloh462:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.208"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.208"@PAGEOFF
	pacia	x16, x8
Lloh463:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh464:
	add	x8, x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	strb	w19, [sp, #48]
	mov	x0, x25
	bl	_objc_retain
	str	x0, [sp, #32]
	mov	x0, x26
	bl	_objc_retain
	str	x0, [sp, #40]
	mov	x4, sp
	mov	x0, x24
	mov	x1, x27
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh465:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.211@PAGE
Lloh466:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.211@PAGEOFF]
	stp	x22, x0, [sp, #112]
Lloh467:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGE
Lloh468:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGEOFF]
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.214@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.214@PAGEOFF]
	add	x2, sp, #112
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.216@PAGE
Lloh472:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.216@PAGEOFF]
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #96]
	bl	_objc_release
	ldr	x0, [sp, #88]
	bl	_objc_release
	b	LBB19_3
LBB19_2:
	mov	x23, #0                         ; =0x0
LBB19_3:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh473:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh474:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh475:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_5
; %bb.4:
	mov	x0, x23
	ldp	x29, x30, [sp, #240]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #224]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #208]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #192]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #176]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	add	sp, sp, #256
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp603
	brk	#0xc471
Ltmp603:
	b	_objc_autoreleaseReturnValue
LBB19_5:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh442, Lloh443, Lloh444
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdrp	Lloh467, Lloh469
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpAdrp	Lloh465, Lloh467
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdd	Lloh459, Lloh460
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpAdd	Lloh455, Lloh456
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdrGotLdr	Lloh473, Lloh474, Lloh475
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke
"___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke": ; @"__72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"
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
	ldr	x20, [x0, #32]
	mov	x0, x3
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	_clDrop
	ldrb	w8, [x19, #48]
Lloh476:
	adrp	x9, _clKept@PAGE
Lloh477:
	add	x9, x9, _clKept@PAGEOFF
Lloh478:
	adrp	x10, _clRecent@PAGE
Lloh479:
	add	x10, x10, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x9, x10, ne
	ldr	x0, [x8]
	ldr	x2, [x19, #32]
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
	bl	_objc_msgSend
	mov	x8, x21
	ldr	x9, [x8, #16]!
	mov	x0, x21
	mov	w1, #1                          ; =0x1
	blraa	x9, x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp604
	brk	#0xc471
Ltmp604:
	b	_objc_release
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh476, Lloh477
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clDrop
_clDrop:                                ; @clDrop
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
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh486:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh487:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB21_2
; %bb.1:
	mov	x0, x19
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_retainAutorelease
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh489:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	mov	x0, x20
	bl	_objc_release
LBB21_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp605
	brk	#0xc471
Ltmp605:
	b	_objc_release
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpLdr	Lloh488, Lloh489
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clSave
_clSave:                                ; @clSave
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
Lloh490:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh491:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh492:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
Lloh493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.689@PAGE
Lloh494:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.689@PAGEOFF]
Lloh495:
	adrp	x8, l__unnamed_cfstring_.692@PAGE
Lloh496:
	add	x8, x8, l__unnamed_cfstring_.692@PAGEOFF
Lloh497:
	adrp	x9, _clRecent@PAGE
Lloh498:
	ldr	x9, [x9, _clRecent@PAGEOFF]
Lloh499:
	adrp	x10, l__unnamed_cfstring_.695@PAGE
Lloh500:
	add	x10, x10, l__unnamed_cfstring_.695@PAGEOFF
	stp	x8, x10, [sp, #40]
Lloh501:
	adrp	x8, _clKept@PAGE
Lloh502:
	ldr	x8, [x8, _clKept@PAGEOFF]
	stp	x9, x8, [sp, #56]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh504:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp236:
	add	x2, sp, #56
	add	x3, sp, #40
	mov	x1, x20
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp237:
; %bb.1:
	mov	x21, x0
Lloh505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.697@PAGE
Lloh506:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.697@PAGEOFF]
Ltmp238:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #200                        ; =0xc8
	mov	x4, #0                          ; =0x0
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp239:
; %bb.2:
Ltmp240:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
Ltmp241:
; %bb.3:
	cbz	x19, LBB22_15
; %bb.4:
Lloh507:
	adrp	x8, _clSave.once@PAGE
Lloh508:
	ldr	x8, [x8, _clSave.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB22_18
; %bb.5:
	; InlineAsm Start
	; InlineAsm End
LBB22_6:
Lloh509:
	adrp	x8, _clHistoryLock@PAGE
Lloh510:
	ldr	x0, [x8, _clHistoryLock@PAGEOFF]
	bl	_objc_retain
	mov	x21, x0
	bl	_objc_sync_enter
Lloh511:
	adrp	x8, l__unnamed_cfstring_.704@PAGE
Lloh512:
	add	x8, x8, l__unnamed_cfstring_.704@PAGEOFF
Lloh513:
	adrp	x9, l__unnamed_cfstring_.707@PAGE
Lloh514:
	add	x9, x9, l__unnamed_cfstring_.707@PAGEOFF
	str	x8, [sp, #8]
	stp	x9, x19, [sp, #16]
Ltmp244:
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp245:
; %bb.7:
	mov	x22, x0
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh516:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
Ltmp246:
Lloh517:
	adrp	x2, l__unnamed_cfstring_.710@PAGE
Lloh518:
	add	x2, x2, l__unnamed_cfstring_.710@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp247:
; %bb.8:
	mov	x23, x0
	str	x0, [sp, #32]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp248:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	x1, x20
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp249:
; %bb.9:
	adrp	x9, _clHistoryPending@PAGE
	ldr	x8, [x9, _clHistoryPending@PAGEOFF]
	str	x0, [x9, _clHistoryPending@PAGEOFF]
Ltmp251:
	mov	x0, x8
	bl	_objc_release
Ltmp252:
; %bb.10:
Ltmp253:
	mov	x0, x23
	bl	_objc_release
Ltmp254:
; %bb.11:
Ltmp255:
	mov	x0, x22
	bl	_objc_release
Ltmp256:
; %bb.12:
	adrp	x8, _clHistoryWriting@PAGE
	ldrb	w20, [x8, _clHistoryWriting@PAGEOFF]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _clHistoryWriting@PAGEOFF]
	mov	x0, x21
	bl	_objc_sync_exit
Ltmp257:
	mov	x0, x21
	bl	_objc_release
Ltmp258:
; %bb.13:
	tbnz	w20, #0, LBB22_15
; %bb.14:
Lloh519:
	adrp	x8, _clHistoryQueue@PAGE
Lloh520:
	ldr	x0, [x8, _clHistoryQueue@PAGEOFF]
	adrp	x16, _clWriteHistory@PAGE
	add	x16, x16, _clWriteHistory@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, #0                          ; =0x0
	bl	_dispatch_async_f
LBB22_15:
Ltmp259:
	mov	x0, x19
	bl	_objc_release
Ltmp260:
; %bb.16:
	ldur	x8, [x29, #-56]
Lloh521:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh522:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh523:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB22_19
; %bb.17:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB22_18:
Ltmp242:
	bl	_clSave.cold.1
Ltmp243:
	b	LBB22_6
LBB22_19:
	bl	___stack_chk_fail
LBB22_20:
Ltmp250:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_sync_exit
	b	LBB22_22
LBB22_21:
Ltmp261:
	mov	x19, x0
LBB22_22:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdd	Lloh499, Lloh500
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpAdd	Lloh495, Lloh496
	.loh AdrpAdrp	Lloh493, Lloh495
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdrGotLdr	Lloh490, Lloh491, Lloh492
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh519, Lloh520
	.loh AdrpLdrGotLdr	Lloh521, Lloh522, Lloh523
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp236-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp241-Ltmp236                ;   Call between Ltmp236 and Ltmp241
	.uleb128 Ltmp261-Lfunc_begin7           ;     jumps to Ltmp261
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp244-Ltmp241                ;   Call between Ltmp241 and Ltmp244
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp249-Ltmp244                ;   Call between Ltmp244 and Ltmp249
	.uleb128 Ltmp250-Lfunc_begin7           ;     jumps to Ltmp250
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp251-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp256-Ltmp251                ;   Call between Ltmp251 and Ltmp256
	.uleb128 Ltmp261-Lfunc_begin7           ;     jumps to Ltmp261
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp256-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp257-Ltmp256                ;   Call between Ltmp256 and Ltmp257
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp257-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp243-Ltmp257                ;   Call between Ltmp257 and Ltmp243
	.uleb128 Ltmp261-Lfunc_begin7           ;     jumps to Ltmp261
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp243-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Lfunc_end7-Ltmp243             ;   Call between Ltmp243 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
	tbz	x16, #62, Ltmp606
	brk	#0xc471
Ltmp606:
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
	tbz	x16, #62, Ltmp607
	brk	#0xc471
Ltmp607:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.208
"___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.208": ; @"__72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.208"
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
	mov	x19, x0
	ldrb	w8, [x0, #48]
Lloh524:
	adrp	x24, _clKept@PAGE
Lloh525:
	add	x24, x24, _clKept@PAGEOFF
Lloh526:
	adrp	x25, _clRecent@PAGE
Lloh527:
	add	x25, x25, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x24, x25, ne
	ldr	x20, [x8]
	ldr	x21, [x0, #32]
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh529:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldrb	w8, [x19, #48]
	cmp	w8, #0
	csel	x8, x25, x24, ne
	ldr	x0, [x8]
	ldr	x2, [x19, #32]
Lloh530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.210@PAGE
Lloh531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.210@PAGEOFF]
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
	bl	_objc_msgSend
	mov	x8, x23
	ldr	x9, [x8, #16]!
	mov	x0, x23
	mov	w1, #1                          ; =0x1
	blraa	x9, x8
	mov	x0, x23
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp608
	brk	#0xc471
Ltmp608:
	b	_objc_release
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh524, Lloh525
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel table]
"-[CLPanel table]":                     ; @"\01-[CLPanel table]"
	.cfi_startproc
; %bb.0:
Lloh534:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh535:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh534, Lloh535
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel setTable:]
"-[CLPanel setTable:]":                 ; @"\01-[CLPanel setTable:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh536:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh537:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh536, Lloh537
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel .cxx_destruct]
"-[CLPanel .cxx_destruct]":             ; @"\01-[CLPanel .cxx_destruct]"
	.cfi_startproc
; %bb.0:
Lloh538:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh539:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh538, Lloh539
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_157f0f92
lCPI29_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_157f0f92:              ; @_logosLocalCtor_157f0f92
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
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_objc_retainAutorelease
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	bl	_objc_msgSend
	mov	w1, #493                        ; =0x1ed
	bl	_mkdir
	mov	x0, x19
	bl	_objc_release
Lloh542:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh543:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
Lloh546:
	adrp	x2, l__unnamed_cfstring_.710@PAGE
Lloh547:
	add	x2, x2, l__unnamed_cfstring_.710@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh551:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh552:
	adrp	x2, l__unnamed_cfstring_.692@PAGE
Lloh553:
	add	x2, x2, l__unnamed_cfstring_.692@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh555:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB29_2
; %bb.1:
	mov	x0, x23
	bl	_objc_retain
	b	LBB29_3
LBB29_2:
Lloh556:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGE
Lloh557:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGEOFF]
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.717@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.717@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB29_3:
	adrp	x9, _clRecent@PAGE
	ldr	x8, [x9, _clRecent@PAGEOFF]
	str	x0, [x9, _clRecent@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh560:
	adrp	x2, l__unnamed_cfstring_.695@PAGE
Lloh561:
	add	x2, x2, l__unnamed_cfstring_.695@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x21, x0
	cbz	x0, LBB29_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	b	LBB29_6
LBB29_5:
Lloh562:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGE
Lloh563:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGEOFF]
Lloh564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.717@PAGE
Lloh565:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.717@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB29_6:
	adrp	x9, _clKept@PAGE
	ldr	x8, [x9, _clKept@PAGEOFF]
	str	x0, [x9, _clKept@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh566:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.424@PAGE
Lloh567:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.424@PAGEOFF]
	bl	_objc_opt_new
Lloh568:
	adrp	x19, _clThumbs@PAGE
	ldr	x8, [x19, _clThumbs@PAGEOFF]
	str	x0, [x19, _clThumbs@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _clThumbs@PAGEOFF]
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
	mov	w2, #60                         ; =0x3c
	bl	_objc_msgSend
Lloh571:
	adrp	x0, l_.str.427@PAGE
Lloh572:
	add	x0, x0, l_.str.427@PAGEOFF
	bl	_rl_getClass
Lloh573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh574:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
Lloh575:
	adrp	x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh576:
	add	x3, x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh577:
	adrp	x19, l_.str.183@PAGE
Lloh578:
	add	x19, x19, l_.str.183@PAGEOFF
Lloh579:
	adrp	x1, ___block_literal_global@PAGE
Lloh580:
	add	x1, x1, ___block_literal_global@PAGEOFF
	mov	x0, x19
	bl	_rl_native_lifecycle
Lloh581:
	adrp	x8, _clGeneration@PAGE
Lloh582:
	ldr	x22, [x8, _clGeneration@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh583:
	adrp	x9, lCPI29_0@PAGE
Lloh584:
	ldr	d0, [x9, lCPI29_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ____logosLocalCtor_157f0f92_block_invoke_2@PAGE
	add	x16, x16, ____logosLocalCtor_157f0f92_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh585:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh586:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x22, [sp, #40]
	add	x0, sp, #8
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
Lloh587:
	adrp	x1, ___block_literal_global.432@PAGE
Lloh588:
	add	x1, x1, ___block_literal_global.432@PAGEOFF
	mov	x0, x19
	bl	_rl_pref_changed
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpAdrp	Lloh556, Lloh558
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpAdrp	Lloh562, Lloh564
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh585, Lloh586
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdrp	Lloh568, Lloh577
	.loh AdrpLdr	Lloh566, Lloh567
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$
lCPI30_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$: ; @"_logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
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
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	tbz	w8, #0, LBB30_14
; %bb.1:
Lloh589:
	adrp	x0, l_.str.183@PAGE
Lloh590:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh591:
	adrp	x1, l_.str.718@PAGE
Lloh592:
	add	x1, x1, l_.str.718@PAGEOFF
	bl	_rl_pref_choice
	cmp	w0, #1
	b.lt	LBB30_14
; %bb.2:
Ltmp262:
	mov	x22, x0
	bl	_CFAbsoluteTimeGetCurrent
Ltmp263:
; %bb.3:
	adrp	x25, _clAsked@PAGE
	ldr	d1, [x25, _clAsked@PAGEOFF]
	fsub	d0, d0, d1
	fmov	d1, #5.00000000
	fcmp	d0, d1
	b.pl	LBB30_14
; %bb.4:
Ltmp264:
Lloh593:
	adrp	x0, l_.str.719@PAGE
Lloh594:
	add	x0, x0, l_.str.719@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp265:
; %bb.5:
Ltmp266:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp267:
; %bb.6:
	tbz	w0, #0, LBB30_14
; %bb.7:
Lloh595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
Ltmp268:
Lloh597:
	adrp	x2, l__unnamed_cfstring_.722@PAGE
Lloh598:
	add	x2, x2, l__unnamed_cfstring_.722@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp269:
; %bb.8:
	mov	x23, x0
Lloh599:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh600:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Ltmp270:
Lloh601:
	adrp	x2, l__unnamed_cfstring_.727@PAGE
Lloh602:
	add	x2, x2, l__unnamed_cfstring_.727@PAGEOFF
	bl	_objc_msgSend
Ltmp271:
; %bb.9:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB30_14
; %bb.10:
	str	xzr, [x25, _clAsked@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x8, sp, #16
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #16]
Lloh603:
	adrp	x9, lCPI30_0@PAGE
Lloh604:
	ldr	d0, [x9, lCPI30_0@PAGEOFF]
	str	d0, [sp, #24]
	add	x8, x8, #16
	adrp	x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGE
	add	x16, x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh605:
	adrp	x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGE
Lloh606:
	add	x8, x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #48]
	str	w22, [sp, #56]
	add	x0, sp, #16
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_dispatch_async
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #48]
	bl	_objc_release
	b	LBB30_15
LBB30_11:
Ltmp272:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB30_17
; %bb.12:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp273:
	str	x0, [sp]
Lloh607:
	adrp	x0, l__unnamed_cfstring_.730@PAGE
Lloh608:
	add	x0, x0, l__unnamed_cfstring_.730@PAGEOFF
	bl	_rl_log
Ltmp274:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
LBB30_14:
Lloh609:
	adrp	x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh610:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
LBB30_15:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB30_16:
Ltmp275:
	mov	x22, x0
	bl	_objc_end_catch
LBB30_17:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpLdr	Lloh595, Lloh596
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdr	Lloh609, Lloh610
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp262-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp262
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp262-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp271-Ltmp262                ;   Call between Ltmp262 and Ltmp271
	.uleb128 Ltmp272-Lfunc_begin8           ;     jumps to Ltmp272
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp271-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp273-Ltmp271                ;   Call between Ltmp271 and Ltmp273
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp274-Ltmp273                ;   Call between Ltmp273 and Ltmp274
	.uleb128 Ltmp275-Lfunc_begin8           ;     jumps to Ltmp275
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Lfunc_end8-Ltmp274             ;   Call between Ltmp274 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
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
Ltmp609:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp609
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_157f0f92_block_invoke
____logosLocalCtor_157f0f92_block_invoke: ; @___logosLocalCtor_157f0f92_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x0, x1
	bl	_clSetEnabled
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clSetEnabled
lCPI32_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clSetEnabled:                          ; @clSetEnabled
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	sub	sp, sp, #368
	stp	x26, x25, [sp, #288]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #304]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #320]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #336]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #352]            ; 16-byte Folded Spill
	add	x29, sp, #352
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
	mov	x8, x0
Lloh611:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh612:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh613:
	ldr	x9, [x9]
	stur	x9, [x29, #-72]
Lloh614:
	adrp	x9, _clGeneration@PAGE
	ldr	x10, [x9, _clGeneration@PAGEOFF]
	add	x20, x10, #1
	str	x20, [x9, _clGeneration@PAGEOFF]
Lloh615:
	adrp	x9, _clEnabled@PAGE
	strb	w0, [x9, _clEnabled@PAGEOFF]
	adrp	x21, _clPasteToken@PAGE
	ldr	w0, [x21, _clPasteToken@PAGEOFF]
	tbz	w8, #0, LBB32_17
; %bb.1:
	tbz	w0, #31, LBB32_7
; %bb.2:
Ltmp286:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp287:
; %bb.3:
	mov	x19, x0
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh616:
	adrp	x9, lCPI32_0@PAGE
Lloh617:
	ldr	d0, [x9, lCPI32_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___clSetEnabled_block_invoke@PAGE
	add	x16, x16, ___clSetEnabled_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh618:
	adrp	x8, "___block_descriptor_40_e8_v12?0i8l"@PAGE
Lloh619:
	add	x8, x8, "___block_descriptor_40_e8_v12?0i8l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	str	x20, [sp, #72]
Ltmp288:
Lloh620:
	adrp	x0, l_.str.746@PAGE
Lloh621:
	add	x0, x0, l_.str.746@PAGEOFF
Lloh622:
	adrp	x1, _clPasteToken@PAGE
Lloh623:
	add	x1, x1, _clPasteToken@PAGEOFF
	add	x3, sp, #40
	mov	x2, x19
	bl	_notify_register_dispatch
Ltmp289:
; %bb.4:
	cmp	w0, #0
	cset	w22, eq
Ltmp290:
	mov	x0, x19
	bl	_objc_release
Ltmp291:
; %bb.5:
	tbnz	w22, #0, LBB32_7
; %bb.6:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clPasteToken@PAGEOFF]
LBB32_7:
	adrp	x21, _clToggleToken@PAGE
	ldr	w8, [x21, _clToggleToken@PAGEOFF]
	tbz	w8, #31, LBB32_13
; %bb.8:
Ltmp292:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp293:
; %bb.9:
	mov	x19, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh624:
	adrp	x9, lCPI32_0@PAGE
Lloh625:
	ldr	d0, [x9, lCPI32_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___clSetEnabled_block_invoke_2@PAGE
	add	x16, x16, ___clSetEnabled_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh626:
	adrp	x8, "___block_descriptor_40_e8_v12?0i8l"@PAGE
Lloh627:
	add	x8, x8, "___block_descriptor_40_e8_v12?0i8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
Ltmp294:
Lloh628:
	adrp	x0, l_.str.750@PAGE
Lloh629:
	add	x0, x0, l_.str.750@PAGEOFF
Lloh630:
	adrp	x1, _clToggleToken@PAGE
Lloh631:
	add	x1, x1, _clToggleToken@PAGEOFF
	mov	x3, sp
	mov	x2, x19
	bl	_notify_register_dispatch
Ltmp295:
; %bb.10:
	cmp	w0, #0
	cset	w20, eq
Ltmp296:
	mov	x0, x19
	bl	_objc_release
Ltmp297:
; %bb.11:
	tbnz	w20, #0, LBB32_13
; %bb.12:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clToggleToken@PAGEOFF]
LBB32_13:
Lloh632:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGE
Lloh633:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGEOFF]
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh635:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp298:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp299:
; %bb.14:
	mov	x19, x0
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh637:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Ltmp300:
	bl	_objc_msgSend
Ltmp301:
; %bb.15:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
Ltmp303:
	mov	x0, x19
	bl	_objc_release
Ltmp304:
LBB32_16:
Ltmp305:
	bl	_clPlaceSwipe
Ltmp306:
	b	LBB32_36
LBB32_17:
	tbnz	w0, #31, LBB32_19
; %bb.18:
	bl	_notify_cancel
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clPasteToken@PAGEOFF]
LBB32_19:
	adrp	x19, _clToggleToken@PAGE
	ldr	w0, [x19, _clToggleToken@PAGEOFF]
	tbnz	w0, #31, LBB32_21
; %bb.20:
	bl	_notify_cancel
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x19, _clToggleToken@PAGEOFF]
LBB32_21:
Lloh638:
	adrp	x8, _clQueue@PAGE
Lloh639:
	ldr	x0, [x8, _clQueue@PAGEOFF]
Lloh640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	bl	_objc_msgSend
Lloh642:
	adrp	x8, _clAsked@PAGE
	str	xzr, [x8, _clAsked@PAGEOFF]
Lloh643:
	adrp	x8, _clVDown@PAGE
	ldrb	w8, [x8, _clVDown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB32_23
; %bb.22:
	mov	w0, #25                         ; =0x19
	mov	w1, #0                          ; =0x0
	bl	_clKey
LBB32_23:
	adrp	x8, _clCommandDown@PAGE
	ldrb	w8, [x8, _clCommandDown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB32_25
; %bb.24:
	mov	w0, #227                        ; =0xe3
	mov	w1, #0                          ; =0x0
	bl	_clKey
LBB32_25:
Lloh644:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh645:
	adrp	x8, _clTurn@PAGE
	ldr	w9, [x8, _clTurn@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _clTurn@PAGEOFF]
Lloh646:
	adrp	x8, _clWindow@PAGE
Lloh647:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh649:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh650:
	adrp	x8, _clSwipeMode@PAGE
	mov	w9, #3                          ; =0x3
	str	w9, [x8, _clSwipeMode@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
Lloh651:
	adrp	x8, _clSwipes@PAGE
Lloh652:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh654:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp276:
	add	x2, sp, #80
	add	x3, sp, #152
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp277:
; %bb.26:
	mov	x21, x0
	cbz	x0, LBB32_35
; %bb.27:
	ldr	x8, [sp, #96]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.745@PAGE
LBB32_28:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_29 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.745@PAGEOFF]
LBB32_29:                               ;   Parent Loop BB32_28 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB32_31
; %bb.30:                               ;   in Loop: Header=BB32_29 Depth=2
Ltmp278:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp279:
LBB32_31:                               ;   in Loop: Header=BB32_29 Depth=2
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x25, lsl #3]
Ltmp280:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp281:
; %bb.32:                               ;   in Loop: Header=BB32_29 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB32_29
; %bb.33:                               ;   in Loop: Header=BB32_28 Depth=1
Ltmp282:
	add	x2, sp, #80
	add	x3, sp, #152
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp283:
; %bb.34:                               ;   in Loop: Header=BB32_28 Depth=1
	mov	x21, x0
	cbnz	x0, LBB32_28
LBB32_35:
Ltmp284:
	mov	x0, x19
	bl	_objc_release
Ltmp285:
LBB32_36:
	ldur	x8, [x29, #-72]
Lloh655:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh656:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh657:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB32_38
; %bb.37:
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #368
	retab
LBB32_38:
	bl	___stack_chk_fail
LBB32_39:
Ltmp302:
	cmp	w1, #1
	b.ne	LBB32_42
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB32_16
LBB32_41:
Ltmp307:
LBB32_42:
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh614, Lloh615
	.loh AdrpLdrGotLdr	Lloh611, Lloh612, Lloh613
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpAdd	Lloh620, Lloh621
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpLdr	Lloh616, Lloh617
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpAdd	Lloh626, Lloh627
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpAdrp	Lloh632, Lloh634
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh642, Lloh643
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpAdrp	Lloh638, Lloh640
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpAdrp	Lloh650, Lloh651
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpAdrp	Lloh646, Lloh648
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpAdrp	Lloh645, Lloh646
	.loh AdrpAdrp	Lloh644, Lloh645
	.loh AdrpLdrGotLdr	Lloh655, Lloh656, Lloh657
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp286-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp297-Ltmp286                ;   Call between Ltmp286 and Ltmp297
	.uleb128 Ltmp307-Lfunc_begin9           ;     jumps to Ltmp307
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp298-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp301-Ltmp298                ;   Call between Ltmp298 and Ltmp301
	.uleb128 Ltmp302-Lfunc_begin9           ;     jumps to Ltmp302
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp303-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp306-Ltmp303                ;   Call between Ltmp303 and Ltmp306
	.uleb128 Ltmp307-Lfunc_begin9           ;     jumps to Ltmp307
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp276-Ltmp306                ;   Call between Ltmp306 and Ltmp276
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp276-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp285-Ltmp276                ;   Call between Ltmp276 and Ltmp285
	.uleb128 Ltmp307-Lfunc_begin9           ;     jumps to Ltmp307
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp285-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Lfunc_end9-Ltmp285             ;   Call between Ltmp285 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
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
Ltmp610:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp610
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_157f0f92_block_invoke_2
____logosLocalCtor_157f0f92_block_invoke_2: ; @___logosLocalCtor_157f0f92_block_invoke_2
	.cfi_startproc
; %bb.0:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB33_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh658:
	adrp	x9, _clGeneration@PAGE
Lloh659:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB33_3
; %bb.2:
	mov	w0, #1                          ; =0x1
	b	_clSetEnabled
LBB33_3:
	ret
	.loh AdrpLdr	Lloh658, Lloh659
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_157f0f92_block_invoke_3
____logosLocalCtor_157f0f92_block_invoke_3: ; @___logosLocalCtor_157f0f92_block_invoke_3
	.cfi_startproc
; %bb.0:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB34_2
; %bb.1:
	b	_clPlaceSwipe
LBB34_2:
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlaceSwipe
lCPI35_0:
	.quad	0x4050400000000000              ; double 65
	.quad	0x405b800000000000              ; double 110
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI35_1:
	.quad	0x4056800000000000              ; double 90
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clPlaceSwipe:                          ; @clPlaceSwipe
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #672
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
Lloh660:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh661:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh662:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	tbz	w8, #0, LBB35_9
; %bb.1:
Ltmp308:
Lloh663:
	adrp	x0, l_.str.183@PAGE
Lloh664:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh665:
	adrp	x1, l_.str.752@PAGE
Lloh666:
	add	x1, x1, l_.str.752@PAGEOFF
	bl	_rl_pref_choice
Ltmp309:
; %bb.2:
	adrp	x8, _clSwipeMode@PAGE
	str	w0, [x8, _clSwipeMode@PAGEOFF]
	cmp	w0, #3
	b.hs	LBB35_10
; %bb.3:
Lloh667:
	adrp	x8, _clPanel@PAGE
Lloh668:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbnz	x8, LBB35_7
; %bb.4:
Ltmp310:
	bl	_clShow
Ltmp311:
; %bb.5:
Lloh669:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh670:
	adrp	x8, _clWindow@PAGE
Lloh671:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp312:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp313:
; %bb.6:
Lloh674:
	adrp	x8, _clPanel@PAGE
Lloh675:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbz	x8, LBB35_71
LBB35_7:
Lloh676:
	adrp	x8, _clSwipes@PAGE
Lloh677:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	cbz	x0, LBB35_21
; %bb.8:
Lloh678:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh679:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
	b	LBB35_50
LBB35_9:
	adrp	x8, _clSwipeMode@PAGE
	mov	w9, #3                          ; =0x3
	str	w9, [x8, _clSwipeMode@PAGEOFF]
LBB35_10:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
Lloh680:
	adrp	x8, _clSwipes@PAGE
Lloh681:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh682:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh683:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp391:
	add	x2, sp, #208
	sub	x3, x29, #240
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp392:
; %bb.11:
	mov	x21, x0
	cbz	x0, LBB35_20
; %bb.12:
	ldr	x8, [sp, #224]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.745@PAGE
LBB35_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_14 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.745@PAGEOFF]
LBB35_14:                               ;   Parent Loop BB35_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB35_16
; %bb.15:                               ;   in Loop: Header=BB35_14 Depth=2
Ltmp394:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp395:
LBB35_16:                               ;   in Loop: Header=BB35_14 Depth=2
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x25, lsl #3]
Ltmp396:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp397:
; %bb.17:                               ;   in Loop: Header=BB35_14 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB35_14
; %bb.18:                               ;   in Loop: Header=BB35_13 Depth=1
Ltmp399:
	add	x2, sp, #208
	sub	x3, x29, #240
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp400:
; %bb.19:                               ;   in Loop: Header=BB35_13 Depth=1
	mov	x21, x0
	cbnz	x0, LBB35_13
LBB35_20:
Ltmp409:
	mov	x0, x19
	bl	_objc_release
Ltmp410:
	b	LBB35_69
LBB35_21:
Lloh684:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGE
Lloh685:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGEOFF]
Lloh686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.717@PAGE
Lloh687:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.717@PAGEOFF]
Ltmp314:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp315:
; %bb.22:
	adrp	x9, _clSwipes@PAGE
	ldr	x8, [x9, _clSwipes@PAGEOFF]
	str	x0, [x9, _clSwipes@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp316:
Lloh688:
	adrp	x0, l_.str.756@PAGE
Lloh689:
	add	x0, x0, l_.str.756@PAGEOFF
	bl	_rl_getClass
Ltmp317:
; %bb.23:
Lloh690:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.758@PAGE
Lloh691:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.758@PAGEOFF]
Ltmp318:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp319:
; %bb.24:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh692:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGE
Lloh693:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh694:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh695:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
Ltmp321:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.25:
	mov	x19, x0
Lloh696:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh697:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp323:
	add	x2, sp, #144
	add	x3, sp, #400
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp324:
; %bb.26:
	cbz	x0, LBB35_47
; %bb.27:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #16]              ; 16-byte Folded Spill
LBB35_28:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_29 Depth 2
                                        ;       Child Loop BB35_32 Depth 3
	mov	x20, #0                         ; =0x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
LBB35_29:                               ;   Parent Loop BB35_28 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB35_32 Depth 3
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB35_31
; %bb.30:                               ;   in Loop: Header=BB35_29 Depth=2
Ltmp326:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp327:
LBB35_31:                               ;   in Loop: Header=BB35_29 Depth=2
	mov	w25, #0                         ; =0x0
	ldr	x8, [sp, #152]
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	ldr	x9, [x8, x20, lsl #3]
Lloh698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.759@PAGE
Lloh699:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.759@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
Lloh700:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh701:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	stp	x9, x8, [sp, #56]               ; 16-byte Folded Spill
Lloh702:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh703:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
Lloh704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh705:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh706:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh707:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Lloh708:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh709:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Lloh710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.763@PAGE
Lloh711:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.763@PAGEOFF]
Lloh712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.745@PAGE
Lloh713:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.745@PAGEOFF]
Lloh714:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.765@PAGE
Lloh715:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.765@PAGEOFF]
LBB35_32:                               ;   Parent Loop BB35_28 Depth=1
                                        ;     Parent Loop BB35_29 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Lloh716:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh717:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
Ltmp329:
	bl	_objc_alloc
Ltmp330:
; %bb.33:                               ;   in Loop: Header=BB35_32 Depth=3
Lloh718:
	adrp	x8, _clPanel@PAGE
Lloh719:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp331:
	ldp	x1, x3, [sp, #64]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp332:
; %bb.34:                               ;   in Loop: Header=BB35_32 Depth=3
	mov	x23, x0
	cmp	w25, #2
	mov	w8, #1                          ; =0x1
	cinc	x8, x8, eq
	cmp	w25, #1
	mov	w9, #8                          ; =0x8
	csel	x8, x9, x8, eq
	cmp	w25, #0
	mov	w9, #4                          ; =0x4
	csel	x2, x9, x8, eq
Ltmp333:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp334:
; %bb.35:                               ;   in Loop: Header=BB35_32 Depth=3
Lloh720:
	adrp	x8, _clPanel@PAGE
Lloh721:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp335:
	mov	x0, x23
	mov	x1, x27
	bl	_objc_msgSend
Ltmp336:
; %bb.36:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp337:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp338:
; %bb.37:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp339:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.38:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp341:
	mov	x24, x0
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp342:
; %bb.39:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp343:
	mov	x0, x24
	bl	_objc_release
Ltmp344:
; %bb.40:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp345:
	mov	x0, x23
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_rl_when_app_gone
Ltmp346:
; %bb.41:                               ;   in Loop: Header=BB35_32 Depth=3
Lloh722:
	adrp	x8, _clSwipes@PAGE
Lloh723:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Ltmp347:
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
Ltmp348:
; %bb.42:                               ;   in Loop: Header=BB35_32 Depth=3
Ltmp350:
	mov	x0, x23
	bl	_objc_release
Ltmp351:
; %bb.43:                               ;   in Loop: Header=BB35_32 Depth=3
	add	w25, w25, #1
	cmp	w25, #4
	b.ne	LBB35_32
; %bb.44:                               ;   in Loop: Header=BB35_29 Depth=2
	ldp	x0, x20, [sp, #32]              ; 16-byte Folded Reload
	add	x20, x20, #1
	cmp	x20, x0
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	b.ne	LBB35_29
; %bb.45:                               ;   in Loop: Header=BB35_28 Depth=1
Ltmp352:
	add	x2, sp, #144
	add	x3, sp, #400
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp353:
; %bb.46:                               ;   in Loop: Header=BB35_28 Depth=1
	cbnz	x0, LBB35_28
LBB35_47:
Ltmp355:
	mov	x0, x19
	bl	_objc_release
Ltmp356:
; %bb.48:
Ltmp357:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp358:
; %bb.49:
Lloh724:
	adrp	x8, _clSwipes@PAGE
Lloh725:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB35_50:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	bl	_objc_retain
Ltmp359:
	add	x2, sp, #80
	add	x3, sp, #272
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp360:
; %bb.51:
	mov	x21, x0
	cbz	x0, LBB35_68
; %bb.52:
	ldr	x8, [sp, #96]
	ldr	x22, [x8]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.577@PAGE
	mov	x8, #4630544841867001856        ; =0x4043000000000000
	fmov	d8, x8
Lloh726:
	adrp	x8, lCPI35_1@PAGE
Lloh727:
	ldr	d9, [x8, lCPI35_1@PAGEOFF]
Lloh728:
	adrp	x25, l__unnamed_cfstring_.778@PAGE
Lloh729:
	add	x25, x25, l__unnamed_cfstring_.778@PAGEOFF
LBB35_53:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_54 Depth 2
	mov	x24, #0                         ; =0x0
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.745@PAGE
Lloh731:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.745@PAGEOFF]
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.767@PAGE
Lloh733:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.767@PAGEOFF]
Lloh734:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.772@PAGE
Lloh735:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.772@PAGEOFF]
LBB35_54:                               ;   Parent Loop BB35_53 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB35_56
; %bb.55:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp362:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp363:
LBB35_56:                               ;   in Loop: Header=BB35_54 Depth=2
	ldr	x8, [sp, #88]
	ldr	x28, [x8, x24, lsl #3]
Ltmp364:
	mov	x0, x28
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp365:
; %bb.57:                               ;   in Loop: Header=BB35_54 Depth=2
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.577@PAGEOFF]
Lloh736:
	adrp	x8, _clSwipeMode@PAGE
Lloh737:
	ldr	w8, [x8, _clSwipeMode@PAGEOFF]
	cmp	w8, #0
	mov	w8, #8                          ; =0x8
	csel	x8, x8, xzr, eq
Lloh738:
	adrp	x9, lCPI35_0@PAGE
Lloh739:
	add	x9, x9, lCPI35_0@PAGEOFF
	add	x8, x9, x8
	ldr	d0, [x8]
Ltmp366:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp367:
; %bb.58:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp368:
	mov	x20, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x20
Lloh740:
	adrp	x3, l__unnamed_cfstring_.770@PAGE
Lloh741:
	add	x3, x3, l__unnamed_cfstring_.770@PAGEOFF
	bl	_objc_msgSend
Ltmp369:
; %bb.59:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp370:
	mov	x0, x20
	bl	_objc_release
Ltmp371:
; %bb.60:                               ;   in Loop: Header=BB35_54 Depth=2
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.577@PAGEOFF]
Lloh742:
	adrp	x8, _clSwipeMode@PAGE
Lloh743:
	ldr	w8, [x8, _clSwipeMode@PAGEOFF]
	cmp	w8, #0
	fcsel	d0, d9, d8, eq
Ltmp372:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp373:
; %bb.61:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp374:
	mov	x20, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x20
Lloh744:
	adrp	x3, l__unnamed_cfstring_.775@PAGE
Lloh745:
	add	x3, x3, l__unnamed_cfstring_.775@PAGEOFF
	bl	_objc_msgSend
Ltmp375:
; %bb.62:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp376:
	mov	x0, x20
	bl	_objc_release
Ltmp377:
; %bb.63:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp378:
	mov	x0, x28
	mov	x1, x27
Lloh746:
	adrp	x2, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh747:
	add	x2, x2, l__unnamed_nsconstantdoublenumber_@PAGEOFF
	mov	x3, x25
	bl	_objc_msgSend
Ltmp379:
; %bb.64:                               ;   in Loop: Header=BB35_54 Depth=2
Ltmp380:
	mov	x0, x28
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp381:
; %bb.65:                               ;   in Loop: Header=BB35_54 Depth=2
	add	x24, x24, #1
	subs	x21, x21, #1
	b.ne	LBB35_54
; %bb.66:                               ;   in Loop: Header=BB35_53 Depth=1
Ltmp383:
	add	x2, sp, #80
	add	x3, sp, #272
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp384:
; %bb.67:                               ;   in Loop: Header=BB35_53 Depth=1
	mov	x21, x0
	cbnz	x0, LBB35_53
LBB35_68:
Ltmp386:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp387:
LBB35_69:
	ldur	x8, [x29, #-112]
Lloh748:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh749:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh750:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB35_72
; %bb.70:
	add	sp, sp, #672
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB35_71:
Ltmp388:
Lloh751:
	adrp	x0, l__unnamed_cfstring_.755@PAGE
Lloh752:
	add	x0, x0, l__unnamed_cfstring_.755@PAGEOFF
	bl	_rl_log
Ltmp389:
	b	LBB35_69
LBB35_72:
	bl	___stack_chk_fail
LBB35_73:
Ltmp325:
	b	LBB35_83
LBB35_74:
Ltmp320:
	b	LBB35_83
LBB35_75:
Ltmp361:
	b	LBB35_83
LBB35_76:
Ltmp393:
	b	LBB35_83
LBB35_77:
Ltmp390:
	mov	x19, x0
	cbnz	w1, LBB35_87
	b	LBB35_94
LBB35_78:
Ltmp354:
	b	LBB35_83
LBB35_79:
Ltmp385:
	b	LBB35_83
LBB35_80:
Ltmp401:
	b	LBB35_83
LBB35_81:
Ltmp328:
	b	LBB35_83
LBB35_82:
Ltmp398:
LBB35_83:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB35_87
LBB35_84:
Ltmp382:
	b	LBB35_86
LBB35_85:
Ltmp349:
LBB35_86:
	mov	x19, x0
LBB35_87:
	cmp	w1, #1
	b.ne	LBB35_94
; %bb.88:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp402:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp403:
; %bb.89:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp404:
	str	x0, [sp]
Lloh753:
	adrp	x0, l__unnamed_cfstring_.84@PAGE
Lloh754:
	add	x0, x0, l__unnamed_cfstring_.84@PAGEOFF
	bl	_rl_log
Ltmp405:
; %bb.90:
Ltmp407:
	mov	x0, x19
	bl	_objc_release
Ltmp408:
; %bb.91:
	bl	_objc_end_catch
	b	LBB35_69
LBB35_92:
Ltmp406:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB35_94
LBB35_93:
Ltmp411:
	mov	x19, x0
LBB35_94:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh660, Lloh661, Lloh662
	.loh AdrpAdd	Lloh665, Lloh666
	.loh AdrpAdd	Lloh663, Lloh664
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpAdrp	Lloh670, Lloh672
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdrp	Lloh669, Lloh670
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpLdr	Lloh678, Lloh679
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpAdrp	Lloh692, Lloh694
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpLdr	Lloh714, Lloh715
	.loh AdrpAdrp	Lloh712, Lloh714
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpAdrp	Lloh710, Lloh712
	.loh AdrpLdr	Lloh710, Lloh711
	.loh AdrpAdrp	Lloh708, Lloh710
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpAdrp	Lloh706, Lloh708
	.loh AdrpLdr	Lloh706, Lloh707
	.loh AdrpAdrp	Lloh704, Lloh706
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpAdrp	Lloh702, Lloh704
	.loh AdrpLdr	Lloh702, Lloh703
	.loh AdrpLdr	Lloh700, Lloh701
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpLdr	Lloh722, Lloh723
	.loh AdrpLdr	Lloh724, Lloh725
	.loh AdrpAdd	Lloh728, Lloh729
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpAdrp	Lloh732, Lloh734
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpAdrp	Lloh730, Lloh732
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpAdd	Lloh738, Lloh739
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpAdd	Lloh740, Lloh741
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpAdd	Lloh744, Lloh745
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpLdrGotLdr	Lloh748, Lloh749, Lloh750
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpAdd	Lloh753, Lloh754
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp308-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp313-Ltmp308                ;   Call between Ltmp308 and Ltmp313
	.uleb128 Ltmp390-Lfunc_begin10          ;     jumps to Ltmp390
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp313-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp391-Ltmp313                ;   Call between Ltmp313 and Ltmp391
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp391-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp392-Ltmp391                ;   Call between Ltmp391 and Ltmp392
	.uleb128 Ltmp393-Lfunc_begin10          ;     jumps to Ltmp393
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp394-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp397-Ltmp394                ;   Call between Ltmp394 and Ltmp397
	.uleb128 Ltmp398-Lfunc_begin10          ;     jumps to Ltmp398
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp400-Ltmp399                ;   Call between Ltmp399 and Ltmp400
	.uleb128 Ltmp401-Lfunc_begin10          ;     jumps to Ltmp401
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp410-Ltmp409                ;   Call between Ltmp409 and Ltmp410
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp315-Ltmp314                ;   Call between Ltmp314 and Ltmp315
	.uleb128 Ltmp390-Lfunc_begin10          ;     jumps to Ltmp390
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp315-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp316-Ltmp315                ;   Call between Ltmp315 and Ltmp316
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp316-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp319-Ltmp316                ;   Call between Ltmp316 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin10          ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp324-Ltmp321                ;   Call between Ltmp321 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin10          ;     jumps to Ltmp325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp326-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp327-Ltmp326                ;   Call between Ltmp326 and Ltmp327
	.uleb128 Ltmp328-Lfunc_begin10          ;     jumps to Ltmp328
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp329-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp342-Ltmp329                ;   Call between Ltmp329 and Ltmp342
	.uleb128 Ltmp349-Lfunc_begin10          ;     jumps to Ltmp349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp345-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp348-Ltmp345                ;   Call between Ltmp345 and Ltmp348
	.uleb128 Ltmp349-Lfunc_begin10          ;     jumps to Ltmp349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp350-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp352-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp353-Ltmp352                ;   Call between Ltmp352 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin10          ;     jumps to Ltmp354
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp358-Ltmp355                ;   Call between Ltmp355 and Ltmp358
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin10          ; >> Call Site 19 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.uleb128 Ltmp361-Lfunc_begin10          ;     jumps to Ltmp361
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp362-Lfunc_begin10          ; >> Call Site 20 <<
	.uleb128 Ltmp369-Ltmp362                ;   Call between Ltmp362 and Ltmp369
	.uleb128 Ltmp382-Lfunc_begin10          ;     jumps to Ltmp382
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp370-Lfunc_begin10          ; >> Call Site 21 <<
	.uleb128 Ltmp371-Ltmp370                ;   Call between Ltmp370 and Ltmp371
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin10          ; >> Call Site 22 <<
	.uleb128 Ltmp375-Ltmp372                ;   Call between Ltmp372 and Ltmp375
	.uleb128 Ltmp382-Lfunc_begin10          ;     jumps to Ltmp382
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp376-Lfunc_begin10          ; >> Call Site 23 <<
	.uleb128 Ltmp377-Ltmp376                ;   Call between Ltmp376 and Ltmp377
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin10          ; >> Call Site 24 <<
	.uleb128 Ltmp381-Ltmp378                ;   Call between Ltmp378 and Ltmp381
	.uleb128 Ltmp382-Lfunc_begin10          ;     jumps to Ltmp382
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp383-Lfunc_begin10          ; >> Call Site 25 <<
	.uleb128 Ltmp384-Ltmp383                ;   Call between Ltmp383 and Ltmp384
	.uleb128 Ltmp385-Lfunc_begin10          ;     jumps to Ltmp385
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp386-Lfunc_begin10          ; >> Call Site 26 <<
	.uleb128 Ltmp387-Ltmp386                ;   Call between Ltmp386 and Ltmp387
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp388-Lfunc_begin10          ; >> Call Site 27 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp390-Lfunc_begin10          ;     jumps to Ltmp390
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp389-Lfunc_begin10          ; >> Call Site 28 <<
	.uleb128 Ltmp402-Ltmp389                ;   Call between Ltmp389 and Ltmp402
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp402-Lfunc_begin10          ; >> Call Site 29 <<
	.uleb128 Ltmp403-Ltmp402                ;   Call between Ltmp402 and Ltmp403
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin10          ; >> Call Site 30 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin10          ; >> Call Site 31 <<
	.uleb128 Ltmp405-Ltmp404                ;   Call between Ltmp404 and Ltmp405
	.uleb128 Ltmp406-Lfunc_begin10          ;     jumps to Ltmp406
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp407-Lfunc_begin10          ; >> Call Site 32 <<
	.uleb128 Ltmp408-Ltmp407                ;   Call between Ltmp407 and Ltmp408
	.uleb128 Ltmp411-Lfunc_begin10          ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp408-Lfunc_begin10          ; >> Call Site 33 <<
	.uleb128 Lfunc_end10-Ltmp408            ;   Call between Ltmp408 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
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
Ltmp611:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp611
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlace
lCPI36_0:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clPlace:                               ; @clPlace
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	.cfi_offset b12, -72
	.cfi_offset b13, -80
	.cfi_offset b14, -88
	.cfi_offset b15, -96
Lloh755:
	adrp	x8, _clScreen.0@PAGE
Lloh756:
	ldr	d12, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d0, x8
	fminnm	d8, d12, d0
Lloh757:
	adrp	x8, _clScreen.1@PAGE
Lloh758:
	ldr	d13, [x8, _clScreen.1@PAGEOFF]
Lloh759:
	adrp	x8, lCPI36_0@PAGE
Lloh760:
	ldr	d0, [x8, lCPI36_0@PAGEOFF]
	fmul	d0, d13, d0
	frinta	d9, d0
	fsub	d0, d12, d8
	fmov	d14, #0.50000000
	fmul	d10, d0, d14
	cmp	w0, #0
	movi.2d	v0, #0000000000000000
	fcsel	d0, d9, d0, ne
	fsub	d11, d13, d0
Lloh761:
	adrp	x8, _clTurned@PAGE
Lloh762:
	ldr	x19, [x8, _clTurned@PAGEOFF]
	mov.16b	v0, v10
	mov.16b	v1, v11
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_CGRectGetMidX
	fmul	d12, d12, d14
	fsub	d15, d0, d12
	mov.16b	v0, v10
	mov.16b	v1, v11
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_CGRectGetMidY
	fmul	d1, d13, d14
	fsub	d0, d0, d1
	fneg	d2, d15
	fneg	d3, d0
	cmp	x19, #3
	fcsel	d4, d1, d12, lt
	fcsel	d5, d12, d1, lt
	fcsel	d6, d9, d8, lt
	fcsel	d7, d8, d9, lt
	cmp	x19, #2
	fcsel	d4, d4, d1, ne
	fcsel	d5, d5, d12, ne
	fcsel	d16, d0, d3, ne
	fcsel	d17, d15, d2, ne
	fcsel	d6, d6, d9, ne
	fcsel	d7, d7, d8, ne
	cmp	x19, #3
	fcsel	d4, d12, d4, eq
	fcsel	d5, d1, d5, eq
	fcsel	d16, d15, d16, eq
	fcsel	d3, d3, d17, eq
	fcsel	d6, d8, d6, eq
	fcsel	d7, d9, d7, eq
	cmp	x19, #4
	fcsel	d4, d12, d4, eq
	fcsel	d1, d1, d5, eq
	fcsel	d5, d2, d16, eq
	fcsel	d0, d0, d3, eq
	fcsel	d3, d8, d6, eq
	fcsel	d2, d9, d7, eq
	fadd	d0, d1, d0
	fmul	d1, d2, d14
	fsub	d0, d0, d1
	fadd	d1, d4, d5
	fmul	d4, d3, d14
	fsub	d1, d1, d4
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #96             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh761, Lloh762
	.loh AdrpAdrp	Lloh759, Lloh761
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpAdrp	Lloh757, Lloh759
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpLdr	Lloh755, Lloh756
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clClose_block_invoke
___clClose_block_invoke:                ; @__clClose_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh763:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh764:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh763, Lloh764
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
	.p2align	2                               ; -- Begin function __clClose_block_invoke.433
___clClose_block_invoke.433:            ; @__clClose_block_invoke.433
	.cfi_startproc
; %bb.0:
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbz	w8, #0, LBB40_2
; %bb.1:
	ret
LBB40_2:
	ldr	x0, [x0, #32]
Lloh765:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh766:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
	mov	w2, #1                          ; =0x1
	b	_objc_msgSend
	.loh AdrpLdr	Lloh765, Lloh766
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLook
lCPI41_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLook:                                ; @clLook
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #480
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
Lloh767:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh768:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh769:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB41_43
; %bb.1:
Lloh770:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGE
Lloh771:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGEOFF]
Lloh772:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh773:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp412:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp413:
; %bb.2:
	mov	x19, x0
Lloh774:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh775:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Ltmp415:
	bl	_objc_msgSend
Ltmp416:
; %bb.3:
	adrp	x8, _clSeen@PAGE
	ldr	x9, [x8, _clSeen@PAGEOFF]
	cmp	x0, x9
	b.eq	LBB41_42
; %bb.4:
	str	x0, [x8, _clSeen@PAGEOFF]
Lloh776:
	adrp	x8, _clQueue@PAGE
Lloh777:
	ldr	x0, [x8, _clQueue@PAGEOFF]
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh779:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Ltmp417:
	bl	_objc_msgSend
Ltmp418:
; %bb.5:
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh781:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp420:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp421:
; %bb.6:
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh783:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
Ltmp422:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp423:
; %bb.7:
	cbz	x0, LBB41_41
; %bb.8:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_retain
	mov	x23, x0
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp424:
	add	x2, sp, #32
	add	x3, sp, #208
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp425:
; %bb.9:
	mov	x22, x0
	cbz	x0, LBB41_21
; %bb.10:
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh786:
	adrp	x24, l__unnamed_cfstring_.486@PAGE
Lloh787:
	add	x24, x24, l__unnamed_cfstring_.486@PAGEOFF
Lloh788:
	adrp	x25, l__unnamed_cfstring_.491@PAGE
Lloh789:
	add	x25, x25, l__unnamed_cfstring_.491@PAGEOFF
LBB41_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_12 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x28, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
LBB41_12:                               ;   Parent Loop BB41_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB41_14
; %bb.13:                               ;   in Loop: Header=BB41_12 Depth=2
Ltmp427:
	mov	x0, x23
	bl	_objc_enumerationMutation
Ltmp428:
LBB41_14:                               ;   in Loop: Header=BB41_12 Depth=2
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x20, lsl #3]
Ltmp429:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp430:
; %bb.15:                               ;   in Loop: Header=BB41_12 Depth=2
	tbnz	w0, #0, LBB41_40
; %bb.16:                               ;   in Loop: Header=BB41_12 Depth=2
Ltmp431:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp432:
; %bb.17:                               ;   in Loop: Header=BB41_12 Depth=2
	tbnz	w0, #0, LBB41_40
; %bb.18:                               ;   in Loop: Header=BB41_12 Depth=2
	add	x20, x20, #1
	subs	x22, x22, #1
	b.ne	LBB41_12
; %bb.19:                               ;   in Loop: Header=BB41_11 Depth=1
Ltmp434:
	add	x2, sp, #32
	add	x3, sp, #208
	mov	x0, x23
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp435:
; %bb.20:                               ;   in Loop: Header=BB41_11 Depth=1
	mov	x22, x0
	cbnz	x0, LBB41_11
LBB41_21:
Ltmp439:
	mov	x0, x23
	bl	_objc_release
Ltmp440:
; %bb.22:
Ltmp441:
Lloh790:
	adrp	x0, l_.str.183@PAGE
Lloh791:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh792:
	adrp	x1, l_.str.492@PAGE
Lloh793:
	add	x1, x1, l_.str.492@PAGEOFF
	bl	_rl_pref_bool
Ltmp442:
; %bb.23:
	cbz	w0, LBB41_39
; %bb.24:
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
Ltmp443:
Lloh794:
	adrp	x0, l__unnamed_nsarray_.549@PAGE
Lloh795:
	add	x0, x0, l__unnamed_nsarray_.549@PAGEOFF
	add	x2, sp, #144
	sub	x3, x29, #224
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp444:
; %bb.25:
	mov	x24, x0
	cbz	x0, LBB41_37
; %bb.26:
	ldr	x8, [sp, #160]
	ldr	x25, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.551@PAGE
LBB41_27:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_28 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.551@PAGEOFF]
LBB41_28:                               ;   Parent Loop BB41_27 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB41_30
; %bb.29:                               ;   in Loop: Header=BB41_28 Depth=2
Ltmp445:
Lloh796:
	adrp	x0, l__unnamed_nsarray_.549@PAGE
Lloh797:
	add	x0, x0, l__unnamed_nsarray_.549@PAGEOFF
	bl	_objc_enumerationMutation
Ltmp446:
LBB41_30:                               ;   in Loop: Header=BB41_28 Depth=2
	ldr	x8, [sp, #152]
	ldr	x27, [x8, x20, lsl #3]
Ltmp447:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp448:
; %bb.31:                               ;   in Loop: Header=BB41_28 Depth=2
Ltmp449:
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x22
	bl	_objc_msgSend
Ltmp450:
; %bb.32:                               ;   in Loop: Header=BB41_28 Depth=2
Ltmp452:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp453:
; %bb.33:                               ;   in Loop: Header=BB41_28 Depth=2
	cbnz	w21, LBB41_45
; %bb.34:                               ;   in Loop: Header=BB41_28 Depth=2
	add	x20, x20, #1
	subs	x24, x24, #1
	b.ne	LBB41_28
; %bb.35:                               ;   in Loop: Header=BB41_27 Depth=1
Ltmp454:
	add	x2, sp, #144
	sub	x3, x29, #224
Lloh798:
	adrp	x0, l__unnamed_nsarray_.549@PAGE
Lloh799:
	add	x0, x0, l__unnamed_nsarray_.549@PAGEOFF
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp455:
; %bb.36:                               ;   in Loop: Header=BB41_27 Depth=1
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.551@PAGE
	cbnz	x0, LBB41_27
LBB41_37:
Ltmp467:
	mov	x0, x23
	bl	_objc_release
Ltmp468:
; %bb.38:
Ltmp469:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp470:
LBB41_39:
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.623@PAGE
Lloh801:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.623@PAGEOFF]
Ltmp471:
Lloh802:
	adrp	x3, ___block_literal_global.638@PAGE
Lloh803:
	add	x3, x3, ___block_literal_global.638@PAGEOFF
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_clFetch
Ltmp472:
	b	LBB41_41
LBB41_40:
Ltmp437:
	mov	x0, x23
	bl	_objc_release
Ltmp438:
LBB41_41:
Ltmp481:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp482:
LBB41_42:
Ltmp483:
	mov	x0, x19
	bl	_objc_release
Ltmp484:
LBB41_43:
	ldur	x8, [x29, #-96]
Lloh804:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh805:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh806:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_50
; %bb.44:
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB41_45:
Ltmp457:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp458:
; %bb.46:
	mov	x21, x0
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
	add	x8, sp, #104
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #104]
Lloh809:
	adrp	x9, lCPI41_0@PAGE
Lloh810:
	ldr	d0, [x9, lCPI41_0@PAGEOFF]
	str	d0, [sp, #112]
	add	x8, x8, #16
	adrp	x16, ___clTakeImage_block_invoke@PAGE
	add	x16, x16, ___clTakeImage_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh811:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGE
Lloh812:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGEOFF
	stp	x16, x8, [sp, #120]
	str	x27, [sp, #136]
Ltmp459:
	add	x3, sp, #104
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x21
	bl	_clFetch
Ltmp460:
; %bb.47:
Ltmp461:
	mov	x0, x21
	bl	_objc_release
Ltmp462:
; %bb.48:
Ltmp463:
	mov	x0, x23
	bl	_objc_release
Ltmp464:
; %bb.49:
Ltmp465:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp466:
	b	LBB41_41
LBB41_50:
	bl	___stack_chk_fail
LBB41_51:
Ltmp456:
	b	LBB41_59
LBB41_52:
Ltmp436:
	b	LBB41_59
LBB41_53:
Ltmp426:
	b	LBB41_59
LBB41_54:
Ltmp414:
	b	LBB41_59
LBB41_55:
Ltmp473:
	b	LBB41_59
LBB41_56:
Ltmp419:
	b	LBB41_59
LBB41_57:
Ltmp451:
	b	LBB41_59
LBB41_58:
Ltmp433:
LBB41_59:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB41_66
; %bb.60:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp474:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp475:
; %bb.61:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp476:
	str	x0, [sp]
Lloh813:
	adrp	x0, l__unnamed_cfstring_.495@PAGE
Lloh814:
	add	x0, x0, l__unnamed_cfstring_.495@PAGEOFF
	bl	_rl_log
Ltmp477:
; %bb.62:
Ltmp479:
	mov	x0, x19
	bl	_objc_release
Ltmp480:
; %bb.63:
	bl	_objc_end_catch
	b	LBB41_43
LBB41_64:
Ltmp478:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB41_66
LBB41_65:
Ltmp485:
	mov	x19, x0
LBB41_66:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh767, Lloh768, Lloh769
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdrp	Lloh770, Lloh772
	.loh AdrpLdr	Lloh770, Lloh771
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpAdrp	Lloh776, Lloh778
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpAdd	Lloh788, Lloh789
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdd	Lloh790, Lloh791
	.loh AdrpAdd	Lloh794, Lloh795
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdd	Lloh798, Lloh799
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdrGotLdr	Lloh804, Lloh805, Lloh806
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpAdd	Lloh813, Lloh814
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp412-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp413-Ltmp412                ;   Call between Ltmp412 and Ltmp413
	.uleb128 Ltmp414-Lfunc_begin11          ;     jumps to Ltmp414
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp415-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp418-Ltmp415                ;   Call between Ltmp415 and Ltmp418
	.uleb128 Ltmp419-Lfunc_begin11          ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp420-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp423-Ltmp420                ;   Call between Ltmp420 and Ltmp423
	.uleb128 Ltmp473-Lfunc_begin11          ;     jumps to Ltmp473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp423-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp424-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp425-Ltmp424                ;   Call between Ltmp424 and Ltmp425
	.uleb128 Ltmp426-Lfunc_begin11          ;     jumps to Ltmp426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp427-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp432-Ltmp427                ;   Call between Ltmp427 and Ltmp432
	.uleb128 Ltmp433-Lfunc_begin11          ;     jumps to Ltmp433
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp434-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp435-Ltmp434                ;   Call between Ltmp434 and Ltmp435
	.uleb128 Ltmp436-Lfunc_begin11          ;     jumps to Ltmp436
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp439-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp473-Lfunc_begin11          ;     jumps to Ltmp473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp443-Ltmp442                ;   Call between Ltmp442 and Ltmp443
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Ltmp444-Ltmp443                ;   Call between Ltmp443 and Ltmp444
	.uleb128 Ltmp473-Lfunc_begin11          ;     jumps to Ltmp473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp445-Lfunc_begin11          ; >> Call Site 12 <<
	.uleb128 Ltmp450-Ltmp445                ;   Call between Ltmp445 and Ltmp450
	.uleb128 Ltmp451-Lfunc_begin11          ;     jumps to Ltmp451
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp452-Lfunc_begin11          ; >> Call Site 13 <<
	.uleb128 Ltmp453-Ltmp452                ;   Call between Ltmp452 and Ltmp453
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin11          ; >> Call Site 14 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp456-Lfunc_begin11          ;     jumps to Ltmp456
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp467-Lfunc_begin11          ; >> Call Site 15 <<
	.uleb128 Ltmp470-Ltmp467                ;   Call between Ltmp467 and Ltmp470
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp471-Lfunc_begin11          ; >> Call Site 16 <<
	.uleb128 Ltmp472-Ltmp471                ;   Call between Ltmp471 and Ltmp472
	.uleb128 Ltmp473-Lfunc_begin11          ;     jumps to Ltmp473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp437-Lfunc_begin11          ; >> Call Site 17 <<
	.uleb128 Ltmp484-Ltmp437                ;   Call between Ltmp437 and Ltmp484
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin11          ; >> Call Site 18 <<
	.uleb128 Ltmp460-Ltmp457                ;   Call between Ltmp457 and Ltmp460
	.uleb128 Ltmp473-Lfunc_begin11          ;     jumps to Ltmp473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp461-Lfunc_begin11          ; >> Call Site 19 <<
	.uleb128 Ltmp466-Ltmp461                ;   Call between Ltmp461 and Ltmp466
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp466-Lfunc_begin11          ; >> Call Site 20 <<
	.uleb128 Ltmp474-Ltmp466                ;   Call between Ltmp466 and Ltmp474
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp474-Lfunc_begin11          ; >> Call Site 21 <<
	.uleb128 Ltmp475-Ltmp474                ;   Call between Ltmp474 and Ltmp475
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp475-Lfunc_begin11          ; >> Call Site 22 <<
	.uleb128 Ltmp476-Ltmp475                ;   Call between Ltmp475 and Ltmp476
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp476-Lfunc_begin11          ; >> Call Site 23 <<
	.uleb128 Ltmp477-Ltmp476                ;   Call between Ltmp476 and Ltmp477
	.uleb128 Ltmp478-Lfunc_begin11          ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp479-Lfunc_begin11          ; >> Call Site 24 <<
	.uleb128 Ltmp480-Ltmp479                ;   Call between Ltmp479 and Ltmp480
	.uleb128 Ltmp485-Lfunc_begin11          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin11          ; >> Call Site 25 <<
	.uleb128 Lfunc_end11-Ltmp480            ;   Call between Ltmp480 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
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
Ltmp612:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp612
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clScene
_clScene:                               ; @clScene
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
Lloh815:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh816:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh817:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh818:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh819:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp486:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp487:
; %bb.1:
	mov	x20, x0
Lloh822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.640@PAGE
Lloh823:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.640@PAGEOFF]
Ltmp488:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp489:
; %bb.2:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
Ltmp491:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp492:
; %bb.3:
	mov	x26, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x26, LBB42_27
LBB42_4:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Ltmp494:
Lloh826:
	adrp	x0, l_.str.643@PAGE
Lloh827:
	add	x0, x0, l_.str.643@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp495:
; %bb.5:
	mov	x19, x0
Lloh828:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh829:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp496:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp497:
; %bb.6:
	mov	x20, #0                         ; =0x0
	mov	x22, x0
	cbz	x0, LBB42_23
; %bb.7:
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.645@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.465@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.647@PAGE
LBB42_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB42_9 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.645@PAGEOFF]
	ldr	x24, [x9, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
	ldr	x25, [x10, _OBJC_SELECTOR_REFERENCES_.647@PAGEOFF]
LBB42_9:                                ;   Parent Loop BB42_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB42_11
; %bb.10:                               ;   in Loop: Header=BB42_9 Depth=2
Ltmp498:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp499:
LBB42_11:                               ;   in Loop: Header=BB42_9 Depth=2
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x21, lsl #3]
Ltmp500:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp501:
; %bb.12:                               ;   in Loop: Header=BB42_9 Depth=2
Ltmp502:
	mov	x27, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.13:                               ;   in Loop: Header=BB42_9 Depth=2
Ltmp504:
	mov	x26, x0
	mov	x0, x27
	bl	_objc_release
Ltmp505:
; %bb.14:                               ;   in Loop: Header=BB42_9 Depth=2
	cbz	x26, LBB42_19
; %bb.15:                               ;   in Loop: Header=BB42_9 Depth=2
	cbnz	x20, LBB42_17
; %bb.16:                               ;   in Loop: Header=BB42_9 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x20, x0
LBB42_17:                               ;   in Loop: Header=BB42_9 Depth=2
Ltmp506:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp507:
; %bb.18:                               ;   in Loop: Header=BB42_9 Depth=2
	cbz	x0, LBB42_25
LBB42_19:                               ;   in Loop: Header=BB42_9 Depth=2
Ltmp510:
	mov	x0, x26
	bl	_objc_release
Ltmp511:
; %bb.20:                               ;   in Loop: Header=BB42_9 Depth=2
	add	x21, x21, #1
	subs	x22, x22, #1
	b.ne	LBB42_9
; %bb.21:                               ;   in Loop: Header=BB42_8 Depth=1
Ltmp512:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp513:
; %bb.22:                               ;   in Loop: Header=BB42_8 Depth=1
	mov	x22, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.645@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.465@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.647@PAGE
	cbnz	x0, LBB42_8
LBB42_23:
Ltmp514:
	mov	x0, x19
	bl	_objc_release
Ltmp515:
; %bb.24:
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x26, x0
	b	LBB42_26
LBB42_25:
Ltmp508:
	mov	x0, x19
	bl	_objc_release
Ltmp509:
LBB42_26:
Ltmp516:
	mov	x0, x20
	bl	_objc_release
Ltmp517:
LBB42_27:
	ldur	x8, [x29, #-96]
Lloh830:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh831:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh832:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB42_29
; %bb.28:
	mov	x0, x26
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp613
	brk	#0xc471
Ltmp613:
	b	_objc_autoreleaseReturnValue
LBB42_29:
	bl	___stack_chk_fail
LBB42_30:
Ltmp493:
	b	LBB42_32
LBB42_31:
Ltmp490:
LBB42_32:
	cmp	w1, #1
	b.ne	LBB42_35
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB42_4
LBB42_34:
Ltmp518:
LBB42_35:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdrp	Lloh818, Lloh820
	.loh AdrpLdr	Lloh818, Lloh819
	.loh AdrpLdrGotLdr	Lloh815, Lloh816, Lloh817
	.loh AdrpLdr	Lloh822, Lloh823
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdd	Lloh826, Lloh827
	.loh AdrpLdr	Lloh828, Lloh829
	.loh AdrpLdrGotLdr	Lloh830, Lloh831, Lloh832
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table42:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp486-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp489-Ltmp486                ;   Call between Ltmp486 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin12          ;     jumps to Ltmp490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp489-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp491-Ltmp489                ;   Call between Ltmp489 and Ltmp491
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp492-Ltmp491                ;   Call between Ltmp491 and Ltmp492
	.uleb128 Ltmp493-Lfunc_begin12          ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp492-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp494-Ltmp492                ;   Call between Ltmp492 and Ltmp494
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp505-Ltmp494                ;   Call between Ltmp494 and Ltmp505
	.uleb128 Ltmp518-Lfunc_begin12          ;     jumps to Ltmp518
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp505-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp515-Ltmp506                ;   Call between Ltmp506 and Ltmp515
	.uleb128 Ltmp518-Lfunc_begin12          ;     jumps to Ltmp518
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp508-Ltmp515                ;   Call between Ltmp515 and Ltmp508
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp517-Ltmp508                ;   Call between Ltmp508 and Ltmp517
	.uleb128 Ltmp518-Lfunc_begin12          ;     jumps to Ltmp518
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp517-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Lfunc_end12-Ltmp517            ;   Call between Ltmp517 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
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
Ltmp614:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp614
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLayPanel
lCPI43_0:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI43_1:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI43_2:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI43_3:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLayPanel:                            ; @clLayPanel
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
Lloh833:
	adrp	x8, _clScreen.0@PAGE
Lloh834:
	ldr	d0, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d8, d0, d1
Lloh835:
	adrp	x8, _clScreen.1@PAGE
Lloh836:
	ldr	d0, [x8, _clScreen.1@PAGEOFF]
Lloh837:
	adrp	x8, lCPI43_0@PAGE
Lloh838:
	ldr	d1, [x8, lCPI43_0@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d9, d0
	adrp	x21, _clTurned@PAGE
	ldr	x22, [x21, _clTurned@PAGEOFF]
	adrp	x20, _clPanel@PAGE
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh839:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh840:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
Lloh841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.649@PAGE
Lloh842:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.649@PAGEOFF]
	add	x2, sp, #48
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.651@PAGE
Lloh844:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.651@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	cmp	x22, #2
	fcsel	d0, d9, d8, gt
	fcsel	d1, d8, d9, gt
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fmul	d0, d0, d2
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.653@PAGE
Lloh846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.653@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x21, _clTurned@PAGEOFF]
	cmp	x8, #2
	b.eq	LBB43_3
; %bb.1:
	cmp	x8, #3
	b.ne	LBB43_4
; %bb.2:
Lloh847:
	adrp	x8, lCPI43_2@PAGE
Lloh848:
	ldr	d0, [x8, lCPI43_2@PAGEOFF]
	b	LBB43_5
LBB43_3:
Lloh849:
	adrp	x8, lCPI43_1@PAGE
Lloh850:
	ldr	d0, [x8, lCPI43_1@PAGEOFF]
	b	LBB43_5
LBB43_4:
	cmp	x8, #4
Lloh851:
	adrp	x8, lCPI43_3@PAGE
Lloh852:
	ldr	d0, [x8, lCPI43_3@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d0, d1, eq
LBB43_5:
	mov	x8, sp
	bl	_CGAffineTransformMakeRotation
	ldr	x0, [x20, _clPanel@PAGEOFF]
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #32]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x19
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh845, Lloh846
	.loh AdrpLdr	Lloh843, Lloh844
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpLdrGot	Lloh839, Lloh840
	.loh AdrpAdrp	Lloh837, Lloh839
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpAdrp	Lloh835, Lloh837
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpLdr	Lloh851, Lloh852
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWatch
lCPI44_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clWatch:                               ; @clWatch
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
	mov	x19, x0
	mov	x0, #0                          ; =0x0
	mov	w1, #33792                      ; =0x8400
	movk	w1, #6103, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh853:
	adrp	x9, lCPI44_0@PAGE
Lloh854:
	ldr	d0, [x9, lCPI44_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clWatch_block_invoke@PAGE
	add	x16, x16, ___clWatch_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh855:
	adrp	x8, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh856:
	add	x8, x8, "___block_descriptor_36_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	w19, [sp, #40]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_dispatch_after
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpAdd	Lloh855, Lloh856
	.loh AdrpLdr	Lloh853, Lloh854
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clShow_block_invoke
___clShow_block_invoke:                 ; @__clShow_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh857:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh858:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh857, Lloh858
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clFetch
_clFetch:                               ; @clFetch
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
	mov	x22, x3
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	_objc_retain
	mov	x22, x0
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB46_4
; %bb.1:
	adrp	x23, _clQueue@PAGE
	ldr	x8, [x23, _clQueue@PAGEOFF]
	cbnz	x8, LBB46_3
; %bb.2:
Lloh859:
	adrp	x0, l_.str.591@PAGE
Lloh860:
	add	x0, x0, l_.str.591@PAGEOFF
	bl	_rl_getClass
	bl	_objc_opt_new
	ldr	x8, [x23, _clQueue@PAGEOFF]
	str	x0, [x23, _clQueue@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _clQueue@PAGEOFF]
Lloh861:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh862:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
LBB46_3:
Lloh863:
	adrp	x8, _clSeen@PAGE
Lloh864:
	ldr	x3, [x8, _clSeen@PAGEOFF]
Lloh865:
	adrp	x8, _clGeneration@PAGE
Lloh866:
	ldr	x4, [x8, _clGeneration@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	w5, #80                         ; =0x50
	mov	x6, x22
	bl	_clBeginFetch
LBB46_4:
	mov	x0, x22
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
	tbz	x16, #62, Ltmp615
	brk	#0xc471
Ltmp615:
	b	_objc_release
	.loh AdrpLdr	Lloh861, Lloh862
	.loh AdrpAdd	Lloh859, Lloh860
	.loh AdrpLdr	Lloh865, Lloh866
	.loh AdrpAdrp	Lloh863, Lloh865
	.loh AdrpLdr	Lloh863, Lloh864
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __clTakeImage_block_invoke
lCPI47_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___clTakeImage_block_invoke:            ; @__clTakeImage_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #272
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
	mov	x22, x0
Lloh867:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh868:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh869:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	_objc_retain
	mov	x19, x0
Lloh870:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh871:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x8, #-50049                     ; =0xffffffffffff3c7f
	movk	x8, #65078, lsl #16
	add	x9, x0, x8
	add	x8, x8, #1
	cmp	x9, x8
	b.hs	LBB47_2
; %bb.1:
	str	x0, [sp]
Lloh872:
	adrp	x0, l__unnamed_cfstring_.556@PAGE
Lloh873:
	add	x0, x0, l__unnamed_cfstring_.556@PAGEOFF
	bl	_rl_log
	b	LBB47_16
LBB47_2:
Lloh874:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGE
Lloh875:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGEOFF]
Lloh876:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGE
Lloh877:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGEOFF]
Lloh878:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh879:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.561@PAGE
Lloh881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.561@PAGEOFF]
	bl	_objc_msgSend
Lloh882:
	adrp	x8, lCPI47_0@PAGE
Lloh883:
	ldr	d1, [x8, lCPI47_0@PAGEOFF]
	fmul	d8, d0, d1
	ldr	x0, [x22, #32]
Lloh884:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh885:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh886:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh887:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
	str	x0, [sp, #8]
	str	d8, [sp]
Lloh888:
	adrp	x2, l__unnamed_cfstring_.559@PAGE
Lloh889:
	add	x2, x2, l__unnamed_cfstring_.559@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh890:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh891:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	_objc_msgSend
	cbz	x0, LBB47_8
; %bb.3:
Lloh892:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.565@PAGE
Lloh893:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.565@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	tbz	w0, #0, LBB47_8
; %bb.4:
Lloh894:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.616@PAGE
Lloh895:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.616@PAGEOFF]
Lloh896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.618@PAGE
Lloh897:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.618@PAGEOFF]
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	cbz	x0, LBB47_9
; %bb.5:
	stp	x24, x23, [sp, #24]             ; 16-byte Folded Spill
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x26
	bl	_objc_retainAutorelease
Lloh898:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.620@PAGE
Lloh899:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.620@PAGEOFF]
	bl	_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	mov	x1, x0
	add	x24, sp, #112
	add	x2, sp, #112
	mov	x0, x27
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_CC_SHA256
Lloh900:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.621@PAGE
Lloh901:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.621@PAGEOFF]
Lloh902:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.623@PAGE
Lloh903:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.623@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x23, #0                         ; =0x0
Lloh904:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.628@PAGE
Lloh905:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.628@PAGEOFF]
	mov	w20, #16                        ; =0x10
Lloh906:
	adrp	x28, l__unnamed_cfstring_.626@PAGE
Lloh907:
	add	x28, x28, l__unnamed_cfstring_.626@PAGEOFF
LBB47_6:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w8, [x24, x23]
	str	x8, [sp]
	mov	x0, x25
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	add	x23, x23, #1
	subs	x20, x20, #1
	b.ne	LBB47_6
; %bb.7:
	ldp	x23, x20, [sp, #32]             ; 16-byte Folded Reload
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB47_10
LBB47_8:
Lloh908:
	adrp	x0, l__unnamed_cfstring_.568@PAGE
Lloh909:
	add	x0, x0, l__unnamed_cfstring_.568@PAGEOFF
	bl	_rl_log
	b	LBB47_15
LBB47_9:
	mov	x25, #0                         ; =0x0
LBB47_10:
	mov	x0, x26
	bl	_objc_release
	cbz	x25, LBB47_13
; %bb.11:
	mov	w8, #50049                      ; =0xc381
	movk	w8, #457, lsl #16
	cmp	x24, x8
	b.hs	LBB47_13
; %bb.12:
Lloh910:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh911:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	str	x20, [sp, #80]
Lloh912:
	adrp	x9, l__unnamed_cfstring_.573@PAGE
Lloh913:
	add	x9, x9, l__unnamed_cfstring_.573@PAGEOFF
	stp	x8, x9, [sp, #48]
	ldr	x0, [x22, #32]
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh914:
	adrp	x8, l__unnamed_cfstring_.576@PAGE
Lloh915:
	add	x8, x8, l__unnamed_cfstring_.576@PAGEOFF
	stp	x0, x25, [sp, #88]
Lloh916:
	adrp	x9, l__unnamed_cfstring_.167@PAGE
Lloh917:
	add	x9, x9, l__unnamed_cfstring_.167@PAGEOFF
	stp	x8, x9, [sp, #64]
Lloh918:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.577@PAGE
Lloh919:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.577@PAGEOFF]
Lloh920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
Lloh922:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh923:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh924:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh925:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
	add	x2, sp, #80
	add	x3, sp, #48
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh927:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
	bl	_objc_msgSend
	mov	x27, x0
	bl	_clAdd
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	lsr	x8, x24, #10
	str	x8, [sp]
Lloh928:
	adrp	x0, l__unnamed_cfstring_.587@PAGE
Lloh929:
	add	x0, x0, l__unnamed_cfstring_.587@PAGEOFF
	b	LBB47_14
LBB47_13:
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh930:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh931:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	str	x24, [sp]
Lloh932:
	adrp	x0, l__unnamed_cfstring_.556@PAGE
Lloh933:
	add	x0, x0, l__unnamed_cfstring_.556@PAGEOFF
LBB47_14:
	bl	_rl_log
	mov	x0, x25
	bl	_objc_release
LBB47_15:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB47_16:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh934:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh935:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh936:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB47_18
; %bb.17:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB47_18:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh870, Lloh871
	.loh AdrpLdrGotLdr	Lloh867, Lloh868, Lloh869
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpAdrp	Lloh882, Lloh884
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpAdrp	Lloh876, Lloh878
	.loh AdrpLdr	Lloh876, Lloh877
	.loh AdrpAdrp	Lloh874, Lloh876
	.loh AdrpLdr	Lloh874, Lloh875
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpAdrp	Lloh894, Lloh896
	.loh AdrpLdr	Lloh894, Lloh895
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpLdr	Lloh904, Lloh905
	.loh AdrpLdr	Lloh902, Lloh903
	.loh AdrpAdrp	Lloh900, Lloh902
	.loh AdrpLdr	Lloh900, Lloh901
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpLdr	Lloh924, Lloh925
	.loh AdrpAdrp	Lloh922, Lloh924
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpAdrp	Lloh918, Lloh920
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpAdd	Lloh916, Lloh917
	.loh AdrpAdd	Lloh914, Lloh915
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpLdr	Lloh930, Lloh931
	.loh AdrpLdrGotLdr	Lloh934, Lloh935, Lloh936
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clFolder
_clFolder:                              ; @clFolder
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
	adrp	x21, _clFolder.f@PAGE
	ldr	x0, [x21, _clFolder.f@PAGEOFF]
	cbnz	x0, LBB48_2
; %bb.1:
	mov	w0, #5                          ; =0x5
	mov	w1, #1                          ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh937:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh938:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh939:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh940:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
Lloh941:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh942:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _clFolder.f@PAGEOFF]
	str	x0, [x21, _clFolder.f@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _clFolder.f@PAGEOFF]
LBB48_2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp616
	brk	#0xc471
Ltmp616:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpAdd	Lloh941, Lloh942
	.loh AdrpLdr	Lloh939, Lloh940
	.loh AdrpLdr	Lloh937, Lloh938
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clAdd
_clAdd:                                 ; @clAdd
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
Lloh943:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh944:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh945:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x27, x0
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh947:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh948:
	adrp	x2, l__unnamed_cfstring_.107@PAGE
Lloh949:
	add	x2, x2, l__unnamed_cfstring_.107@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh950:
	adrp	x8, l__unnamed_cfstring_.576@PAGE
Lloh951:
	add	x8, x8, l__unnamed_cfstring_.576@PAGEOFF
Lloh952:
	adrp	x9, l__unnamed_cfstring_.115@PAGE
Lloh953:
	add	x9, x9, l__unnamed_cfstring_.115@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh954:
	adrp	x8, _clKept@PAGE
Lloh955:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_retain
	mov	x23, x0
Lloh956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh957:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB49_8
; %bb.1:
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x22, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
LBB49_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_3 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
LBB49_3:                                ;   Parent Loop BB49_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB49_5
; %bb.4:                                ;   in Loop: Header=BB49_3 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB49_5:                                ;   in Loop: Header=BB49_3 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x21, lsl #3]
	mov	x1, x20
	ldr	x28, [sp, #24]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x19, x27
	mov	x0, x27
	mov	x1, x20
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	cbnz	w28, LBB49_24
; %bb.6:                                ;   in Loop: Header=BB49_3 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	mov	x27, x19
	b.ne	LBB49_3
; %bb.7:                                ;   in Loop: Header=BB49_2 Depth=1
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
	cbnz	x0, LBB49_2
LBB49_8:
	str	x27, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh958:
	adrp	x8, _clRecent@PAGE
Lloh959:
	ldr	x0, [x8, _clRecent@PAGEOFF]
Lloh960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.631@PAGE
Lloh961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.631@PAGEOFF]
	bl	_objc_msgSend
	add	x2, sp, #32
	add	x3, sp, #160
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB49_17
; %bb.9:
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
LBB49_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_11 Depth 2
	mov	x21, #0                         ; =0x0
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh963:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Lloh964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh965:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
LBB49_11:                               ;   Parent Loop BB49_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB49_13
; %bb.12:                               ;   in Loop: Header=BB49_11 Depth=2
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB49_13:                               ;   in Loop: Header=BB49_11 Depth=2
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x20
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	cbz	w19, LBB49_15
; %bb.14:                               ;   in Loop: Header=BB49_11 Depth=2
	mov	x0, x27
	bl	_clDrop
Lloh966:
	adrp	x8, _clRecent@PAGE
Lloh967:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
LBB49_15:                               ;   in Loop: Header=BB49_11 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	b.ne	LBB49_11
; %bb.16:                               ;   in Loop: Header=BB49_10 Depth=1
	add	x2, sp, #32
	add	x3, sp, #160
	ldp	x1, x0, [sp]                    ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB49_10
LBB49_17:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Lloh968:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGE
Lloh969:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGEOFF]
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh972:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
Lloh973:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.633@PAGEOFF]
Lloh974:
	adrp	x3, l__unnamed_cfstring_.136@PAGE
Lloh975:
	add	x3, x3, l__unnamed_cfstring_.136@PAGEOFF
	ldr	x21, [sp, #16]                  ; 8-byte Folded Reload
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	adrp	x9, _clRecent@PAGE
	ldr	x0, [x9, _clRecent@PAGEOFF]
Lloh976:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.210@PAGE
Lloh977:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.210@PAGEOFF]
	mov	x2, x21
	mov	x21, x9
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh978:
	adrp	x0, l_.str.183@PAGE
Lloh979:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh980:
	adrp	x1, l_.str.634@PAGE
Lloh981:
	add	x1, x1, l_.str.634@PAGEOFF
	bl	_rl_pref_double
	fcvtzs	x8, d0
	cmp	x8, #10
	mov	w9, #100                        ; =0x64
	csel	x28, x9, x8, lt
Lloh982:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh983:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #1
	b.lt	LBB49_23
; %bb.18:
	mov	x23, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh985:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Lloh986:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.636@PAGE
Lloh987:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.636@PAGEOFF]
	str	x8, [sp, #8]                    ; 8-byte Folded Spill
Lloh988:
	adrp	x26, l__unnamed_cfstring_.107@PAGE
Lloh989:
	add	x26, x26, l__unnamed_cfstring_.107@PAGEOFF
LBB49_19:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	cmp	x27, #0
	cset	w8, ne
	cinc	x25, x25, ne
	cmp	x25, #40
	csel	w8, wzr, w8, ls
	cmp	x23, x28
	b.ge	LBB49_21
; %bb.20:                               ;   in Loop: Header=BB49_19 Depth=1
	cbz	w8, LBB49_22
LBB49_21:                               ;   in Loop: Header=BB49_19 Depth=1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_clDrop
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _clRecent@PAGEOFF]
	sub	x19, x23, #1
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x23, x19
LBB49_22:                               ;   in Loop: Header=BB49_19 Depth=1
	add	x23, x23, #1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x23, x0
	b.lt	LBB49_19
LBB49_23:
	bl	_clSave
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	b	LBB49_25
LBB49_24:
	mov	x0, x19
	bl	_clDrop
	mov	x0, x23
	bl	_objc_release
LBB49_25:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh990:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh991:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh992:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB49_27
; %bb.26:
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB49_27:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpAdd	Lloh948, Lloh949
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpLdrGotLdr	Lloh943, Lloh944, Lloh945
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpAdrp	Lloh958, Lloh960
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpAdrp	Lloh962, Lloh964
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpAdd	Lloh974, Lloh975
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdrp	Lloh968, Lloh970
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpAdrp	Lloh984, Lloh986
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpLdrGotLdr	Lloh990, Lloh991, Lloh992
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clBeginFetch
lCPI50_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clBeginFetch:                          ; @clBeginFetch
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
	mov	x21, x6
	mov	x24, x5
	mov	x25, x4
	mov	x22, x3
	mov	x20, x2
	mov	x23, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
Lloh993:
	adrp	x9, _clGeneration@PAGE
Lloh994:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
Lloh995:
	adrp	x10, _clSeen@PAGE
Lloh996:
	ldr	x10, [x10, _clSeen@PAGEOFF]
	cmp	w8, #1
	ccmp	x25, x9, #0, eq
	ccmp	x22, x10, #0, eq
	b.ne	LBB50_8
; %bb.1:
	adrp	x26, _clQueue@PAGE
	ldr	x0, [x26, _clQueue@PAGEOFF]
Lloh997:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.595@PAGE
Lloh998:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.595@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #3
	b.lo	LBB50_4
; %bb.2:
	cmp	w24, #1
	b.lt	LBB50_9
; %bb.3:
	mov	x0, #0                          ; =0x0
	mov	w1, #45696                      ; =0xb280
	movk	w1, #3814, lsl #16
	bl	_dispatch_time
	mov	x26, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh999:
	adrp	x9, lCPI50_0@PAGE
Lloh1000:
	ldr	d0, [x9, lCPI50_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clBeginFetch_block_invoke@PAGE
	add	x16, x16, ___clBeginFetch_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh1001:
	adrp	x8, "___block_descriptor_84_e8_32s40s48bs_e5_v8?0l"@PAGE
Lloh1002:
	add	x8, x8, "___block_descriptor_84_e8_32s40s48bs_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #40]
	str	x23, [sp, #64]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #48]
	stp	x22, x25, [sp, #72]
	str	w24, [sp, #88]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #56]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	mov	x1, x27
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
	ldr	x0, [sp, #48]
	bl	_objc_release
	ldr	x0, [sp, #40]
	b	LBB50_7
LBB50_4:
Lloh1003:
	adrp	x0, l_.str.599@PAGE
Lloh1004:
	add	x0, x0, l_.str.599@PAGEOFF
	bl	_rl_getClass
	bl	_objc_alloc
Lloh1005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh1006:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
	mov	x2, x19
	mov	x3, x23
	mov	x4, x20
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB50_6
; %bb.5:
	bl	_CFAbsoluteTimeGetCurrent
Lloh1007:
	adrp	x8, _clAsked@PAGE
	str	d0, [x8, _clAsked@PAGEOFF]
	ldr	x0, [x26, _clQueue@PAGEOFF]
Lloh1008:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh1009:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	mov	x1, x22
	mov	w2, #80                         ; =0x50
	mov	x3, x21
	bl	_clWait
LBB50_6:
	mov	x0, x23
LBB50_7:
	bl	_objc_release
LBB50_8:
	mov	x0, x21
	bl	_objc_release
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
LBB50_9:
Lloh1010:
	adrp	x0, l__unnamed_cfstring_.598@PAGE
Lloh1011:
	add	x0, x0, l__unnamed_cfstring_.598@PAGEOFF
	bl	_rl_log
	b	LBB50_8
	.loh AdrpLdr	Lloh995, Lloh996
	.loh AdrpLdr	Lloh993, Lloh994
	.loh AdrpLdr	Lloh997, Lloh998
	.loh AdrpAdd	Lloh1001, Lloh1002
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpLdr	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1003, Lloh1004
	.loh AdrpLdr	Lloh1008, Lloh1009
	.loh AdrpAdrp	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1010, Lloh1011
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clBeginFetch_block_invoke
___clBeginFetch_block_invoke:           ; @__clBeginFetch_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	x8, x2, [x0, #32]
	ldp	x3, x4, [x0, #64]
	ldr	w9, [x0, #80]
	sub	w5, w9, #1
	ldp	x6, x1, [x0, #48]
	mov	x0, x8
	b	_clBeginFetch
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s48b ; -- Begin function __copy_helper_block_e8_32s40s48b
	.globl	___copy_helper_block_e8_32s40s48b
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s48b
	.p2align	2
___copy_helper_block_e8_32s40s48b:      ; @__copy_helper_block_e8_32s40s48b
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
	ldr	x0, [x19, #40]
	bl	_objc_retain
	ldr	x1, [x19, #48]
	add	x0, x20, #48
	mov	w2, #7                          ; =0x7
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp617
	brk	#0xc471
Ltmp617:
	b	__Block_object_assign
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
	tbz	x16, #62, Ltmp618
	brk	#0xc471
Ltmp618:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWait
lCPI54_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clWait:                                ; @clWait
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
Lloh1012:
	adrp	x8, _clGeneration@PAGE
Lloh1013:
	ldr	x25, [x8, _clGeneration@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #45696                      ; =0xb280
	movk	w1, #3814, lsl #16
	bl	_dispatch_time
	mov	x23, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh1014:
	adrp	x9, lCPI54_0@PAGE
Lloh1015:
	ldr	d0, [x9, lCPI54_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clWait_block_invoke@PAGE
	add	x16, x16, ___clWait_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh1016:
	adrp	x8, "___block_descriptor_68_e8_32s40bs_e5_v8?0l"@PAGE
Lloh1017:
	add	x8, x8, "___block_descriptor_68_e8_32s40bs_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	stp	x25, x21, [sp, #56]
	str	w20, [sp, #72]
	stp	x22, x19, [sp, #40]
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	_objc_retain
	mov	x20, x0
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x21
	bl	_dispatch_after
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #48]
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpAdd	Lloh1016, Lloh1017
	.loh AdrpLdr	Lloh1014, Lloh1015
	.loh AdrpLdr	Lloh1012, Lloh1013
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWait_block_invoke
___clWait_block_invoke:                 ; @__clWait_block_invoke
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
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
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB55_11
; %bb.1:
	ldr	x8, [x19, #48]
Lloh1018:
	adrp	x9, _clGeneration@PAGE
Lloh1019:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB55_11
; %bb.2:
	ldr	x8, [x19, #56]
Lloh1020:
	adrp	x9, _clSeen@PAGE
Lloh1021:
	ldr	x9, [x9, _clSeen@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB55_11
; %bb.3:
	ldr	x0, [x19, #32]
Lloh1022:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh1023:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
Ltmp521:
	bl	_objc_msgSend
Ltmp522:
; %bb.4:
	tbz	w0, #0, LBB55_13
; %bb.5:
	ldp	x0, x20, [x19, #32]
Lloh1024:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh1025:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
Ltmp529:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp530:
; %bb.6:
	mov	x19, x0
	mov	x8, x20
	ldr	x9, [x8, #16]!
Ltmp531:
	mov	x0, x20
	mov	x1, x19
	blraa	x9, x8
Ltmp532:
; %bb.7:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB55_12
; %bb.8:
Lloh1026:
	adrp	x8, _clPanel@PAGE
Lloh1027:
	ldr	x0, [x8, _clPanel@PAGEOFF]
Lloh1028:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh1029:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp533:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp534:
; %bb.9:
	mov	x19, x0
Lloh1030:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh1031:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
Ltmp535:
	bl	_objc_msgSend
Ltmp536:
; %bb.10:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp619
	brk	#0xc471
Ltmp619:
	b	_objc_release
LBB55_11:
	ldr	x0, [x19, #32]
Lloh1032:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1033:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp519:
	bl	_objc_msgSend
Ltmp520:
LBB55_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB55_13:
	ldr	w8, [x19, #64]
	ldr	x0, [x19, #32]
	subs	w2, w8, #1
	b.lt	LBB55_15
; %bb.14:
	ldr	x1, [x19, #56]
	ldr	x3, [x19, #40]
Ltmp527:
	bl	_clWait
Ltmp528:
	b	LBB55_12
LBB55_15:
Lloh1034:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1035:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp523:
	bl	_objc_msgSend
Ltmp524:
; %bb.16:
Ltmp525:
Lloh1036:
	adrp	x0, l__unnamed_cfstring_.610@PAGE
Lloh1037:
	add	x0, x0, l__unnamed_cfstring_.610@PAGEOFF
	bl	_rl_log
Ltmp526:
	b	LBB55_12
LBB55_17:
Ltmp537:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB55_21
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp538:
	str	x0, [sp]
Lloh1038:
	adrp	x0, l__unnamed_cfstring_.495@PAGE
Lloh1039:
	add	x0, x0, l__unnamed_cfstring_.495@PAGEOFF
	bl	_rl_log
Ltmp539:
; %bb.19:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp620
	brk	#0xc471
Ltmp620:
	b	_objc_end_catch
LBB55_20:
Ltmp540:
	mov	x19, x0
	bl	_objc_end_catch
LBB55_21:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpLdr	Lloh1022, Lloh1023
	.loh AdrpLdr	Lloh1024, Lloh1025
	.loh AdrpLdr	Lloh1028, Lloh1029
	.loh AdrpAdrp	Lloh1026, Lloh1028
	.loh AdrpLdr	Lloh1026, Lloh1027
	.loh AdrpLdr	Lloh1030, Lloh1031
	.loh AdrpLdr	Lloh1032, Lloh1033
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpAdd	Lloh1036, Lloh1037
	.loh AdrpAdd	Lloh1038, Lloh1039
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table55:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp521-Lfunc_begin13          ; >> Call Site 1 <<
	.uleb128 Ltmp532-Ltmp521                ;   Call between Ltmp521 and Ltmp532
	.uleb128 Ltmp537-Lfunc_begin13          ;     jumps to Ltmp537
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp532-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp533-Ltmp532                ;   Call between Ltmp532 and Ltmp533
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp533-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp536-Ltmp533                ;   Call between Ltmp533 and Ltmp536
	.uleb128 Ltmp537-Lfunc_begin13          ;     jumps to Ltmp537
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp536-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp519-Ltmp536                ;   Call between Ltmp536 and Ltmp519
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp519-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp526-Ltmp519                ;   Call between Ltmp519 and Ltmp526
	.uleb128 Ltmp537-Lfunc_begin13          ;     jumps to Ltmp537
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp526-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp538-Ltmp526                ;   Call between Ltmp526 and Ltmp538
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp538-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp539-Ltmp538                ;   Call between Ltmp538 and Ltmp539
	.uleb128 Ltmp540-Lfunc_begin13          ;     jumps to Ltmp540
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp539-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Lfunc_end13-Ltmp539            ;   Call between Ltmp539 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp621:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp621
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_e8_32s40b ; -- Begin function __copy_helper_block_e8_32s40b
	.globl	___copy_helper_block_e8_32s40b
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40b
	.p2align	2
___copy_helper_block_e8_32s40b:         ; @__copy_helper_block_e8_32s40b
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
	mov	w2, #7                          ; =0x7
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp622
	brk	#0xc471
Ltmp622:
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clTakeText_block_invoke
___clTakeText_block_invoke:             ; @__clTakeText_block_invoke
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
	mov	x0, x1
Lloh1040:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1041:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1042:
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	_objc_retain
	mov	x19, x0
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh1044:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB57_3
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	lsr	x8, x0, #5
	cmp	x8, #3124
	b.hi	LBB57_3
; %bb.2:
Lloh1045:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh1046:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #8]
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.631@PAGE
Lloh1048:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.631@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	str	x0, [sp, #16]
Lloh1049:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh1050:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh1051:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh1052:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1053:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh1054:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	bl	_clAdd
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB57_3:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #24]
Lloh1055:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1056:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1057:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB57_5
; %bb.4:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB57_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpLdrGotLdr	Lloh1040, Lloh1041, Lloh1042
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpAdrp	Lloh1049, Lloh1051
	.loh AdrpLdr	Lloh1049, Lloh1050
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpAdd	Lloh1045, Lloh1046
	.loh AdrpLdrGotLdr	Lloh1055, Lloh1056, Lloh1057
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWatch_block_invoke
___clWatch_block_invoke:                ; @__clWatch_block_invoke
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	adrp	x24, _clOpen@PAGE
	ldrb	w8, [x24, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB58_17
; %bb.1:
	mov	x19, x0
	ldr	w8, [x0, #32]
Lloh1058:
	adrp	x9, _clTurn@PAGE
Lloh1059:
	ldr	w9, [x9, _clTurn@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB58_17
; %bb.2:
Ltmp541:
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp542:
; %bb.3:
	mov	x20, x0
Lloh1060:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1061:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp544:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp545:
; %bb.4:
	mov	x21, x0
Lloh1062:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh1063:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp546:
	bl	_objc_msgSend
Ltmp547:
; %bb.5:
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x21
	bl	_objc_release
Ltmp549:
	bl	_clOrientation
Ltmp550:
; %bb.6:
	mov	x21, x0
	adrp	x25, _clWindow@PAGE
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1064:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1065:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp551:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp552:
; %bb.7:
	mov	x22, x0
Lloh1066:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh1067:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Ltmp553:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp554:
; %bb.8:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB58_18
; %bb.9:
	adrp	x8, _clTurned@PAGE
	ldr	x11, [x8, _clTurned@PAGEOFF]
	adrp	x9, _clScreen.0@PAGE
	adrp	x10, _clScreen.1@PAGE
	cmp	x21, x11
	b.ne	LBB58_12
; %bb.10:
	ldr	d0, [x9, _clScreen.0@PAGEOFF]
	fcmp	d8, d0
	b.ne	LBB58_12
; %bb.11:
	ldr	d0, [x10, _clScreen.1@PAGEOFF]
	fcmp	d9, d0
	b.eq	LBB58_15
LBB58_12:
	str	d8, [x9, _clScreen.0@PAGEOFF]
	str	d9, [x10, _clScreen.1@PAGEOFF]
	str	x21, [x8, _clTurned@PAGEOFF]
Ltmp557:
	mov	w0, #1                          ; =0x1
	bl	_clPlace
Ltmp558:
; %bb.13:
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1068:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh1069:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
Ltmp559:
	bl	_objc_msgSend
Ltmp560:
; %bb.14:
Ltmp561:
	bl	_clLayPanel
Ltmp562:
LBB58_15:
	mov	x0, x20
	bl	_objc_release
LBB58_16:
	ldr	w0, [x19, #32]
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp623
	brk	#0xc471
Ltmp623:
	b	_clWatch
LBB58_17:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB58_18:
	strb	wzr, [x24, _clOpen@PAGEOFF]
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1070:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh1071:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp555:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp556:
; %bb.19:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp624
	brk	#0xc471
Ltmp624:
	b	_objc_release
LBB58_20:
Ltmp543:
	b	LBB58_23
LBB58_21:
Ltmp548:
	b	LBB58_23
LBB58_22:
Ltmp563:
LBB58_23:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB58_27
; %bb.24:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp564:
	str	x0, [sp]
Lloh1072:
	adrp	x0, l__unnamed_cfstring_.656@PAGE
Lloh1073:
	add	x0, x0, l__unnamed_cfstring_.656@PAGEOFF
	bl	_rl_log
Ltmp565:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB58_16
LBB58_26:
Ltmp566:
	mov	x20, x0
	bl	_objc_end_catch
LBB58_27:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1058, Lloh1059
	.loh AdrpLdr	Lloh1060, Lloh1061
	.loh AdrpLdr	Lloh1062, Lloh1063
	.loh AdrpLdr	Lloh1064, Lloh1065
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpLdr	Lloh1068, Lloh1069
	.loh AdrpLdr	Lloh1070, Lloh1071
	.loh AdrpAdd	Lloh1072, Lloh1073
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table58:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp541-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp542-Ltmp541                ;   Call between Ltmp541 and Ltmp542
	.uleb128 Ltmp543-Lfunc_begin14          ;     jumps to Ltmp543
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp544-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp547-Ltmp544                ;   Call between Ltmp544 and Ltmp547
	.uleb128 Ltmp548-Lfunc_begin14          ;     jumps to Ltmp548
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp547-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp549-Ltmp547                ;   Call between Ltmp547 and Ltmp549
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp549-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp554-Ltmp549                ;   Call between Ltmp549 and Ltmp554
	.uleb128 Ltmp563-Lfunc_begin14          ;     jumps to Ltmp563
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp554-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp557-Ltmp554                ;   Call between Ltmp554 and Ltmp557
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp557-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp562-Ltmp557                ;   Call between Ltmp557 and Ltmp562
	.uleb128 Ltmp563-Lfunc_begin14          ;     jumps to Ltmp563
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp555-Ltmp562                ;   Call between Ltmp562 and Ltmp555
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp555-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp556-Ltmp555                ;   Call between Ltmp555 and Ltmp556
	.uleb128 Ltmp563-Lfunc_begin14          ;     jumps to Ltmp563
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp556-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Ltmp564-Ltmp556                ;   Call between Ltmp556 and Ltmp564
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin14          ; >> Call Site 10 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp566-Lfunc_begin14          ;     jumps to Ltmp566
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp565-Lfunc_begin14          ; >> Call Site 11 <<
	.uleb128 Lfunc_end14-Ltmp565            ;   Call between Ltmp565 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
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
Ltmp625:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp625
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __clPaste_block_invoke
___clPaste_block_invoke:                ; @__clPaste_block_invoke
	.cfi_startproc
; %bb.0:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB59_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1074:
	adrp	x9, _clGeneration@PAGE
Lloh1075:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB59_3
; %bb.2:
Lloh1076:
	adrp	x8, _clPaste.keys@PAGE
Lloh1077:
	add	x8, x8, _clPaste.keys@PAGEOFF
	ldrsw	x9, [x0, #40]
	add	x8, x8, x9, lsl #3
	ldp	w0, w1, [x8]
	b	_clKey
LBB59_3:
	ret
	.loh AdrpLdr	Lloh1074, Lloh1075
	.loh AdrpAdd	Lloh1076, Lloh1077
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clKey
_clKey:                                 ; @clKey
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
	mov	x19, x1
	mov	x20, x0
	adrp	x22, _clKey.client@PAGE
	ldr	x8, [x22, _clKey.client@PAGEOFF]
	cbnz	x8, LBB60_2
; %bb.1:
	str	xzr, [sp]
Lloh1078:
	adrp	x0, l_.str.680@PAGE
Lloh1079:
	add	x0, x0, l_.str.680@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [x22, _clKey.client@PAGEOFF]
	cbz	x0, LBB60_8
LBB60_2:
Lloh1080:
	adrp	x0, l_.str.682@PAGE
Lloh1081:
	add	x0, x0, l_.str.682@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
	sxtw	x8, w20
	sxtw	x9, w19
	stp	x9, xzr, [sp, #32]
	mov	w9, #7                          ; =0x7
	stp	x9, x8, [sp, #16]
	stp	xzr, x0, [sp]
Lloh1082:
	adrp	x0, l_.str.681@PAGE
Lloh1083:
	add	x0, x0, l_.str.681@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
	cbz	x0, LBB60_6
; %bb.3:
	mov	x21, x0
	mov	x8, #37749                      ; =0x9375
	movk	x8, #5937, lsl #16
	movk	x8, #8, lsl #32
	movk	x8, #32768, lsl #48
	stp	x0, x8, [sp]
Lloh1084:
	adrp	x0, l_.str.686@PAGE
Lloh1085:
	add	x0, x0, l_.str.686@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	ldr	x8, [x22, _clKey.client@PAGEOFF]
	stp	x8, x21, [sp]
Lloh1086:
	adrp	x0, l_.str.687@PAGE
Lloh1087:
	add	x0, x0, l_.str.687@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	str	x21, [sp]
Lloh1088:
	adrp	x0, l_.str.688@PAGE
Lloh1089:
	add	x0, x0, l_.str.688@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	cmp	w20, #25
	b.eq	LBB60_7
; %bb.4:
	cmp	w20, #227
	b.ne	LBB60_8
; %bb.5:
	cmp	w19, #0
	cset	w8, ne
	adrp	x9, _clCommandDown@PAGE
	strb	w8, [x9, _clCommandDown@PAGEOFF]
	b	LBB60_8
LBB60_6:
Lloh1090:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh1091:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp626
	brk	#0xc471
Ltmp626:
	b	_rl_log
LBB60_7:
	cmp	w19, #0
	cset	w8, ne
	adrp	x9, _clVDown@PAGE
	strb	w8, [x9, _clVDown@PAGEOFF]
LBB60_8:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpAdd	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpAdd	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1090, Lloh1091
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clSave_block_invoke
___clSave_block_invoke:                 ; @__clSave_block_invoke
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
Lloh1092:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.700@PAGE
Lloh1093:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.700@PAGEOFF]
	bl	_objc_opt_new
	adrp	x9, _clHistoryLock@PAGE
	ldr	x8, [x9, _clHistoryLock@PAGEOFF]
	str	x0, [x9, _clHistoryLock@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, #0                          ; =0x0
	mov	w1, #17                         ; =0x11
	mov	w2, #0                          ; =0x0
	bl	_dispatch_queue_attr_make_with_qos_class
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1094:
	adrp	x0, l_.str.701@PAGE
Lloh1095:
	add	x0, x0, l_.str.701@PAGEOFF
	mov	x1, x19
	bl	_dispatch_queue_create
	adrp	x9, _clHistoryQueue@PAGE
	ldr	x8, [x9, _clHistoryQueue@PAGEOFF]
	str	x0, [x9, _clHistoryQueue@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp627
	brk	#0xc471
Ltmp627:
	b	_objc_release
	.loh AdrpAdd	Lloh1094, Lloh1095
	.loh AdrpLdr	Lloh1092, Lloh1093
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clWriteHistory
_clWriteHistory:                        ; @clWriteHistory
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	bl	_objc_autoreleasePoolPush
	mov	x19, x0
	adrp	x27, _clHistoryLock@PAGE
	ldr	x0, [x27, _clHistoryLock@PAGEOFF]
	bl	_objc_retain
	mov	x25, x0
	bl	_objc_sync_enter
	adrp	x28, _clHistoryPending@PAGE
	ldr	x0, [x28, _clHistoryPending@PAGEOFF]
	bl	_objc_retain
	mov	x24, x0
	ldr	x0, [x28, _clHistoryPending@PAGEOFF]
	str	xzr, [x28, _clHistoryPending@PAGEOFF]
	bl	_objc_release
	cbz	x24, LBB62_9
; %bb.1:
Lloh1096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh1097:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Lloh1098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.712@PAGE
Lloh1099:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.712@PAGEOFF]
Lloh1100:
	adrp	x22, l__unnamed_cfstring_.704@PAGE
Lloh1101:
	add	x22, x22, l__unnamed_cfstring_.704@PAGEOFF
Lloh1102:
	adrp	x23, l__unnamed_cfstring_.707@PAGE
Lloh1103:
	add	x23, x23, l__unnamed_cfstring_.707@PAGEOFF
LBB62_2:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x25
	bl	_objc_sync_exit
	mov	x0, x25
	bl	_objc_release
Ltmp567:
	mov	x0, x24
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp568:
; %bb.3:                                ;   in Loop: Header=BB62_2 Depth=1
Ltmp569:
	mov	x25, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp570:
; %bb.4:                                ;   in Loop: Header=BB62_2 Depth=1
Ltmp571:
	mov	x26, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp572:
; %bb.5:                                ;   in Loop: Header=BB62_2 Depth=1
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
LBB62_6:                                ;   in Loop: Header=BB62_2 Depth=1
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	bl	_objc_autoreleasePoolPop
	bl	_objc_autoreleasePoolPush
	mov	x19, x0
	ldr	x0, [x27, _clHistoryLock@PAGEOFF]
	bl	_objc_retain
	mov	x25, x0
	bl	_objc_sync_enter
	ldr	x0, [x28, _clHistoryPending@PAGEOFF]
	bl	_objc_retain
	mov	x24, x0
	ldr	x0, [x28, _clHistoryPending@PAGEOFF]
	str	xzr, [x28, _clHistoryPending@PAGEOFF]
	bl	_objc_release
	cbnz	x24, LBB62_2
	b	LBB62_9
LBB62_7:                                ;   in Loop: Header=BB62_2 Depth=1
Ltmp573:
	cmp	w1, #1
	b.ne	LBB62_10
; %bb.8:                                ;   in Loop: Header=BB62_2 Depth=1
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB62_6
LBB62_9:
	adrp	x8, _clHistoryWriting@PAGE
	strb	wzr, [x8, _clHistoryWriting@PAGEOFF]
	mov	x0, x25
	bl	_objc_sync_exit
	mov	x0, x25
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp628
	brk	#0xc471
Ltmp628:
	b	_objc_autoreleasePoolPop
LBB62_10:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1102, Lloh1103
	.loh AdrpAdd	Lloh1100, Lloh1101
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpAdrp	Lloh1096, Lloh1098
	.loh AdrpLdr	Lloh1096, Lloh1097
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table62:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp567-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp567
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp567-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp572-Ltmp567                ;   Call between Ltmp567 and Ltmp572
	.uleb128 Ltmp573-Lfunc_begin15          ;     jumps to Ltmp573
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp572-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Lfunc_end15-Ltmp572            ;   Call between Ltmp572 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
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
Ltmp629:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp629
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke
____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke: ; @"___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke"
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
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
	ldr	x0, [x0, #32]
	ldr	w8, [x19, #40]
	cmp	w8, #1
	cset	w2, eq
Lloh1104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp574:
	bl	_objc_msgSend
Ltmp575:
; %bb.1:
	ldr	w8, [x19, #40]
Lloh1106:
	adrp	x9, l__unnamed_cfstring_.741@PAGE
Lloh1107:
	add	x9, x9, l__unnamed_cfstring_.741@PAGEOFF
Lloh1108:
	adrp	x10, l__unnamed_cfstring_.738@PAGE
Lloh1109:
	add	x10, x10, l__unnamed_cfstring_.738@PAGEOFF
	cmp	w8, #1
	csel	x8, x10, x9, eq
Ltmp576:
	str	x8, [sp]
Lloh1110:
	adrp	x0, l__unnamed_cfstring_.735@PAGE
Lloh1111:
	add	x0, x0, l__unnamed_cfstring_.735@PAGEOFF
	bl	_rl_log
Ltmp577:
; %bb.2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB63_3:
Ltmp578:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB63_7
; %bb.4:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp579:
	str	x0, [sp]
Lloh1112:
	adrp	x0, l__unnamed_cfstring_.730@PAGE
Lloh1113:
	add	x0, x0, l__unnamed_cfstring_.730@PAGEOFF
	bl	_rl_log
Ltmp580:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp630
	brk	#0xc471
Ltmp630:
	b	_objc_end_catch
LBB63_6:
Ltmp581:
	mov	x19, x0
	bl	_objc_end_catch
LBB63_7:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1104, Lloh1105
	.loh AdrpAdd	Lloh1110, Lloh1111
	.loh AdrpAdd	Lloh1108, Lloh1109
	.loh AdrpAdd	Lloh1106, Lloh1107
	.loh AdrpAdd	Lloh1112, Lloh1113
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table63:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Ltmp574-Lfunc_begin16          ; >> Call Site 1 <<
	.uleb128 Ltmp577-Ltmp574                ;   Call between Ltmp574 and Ltmp577
	.uleb128 Ltmp578-Lfunc_begin16          ;     jumps to Ltmp578
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp577-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp579-Ltmp577                ;   Call between Ltmp577 and Ltmp579
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp579-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp580-Ltmp579                ;   Call between Ltmp579 and Ltmp580
	.uleb128 Ltmp581-Lfunc_begin16          ;     jumps to Ltmp581
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Lfunc_end16-Ltmp580            ;   Call between Ltmp580 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp631:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp631
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __clSetEnabled_block_invoke
___clSetEnabled_block_invoke:           ; @__clSetEnabled_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB64_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1114:
	adrp	x9, _clGeneration@PAGE
Lloh1115:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB64_3
; %bb.2:
Lloh1116:
	adrp	x0, l_.str.183@PAGE
Lloh1117:
	add	x0, x0, l_.str.183@PAGEOFF
Lloh1118:
	adrp	x1, l_.str.747@PAGE
Lloh1119:
	add	x1, x1, l_.str.747@PAGEOFF
	bl	_rl_pref_bool
	tbz	w0, #0, LBB64_4
LBB64_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB64_4:
	bl	_clLook
Lloh1120:
	adrp	x8, _clSeen@PAGE
Lloh1121:
	ldr	x0, [x8, _clSeen@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp632
	brk	#0xc471
Ltmp632:
	b	_clLookAgain
	.loh AdrpLdr	Lloh1114, Lloh1115
	.loh AdrpAdd	Lloh1118, Lloh1119
	.loh AdrpAdd	Lloh1116, Lloh1117
	.loh AdrpLdr	Lloh1120, Lloh1121
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLookAgain
lCPI65_0:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI65_1:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLookAgain:                           ; @clLookAgain
	.cfi_startproc
; %bb.0:
	cmp	w1, #2
	b.gt	LBB65_2
; %bb.1:
	pacibsp
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x1
	mov	x20, x0
Lloh1122:
	adrp	x8, _clGeneration@PAGE
Lloh1123:
	adrp	x9, _clLookAgain.after@PAGE
Lloh1124:
	add	x9, x9, _clLookAgain.after@PAGEOFF
	ldr	d0, [x9, w1, sxtw #3]
Lloh1125:
	ldr	x23, [x8, _clGeneration@PAGEOFF]
Lloh1126:
	adrp	x8, lCPI65_0@PAGE
Lloh1127:
	ldr	d1, [x8, lCPI65_0@PAGEOFF]
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x21, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh1128:
	adrp	x9, lCPI65_1@PAGE
Lloh1129:
	ldr	d0, [x9, lCPI65_1@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clLookAgain_block_invoke@PAGE
	add	x16, x16, ___clLookAgain_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh1130:
	adrp	x8, "___block_descriptor_52_e5_v8?0l"@PAGE
Lloh1131:
	add	x8, x8, "___block_descriptor_52_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	stp	x23, x20, [sp, #40]
	str	w19, [sp, #56]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_dispatch_after
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #128
	autibsp
LBB65_2:
	ret
	.loh AdrpAdd	Lloh1130, Lloh1131
	.loh AdrpLdr	Lloh1128, Lloh1129
	.loh AdrpLdr	Lloh1126, Lloh1127
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdrp	Lloh1122, Lloh1126
	.loh AdrpLdr	Lloh1122, Lloh1125
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clSetEnabled_block_invoke_2
___clSetEnabled_block_invoke_2:         ; @__clSetEnabled_block_invoke_2
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB66_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1132:
	adrp	x9, _clGeneration@PAGE
Lloh1133:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB66_3
; %bb.2:
Ltmp582:
	bl	_clShow
Ltmp583:
LBB66_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB66_4:
Ltmp584:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB66_8
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp585:
	str	x0, [sp]
Lloh1134:
	adrp	x0, l__unnamed_cfstring_.93@PAGE
Lloh1135:
	add	x0, x0, l__unnamed_cfstring_.93@PAGEOFF
	bl	_rl_log
Ltmp586:
; %bb.6:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp633
	brk	#0xc471
Ltmp633:
	b	_objc_end_catch
LBB66_7:
Ltmp587:
	mov	x19, x0
	bl	_objc_end_catch
LBB66_8:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1132, Lloh1133
	.loh AdrpAdd	Lloh1134, Lloh1135
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table66:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp582-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp583-Ltmp582                ;   Call between Ltmp582 and Ltmp583
	.uleb128 Ltmp584-Lfunc_begin17          ;     jumps to Ltmp584
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp583-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp585-Ltmp583                ;   Call between Ltmp583 and Ltmp585
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp585-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp586-Ltmp585                ;   Call between Ltmp585 and Ltmp586
	.uleb128 Ltmp587-Lfunc_begin17          ;     jumps to Ltmp587
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp586-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Lfunc_end17-Ltmp586            ;   Call between Ltmp586 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp634:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp634
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __clLookAgain_block_invoke
___clLookAgain_block_invoke:            ; @__clLookAgain_block_invoke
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
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB67_5
; %bb.1:
	mov	x19, x0
	ldr	x8, [x0, #32]
Lloh1136:
	adrp	x9, _clGeneration@PAGE
Lloh1137:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB67_5
; %bb.2:
	adrp	x20, _clSeen@PAGE
	ldr	x8, [x20, _clSeen@PAGEOFF]
	ldr	x9, [x19, #40]
	cmp	x8, x9
	b.ne	LBB67_5
; %bb.3:
	bl	_clLook
	ldr	x0, [x20, _clSeen@PAGEOFF]
	ldr	x8, [x19, #40]
	cmp	x0, x8
	b.ne	LBB67_5
; %bb.4:
	ldr	w8, [x19, #48]
	add	w1, w8, #1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp635
	brk	#0xc471
Ltmp635:
	b	_clLookAgain
LBB67_5:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1136, Lloh1137
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clSave.cold.1
_clSave.cold.1:                         ; @clSave.cold.1
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1138:
	adrp	x0, _clSave.once@PAGE
Lloh1139:
	add	x0, x0, _clSave.once@PAGEOFF
Lloh1140:
	adrp	x1, ___block_literal_global.699@PAGE
Lloh1141:
	add	x1, x1, ___block_literal_global.699@PAGEOFF
	bl	_dispatch_once
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1140, Lloh1141
	.loh AdrpAdd	Lloh1138, Lloh1139
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_CLPanel           ; @"OBJC_CLASS_$_CLPanel"
	.p2align	3, 0x0
_OBJC_CLASS_$_CLPanel:
	.quad	_OBJC_METACLASS_$_CLPanel@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_CLPanel@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIVisualEffectView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_UIBlurEffect

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"effectWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.3
_OBJC_SELECTOR_REFERENCES_.3:
	.quad	l_OBJC_METH_VAR_NAME_.2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"initWithEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.12"
_OBJC_CLASSLIST_REFERENCES_$_.12:
	.quad	_OBJC_CLASS_$_UIView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"tertiaryLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.22"
_OBJC_CLASSLIST_REFERENCES_$_.22:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"ClipLog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.25"
_OBJC_CLASSLIST_REFERENCES_$_.25:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.30"
_OBJC_CLASSLIST_REFERENCES_$_.30:
	.quad	_OBJC_CLASS_$_UIButton

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"buttonWithType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"cl_close:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.37"
_OBJC_CLASSLIST_REFERENCES_$_.37:
	.quad	_OBJC_CLASS_$_UISwipeGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"setDirection:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.44"
_OBJC_CLASSLIST_REFERENCES_$_.44:
	.quad	_OBJC_CLASS_$_UITableView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"initWithFrame:style:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"setTable:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"table"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"setRowHeight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setLayoutMargins:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setDataSource:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setDelegate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

.zerofill __DATA,__bss,_clSwipes,8,3    ; @clSwipes
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"indexOfObjectIdenticalTo:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @clSwipeMode
_clSwipeMode:
	.long	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"fixedCoordinateSpace"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"convertPoint:toCoordinateSpace:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.71"
_OBJC_CLASSLIST_REFERENCES_$_.71:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"systemUIScenesCoordinator"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"inputUISceneController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"displayIdentity"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"pointInScreenFixedCoordinateSpace:isInsideKeyboardContentOnDisplay:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__cstring,cstring_literals
l_.str.83:                              ; @.str.83
	.asciz	"[ClipLog] swipe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.84
l__unnamed_cfstring_.84:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.83
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"[ClipLog] touch: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_clOpen,1,0      ; @clOpen
	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"[ClipLog] keyboard swipe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"[ClipLog] panel: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_clRecent,8,3    ; @clRecent
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

.zerofill __DATA,__bss,_clKept,8,3      ; @clKept
	.section	__TEXT,__cstring,cstring_literals
l_.str.97:                              ; @.str.97
	.asciz	"Recent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.98
l__unnamed_cfstring_.98:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.97
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"Nothing copied yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	18                              ; 0x12

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.103
l_.str.103:
	.short	9733                            ; 0x2605
	.short	32                              ; 0x20
	.short	70                              ; 0x46
	.short	97                              ; 0x61
	.short	118                             ; 0x76
	.short	111                             ; 0x6f
	.short	117                             ; 0x75
	.short	114                             ; 0x72
	.short	105                             ; 0x69
	.short	116                             ; 0x74
	.short	101                             ; 0x65
	.short	115                             ; 0x73
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.104
l__unnamed_cfstring_.104:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.103
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.106:                             ; @.str.106
	.asciz	"file"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.107
l__unnamed_cfstring_.107:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.106
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"dequeueReusableCellWithIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.118"
_OBJC_CLASSLIST_REFERENCES_$_.118:
	.quad	_OBJC_CLASS_$_UITableViewCell

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"initWithStyle:reuseIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"textLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"detailTextLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.126
_OBJC_SELECTOR_REFERENCES_.126:
	.quad	l_OBJC_METH_VAR_NAME_.125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"systemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"secondaryLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.133"
_OBJC_CLASSLIST_REFERENCES_$_.133:
	.quad	_OBJC_CLASS_$_NSDateFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"date"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.137"
_OBJC_CLASSLIST_REFERENCES_$_.137:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"localizedStringFromDate:dateStyle:timeStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

.zerofill __DATA,__bss,_clThumbs,8,3    ; @clThumbs
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.144"
_OBJC_CLASSLIST_REFERENCES_$_.144:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.145:              ; @OBJC_METH_VAR_NAME_.145
	.asciz	"imageWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.146
_OBJC_SELECTOR_REFERENCES_.146:
	.quad	l_OBJC_METH_VAR_NAME_.145

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.147:              ; @OBJC_METH_VAR_NAME_.147
	.asciz	"size"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.148
_OBJC_SELECTOR_REFERENCES_.148:
	.quad	l_OBJC_METH_VAR_NAME_.147

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"imageByPreparingThumbnailOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.152
_OBJC_SELECTOR_REFERENCES_.152:
	.quad	l_OBJC_METH_VAR_NAME_.151

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"imageView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"Image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	5                               ; 0x5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.160"
_OBJC_CLASSLIST_REFERENCES_$_.160:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"%@, %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	6                               ; 0x6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.164"
_OBJC_CLASSLIST_REFERENCES_$_.164:
	.quad	_OBJC_CLASS_$_NSByteCountFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"longLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"stringFromByteCount:countStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.176:              ; @OBJC_METH_VAR_NAME_.176
	.asciz	"substringToIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.177
_OBJC_SELECTOR_REFERENCES_.177:
	.quad	l_OBJC_METH_VAR_NAME_.176

	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"[ClipLog] row: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"deselectRowAtIndexPath:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"ClipLog"

l_.str.184:                             ; @.str.184
	.asciz	"paste"

.zerofill __DATA,__bss,_clGeneration,8,3 ; @clGeneration
l_.str.185:                             ; @.str.185
	.asciz	"v8@?0"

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
	.quad	l_.str.185
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"[ClipLog] pick: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.188
l__unnamed_cfstring_.188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.187
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.189:              ; @OBJC_METH_VAR_NAME_.189
	.asciz	"section"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.190
_OBJC_SELECTOR_REFERENCES_.190:
	.quad	l_OBJC_METH_VAR_NAME_.189

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.191"
_OBJC_CLASSLIST_REFERENCES_$_.191:
	.quad	_OBJC_CLASS_$_UIContextualAction

	.section	__TEXT,__cstring,cstring_literals
l_.str.193:                             ; @.str.193
	.asciz	"Delete"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.194
l__unnamed_cfstring_.194:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.193
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.195:              ; @OBJC_METH_VAR_NAME_.195
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.196
_OBJC_SELECTOR_REFERENCES_.196:
	.quad	l_OBJC_METH_VAR_NAME_.195

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"reloadData"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_.197

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"v32@?0@\"UIContextualAction\"8@\"UIView\"16@?<v@?B>24"

	.private_extern	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l" ; @"__block_descriptor_49_e8_32s40s_e49_v32\01?0\01\22UIContextualAction\228\01\22UIView\2216\01?<v\01?B>24l"
	.section	__DATA,__const
	.globl	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"
	.weak_def_can_be_hidden	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"
	.p2align	3, 0x0
"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l":
	.quad	0                               ; 0x0
	.quad	49                              ; 0x31
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.199
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"contextualActionWithStyle:title:handler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.203
l_.str.203:
	.short	9734                            ; 0x2606
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.203
	.quad	1                               ; 0x1

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.206
l_.str.206:
	.short	9733                            ; 0x2605
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.206
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"insertObject:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.210
_OBJC_SELECTOR_REFERENCES_.210:
	.quad	l_OBJC_METH_VAR_NAME_.209

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.211"
_OBJC_CLASSLIST_REFERENCES_$_.211:
	.quad	_OBJC_CLASS_$_UISwipeActionsConfiguration

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.212"
_OBJC_CLASSLIST_REFERENCES_$_.212:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.213:              ; @OBJC_METH_VAR_NAME_.213
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.214
_OBJC_SELECTOR_REFERENCES_.214:
	.quad	l_OBJC_METH_VAR_NAME_.213

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.215:              ; @OBJC_METH_VAR_NAME_.215
	.asciz	"configurationWithActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.216
_OBJC_SELECTOR_REFERENCES_.216:
	.quad	l_OBJC_METH_VAR_NAME_.215

	.private_extern	_OBJC_IVAR_$_CLPanel._table ; @"OBJC_IVAR_$_CLPanel._table"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_CLPanel._table
	.p2align	2, 0x0
_OBJC_IVAR_$_CLPanel._table:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"CLPanel"

l_OBJC_CLASS_NAME_.217:                 ; @OBJC_CLASS_NAME_.217
	.asciz	"UITableViewDataSource"

l_OBJC_CLASS_NAME_.218:                 ; @OBJC_CLASS_NAME_.218
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.221:              ; @OBJC_METH_VAR_TYPE_.221
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.223:              ; @OBJC_METH_VAR_TYPE_.223
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.225:              ; @OBJC_METH_VAR_TYPE_.225
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.227:              ; @OBJC_METH_VAR_TYPE_.227
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.229:              ; @OBJC_METH_VAR_TYPE_.229
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.231:              ; @OBJC_METH_VAR_TYPE_.231
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.233:              ; @OBJC_METH_VAR_TYPE_.233
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.237:              ; @OBJC_METH_VAR_TYPE_.237
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.240:              ; @OBJC_METH_VAR_TYPE_.240
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.243:              ; @OBJC_METH_VAR_TYPE_.243
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.245:              ; @OBJC_METH_VAR_TYPE_.245
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.247:              ; @OBJC_METH_VAR_NAME_.247
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.219
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.220
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.222
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.224
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.226
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.228
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.230
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.234
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.235
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.239
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.241
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.242
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.244
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.247
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.248
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.249
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.250:             ; @OBJC_PROP_NAME_ATTR_.250
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.251:             ; @OBJC_PROP_NAME_ATTR_.251
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.252:             ; @OBJC_PROP_NAME_ATTR_.252
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.253:             ; @OBJC_PROP_NAME_ATTR_.253
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.254:             ; @OBJC_PROP_NAME_ATTR_.254
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.255:             ; @OBJC_PROP_NAME_ATTR_.255
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.256:             ; @OBJC_PROP_NAME_ATTR_.256
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.250
	.quad	l_OBJC_PROP_NAME_ATTR_.251
	.quad	l_OBJC_PROP_NAME_ATTR_.252
	.quad	l_OBJC_PROP_NAME_ATTR_.253
	.quad	l_OBJC_PROP_NAME_ATTR_.254
	.quad	l_OBJC_PROP_NAME_ATTR_.255
	.quad	l_OBJC_PROP_NAME_ATTR_.256

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.257:              ; @OBJC_METH_VAR_TYPE_.257
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.258:              ; @OBJC_METH_VAR_TYPE_.258
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	l_OBJC_METH_VAR_TYPE_.258
	.quad	l_OBJC_METH_VAR_TYPE_.258

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.218
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject
	.quad	0
	.quad	__OBJC_$_PROP_LIST_NSObject
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_NSObject ; @"_OBJC_LABEL_PROTOCOL_$_NSObject"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_NSObject:
	.quad	__OBJC_PROTOCOL_$_NSObject

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UITableViewDataSource"
__OBJC_$_PROTOCOL_REFS_UITableViewDataSource:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	"tableView:numberOfRowsInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.260:              ; @OBJC_METH_VAR_TYPE_.260
	.asciz	"q32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.261:              ; @OBJC_METH_VAR_NAME_.261
	.asciz	"tableView:cellForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.262:              ; @OBJC_METH_VAR_TYPE_.262
	.asciz	"@32@0:8@16@24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.259
	.quad	l_OBJC_METH_VAR_TYPE_.260
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.261
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"numberOfSectionsInTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.264:              ; @OBJC_METH_VAR_TYPE_.264
	.asciz	"q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"tableView:titleForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.266:              ; @OBJC_METH_VAR_TYPE_.266
	.asciz	"@32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"tableView:titleForFooterInSection:"

l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"tableView:canEditRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.269:              ; @OBJC_METH_VAR_TYPE_.269
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"tableView:canMoveRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"sectionIndexTitlesForTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.272:              ; @OBJC_METH_VAR_TYPE_.272
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"tableView:sectionForSectionIndexTitle:atIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.274:              ; @OBJC_METH_VAR_TYPE_.274
	.asciz	"q40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.275:              ; @OBJC_METH_VAR_NAME_.275
	.asciz	"tableView:commitEditingStyle:forRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.276:              ; @OBJC_METH_VAR_TYPE_.276
	.asciz	"v40@0:8@16q24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.277:              ; @OBJC_METH_VAR_NAME_.277
	.asciz	"tableView:moveRowAtIndexPath:toIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.278:              ; @OBJC_METH_VAR_TYPE_.278
	.asciz	"v40@0:8@16@24@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	9                               ; 0x9
	.quad	l_OBJC_METH_VAR_NAME_.263
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.267
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.268
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.270
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.271
	.quad	l_OBJC_METH_VAR_TYPE_.272
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.273
	.quad	l_OBJC_METH_VAR_TYPE_.274
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.275
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.277
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.279:              ; @OBJC_METH_VAR_TYPE_.279
	.asciz	"q32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.280:              ; @OBJC_METH_VAR_TYPE_.280
	.asciz	"@\"UITableViewCell\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.281:              ; @OBJC_METH_VAR_TYPE_.281
	.asciz	"q24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.282:              ; @OBJC_METH_VAR_TYPE_.282
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.283:              ; @OBJC_METH_VAR_TYPE_.283
	.asciz	"B32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.284:              ; @OBJC_METH_VAR_TYPE_.284
	.asciz	"@\"NSArray\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.285:              ; @OBJC_METH_VAR_TYPE_.285
	.asciz	"q40@0:8@\"UITableView\"16@\"NSString\"24q32"

l_OBJC_METH_VAR_TYPE_.286:              ; @OBJC_METH_VAR_TYPE_.286
	.asciz	"v40@0:8@\"UITableView\"16q24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.287:              ; @OBJC_METH_VAR_TYPE_.287
	.asciz	"v40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource:
	.quad	l_OBJC_METH_VAR_TYPE_.279
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.281
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.284
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.287

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDataSource ; @"_OBJC_PROTOCOL_$_UITableViewDataSource"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDataSource
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDataSource
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDataSource:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.217
	.quad	__OBJC_$_PROTOCOL_REFS_UITableViewDataSource
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource ; @"_OBJC_LABEL_PROTOCOL_$_UITableViewDataSource"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource:
	.quad	__OBJC_PROTOCOL_$_UITableViewDataSource

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.288:                 ; @OBJC_CLASS_NAME_.288
	.asciz	"UITableViewDelegate"

l_OBJC_CLASS_NAME_.289:                 ; @OBJC_CLASS_NAME_.289
	.asciz	"UIScrollViewDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.290:              ; @OBJC_METH_VAR_NAME_.290
	.asciz	"scrollViewDidScroll:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.291:              ; @OBJC_METH_VAR_TYPE_.291
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.292:              ; @OBJC_METH_VAR_NAME_.292
	.asciz	"scrollViewDidZoom:"

l_OBJC_METH_VAR_NAME_.293:              ; @OBJC_METH_VAR_NAME_.293
	.asciz	"scrollViewWillBeginDragging:"

l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	"scrollViewWillEndDragging:withVelocity:targetContentOffset:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.295:              ; @OBJC_METH_VAR_TYPE_.295
	.asciz	"v48@0:8@16{CGPoint=dd}24N^{CGPoint=dd}40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.296:              ; @OBJC_METH_VAR_NAME_.296
	.asciz	"scrollViewDidEndDragging:willDecelerate:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.297:              ; @OBJC_METH_VAR_TYPE_.297
	.asciz	"v28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"scrollViewWillBeginDecelerating:"

l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"scrollViewDidEndDecelerating:"

l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"scrollViewDidEndScrollingAnimation:"

l_OBJC_METH_VAR_NAME_.301:              ; @OBJC_METH_VAR_NAME_.301
	.asciz	"viewForZoomingInScrollView:"

l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"scrollViewWillBeginZooming:withView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.303:              ; @OBJC_METH_VAR_TYPE_.303
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"scrollViewDidEndZooming:withView:atScale:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.305:              ; @OBJC_METH_VAR_TYPE_.305
	.asciz	"v40@0:8@16@24d32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.306:              ; @OBJC_METH_VAR_NAME_.306
	.asciz	"scrollViewShouldScrollToTop:"

l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"scrollViewDidScrollToTop:"

l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"scrollViewDidChangeAdjustedContentInset:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_.290
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.292
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.293
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.294
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.296
	.quad	l_OBJC_METH_VAR_TYPE_.297
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.298
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.299
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.300
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.301
	.quad	l_OBJC_METH_VAR_TYPE_.272
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.302
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.304
	.quad	l_OBJC_METH_VAR_TYPE_.305
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.306
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.307
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.308
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.309:              ; @OBJC_METH_VAR_TYPE_.309
	.asciz	"v24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.310:              ; @OBJC_METH_VAR_TYPE_.310
	.asciz	"v48@0:8@\"UIScrollView\"16{CGPoint=dd}24N^{CGPoint=dd}40"

l_OBJC_METH_VAR_TYPE_.311:              ; @OBJC_METH_VAR_TYPE_.311
	.asciz	"v28@0:8@\"UIScrollView\"16B24"

l_OBJC_METH_VAR_TYPE_.312:              ; @OBJC_METH_VAR_TYPE_.312
	.asciz	"@\"UIView\"24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.313:              ; @OBJC_METH_VAR_TYPE_.313
	.asciz	"v32@0:8@\"UIScrollView\"16@\"UIView\"24"

l_OBJC_METH_VAR_TYPE_.314:              ; @OBJC_METH_VAR_TYPE_.314
	.asciz	"v40@0:8@\"UIScrollView\"16@\"UIView\"24d32"

l_OBJC_METH_VAR_TYPE_.315:              ; @OBJC_METH_VAR_TYPE_.315
	.asciz	"B24@0:8@\"UIScrollView\"16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.310
	.quad	l_OBJC_METH_VAR_TYPE_.311
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.312
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.314
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.309

	.private_extern	__OBJC_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIScrollViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.289
	.quad	__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UITableViewDelegate"
__OBJC_$_PROTOCOL_REFS_UITableViewDelegate:
	.quad	2                               ; 0x2
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.316:              ; @OBJC_METH_VAR_NAME_.316
	.asciz	"tableView:willDisplayCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"tableView:willDisplayHeaderView:forSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.318:              ; @OBJC_METH_VAR_TYPE_.318
	.asciz	"v40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.319:              ; @OBJC_METH_VAR_NAME_.319
	.asciz	"tableView:willDisplayFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.320:              ; @OBJC_METH_VAR_NAME_.320
	.asciz	"tableView:didEndDisplayingCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.321:              ; @OBJC_METH_VAR_NAME_.321
	.asciz	"tableView:didEndDisplayingHeaderView:forSection:"

l_OBJC_METH_VAR_NAME_.322:              ; @OBJC_METH_VAR_NAME_.322
	.asciz	"tableView:didEndDisplayingFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"tableView:heightForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.324:              ; @OBJC_METH_VAR_TYPE_.324
	.asciz	"d32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"tableView:heightForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.326:              ; @OBJC_METH_VAR_TYPE_.326
	.asciz	"d32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"tableView:heightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"tableView:estimatedHeightForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"tableView:estimatedHeightForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"tableView:estimatedHeightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.331:              ; @OBJC_METH_VAR_NAME_.331
	.asciz	"tableView:viewForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"tableView:viewForFooterInSection:"

l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"tableView:accessoryTypeForRowWithIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.334:              ; @OBJC_METH_VAR_TYPE_.334
	.asciz	"q32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.335:              ; @OBJC_METH_VAR_NAME_.335
	.asciz	"tableView:accessoryButtonTappedForRowWithIndexPath:"

l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"tableView:shouldHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.337:              ; @OBJC_METH_VAR_NAME_.337
	.asciz	"tableView:didHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"tableView:didUnhighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"tableView:willSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"tableView:willDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"tableView:didSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.342:              ; @OBJC_METH_VAR_NAME_.342
	.asciz	"tableView:didDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.343:              ; @OBJC_METH_VAR_NAME_.343
	.asciz	"tableView:canPerformPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"tableView:performPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"tableView:editingStyleForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.346:              ; @OBJC_METH_VAR_NAME_.346
	.asciz	"tableView:titleForDeleteConfirmationButtonForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"tableView:editActionsForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.348:              ; @OBJC_METH_VAR_NAME_.348
	.asciz	"tableView:leadingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"tableView:shouldIndentWhileEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"tableView:willBeginEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"tableView:didEndEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"tableView:targetIndexPathForMoveFromRowAtIndexPath:toProposedIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.354:              ; @OBJC_METH_VAR_TYPE_.354
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"tableView:indentationLevelForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"tableView:shouldShowMenuForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"tableView:canPerformAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.358:              ; @OBJC_METH_VAR_TYPE_.358
	.asciz	"B48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"tableView:performAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.360:              ; @OBJC_METH_VAR_TYPE_.360
	.asciz	"v48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"tableView:canFocusRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"tableView:shouldUpdateFocusInContext:"

l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"tableView:didUpdateFocusInContext:withAnimationCoordinator:"

l_OBJC_METH_VAR_NAME_.364:              ; @OBJC_METH_VAR_NAME_.364
	.asciz	"indexPathForPreferredFocusedViewInTableView:"

l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"tableView:selectionFollowsFocusForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.366:              ; @OBJC_METH_VAR_NAME_.366
	.asciz	"tableView:shouldSpringLoadRowAtIndexPath:withContext:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.367:              ; @OBJC_METH_VAR_TYPE_.367
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.368:              ; @OBJC_METH_VAR_NAME_.368
	.asciz	"tableView:shouldBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"tableView:didBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.370:              ; @OBJC_METH_VAR_NAME_.370
	.asciz	"tableViewDidEndMultipleSelectionInteraction:"

l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"tableView:contextMenuConfigurationForRowAtIndexPath:point:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.372:              ; @OBJC_METH_VAR_TYPE_.372
	.asciz	"@48@0:8@16@24{CGPoint=dd}32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"tableView:previewForHighlightingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"tableView:previewForDismissingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.375:              ; @OBJC_METH_VAR_NAME_.375
	.asciz	"tableView:willPerformPreviewActionForMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"tableView:willDisplayContextMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.377:              ; @OBJC_METH_VAR_NAME_.377
	.asciz	"tableView:willEndContextMenuInteractionWithConfiguration:animator:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate:
	.long	24                              ; 0x18
	.long	53                              ; 0x35
	.quad	l_OBJC_METH_VAR_NAME_.316
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.317
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.319
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.320
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.321
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.322
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.323
	.quad	l_OBJC_METH_VAR_TYPE_.324
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.325
	.quad	l_OBJC_METH_VAR_TYPE_.326
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.326
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.328
	.quad	l_OBJC_METH_VAR_TYPE_.324
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.326
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.330
	.quad	l_OBJC_METH_VAR_TYPE_.326
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.331
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.332
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.333
	.quad	l_OBJC_METH_VAR_TYPE_.334
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.335
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.336
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.337
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.338
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.339
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.340
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.341
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.342
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.343
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.344
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.345
	.quad	l_OBJC_METH_VAR_TYPE_.334
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.346
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.347
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.348
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.350
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.351
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.352
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.353
	.quad	l_OBJC_METH_VAR_TYPE_.354
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.355
	.quad	l_OBJC_METH_VAR_TYPE_.334
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.356
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.357
	.quad	l_OBJC_METH_VAR_TYPE_.358
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.359
	.quad	l_OBJC_METH_VAR_TYPE_.360
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.361
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.362
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.363
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.364
	.quad	l_OBJC_METH_VAR_TYPE_.272
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.365
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.366
	.quad	l_OBJC_METH_VAR_TYPE_.367
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.368
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.369
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.370
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.371
	.quad	l_OBJC_METH_VAR_TYPE_.372
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.373
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.374
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.375
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.376
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.377
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.378:              ; @OBJC_METH_VAR_TYPE_.378
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewCell\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.379:              ; @OBJC_METH_VAR_TYPE_.379
	.asciz	"v40@0:8@\"UITableView\"16@\"UIView\"24q32"

l_OBJC_METH_VAR_TYPE_.380:              ; @OBJC_METH_VAR_TYPE_.380
	.asciz	"d32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.381:              ; @OBJC_METH_VAR_TYPE_.381
	.asciz	"d32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.382:              ; @OBJC_METH_VAR_TYPE_.382
	.asciz	"@\"UIView\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.383:              ; @OBJC_METH_VAR_TYPE_.383
	.asciz	"q32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.384:              ; @OBJC_METH_VAR_TYPE_.384
	.asciz	"v32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.385:              ; @OBJC_METH_VAR_TYPE_.385
	.asciz	"@\"NSIndexPath\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.386:              ; @OBJC_METH_VAR_TYPE_.386
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.387:              ; @OBJC_METH_VAR_TYPE_.387
	.asciz	"@\"NSArray\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.388:              ; @OBJC_METH_VAR_TYPE_.388
	.asciz	"@\"UISwipeActionsConfiguration\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.389:              ; @OBJC_METH_VAR_TYPE_.389
	.asciz	"@\"NSIndexPath\"40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.390:              ; @OBJC_METH_VAR_TYPE_.390
	.asciz	"B48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.391:              ; @OBJC_METH_VAR_TYPE_.391
	.asciz	"v48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.392:              ; @OBJC_METH_VAR_TYPE_.392
	.asciz	"B32@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24"

l_OBJC_METH_VAR_TYPE_.393:              ; @OBJC_METH_VAR_TYPE_.393
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24@\"UIFocusAnimationCoordinator\"32"

l_OBJC_METH_VAR_TYPE_.394:              ; @OBJC_METH_VAR_TYPE_.394
	.asciz	"@\"NSIndexPath\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.395:              ; @OBJC_METH_VAR_TYPE_.395
	.asciz	"B40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"<UISpringLoadedInteractionContext>\"32"

l_OBJC_METH_VAR_TYPE_.396:              ; @OBJC_METH_VAR_TYPE_.396
	.asciz	"v24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.397:              ; @OBJC_METH_VAR_TYPE_.397
	.asciz	"@\"UIContextMenuConfiguration\"48@0:8@\"UITableView\"16@\"NSIndexPath\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.398:              ; @OBJC_METH_VAR_TYPE_.398
	.asciz	"@\"UITargetedPreview\"32@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24"

l_OBJC_METH_VAR_TYPE_.399:              ; @OBJC_METH_VAR_TYPE_.399
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionCommitAnimating>\"32"

l_OBJC_METH_VAR_TYPE_.400:              ; @OBJC_METH_VAR_TYPE_.400
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionAnimating>\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.380
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.380
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.389
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	l_OBJC_METH_VAR_TYPE_.391
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.392
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	l_OBJC_METH_VAR_TYPE_.394
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.395
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.quad	l_OBJC_METH_VAR_TYPE_.397
	.quad	l_OBJC_METH_VAR_TYPE_.398
	.quad	l_OBJC_METH_VAR_TYPE_.398
	.quad	l_OBJC_METH_VAR_TYPE_.399
	.quad	l_OBJC_METH_VAR_TYPE_.400
	.quad	l_OBJC_METH_VAR_TYPE_.400

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDelegate ; @"_OBJC_PROTOCOL_$_UITableViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.288
	.quad	__OBJC_$_PROTOCOL_REFS_UITableViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UITableViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UITableViewDelegate

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.401:                 ; @OBJC_CLASS_NAME_.401
	.asciz	"UIGestureRecognizerDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"gestureRecognizerShouldBegin:"

l_OBJC_METH_VAR_NAME_.403:              ; @OBJC_METH_VAR_NAME_.403
	.asciz	"gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.404:              ; @OBJC_METH_VAR_NAME_.404
	.asciz	"gestureRecognizer:shouldRequireFailureOfGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"gestureRecognizer:shouldReceiveTouch:"

l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"gestureRecognizer:shouldReceivePress:"

l_OBJC_METH_VAR_NAME_.408:              ; @OBJC_METH_VAR_NAME_.408
	.asciz	"gestureRecognizer:shouldReceiveEvent:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate:
	.long	24                              ; 0x18
	.long	7                               ; 0x7
	.quad	l_OBJC_METH_VAR_NAME_.402
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.403
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.404
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.405
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.406
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.407
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.408
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.409:              ; @OBJC_METH_VAR_TYPE_.409
	.asciz	"B24@0:8@\"UIGestureRecognizer\"16"

l_OBJC_METH_VAR_TYPE_.410:              ; @OBJC_METH_VAR_TYPE_.410
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIGestureRecognizer\"24"

l_OBJC_METH_VAR_TYPE_.411:              ; @OBJC_METH_VAR_TYPE_.411
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UITouch\"24"

l_OBJC_METH_VAR_TYPE_.412:              ; @OBJC_METH_VAR_TYPE_.412
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIPress\"24"

l_OBJC_METH_VAR_TYPE_.413:              ; @OBJC_METH_VAR_TYPE_.413
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIEvent\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.409
	.quad	l_OBJC_METH_VAR_TYPE_.410
	.quad	l_OBJC_METH_VAR_TYPE_.410
	.quad	l_OBJC_METH_VAR_TYPE_.410
	.quad	l_OBJC_METH_VAR_TYPE_.411
	.quad	l_OBJC_METH_VAR_TYPE_.412
	.quad	l_OBJC_METH_VAR_TYPE_.413

	.private_extern	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate ; @"_OBJC_PROTOCOL_$_UIGestureRecognizerDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.401
	.quad	__OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate:
	.quad	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_CLPanel"
__OBJC_CLASS_PROTOCOLS_$_CLPanel:
	.quad	3                               ; 0x3
	.quad	__OBJC_PROTOCOL_$_UITableViewDataSource
	.quad	__OBJC_PROTOCOL_$_UITableViewDelegate
	.quad	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_CLPanel"
__OBJC_METACLASS_RO_$_CLPanel:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	__OBJC_CLASS_PROTOCOLS_$_CLPanel
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_CLPanel       ; @"OBJC_METACLASS_$_CLPanel"
	.p2align	3, 0x0
_OBJC_METACLASS_$_CLPanel:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_CLPanel@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.414:              ; @OBJC_LAYOUT_BITMAP_.414
	.asciz	"\001"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.415:              ; @OBJC_METH_VAR_TYPE_.415
	.asciz	"@48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.416:              ; @OBJC_METH_VAR_NAME_.416
	.asciz	"cl_keyboard:"

l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"cl_swiped:"

l_OBJC_METH_VAR_NAME_.418:              ; @OBJC_METH_VAR_NAME_.418
	.asciz	".cxx_destruct"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.419:              ; @OBJC_METH_VAR_TYPE_.419
	.asciz	"v16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_CLPanel"
__OBJC_$_INSTANCE_METHODS_CLPanel:
	.long	24                              ; 0x18
	.long	15                              ; 0xf
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_.415
	.quad	"-[CLPanel initWithFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.33
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	"-[CLPanel cl_close:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.402
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[CLPanel gestureRecognizerShouldBegin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.406
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	"-[CLPanel gestureRecognizer:shouldReceiveTouch:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.416
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	"-[CLPanel cl_keyboard:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.417
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	"-[CLPanel cl_swiped:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.263
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	"-[CLPanel numberOfSectionsInTableView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.259
	.quad	l_OBJC_METH_VAR_TYPE_.260
	.quad	"-[CLPanel tableView:numberOfRowsInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	"-[CLPanel tableView:titleForHeaderInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.261
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	"-[CLPanel tableView:cellForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.341
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	"-[CLPanel tableView:didSelectRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	"-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.49
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	"-[CLPanel table]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.47
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	"-[CLPanel setTable:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.418
	.quad	l_OBJC_METH_VAR_TYPE_.419
	.quad	"-[CLPanel .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.420:              ; @OBJC_METH_VAR_NAME_.420
	.asciz	"_table"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.421:              ; @OBJC_METH_VAR_TYPE_.421
	.asciz	"@\"UITableView\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_CLPanel"
__OBJC_$_INSTANCE_VARIABLES_CLPanel:
	.long	32                              ; 0x20
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_CLPanel._table
	.quad	l_OBJC_METH_VAR_NAME_.420
	.quad	l_OBJC_METH_VAR_TYPE_.421
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.422:             ; @OBJC_PROP_NAME_ATTR_.422
	.asciz	"table"

l_OBJC_PROP_NAME_ATTR_.423:             ; @OBJC_PROP_NAME_ATTR_.423
	.asciz	"T@\"UITableView\",&,N,V_table"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_CLPanel"
__OBJC_$_PROP_LIST_CLPanel:
	.long	16                              ; 0x10
	.long	5                               ; 0x5
	.quad	l_OBJC_PROP_NAME_ATTR_.422
	.quad	l_OBJC_PROP_NAME_ATTR_.423
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.250
	.quad	l_OBJC_PROP_NAME_ATTR_.251
	.quad	l_OBJC_PROP_NAME_ATTR_.252
	.quad	l_OBJC_PROP_NAME_ATTR_.253
	.quad	l_OBJC_PROP_NAME_ATTR_.254
	.quad	l_OBJC_PROP_NAME_ATTR_.255
	.quad	l_OBJC_PROP_NAME_ATTR_.256

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_CLPanel"
__OBJC_CLASS_RO_$_CLPanel:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	16                              ; 0x10
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_.414
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_CLPanel@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_CLPanel
	.quad	__OBJC_$_INSTANCE_VARIABLES_CLPanel
	.quad	0
	.quad	__OBJC_$_PROP_LIST_CLPanel

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.424"
_OBJC_CLASSLIST_REFERENCES_$_.424:
	.quad	_OBJC_CLASS_$_NSCache

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"setCountLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__cstring,cstring_literals
l_.str.427:                             ; @.str.427
	.asciz	"SBAlertItemsController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"activateAlertItem:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.429
_OBJC_SELECTOR_REFERENCES_.429:
	.quad	l_OBJC_METH_VAR_NAME_.428

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$,8,3 ; @"_logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.430:                             ; @.str.430
	.asciz	"B12@?0B8"

	.private_extern	"___block_descriptor_32_e8_B12?0B8l" ; @"__block_descriptor_32_e8_B12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_B12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_B12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_B12?0B8l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.430
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_157f0f92_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_B12?0B8l"

	.section	__DATA,__data
_clEnabled:                             ; @clEnabled
	.byte	1                               ; 0x1

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.185
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.432
___block_literal_global.432:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_157f0f92_block_invoke_3@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

.zerofill __DATA,__bss,_clHistoryQueue,8,3 ; @clHistoryQueue
.zerofill __DATA,__bss,_clHistoryLock,8,3 ; @clHistoryLock
.zerofill __DATA,__bss,_clHistoryPending,8,3 ; @clHistoryPending
.zerofill __DATA,__bss,_clQueue,8,3     ; @clQueue
.zerofill __DATA,__bss,_clWindow,8,3    ; @clWindow
.zerofill __DATA,__bss,_clPanel,8,3     ; @clPanel
	.private_extern	"___block_descriptor_72_e8_32s_e5_v8?0l" ; @"__block_descriptor_72_e8_32s_e5_v8\01?0l"
	.globl	"___block_descriptor_72_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_72_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_72_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	72                              ; 0x48
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.185
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.434:              ; @OBJC_METH_VAR_NAME_.434
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.435
_OBJC_SELECTOR_REFERENCES_.435:
	.quad	l_OBJC_METH_VAR_NAME_.434

	.section	__TEXT,__cstring,cstring_literals
l_.str.436:                             ; @.str.436
	.asciz	"v12@?0B8"

	.private_extern	"___block_descriptor_40_e8_32s_e8_v12?0B8l" ; @"__block_descriptor_40_e8_32s_e8_v12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e8_v12?0B8l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.436
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.439:              ; @OBJC_METH_VAR_NAME_.439
	.asciz	"animateWithDuration:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.440
_OBJC_SELECTOR_REFERENCES_.440:
	.quad	l_OBJC_METH_VAR_NAME_.439

.zerofill __DATA,__bss,_clScreen.0,8,3  ; @clScreen.0
.zerofill __DATA,__bss,_clScreen.1,8,3  ; @clScreen.1
.zerofill __DATA,__bss,_clTurned,8,3    ; @clTurned
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.441:              ; @OBJC_METH_VAR_NAME_.441
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.442
_OBJC_SELECTOR_REFERENCES_.442:
	.quad	l_OBJC_METH_VAR_NAME_.441

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @clSwipeIsUp.up
_clSwipeIsUp.up:
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	3                               ; 0x3
	.long	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.443"
_OBJC_CLASSLIST_REFERENCES_$_.443:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.444:              ; @OBJC_METH_VAR_NAME_.444
	.asciz	"screens"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.445
_OBJC_SELECTOR_REFERENCES_.445:
	.quad	l_OBJC_METH_VAR_NAME_.444

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.446:              ; @OBJC_METH_VAR_NAME_.446
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.447
_OBJC_SELECTOR_REFERENCES_.447:
	.quad	l_OBJC_METH_VAR_NAME_.446

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.454"
_OBJC_CLASSLIST_REFERENCES_$_.454:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.457:              ; @OBJC_METH_VAR_NAME_.457
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.458
_OBJC_SELECTOR_REFERENCES_.458:
	.quad	l_OBJC_METH_VAR_NAME_.457

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.459:              ; @OBJC_METH_VAR_NAME_.459
	.asciz	"setTag:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.460
_OBJC_SELECTOR_REFERENCES_.460:
	.quad	l_OBJC_METH_VAR_NAME_.459

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.461:              ; @OBJC_METH_VAR_NAME_.461
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.462
_OBJC_SELECTOR_REFERENCES_.462:
	.quad	l_OBJC_METH_VAR_NAME_.461

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.463"
_OBJC_CLASSLIST_REFERENCES_$_.463:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

.zerofill __DATA,__bss,_clTurn,4,2      ; @clTurn
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"[ClipLog] panel: screen %.0fx%.0f, orientation %ld, window %.0f,%.0f %.0fx%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.473"
_OBJC_CLASSLIST_REFERENCES_$_.473:
	.quad	_OBJC_CLASS_$_UIPasteboard

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"generalPasteboard"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"changeCount"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @clSeen
_clSeen:
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"cancelAllOperations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.480:              ; @OBJC_METH_VAR_NAME_.480
	.asciz	"pasteboardTypes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.481
_OBJC_SELECTOR_REFERENCES_.481:
	.quad	l_OBJC_METH_VAR_NAME_.480

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.482:              ; @OBJC_METH_VAR_NAME_.482
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.483
_OBJC_SELECTOR_REFERENCES_.483:
	.quad	l_OBJC_METH_VAR_NAME_.482

	.section	__TEXT,__cstring,cstring_literals
l_.str.485:                             ; @.str.485
	.asciz	"ConcealedType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.487:              ; @OBJC_METH_VAR_NAME_.487
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.488
_OBJC_SELECTOR_REFERENCES_.488:
	.quad	l_OBJC_METH_VAR_NAME_.487

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"TransientType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"images"

l_.str.494:                             ; @.str.494
	.asciz	"[ClipLog] pasteboard: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.495
l__unnamed_cfstring_.495:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.494
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.497:                             ; @.str.497
	.asciz	"com.compuserve.gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.498
l__unnamed_cfstring_.498:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.497
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.500:                             ; @.str.500
	.asciz	"gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.501
l__unnamed_cfstring_.501:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.500
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.498
	.quad	l__unnamed_cfstring_.501

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.503:                             ; @.str.503
	.asciz	"public.png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.506:                             ; @.str.506
	.asciz	"png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.507
l__unnamed_cfstring_.507:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.506
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.509
__unnamed_array_storage.509:
	.quad	l__unnamed_cfstring_.504
	.quad	l__unnamed_cfstring_.507

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.510
l__unnamed_nsarray_.510:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.509

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	"public.jpeg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.515:                             ; @.str.515
	.asciz	"jpg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.518
__unnamed_array_storage.518:
	.quad	l__unnamed_cfstring_.513
	.quad	l__unnamed_cfstring_.516

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.519
l__unnamed_nsarray_.519:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.518

	.section	__TEXT,__cstring,cstring_literals
l_.str.521:                             ; @.str.521
	.asciz	"public.heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.522
l__unnamed_cfstring_.522:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.521
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.524:                             ; @.str.524
	.asciz	"heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.525
l__unnamed_cfstring_.525:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.524
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.527
__unnamed_array_storage.527:
	.quad	l__unnamed_cfstring_.522
	.quad	l__unnamed_cfstring_.525

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.528
l__unnamed_nsarray_.528:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.527

	.section	__TEXT,__cstring,cstring_literals
l_.str.530:                             ; @.str.530
	.asciz	"org.webmproject.webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.531
l__unnamed_cfstring_.531:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.530
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.533:                             ; @.str.533
	.asciz	"webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.534
l__unnamed_cfstring_.534:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.533
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.536
__unnamed_array_storage.536:
	.quad	l__unnamed_cfstring_.531
	.quad	l__unnamed_cfstring_.534

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.537
l__unnamed_nsarray_.537:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.536

	.section	__TEXT,__cstring,cstring_literals
l_.str.539:                             ; @.str.539
	.asciz	"public.tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.540
l__unnamed_cfstring_.540:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.539
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.542:                             ; @.str.542
	.asciz	"tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.543
l__unnamed_cfstring_.543:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.542
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.545
__unnamed_array_storage.545:
	.quad	l__unnamed_cfstring_.540
	.quad	l__unnamed_cfstring_.543

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.546
l__unnamed_nsarray_.546:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.545

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.548
__unnamed_array_storage.548:
	.quad	l__unnamed_nsarray_
	.quad	l__unnamed_nsarray_.510
	.quad	l__unnamed_nsarray_.519
	.quad	l__unnamed_nsarray_.528
	.quad	l__unnamed_nsarray_.537
	.quad	l__unnamed_nsarray_.546

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.549
l__unnamed_nsarray_.549:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	6                               ; 0x6
	.quad	__unnamed_array_storage.548

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.550:              ; @OBJC_METH_VAR_NAME_.550
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.551
_OBJC_SELECTOR_REFERENCES_.551:
	.quad	l_OBJC_METH_VAR_NAME_.550

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"dataForPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"[ClipLog] image left out (%llu bytes)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.556
l__unnamed_cfstring_.556:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.555
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.558:                             ; @.str.558
	.asciz	"%.0f.%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.559
l__unnamed_cfstring_.559:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.558
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.560:              ; @OBJC_METH_VAR_NAME_.560
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.561
_OBJC_SELECTOR_REFERENCES_.561:
	.quad	l_OBJC_METH_VAR_NAME_.560

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.562:              ; @OBJC_METH_VAR_NAME_.562
	.asciz	"stringByAppendingPathComponent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.563
_OBJC_SELECTOR_REFERENCES_.563:
	.quad	l_OBJC_METH_VAR_NAME_.562

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.564:              ; @OBJC_METH_VAR_NAME_.564
	.asciz	"writeToFile:atomically:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.565
_OBJC_SELECTOR_REFERENCES_.565:
	.quad	l_OBJC_METH_VAR_NAME_.564

	.section	__TEXT,__cstring,cstring_literals
l_.str.567:                             ; @.str.567
	.asciz	"[ClipLog] no image data"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.568
l__unnamed_cfstring_.568:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.567
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"fileSystemRepresentation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"type"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.575:                             ; @.str.575
	.asciz	"hash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.576
l__unnamed_cfstring_.576:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.575
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.577"
_OBJC_CLASSLIST_REFERENCES_$_.577:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.578:              ; @OBJC_METH_VAR_NAME_.578
	.asciz	"numberWithUnsignedLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.579
_OBJC_SELECTOR_REFERENCES_.579:
	.quad	l_OBJC_METH_VAR_NAME_.578

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.580"
_OBJC_CLASSLIST_REFERENCES_$_.580:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.583:              ; @OBJC_METH_VAR_NAME_.583
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.584
_OBJC_SELECTOR_REFERENCES_.584:
	.quad	l_OBJC_METH_VAR_NAME_.583

	.section	__TEXT,__cstring,cstring_literals
l_.str.586:                             ; @.str.586
	.asciz	"[ClipLog] image, %llu KB"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.587
l__unnamed_cfstring_.587:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.586
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.588:                             ; @.str.588
	.asciz	"v16@?0@8"

	.private_extern	"___block_descriptor_40_e8_32s_e8_v16?08l" ; @"__block_descriptor_40_e8_32s_e8_v16\01?0\018l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e8_v16?08l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e8_v16?08l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e8_v16?08l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.588
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"NSOperationQueue"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.592:              ; @OBJC_METH_VAR_NAME_.592
	.asciz	"setMaxConcurrentOperationCount:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.593
_OBJC_SELECTOR_REFERENCES_.593:
	.quad	l_OBJC_METH_VAR_NAME_.592

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.594:              ; @OBJC_METH_VAR_NAME_.594
	.asciz	"operationCount"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.595
_OBJC_SELECTOR_REFERENCES_.595:
	.quad	l_OBJC_METH_VAR_NAME_.594

	.private_extern	"___block_descriptor_84_e8_32s40s48bs_e5_v8?0l" ; @"__block_descriptor_84_e8_32s40s48bs_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_84_e8_32s40s48bs_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_84_e8_32s40s48bs_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_84_e8_32s40s48bs_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	84                              ; 0x54
	.quad	___copy_helper_block_e8_32s40s48b@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	l_.str.185
	.quad	768                             ; 0x300

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"[ClipLog] the clipboard read queue is busy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.599:                             ; @.str.599
	.asciz	"NSInvocationOperation"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.600:              ; @OBJC_METH_VAR_NAME_.600
	.asciz	"initWithTarget:selector:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.601
_OBJC_SELECTOR_REFERENCES_.601:
	.quad	l_OBJC_METH_VAR_NAME_.600

.zerofill __DATA,__bss,_clAsked,8,3     ; @clAsked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.602:              ; @OBJC_METH_VAR_NAME_.602
	.asciz	"addOperation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.603
_OBJC_SELECTOR_REFERENCES_.603:
	.quad	l_OBJC_METH_VAR_NAME_.602

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.604:              ; @OBJC_METH_VAR_NAME_.604
	.asciz	"cancel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.605
_OBJC_SELECTOR_REFERENCES_.605:
	.quad	l_OBJC_METH_VAR_NAME_.604

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.606:              ; @OBJC_METH_VAR_NAME_.606
	.asciz	"isFinished"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.607
_OBJC_SELECTOR_REFERENCES_.607:
	.quad	l_OBJC_METH_VAR_NAME_.606

	.section	__TEXT,__cstring,cstring_literals
l_.str.609:                             ; @.str.609
	.asciz	"[ClipLog] the app that copied did not hand it over"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.610
l__unnamed_cfstring_.610:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.609
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.611:              ; @OBJC_METH_VAR_NAME_.611
	.asciz	"result"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.612
_OBJC_SELECTOR_REFERENCES_.612:
	.quad	l_OBJC_METH_VAR_NAME_.611

	.private_extern	"___block_descriptor_68_e8_32s40bs_e5_v8?0l" ; @"__block_descriptor_68_e8_32s40bs_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_68_e8_32s40bs_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_68_e8_32s40bs_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_68_e8_32s40bs_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	68                              ; 0x44
	.quad	___copy_helper_block_e8_32s40b@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.185
	.quad	512                             ; 0x200

.zerofill __DATA,__bss,_clFolder.f,8,3  ; @clFolder.f
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.614:              ; @OBJC_METH_VAR_NAME_.614
	.asciz	"firstObject"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.615
_OBJC_SELECTOR_REFERENCES_.615:
	.quad	l_OBJC_METH_VAR_NAME_.614

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.616"
_OBJC_CLASSLIST_REFERENCES_$_.616:
	.quad	_OBJC_CLASS_$_NSData

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.617:              ; @OBJC_METH_VAR_NAME_.617
	.asciz	"dataWithContentsOfFile:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.618
_OBJC_SELECTOR_REFERENCES_.618:
	.quad	l_OBJC_METH_VAR_NAME_.617

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.619:              ; @OBJC_METH_VAR_NAME_.619
	.asciz	"bytes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.620
_OBJC_SELECTOR_REFERENCES_.620:
	.quad	l_OBJC_METH_VAR_NAME_.619

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.621"
_OBJC_CLASSLIST_REFERENCES_$_.621:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.622:              ; @OBJC_METH_VAR_NAME_.622
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.623
_OBJC_SELECTOR_REFERENCES_.623:
	.quad	l_OBJC_METH_VAR_NAME_.622

	.section	__TEXT,__cstring,cstring_literals
l_.str.625:                             ; @.str.625
	.asciz	"%02x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.626
l__unnamed_cfstring_.626:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.625
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.627:              ; @OBJC_METH_VAR_NAME_.627
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.628
_OBJC_SELECTOR_REFERENCES_.628:
	.quad	l_OBJC_METH_VAR_NAME_.627

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.629
_OBJC_SELECTOR_REFERENCES_.629:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.630:              ; @OBJC_METH_VAR_NAME_.630
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.631
_OBJC_SELECTOR_REFERENCES_.631:
	.quad	l_OBJC_METH_VAR_NAME_.630

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.632:              ; @OBJC_METH_VAR_NAME_.632
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.633
_OBJC_SELECTOR_REFERENCES_.633:
	.quad	l_OBJC_METH_VAR_NAME_.632

	.section	__TEXT,__cstring,cstring_literals
l_.str.634:                             ; @.str.634
	.asciz	"items"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.635:              ; @OBJC_METH_VAR_NAME_.635
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.636
_OBJC_SELECTOR_REFERENCES_.636:
	.quad	l_OBJC_METH_VAR_NAME_.635

	.private_extern	"___block_descriptor_32_e8_v16?08l" ; @"__block_descriptor_32_e8_v16\01?0\018l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_v16?08l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_v16?08l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_v16?08l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.588
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.638
___block_literal_global.638:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___clTakeText_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_v16?08l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.639:              ; @OBJC_METH_VAR_NAME_.639
	.asciz	"windowSceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.640
_OBJC_SELECTOR_REFERENCES_.640:
	.quad	l_OBJC_METH_VAR_NAME_.639

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.641:              ; @OBJC_METH_VAR_NAME_.641
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.642
_OBJC_SELECTOR_REFERENCES_.642:
	.quad	l_OBJC_METH_VAR_NAME_.641

	.section	__TEXT,__cstring,cstring_literals
l_.str.643:                             ; @.str.643
	.asciz	"SBRootFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.644:              ; @OBJC_METH_VAR_NAME_.644
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.645
_OBJC_SELECTOR_REFERENCES_.645:
	.quad	l_OBJC_METH_VAR_NAME_.644

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.646:              ; @OBJC_METH_VAR_NAME_.646
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.647
_OBJC_SELECTOR_REFERENCES_.647:
	.quad	l_OBJC_METH_VAR_NAME_.646

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.648:              ; @OBJC_METH_VAR_NAME_.648
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.649
_OBJC_SELECTOR_REFERENCES_.649:
	.quad	l_OBJC_METH_VAR_NAME_.648

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.650:              ; @OBJC_METH_VAR_NAME_.650
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.651
_OBJC_SELECTOR_REFERENCES_.651:
	.quad	l_OBJC_METH_VAR_NAME_.650

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.652:              ; @OBJC_METH_VAR_NAME_.652
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.653
_OBJC_SELECTOR_REFERENCES_.653:
	.quad	l_OBJC_METH_VAR_NAME_.652

	.section	__TEXT,__cstring,cstring_literals
l_.str.655:                             ; @.str.655
	.asciz	"[ClipLog] turn: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.656
l__unnamed_cfstring_.656:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.655
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.657:              ; @OBJC_LAYOUT_BITMAP_.657
	.space	1

	.private_extern	"___block_descriptor_36_e5_v8?0l" ; @"__block_descriptor_36_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_36_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_36_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_36_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	36                              ; 0x24
	.quad	l_.str.185
	.quad	l_OBJC_LAYOUT_BITMAP_.657

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.658:              ; @OBJC_METH_VAR_NAME_.658
	.asciz	"row"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.659
_OBJC_SELECTOR_REFERENCES_.659:
	.quad	l_OBJC_METH_VAR_NAME_.658

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.660:              ; @OBJC_METH_VAR_NAME_.660
	.asciz	"lastPathComponent"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.661
_OBJC_SELECTOR_REFERENCES_.661:
	.quad	l_OBJC_METH_VAR_NAME_.660

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.662"
_OBJC_CLASSLIST_REFERENCES_$_.662:
	.quad	_OBJC_CLASS_$_NSURL

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.663:              ; @OBJC_METH_VAR_NAME_.663
	.asciz	"fileURLWithPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.664
_OBJC_SELECTOR_REFERENCES_.664:
	.quad	l_OBJC_METH_VAR_NAME_.663

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.665"
_OBJC_CLASSLIST_REFERENCES_$_.665:
	.quad	_OBJC_CLASS_$_NSItemProvider

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.666:              ; @OBJC_METH_VAR_NAME_.666
	.asciz	"initWithContentsOfURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.667
_OBJC_SELECTOR_REFERENCES_.667:
	.quad	l_OBJC_METH_VAR_NAME_.666

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.668:              ; @OBJC_METH_VAR_NAME_.668
	.asciz	"dataWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.669
_OBJC_SELECTOR_REFERENCES_.669:
	.quad	l_OBJC_METH_VAR_NAME_.668

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.670:              ; @OBJC_METH_VAR_NAME_.670
	.asciz	"setData:forPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.671
_OBJC_SELECTOR_REFERENCES_.671:
	.quad	l_OBJC_METH_VAR_NAME_.670

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.672:              ; @OBJC_METH_VAR_NAME_.672
	.asciz	"setItemProviders:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.673
_OBJC_SELECTOR_REFERENCES_.673:
	.quad	l_OBJC_METH_VAR_NAME_.672

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.674:              ; @OBJC_METH_VAR_NAME_.674
	.asciz	"setString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.675
_OBJC_SELECTOR_REFERENCES_.675:
	.quad	l_OBJC_METH_VAR_NAME_.674

	.section	__TEXT,__cstring,cstring_literals
l_.str.677:                             ; @.str.677
	.asciz	"[ClipLog] %@ is on the pasteboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.678
l__unnamed_cfstring_.678:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.677
	.quad	33                              ; 0x21

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @clPaste.keys
_clPaste.keys:
	.long	227                             ; 0xe3
	.long	1                               ; 0x1
	.long	25                              ; 0x19
	.long	1                               ; 0x1
	.long	25                              ; 0x19
	.long	0                               ; 0x0
	.long	227                             ; 0xe3
	.long	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.679:              ; @OBJC_LAYOUT_BITMAP_.679
	.space	1

	.private_extern	"___block_descriptor_44_e5_v8?0l" ; @"__block_descriptor_44_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	l_.str.185
	.quad	l_OBJC_LAYOUT_BITMAP_.679

.zerofill __DATA,__bss,_clKey.client,8,3 ; @clKey.client
	.section	__TEXT,__cstring,cstring_literals
l_.str.680:                             ; @.str.680
	.asciz	"IOHIDEventSystemClientCreate"

l_.str.681:                             ; @.str.681
	.asciz	"IOHIDEventCreateKeyboardEvent"

l_.str.682:                             ; @.str.682
	.asciz	"mach_absolute_time"

l_.str.684:                             ; @.str.684
	.asciz	"[ClipLog] no key event"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.686:                             ; @.str.686
	.asciz	"IOHIDEventSetSenderID"

l_.str.687:                             ; @.str.687
	.asciz	"IOHIDEventSystemClientDispatchEvent"

l_.str.688:                             ; @.str.688
	.asciz	"CFRelease"

.zerofill __DATA,__bss,_clCommandDown,1,0 ; @clCommandDown
.zerofill __DATA,__bss,_clVDown,1,0     ; @clVDown
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.689"
_OBJC_CLASSLIST_REFERENCES_$_.689:
	.quad	_OBJC_CLASS_$_NSPropertyListSerialization

	.section	__TEXT,__cstring,cstring_literals
l_.str.691:                             ; @.str.691
	.asciz	"recents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.692
l__unnamed_cfstring_.692:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.691
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.694:                             ; @.str.694
	.asciz	"favorites"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.695
l__unnamed_cfstring_.695:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.694
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.696:              ; @OBJC_METH_VAR_NAME_.696
	.asciz	"dataWithPropertyList:format:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.697
_OBJC_SELECTOR_REFERENCES_.697:
	.quad	l_OBJC_METH_VAR_NAME_.696

.zerofill __DATA,__bss,_clSave.once,8,3 ; @clSave.once
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.699
___block_literal_global.699:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___clSave_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.700"
_OBJC_CLASSLIST_REFERENCES_$_.700:
	.quad	_OBJC_CLASS_$_NSObject

	.section	__TEXT,__cstring,cstring_literals
l_.str.701:                             ; @.str.701
	.asciz	"cliplog.history"

l_.str.703:                             ; @.str.703
	.asciz	"data"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.704
l__unnamed_cfstring_.704:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.703
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.706:                             ; @.str.706
	.asciz	"path"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.707
l__unnamed_cfstring_.707:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.706
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.709:                             ; @.str.709
	.asciz	"history.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.710
l__unnamed_cfstring_.710:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.709
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_clHistoryWriting,1,0 ; @clHistoryWriting
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.711:              ; @OBJC_METH_VAR_NAME_.711
	.asciz	"writeToFile:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.712
_OBJC_SELECTOR_REFERENCES_.712:
	.quad	l_OBJC_METH_VAR_NAME_.711

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.714
_OBJC_SELECTOR_REFERENCES_.714:
	.quad	l_OBJC_METH_VAR_NAME_.713

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.715"
_OBJC_CLASSLIST_REFERENCES_$_.715:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.716:              ; @OBJC_METH_VAR_NAME_.716
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.717
_OBJC_SELECTOR_REFERENCES_.717:
	.quad	l_OBJC_METH_VAR_NAME_.716

	.section	__TEXT,__cstring,cstring_literals
l_.str.718:                             ; @.str.718
	.asciz	"allow"

l_.str.719:                             ; @.str.719
	.asciz	"SBUserNotificationAlert"

l_.str.721:                             ; @.str.721
	.asciz	"alertSource"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.722
l__unnamed_cfstring_.722:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.721
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.723:              ; @OBJC_METH_VAR_NAME_.723
	.asciz	"valueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.724
_OBJC_SELECTOR_REFERENCES_.724:
	.quad	l_OBJC_METH_VAR_NAME_.723

	.section	__TEXT,__cstring,cstring_literals
l_.str.726:                             ; @.str.726
	.asciz	"pasted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.727
l__unnamed_cfstring_.727:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.726
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.729:                             ; @.str.729
	.asciz	"[ClipLog] question: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.730
l__unnamed_cfstring_.730:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.729
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.731:              ; @OBJC_METH_VAR_NAME_.731
	.asciz	"_sendResponseAndCleanUp:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.732
_OBJC_SELECTOR_REFERENCES_.732:
	.quad	l_OBJC_METH_VAR_NAME_.731

	.section	__TEXT,__cstring,cstring_literals
l_.str.734:                             ; @.str.734
	.asciz	"[ClipLog] the paste was %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.735
l__unnamed_cfstring_.735:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.734
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.737:                             ; @.str.737
	.asciz	"allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.738
l__unnamed_cfstring_.738:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.737
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.740:                             ; @.str.740
	.asciz	"not allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.741
l__unnamed_cfstring_.741:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.740
	.quad	11                              ; 0xb

	.private_extern	"___block_descriptor_44_e8_32s_e5_v8?0l" ; @"__block_descriptor_44_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.185
	.quad	256                             ; 0x100

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @clPasteToken
_clPasteToken:
	.long	4294967295                      ; 0xffffffff

	.p2align	2, 0x0                          ; @clToggleToken
_clToggleToken:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.744:              ; @OBJC_METH_VAR_NAME_.744
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.745
_OBJC_SELECTOR_REFERENCES_.745:
	.quad	l_OBJC_METH_VAR_NAME_.744

	.section	__TEXT,__cstring,cstring_literals
l_.str.746:                             ; @.str.746
	.asciz	"com.apple.pasteboard.notify.changed"

l_.str.747:                             ; @.str.747
	.asciz	"late"

l_.str.748:                             ; @.str.748
	.asciz	"v12@?0i8"

l_OBJC_LAYOUT_BITMAP_.749:              ; @OBJC_LAYOUT_BITMAP_.749
	.space	1

	.private_extern	"___block_descriptor_40_e8_v12?0i8l" ; @"__block_descriptor_40_e8_v12\01?0i8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_v12?0i8l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_v12?0i8l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_v12?0i8l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	l_.str.748
	.quad	l_OBJC_LAYOUT_BITMAP_.749

	.section	__TEXT,__cstring,cstring_literals
l_.str.750:                             ; @.str.750
	.asciz	"com.34306.cliplog.toggle"

	.section	__TEXT,__const
	.p2align	3, 0x0                          ; @clLookAgain.after
_clLookAgain.after:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
	.quad	0x4000000000000000              ; double 2

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.751:              ; @OBJC_LAYOUT_BITMAP_.751
	.space	1

	.private_extern	"___block_descriptor_52_e5_v8?0l" ; @"__block_descriptor_52_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_52_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_52_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_52_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	52                              ; 0x34
	.quad	l_.str.185
	.quad	l_OBJC_LAYOUT_BITMAP_.751

	.section	__TEXT,__cstring,cstring_literals
l_.str.752:                             ; @.str.752
	.asciz	"open"

l_.str.754:                             ; @.str.754
	.asciz	"[ClipLog] no panel yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.755
l__unnamed_cfstring_.755:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.754
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.756:                             ; @.str.756
	.asciz	"_UISystemGestureManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.757:              ; @OBJC_METH_VAR_NAME_.757
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.758
_OBJC_SELECTOR_REFERENCES_.758:
	.quad	l_OBJC_METH_VAR_NAME_.757

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.759
_OBJC_SELECTOR_REFERENCES_.759:
	.quad	l_OBJC_METH_VAR_NAME_.416

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.760:              ; @OBJC_METH_VAR_NAME_.760
	.asciz	"setDelaysTouchesEnded:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.761
_OBJC_SELECTOR_REFERENCES_.761:
	.quad	l_OBJC_METH_VAR_NAME_.760

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.762:              ; @OBJC_METH_VAR_NAME_.762
	.asciz	"addGestureRecognizer:toDisplayWithIdentity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.763
_OBJC_SELECTOR_REFERENCES_.763:
	.quad	l_OBJC_METH_VAR_NAME_.762

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.764:              ; @OBJC_METH_VAR_NAME_.764
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.765
_OBJC_SELECTOR_REFERENCES_.765:
	.quad	l_OBJC_METH_VAR_NAME_.764

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.766:              ; @OBJC_METH_VAR_NAME_.766
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.767
_OBJC_SELECTOR_REFERENCES_.767:
	.quad	l_OBJC_METH_VAR_NAME_.766

	.section	__TEXT,__cstring,cstring_literals
l_.str.769:                             ; @.str.769
	.asciz	"minimumPrimaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.770
l__unnamed_cfstring_.770:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.769
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.771:              ; @OBJC_METH_VAR_NAME_.771
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.772
_OBJC_SELECTOR_REFERENCES_.772:
	.quad	l_OBJC_METH_VAR_NAME_.771

	.section	__TEXT,__cstring,cstring_literals
l_.str.774:                             ; @.str.774
	.asciz	"maximumSecondaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.775
l__unnamed_cfstring_.775:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.774
	.quad	24                              ; 0x18

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x3fe999999999999a              ; double 0.80000000000000004

	.section	__TEXT,__cstring,cstring_literals
l_.str.777:                             ; @.str.777
	.asciz	"maximumDuration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.778
l__unnamed_cfstring_.778:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.777
	.quad	15                              ; 0xf

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_157f0f92
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_UITableViewDataSource
	.no_dead_strip	__OBJC_PROTOCOL_$_UITableViewDelegate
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
	.asciz	"ClipLog"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"CLPanel"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_CLPanel
.subsections_via_symbols
