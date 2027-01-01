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
	adrp	x16, ___clClose_block_invoke.430@PAGE
	add	x16, x16, ___clClose_block_invoke.430@PAGEOFF
	pacia	x16, x8
Lloh84:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh85:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x0, [sp, #32]
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.437@PAGE
Lloh87:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.437@PAGEOFF]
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
	sub	sp, sp, #144
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	.cfi_offset b12, -120
	.cfi_offset b13, -128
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
	mov	w24, #1                         ; =0x1
	b	LBB3_41
LBB3_3:
Ltmp3:
	bl	_clOrientation
Ltmp4:
; %bb.4:
	mov	w24, #0                         ; =0x0
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB3_41
; %bb.5:
	adrp	x25, _clSwipeMode@PAGE
	ldr	w8, [x25, _clSwipeMode@PAGEOFF]
	cmp	w8, #3
	b.eq	LBB3_41
; %bb.6:
	mov	x22, x0
	and	w8, w20, #0x3
Lloh92:
	adrp	x9, _clSwipeIsUp.up@PAGE
Lloh93:
	add	x9, x9, _clSwipeIsUp.up@PAGEOFF
	ldr	w9, [x9, x0, lsl #2]
	cmp	w8, w9
	b.ne	LBB3_40
; %bb.7:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp6:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp7:
; %bb.8:
	mov	x21, x0
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp8:
	bl	_objc_msgSend
Ltmp9:
; %bb.9:
	lsr	x2, x20, #2
	cmp	x2, x0
	b.hs	LBB3_11
; %bb.10:
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
Ltmp12:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp13:
	b	LBB3_12
LBB3_11:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp10:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp11:
LBB3_12:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp15:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp16:
; %bb.13:
	mov	x21, x0
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp18:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp19:
; %bb.14:
	mov.16b	v9, v0
	mov.16b	v8, v1
	ldr	w8, [x25, _clSwipeMode@PAGEOFF]
	cbz	w8, LBB3_20
; %bb.15:
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh107:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	mov	x0, x21
	bl	_objc_retain
	mov	x24, x0
Ltmp20:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp21:
; %bb.16:
	mov	x23, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
Ltmp22:
	bl	_objc_msgSend
Ltmp23:
; %bb.17:
	mov.16b	v12, v0
	mov.16b	v13, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp24:
	mov	x0, x24
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x23
	bl	_objc_msgSend
Ltmp25:
; %bb.18:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x24
	bl	_objc_release
	fsub	d0, d8, d12
	fsub	d1, d9, d13
	fsub	d2, d11, d1
	fsub	d3, d10, d0
	cmp	x22, #2
	fcsel	d4, d1, d2, ne
	fcsel	d5, d0, d3, ne
	cmp	x22, #3
	fcsel	d3, d3, d4, eq
	fcsel	d4, d11, d10, eq
	fcsel	d6, d10, d11, eq
	fcsel	d5, d1, d5, eq
	cmp	x22, #4
	fcsel	d0, d0, d3, eq
	fcsel	d3, d11, d4, eq
	fcsel	d1, d10, d6, eq
	fcsel	d2, d2, d5, eq
	ldr	w8, [x25, _clSwipeMode@PAGEOFF]
	fsub	d3, d3, d2
	cmp	w8, #2
	fcsel	d2, d2, d3, eq
	fcmp	d2, #0.0
	mov	x8, #4631952216750555136        ; =0x4048000000000000
	fmov	d3, x8
	fccmp	d2, d3, #2, ge
	fmov	d2, #20.00000000
	fccmp	d0, d2, #8, ls
	b.ge	LBB3_28
; %bb.19:
	mov	w24, #0                         ; =0x0
	b	LBB3_29
LBB3_20:
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp27:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp28:
; %bb.21:
	mov	x22, x0
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp29:
	mov	x0, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x22
	bl	_objc_msgSend
Ltmp30:
; %bb.22:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x22
	bl	_objc_release
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp32:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.23:
	mov	x22, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp34:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp35:
; %bb.24:
	mov	x24, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp36:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp37:
; %bb.25:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Ltmp38:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp39:
; %bb.26:
	mov	x22, x0
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Ltmp40:
	mov	x0, x23
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x2, x22
	bl	_objc_msgSend
Ltmp41:
; %bb.27:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB3_29
LBB3_28:
	fcmp	d0, d1
	cset	w24, ls
LBB3_29:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB3_41
LBB3_30:
Ltmp31:
	b	LBB3_37
LBB3_31:
Ltmp17:
	b	LBB3_37
LBB3_32:
Ltmp42:
	b	LBB3_37
LBB3_33:
Ltmp26:
	b	LBB3_37
LBB3_34:
Ltmp14:
	b	LBB3_37
LBB3_35:
Ltmp5:
	b	LBB3_37
LBB3_36:
Ltmp2:
LBB3_37:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB3_43
; %bb.38:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp43:
	str	x0, [sp]
Lloh128:
	adrp	x0, l__unnamed_cfstring_.84@PAGE
Lloh129:
	add	x0, x0, l__unnamed_cfstring_.84@PAGEOFF
	bl	_rl_log
Ltmp44:
; %bb.39:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB3_40:
	mov	w24, #0                         ; =0x0
LBB3_41:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB3_42:
Ltmp45:
	mov	x20, x0
	bl	_objc_end_catch
LBB3_43:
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
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdrp	Lloh116, Lloh118
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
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
	.uleb128 Ltmp11-Ltmp6                   ;   Call between Ltmp6 and Ltmp11
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp11-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp15-Ltmp11                  ;   Call between Ltmp11 and Ltmp15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp19-Ltmp18                  ;   Call between Ltmp18 and Ltmp19
	.uleb128 Ltmp26-Lfunc_begin0            ;     jumps to Ltmp26
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp20-Ltmp19                  ;   Call between Ltmp19 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp25-Ltmp20                  ;   Call between Ltmp20 and Ltmp25
	.uleb128 Ltmp26-Lfunc_begin0            ;     jumps to Ltmp26
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp25-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp27-Ltmp25                  ;   Call between Ltmp25 and Ltmp27
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp27-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp30-Ltmp27                  ;   Call between Ltmp27 and Ltmp30
	.uleb128 Ltmp31-Lfunc_begin0            ;     jumps to Ltmp31
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp32-Ltmp30                  ;   Call between Ltmp30 and Ltmp32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp37-Ltmp32                  ;   Call between Ltmp32 and Ltmp37
	.uleb128 Ltmp42-Lfunc_begin0            ;     jumps to Ltmp42
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp38-Ltmp37                  ;   Call between Ltmp37 and Ltmp38
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp41-Ltmp38                  ;   Call between Ltmp38 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin0            ;     jumps to Ltmp42
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp41-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp43-Ltmp41                  ;   Call between Ltmp41 and Ltmp43
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Lfunc_end0-Ltmp44              ;   Call between Ltmp44 and Lfunc_end0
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
Ltmp523:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp523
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
Lloh130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh131:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp46:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp47:
; %bb.1:
	mov	x19, x0
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.439@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.439@PAGEOFF]
Ltmp48:
	bl	_objc_msgSend
Ltmp49:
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
Ltmp50:
	cmp	w1, #1
	b.ne	LBB4_6
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #1                         ; =0x1
	b	LBB4_3
LBB4_6:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh130, Lloh132
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdr	Lloh134, Lloh135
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
	.uleb128 Ltmp46-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp49-Ltmp46                  ;   Call between Ltmp46 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin1            ;     jumps to Ltmp50
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp49              ;   Call between Ltmp49 and Lfunc_end1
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
Ltmp524:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp524
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel cl_keyboard:]
"-[CLPanel cl_keyboard:]":              ; @"\01-[CLPanel cl_keyboard:]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	tbnz	w8, #0, LBB5_2
; %bb.1:
Ltmp51:
	bl	_clShow
Ltmp52:
LBB5_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp525
	brk	#0xc471
Ltmp525:
	b	_objc_release
LBB5_3:
Ltmp53:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB5_7
; %bb.4:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp54:
	str	x0, [sp]
Lloh136:
	adrp	x0, l__unnamed_cfstring_.87@PAGE
Lloh137:
	add	x0, x0, l__unnamed_cfstring_.87@PAGEOFF
	bl	_rl_log
Ltmp55:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB5_2
LBB5_6:
Ltmp56:
	mov	x20, x0
	bl	_objc_end_catch
LBB5_7:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh136, Lloh137
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp51-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp51
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp52-Ltmp51                  ;   Call between Ltmp51 and Ltmp52
	.uleb128 Ltmp53-Lfunc_begin2            ;     jumps to Ltmp53
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp52-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp54-Ltmp52                  ;   Call between Ltmp52 and Ltmp54
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp55-Ltmp54                  ;   Call between Ltmp54 and Ltmp55
	.uleb128 Ltmp56-Lfunc_begin2            ;     jumps to Ltmp56
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Lfunc_end2-Ltmp55              ;   Call between Ltmp55 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp526:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp526
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clShow
lCPI6_0:
	.quad	0x4091340000000000              ; double 1101
lCPI6_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI6_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI6_3:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI6_4:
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
	b.ne	LBB6_10
; %bb.1:
	adrp	x21, _clOpen@PAGE
	ldrb	w8, [x21, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB6_3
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
	tbz	x16, #62, Ltmp527
	brk	#0xc471
Ltmp527:
	b	_clClose
LBB6_3:
	bl	_clLook
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB6_9
; %bb.4:
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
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
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.432@PAGE
	cbnz	x0, LBB6_6
; %bb.5:
Lloh142:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.451@PAGE
Lloh143:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.451@PAGEOFF]
	bl	_objc_alloc
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x8, [x22, _clWindow@PAGEOFF]
	str	x0, [x22, _clWindow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
Lloh148:
	adrp	x8, lCPI6_0@PAGE
Lloh149:
	ldr	d0, [x8, lCPI6_0@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
	mov	w2, #19527                      ; =0x4c47
	movk	w2, #67, lsl #16
	bl	_objc_msgSend
Lloh152:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh153:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh163:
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
Lloh164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.460@PAGE
Lloh165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.460@PAGEOFF]
	bl	_objc_alloc
	ldr	d0, [x23, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d2, d0, d1
	ldr	d0, [x24, _clScreen.1@PAGEOFF]
Lloh166:
	adrp	x8, lCPI6_1@PAGE
Lloh167:
	ldr	d1, [x8, lCPI6_1@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d3, d0
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh169:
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
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
	ldr	x0, [x22, _clWindow@PAGEOFF]
LBB6_6:
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.462@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.462@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cmp	x20, x19
	b.eq	LBB6_8
; %bb.7:
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.464@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.464@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB6_8:
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_objc_msgSend
	bl	_clLayPanel
	ldr	x0, [x27, _clPanel@PAGEOFF]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh179:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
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
Lloh180:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
Lloh181:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	add	x8, sp, #64
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #64]
Lloh182:
	adrp	x9, lCPI6_2@PAGE
Lloh183:
	ldr	d0, [x9, lCPI6_2@PAGEOFF]
	str	d0, [sp, #72]
	add	x8, x8, #16
	adrp	x16, ___clShow_block_invoke@PAGE
	add	x16, x16, ___clShow_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh184:
	adrp	x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGE
Lloh185:
	add	x8, x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #80]
	str	x0, [sp, #96]
	stp	d8, d9, [sp, #104]
	stp	d10, d11, [sp, #120]
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.466@PAGE
Lloh187:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.466@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
Lloh188:
	adrp	x8, lCPI6_3@PAGE
Lloh189:
	ldr	d0, [x8, lCPI6_3@PAGEOFF]
Lloh190:
	adrp	x8, lCPI6_4@PAGE
Lloh191:
	ldr	d2, [x8, lCPI6_4@PAGEOFF]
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
Lloh192:
	adrp	x0, l__unnamed_cfstring_.469@PAGE
Lloh193:
	add	x0, x0, l__unnamed_cfstring_.469@PAGEOFF
	stp	d0, d1, [sp]
	bl	_rl_log
	ldr	x0, [sp, #96]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB6_9:
	mov	x0, x19
	bl	_objc_release
LBB6_10:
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
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdrp	Lloh166, Lloh168
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdrp	Lloh152, Lloh154
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpAdrp	Lloh146, Lloh148
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdrp	Lloh188, Lloh190
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh176, Lloh177
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel cl_swiped:]
"-[CLPanel cl_swiped:]":                ; @"\01-[CLPanel cl_swiped:]"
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
Ltmp57:
	bl	_clShow
Ltmp58:
LBB7_1:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp528
	brk	#0xc471
Ltmp528:
	b	_objc_release
LBB7_2:
Ltmp59:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB7_6
; %bb.3:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp60:
	str	x0, [sp]
Lloh194:
	adrp	x0, l__unnamed_cfstring_.90@PAGE
Lloh195:
	add	x0, x0, l__unnamed_cfstring_.90@PAGEOFF
	bl	_rl_log
Ltmp61:
; %bb.4:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_1
LBB7_5:
Ltmp62:
	mov	x20, x0
	bl	_objc_end_catch
LBB7_6:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh194, Lloh195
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
	.uleb128 Ltmp57-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp57
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin3            ;     jumps to Ltmp59
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp58-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp60-Ltmp58                  ;   Call between Ltmp58 and Ltmp60
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin3            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp61-Lfunc_begin3            ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp61              ;   Call between Ltmp61 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp529:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp529
Lttbase3:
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
Lloh196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh197:
	adrp	x9, _clKept@PAGE
Lloh198:
	add	x9, x9, _clKept@PAGEOFF
Lloh199:
	adrp	x10, _clRecent@PAGE
Lloh200:
	add	x10, x10, _clRecent@PAGEOFF
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	cmp	x3, #0
	csel	x8, x9, x10, eq
	ldr	x0, [x8]
	b	_objc_msgSend
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpAdd	Lloh197, Lloh198
	.loh AdrpLdr	Lloh196, Lloh201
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
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	cbz	x3, LBB10_2
; %bb.1:
Lloh204:
	adrp	x8, _clRecent@PAGE
Lloh205:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	bl	_objc_msgSend
Lloh206:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh207:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
Lloh208:
	adrp	x9, l__unnamed_cfstring_.98@PAGE
Lloh209:
	add	x9, x9, l__unnamed_cfstring_.98@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	b	LBB10_3
LBB10_2:
Lloh210:
	adrp	x8, _clKept@PAGE
Lloh211:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_msgSend
Lloh212:
	adrp	x8, l__unnamed_cfstring_.101@PAGE
Lloh213:
	add	x8, x8, l__unnamed_cfstring_.101@PAGEOFF
	cmp	x0, #0
	csel	x0, xzr, x8, eq
LBB10_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp530
	brk	#0xc471
Ltmp530:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:cellForRowAtIndexPath:]
"-[CLPanel tableView:cellForRowAtIndexPath:]": ; @"\01-[CLPanel tableView:cellForRowAtIndexPath:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh215:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh216:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh217:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh218:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh219:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
Lloh220:
	adrp	x9, l__unnamed_cfstring_.112@PAGE
Lloh221:
	add	x9, x9, l__unnamed_cfstring_.112@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x22, [sp, #24]                  ; 8-byte Folded Spill
	cbz	x0, LBB11_2
; %bb.1:
	mov	x0, x19
	bl	_objc_retain
	b	LBB11_3
LBB11_2:
Lloh224:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh225:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
	bl	_objc_alloc
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	w2, #3                          ; =0x3
	mov	x3, x22
	bl	_objc_msgSend
LBB11_3:
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x0, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	mov	x0, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Lloh238:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGE
Lloh239:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGEOFF]
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	fmov	d0, #15.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x24
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh247:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
	mov	x0, x25
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh248:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.130@PAGE
Lloh249:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.130@PAGEOFF]
Lloh250:
	adrp	x2, l__unnamed_cfstring_.133@PAGE
Lloh251:
	add	x2, x2, l__unnamed_cfstring_.133@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x22, x0
	cbnz	x0, LBB11_5
; %bb.4:
Lloh252:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGE
Lloh253:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGEOFF]
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
LBB11_5:
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.138@PAGE
Lloh257:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.138@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbnz	x19, LBB11_7
; %bb.6:
	mov	x0, x22
	bl	_objc_release
LBB11_7:
	mov	x0, x19
	bl	_objc_release
Ltmp63:
Lloh258:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh259:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp64:
; %bb.8:
	mov	x19, x0
	bl	_objc_release
	cbz	x19, LBB11_23
; %bb.9:
	adrp	x22, _clThumbs@PAGE
	ldr	x20, [x22, _clThumbs@PAGEOFF]
Ltmp66:
Lloh260:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh261:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp67:
; %bb.10:
	mov	x19, x0
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp68:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp69:
; %bb.11:
	mov	x28, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x28, LBB11_35
; %bb.12:
Lloh264:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh265:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Ltmp70:
	mov	x0, x21
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp71:
; %bb.13:
	mov	x20, x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
Ltmp72:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp73:
; %bb.14:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh269:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
Ltmp75:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp76:
; %bb.15:
	fmov	d2, #1.00000000
	fcmp	d0, #0.0
	b.le	LBB11_18
; %bb.16:
	fcmp	d1, #0.0
	b.le	LBB11_18
; %bb.17:
	fcmp	d0, d1
	fcsel	d2, d1, d0, mi
	mov	x8, #4632515166703976448        ; =0x404a000000000000
	fmov	d3, x8
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	fcmp	d2, d3
	fcsel	d2, d3, d2, gt
LBB11_18:
	cbz	x19, LBB11_33
; %bb.19:
	fmul	d0, d0, d2
	fmul	d1, d1, d2
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
Ltmp78:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp79:
; %bb.20:
	mov	x20, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	_objc_release
	ldr	x22, [x22, _clThumbs@PAGEOFF]
Ltmp80:
Lloh272:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp81:
; %bb.21:
	mov	x20, x0
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
Ltmp82:
	mov	x0, x22
	mov	x2, x28
	mov	x3, x20
	bl	_objc_msgSend
Ltmp83:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	b	LBB11_34
LBB11_23:
Ltmp102:
Lloh276:
	adrp	x2, l__unnamed_cfstring_.112@PAGE
Lloh277:
	add	x2, x2, l__unnamed_cfstring_.112@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp103:
; %bb.24:
	mov	x19, x0
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
Ltmp104:
	bl	_objc_msgSend
Ltmp105:
; %bb.25:
	mov	x20, x0
	mov	x22, x19
	cmp	x0, #301
	b.lo	LBB11_28
; %bb.26:
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
Ltmp106:
	mov	x0, x19
	mov	w2, #300                        ; =0x12c
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.27:
	mov	x22, x0
LBB11_28:
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh283:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp108:
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
Ltmp109:
; %bb.29:
	cmp	x20, #301
	b.lo	LBB11_31
; %bb.30:
	mov	x0, x22
	bl	_objc_release
LBB11_31:
Ltmp110:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Ltmp111:
; %bb.32:
	mov	x0, x19
	b	LBB11_44
LBB11_33:
	mov	x28, #0                         ; =0x0
LBB11_34:
	mov	x0, x19
	bl	_objc_release
LBB11_35:
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
Ltmp85:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp86:
; %bb.36:
	mov	x19, x0
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
Ltmp87:
	mov	x2, x28
	bl	_objc_msgSend
Ltmp88:
; %bb.37:
	mov	x0, x19
	bl	_objc_release
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh289:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp89:
Lloh290:
	adrp	x2, l__unnamed_cfstring_.156@PAGE
Lloh291:
	add	x2, x2, l__unnamed_cfstring_.156@PAGEOFF
	mov	x0, x24
	mov	x1, x19
	bl	_objc_msgSend
Ltmp90:
; %bb.38:
Lloh292:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGE
Lloh293:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGEOFF]
Lloh294:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.161@PAGE
Lloh295:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.161@PAGEOFF]
Ltmp91:
Lloh296:
	adrp	x2, l__unnamed_cfstring_.164@PAGE
Lloh297:
	add	x2, x2, l__unnamed_cfstring_.164@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp92:
; %bb.39:
	mov	x27, x0
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
Ltmp93:
	bl	_objc_msgSend
Ltmp94:
; %bb.40:
	mov	x2, x0
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp95:
	mov	x0, x22
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp96:
; %bb.41:
	mov	x22, x0
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp97:
	stp	x0, x26, [sp]
Lloh304:
	adrp	x2, l__unnamed_cfstring_.160@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.160@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp98:
; %bb.42:
Ltmp99:
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp100:
; %bb.43:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
LBB11_44:
	bl	_objc_release
LBB11_45:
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
	tbz	x16, #62, Ltmp531
	brk	#0xc471
Ltmp531:
	b	_objc_autoreleaseReturnValue
LBB11_46:
Ltmp77:
	b	LBB11_52
LBB11_47:
Ltmp84:
	b	LBB11_52
LBB11_48:
Ltmp74:
	b	LBB11_52
LBB11_49:
Ltmp65:
	b	LBB11_52
LBB11_50:
Ltmp112:
	b	LBB11_52
LBB11_51:
Ltmp101:
LBB11_52:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB11_56
; %bb.53:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp113:
	str	x0, [sp]
Lloh306:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh307:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	bl	_rl_log
Ltmp114:
; %bb.54:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB11_45
LBB11_55:
Ltmp115:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpAdd	Lloh218, Lloh219
	.loh AdrpAdd	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdrp	Lloh238, Lloh240
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdrp	Lloh252, Lloh254
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdrp	Lloh292, Lloh294
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh306, Lloh307
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp63-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin4            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp64-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Ltmp66-Ltmp64                  ;   Call between Ltmp64 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin4            ; >> Call Site 4 <<
	.uleb128 Ltmp69-Ltmp66                  ;   Call between Ltmp66 and Ltmp69
	.uleb128 Ltmp101-Lfunc_begin4           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp69-Lfunc_begin4            ; >> Call Site 5 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin4            ; >> Call Site 6 <<
	.uleb128 Ltmp73-Ltmp70                  ;   Call between Ltmp70 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin4            ;     jumps to Ltmp74
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin4            ; >> Call Site 7 <<
	.uleb128 Ltmp75-Ltmp73                  ;   Call between Ltmp73 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin4            ; >> Call Site 8 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin4            ;     jumps to Ltmp77
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp78-Lfunc_begin4            ; >> Call Site 9 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp84-Lfunc_begin4            ;     jumps to Ltmp84
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp79-Lfunc_begin4            ; >> Call Site 10 <<
	.uleb128 Ltmp80-Ltmp79                  ;   Call between Ltmp79 and Ltmp80
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin4            ; >> Call Site 11 <<
	.uleb128 Ltmp83-Ltmp80                  ;   Call between Ltmp80 and Ltmp83
	.uleb128 Ltmp84-Lfunc_begin4            ;     jumps to Ltmp84
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin4            ; >> Call Site 12 <<
	.uleb128 Ltmp102-Ltmp83                 ;   Call between Ltmp83 and Ltmp102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp102-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp109-Ltmp102                ;   Call between Ltmp102 and Ltmp109
	.uleb128 Ltmp112-Lfunc_begin4           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp110-Ltmp109                ;   Call between Ltmp109 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.uleb128 Ltmp112-Lfunc_begin4           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp111-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp85-Ltmp111                 ;   Call between Ltmp111 and Ltmp85
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp85-Lfunc_begin4            ; >> Call Site 17 <<
	.uleb128 Ltmp88-Ltmp85                  ;   Call between Ltmp85 and Ltmp88
	.uleb128 Ltmp101-Lfunc_begin4           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp88-Lfunc_begin4            ; >> Call Site 18 <<
	.uleb128 Ltmp89-Ltmp88                  ;   Call between Ltmp88 and Ltmp89
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin4            ; >> Call Site 19 <<
	.uleb128 Ltmp100-Ltmp89                 ;   Call between Ltmp89 and Ltmp100
	.uleb128 Ltmp101-Lfunc_begin4           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp100-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp113-Ltmp100                ;   Call between Ltmp100 and Ltmp113
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp113-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp114-Ltmp113                ;   Call between Ltmp113 and Ltmp114
	.uleb128 Ltmp115-Lfunc_begin4           ;     jumps to Ltmp115
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp114-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Lfunc_end4-Ltmp114             ;   Call between Ltmp114 and Lfunc_end4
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
Ltmp532:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp532
Lttbase4:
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
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
	bl	_objc_msgSend
Lloh310:
	adrp	x8, _clRecent@PAGE
Lloh311:
	add	x8, x8, _clRecent@PAGEOFF
Lloh312:
	adrp	x9, _clKept@PAGE
Lloh313:
	add	x9, x9, _clKept@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x0, [x8]
	bl	_objc_retain
	mov	x20, x0
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.647@PAGE
Lloh315:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.647@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x22, x0
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x22, x0
	b.ge	LBB12_2
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x2, x0
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB12_3
LBB12_2:
	mov	x21, #0                         ; =0x0
LBB12_3:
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
	tbz	x16, #62, Ltmp533
	brk	#0xc471
Ltmp533:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh318, Lloh319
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
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh322:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh323:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.649@PAGE
Lloh325:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.649@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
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
	tbz	x16, #62, Ltmp534
	brk	#0xc471
Ltmp534:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[CLPanel tableView:didSelectRowAtIndexPath:]
lCPI14_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[CLPanel tableView:didSelectRowAtIndexPath:]": ; @"\01-[CLPanel tableView:didSelectRowAtIndexPath:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
Lloh328:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh329:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh330:
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp116:
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp117:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB14_51
; %bb.2:
Lloh331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
Ltmp118:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp119:
; %bb.3:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Lloh333:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh334:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Lloh335:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh336:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
Ltmp120:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp121:
; %bb.4:
	mov	x23, x0
Lloh337:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh338:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Ltmp122:
Lloh339:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh340:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp123:
; %bb.5:
	mov	x25, x0
	bl	_objc_release
	cbz	x25, LBB14_26
; %bb.6:
Lloh341:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.650@PAGE
Lloh342:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.650@PAGEOFF]
Ltmp124:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp125:
; %bb.7:
	mov	x26, x0
Lloh343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh344:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
Ltmp126:
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.8:
	mov	x25, x0
	mov	x0, x26
	bl	_objc_release
Lloh345:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.653@PAGE
Lloh346:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.653@PAGEOFF]
Ltmp128:
	bl	_objc_alloc
Ltmp129:
; %bb.9:
Lloh347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.655@PAGE
Lloh348:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.655@PAGEOFF]
Ltmp130:
	mov	x2, x25
	bl	_objc_msgSend
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp131:
; %bb.10:
Lloh349:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.604@PAGE
Lloh350:
	ldr	x26, [x8, _OBJC_CLASSLIST_REFERENCES_$_.604@PAGEOFF]
Ltmp132:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.11:
	mov	x28, x0
Lloh351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.657@PAGE
Lloh352:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.657@PAGEOFF]
Ltmp134:
	mov	x0, x26
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp135:
; %bb.12:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh354:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
Ltmp136:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp137:
; %bb.13:
	cbz	x0, LBB14_19
; %bb.14:
Ltmp138:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp139:
; %bb.15:
	cmp	x0, #64, lsl #12                ; =262144
	b.hi	LBB14_19
; %bb.16:
Ltmp140:
Lloh355:
	adrp	x2, l__unnamed_cfstring_.568@PAGE
Lloh356:
	add	x2, x2, l__unnamed_cfstring_.568@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp141:
; %bb.17:
	mov	x26, x0
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.659@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.659@PAGEOFF]
Ltmp142:
	mov	x0, x23
	mov	x2, x27
	mov	x3, x26
	bl	_objc_msgSend
Ltmp143:
; %bb.18:
	mov	x0, x26
	b	LBB14_34
LBB14_19:
Ltmp144:
Lloh359:
	adrp	x2, l__unnamed_cfstring_.568@PAGE
Lloh360:
	add	x2, x2, l__unnamed_cfstring_.568@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp145:
; %bb.20:
	mov	x28, x0
Lloh361:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh362:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
Ltmp146:
Lloh363:
	adrp	x2, l__unnamed_cfstring_.493@PAGE
Lloh364:
	add	x2, x2, l__unnamed_cfstring_.493@PAGEOFF
	bl	_objc_msgSend
Ltmp147:
; %bb.21:
	mov	x26, x0
	mov	x0, x28
	bl	_objc_release
	tbz	w26, #0, LBB14_29
; %bb.22:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	cbz	x8, LBB14_35
; %bb.23:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #64]
Lloh365:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.209@PAGE
Lloh366:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.209@PAGEOFF]
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Ltmp154:
	add	x2, sp, #64
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp155:
; %bb.24:
	mov	x26, x0
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.661@PAGE
Lloh370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.661@PAGEOFF]
Ltmp156:
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp157:
; %bb.25:
Ltmp158:
	mov	x0, x26
	bl	_objc_release
Ltmp159:
	b	LBB14_35
LBB14_26:
Ltmp166:
Lloh371:
	adrp	x2, l__unnamed_cfstring_.112@PAGE
Lloh372:
	add	x2, x2, l__unnamed_cfstring_.112@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp167:
; %bb.27:
	mov	x25, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.663@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.663@PAGEOFF]
Ltmp168:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp169:
; %bb.28:
	mov	x0, x25
	bl	_objc_release
	b	LBB14_38
LBB14_29:
Lloh375:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh376:
	ldr	x28, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Ltmp148:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp149:
; %bb.30:
	mov	x26, x0
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
Ltmp150:
	mov	x0, x28
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.31:
	mov	x28, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x28, LBB14_33
; %bb.32:
Lloh379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh380:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
Ltmp152:
	mov	x0, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp153:
LBB14_33:
	mov	x0, x28
LBB14_34:
	bl	_objc_release
LBB14_35:
Ltmp160:
	mov	x0, x27
	bl	_objc_release
Ltmp161:
; %bb.36:
Ltmp162:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp163:
; %bb.37:
Ltmp164:
	mov	x0, x25
	bl	_objc_release
Ltmp165:
LBB14_38:
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Ltmp170:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp171:
; %bb.39:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
Ltmp172:
Lloh383:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh384:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp173:
; %bb.40:
	mov	x24, x0
Lloh385:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh386:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
Lloh387:
	adrp	x9, l__unnamed_cfstring_.112@PAGE
Lloh388:
	add	x9, x9, l__unnamed_cfstring_.112@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp174:
	str	x8, [sp]
Lloh389:
	adrp	x0, l__unnamed_cfstring_.666@PAGE
Lloh390:
	add	x0, x0, l__unnamed_cfstring_.666@PAGEOFF
	bl	_rl_log
Ltmp175:
; %bb.41:
Ltmp176:
	mov	x0, x24
	bl	_objc_release
Ltmp177:
; %bb.42:
Ltmp178:
	mov	x0, x23
	bl	_objc_release
Ltmp179:
; %bb.43:
Ltmp180:
	mov	x0, x22
	bl	_objc_release
Ltmp181:
; %bb.44:
Ltmp182:
	bl	_clClose
Ltmp183:
; %bb.45:
Ltmp184:
Lloh391:
	adrp	x0, l_.str.180@PAGE
Lloh392:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh393:
	adrp	x1, l_.str.181@PAGE
Lloh394:
	add	x1, x1, l_.str.181@PAGEOFF
	bl	_rl_pref_bool
Ltmp185:
; %bb.46:
	cbz	w0, LBB14_51
; %bb.47:
Lloh395:
	adrp	x8, _clGeneration@PAGE
Lloh396:
	ldr	x24, [x8, _clGeneration@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #53632                      ; =0xd180
	movk	w1, #2288, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp187:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp188:
; %bb.48:
	mov	x22, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh397:
	adrp	x9, lCPI14_0@PAGE
Lloh398:
	ldr	d0, [x9, lCPI14_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, "___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"@PAGE
	add	x16, x16, "___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh399:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh400:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	str	x24, [sp, #56]
Ltmp189:
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp190:
; %bb.49:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	_dispatch_after
Ltmp199:
	mov	x0, x24
	bl	_objc_release
Ltmp200:
; %bb.50:
Ltmp201:
	mov	x0, x22
	bl	_objc_release
Ltmp202:
LBB14_51:
Ltmp203:
	mov	x0, x21
	bl	_objc_release
Ltmp204:
; %bb.52:
Ltmp205:
	mov	x0, x20
	bl	_objc_release
Ltmp206:
; %bb.53:
Ltmp207:
	mov	x0, x19
	bl	_objc_release
Ltmp208:
; %bb.54:
	ldr	x8, [sp, #72]
Lloh401:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh402:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh403:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_56
; %bb.55:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
LBB14_56:
	bl	___stack_chk_fail
LBB14_57:
Ltmp191:
	b	LBB14_59
LBB14_58:
Ltmp186:
LBB14_59:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB14_66
; %bb.60:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp192:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp193:
; %bb.61:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp194:
	str	x0, [sp]
Lloh404:
	adrp	x0, l__unnamed_cfstring_.185@PAGE
Lloh405:
	add	x0, x0, l__unnamed_cfstring_.185@PAGEOFF
	bl	_rl_log
Ltmp195:
; %bb.62:
Ltmp197:
	mov	x0, x22
	bl	_objc_release
Ltmp198:
; %bb.63:
	bl	_objc_end_catch
	b	LBB14_51
LBB14_64:
Ltmp196:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB14_66
LBB14_65:
Ltmp209:
	mov	x22, x0
LBB14_66:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh328, Lloh329, Lloh330
	.loh AdrpLdr	Lloh331, Lloh332
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpAdrp	Lloh333, Lloh335
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpAdd	Lloh339, Lloh340
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpLdr	Lloh351, Lloh352
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpAdd	Lloh363, Lloh364
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpAdrp	Lloh365, Lloh367
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpAdd	Lloh371, Lloh372
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpAdd	Lloh391, Lloh392
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpAdd	Lloh399, Lloh400
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpLdrGotLdr	Lloh401, Lloh402, Lloh403
	.loh AdrpAdd	Lloh404, Lloh405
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
	.uleb128 Ltmp116-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp116
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp116-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp119-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp120-Ltmp119                ;   Call between Ltmp119 and Ltmp120
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp120-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp123-Ltmp120                ;   Call between Ltmp120 and Ltmp123
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp123-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp127-Ltmp124                ;   Call between Ltmp124 and Ltmp127
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp128-Ltmp127                ;   Call between Ltmp127 and Ltmp128
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp135-Ltmp128                ;   Call between Ltmp128 and Ltmp135
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp136-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp147-Ltmp136                ;   Call between Ltmp136 and Ltmp147
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp154-Ltmp147                ;   Call between Ltmp147 and Ltmp154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp157-Ltmp154                ;   Call between Ltmp154 and Ltmp157
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp158-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp169-Ltmp166                ;   Call between Ltmp166 and Ltmp169
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp169-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp148-Ltmp169                ;   Call between Ltmp169 and Ltmp148
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp148-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp151-Ltmp148                ;   Call between Ltmp148 and Ltmp151
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp151-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp152-Ltmp151                ;   Call between Ltmp151 and Ltmp152
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp160-Ltmp153                ;   Call between Ltmp153 and Ltmp160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp165-Ltmp160                ;   Call between Ltmp160 and Ltmp165
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp170-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp175-Ltmp170                ;   Call between Ltmp170 and Ltmp175
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp176-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp181-Ltmp176                ;   Call between Ltmp176 and Ltmp181
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp185-Ltmp182                ;   Call between Ltmp182 and Ltmp185
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp187-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp190-Ltmp187                ;   Call between Ltmp187 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin5           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp208-Ltmp199                ;   Call between Ltmp199 and Ltmp208
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp208-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp192-Ltmp208                ;   Call between Ltmp208 and Ltmp192
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp192-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp193-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.uleb128 Ltmp196-Lfunc_begin5           ;     jumps to Ltmp196
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Ltmp198-Ltmp197                ;   Call between Ltmp197 and Ltmp198
	.uleb128 Ltmp209-Lfunc_begin5           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp198-Lfunc_begin5           ; >> Call Site 32 <<
	.uleb128 Lfunc_end5-Ltmp198             ;   Call between Ltmp198 and Lfunc_end5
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
Ltmp535:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp535
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke
lCPI15_0:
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
Lloh406:
	adrp	x8, _clGeneration@PAGE
Lloh407:
	ldr	x8, [x8, _clGeneration@PAGEOFF]
	cmp	x23, x8
	b.ne	LBB15_4
; %bb.1:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB15_4
; %bb.2:
	mov	x19, #0                         ; =0x0
	mov	x24, #0                         ; =0x0
	mov	x25, sp
	add	x26, x25, #16
Lloh408:
	adrp	x8, lCPI15_0@PAGE
Lloh409:
	ldr	d8, [x8, lCPI15_0@PAGEOFF]
Lloh410:
	adrp	x27, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh411:
	add	x27, x27, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	mov	w28, #23040                     ; =0x5a00
	movk	w28, #610, lsl #16
LBB15_3:                                ; =>This Inner Loop Header: Depth=1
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
	b.ne	LBB15_3
LBB15_4:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpLdr	Lloh408, Lloh409
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]
lCPI16_0:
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
Lloh412:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh413:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh414:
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
	cbz	x0, LBB16_2
; %bb.1:
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x22, x0
Lloh417:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.188@PAGE
Lloh418:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.188@PAGEOFF]
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh419:
	adrp	x9, lCPI16_0@PAGE
Lloh420:
	ldr	d8, [x9, lCPI16_0@PAGEOFF]
	str	d8, [sp, #64]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh421:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh422:
	add	x8, x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGEOFF
	stp	x16, x8, [sp, #72]
	mov	x0, x21
	bl	_objc_retain
	mov	x25, x0
	cmp	x22, #0
	cset	w19, eq
	str	x0, [sp, #88]
	strb	w19, [sp, #104]
Lloh423:
	adrp	x8, l__unnamed_cfstring_.204@PAGE
Lloh424:
	add	x8, x8, l__unnamed_cfstring_.204@PAGEOFF
Lloh425:
	adrp	x9, l__unnamed_cfstring_.201@PAGE
Lloh426:
	add	x9, x9, l__unnamed_cfstring_.201@PAGEOFF
	csel	x23, x9, x8, eq
	mov	x0, x28
	bl	_objc_retain
	mov	x26, x0
	str	x0, [sp, #96]
Lloh427:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh428:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
Lloh429:
	adrp	x3, l__unnamed_cfstring_.191@PAGE
Lloh430:
	add	x3, x3, l__unnamed_cfstring_.191@PAGEOFF
	add	x4, sp, #56
	mov	x0, x24
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh431:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.188@PAGE
Lloh432:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.188@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.205"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.205"@PAGEOFF
	pacia	x16, x8
Lloh433:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh434:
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
Lloh435:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.208@PAGE
Lloh436:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.208@PAGEOFF]
	stp	x22, x0, [sp, #112]
Lloh437:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.209@PAGE
Lloh438:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.209@PAGEOFF]
Lloh439:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh440:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
	add	x2, sp, #112
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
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
	b	LBB16_3
LBB16_2:
	mov	x23, #0                         ; =0x0
LBB16_3:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh443:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh444:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh445:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_5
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
	tbz	x16, #62, Ltmp536
	brk	#0xc471
Ltmp536:
	b	_objc_autoreleaseReturnValue
LBB16_5:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh412, Lloh413, Lloh414
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpAdrp	Lloh437, Lloh439
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpAdrp	Lloh435, Lloh437
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdrGotLdr	Lloh443, Lloh444, Lloh445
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
Lloh446:
	adrp	x9, _clKept@PAGE
Lloh447:
	add	x9, x9, _clKept@PAGEOFF
Lloh448:
	adrp	x10, _clRecent@PAGE
Lloh449:
	add	x10, x10, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x9, x10, ne
	ldr	x0, [x8]
	ldr	x2, [x19, #32]
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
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
	tbz	x16, #62, Ltmp537
	brk	#0xc471
Ltmp537:
	b	_objc_release
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpAdd	Lloh446, Lloh447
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
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh456:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh457:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB18_2
; %bb.1:
	mov	x0, x19
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_retainAutorelease
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.562@PAGE
Lloh459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.562@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	mov	x0, x20
	bl	_objc_release
LBB18_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp538
	brk	#0xc471
Ltmp538:
	b	_objc_release
	.loh AdrpAdd	Lloh456, Lloh457
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpLdr	Lloh458, Lloh459
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clSave
_clSave:                                ; @clSave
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
Lloh460:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh461:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh462:
	ldr	x8, [x8]
	str	x8, [sp, #40]
Lloh463:
	adrp	x8, l__unnamed_cfstring_.679@PAGE
Lloh464:
	add	x8, x8, l__unnamed_cfstring_.679@PAGEOFF
Lloh465:
	adrp	x9, _clRecent@PAGE
Lloh466:
	ldr	x9, [x9, _clRecent@PAGEOFF]
Lloh467:
	adrp	x10, l__unnamed_cfstring_.682@PAGE
Lloh468:
	add	x10, x10, l__unnamed_cfstring_.682@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh469:
	adrp	x8, _clKept@PAGE
Lloh470:
	ldr	x8, [x8, _clKept@PAGEOFF]
	stp	x9, x8, [sp, #24]
Lloh471:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGE
Lloh472:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGEOFF]
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh474:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh476:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
Lloh477:
	adrp	x2, l__unnamed_cfstring_.685@PAGE
Lloh478:
	add	x2, x2, l__unnamed_cfstring_.685@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #40]
Lloh481:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh482:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh483:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_2
; %bb.1:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB19_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh481, Lloh482, Lloh483
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdd	Lloh477, Lloh478
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpAdrp	Lloh471, Lloh473
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpLdrGotLdr	Lloh460, Lloh461, Lloh462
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
	tbz	x16, #62, Ltmp539
	brk	#0xc471
Ltmp539:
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
	tbz	x16, #62, Ltmp540
	brk	#0xc471
Ltmp540:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.205
"___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.205": ; @"__72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.205"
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
Lloh484:
	adrp	x24, _clKept@PAGE
Lloh485:
	add	x24, x24, _clKept@PAGEOFF
Lloh486:
	adrp	x25, _clRecent@PAGE
Lloh487:
	add	x25, x25, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x24, x25, ne
	ldr	x20, [x8]
	ldr	x21, [x0, #32]
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh489:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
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
Lloh490:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.207@PAGE
Lloh491:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.207@PAGEOFF]
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh492:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh493:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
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
	tbz	x16, #62, Ltmp541
	brk	#0xc471
Ltmp541:
	b	_objc_release
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpAdd	Lloh484, Lloh485
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel table]
"-[CLPanel table]":                     ; @"\01-[CLPanel table]"
	.cfi_startproc
; %bb.0:
Lloh494:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh495:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh494, Lloh495
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel setTable:]
"-[CLPanel setTable:]":                 ; @"\01-[CLPanel setTable:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh496:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh497:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh496, Lloh497
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel .cxx_destruct]
"-[CLPanel .cxx_destruct]":             ; @"\01-[CLPanel .cxx_destruct]"
	.cfi_startproc
; %bb.0:
Lloh498:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh499:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh498, Lloh499
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_cdfa5b74
lCPI26_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_cdfa5b74:              ; @_logosLocalCtor_cdfa5b74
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
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.562@PAGE
Lloh501:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.562@PAGEOFF]
	bl	_objc_msgSend
	mov	w1, #493                        ; =0x1ed
	bl	_mkdir
	mov	x0, x19
	bl	_objc_release
Lloh502:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGE
Lloh503:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGEOFF]
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
Lloh506:
	adrp	x2, l__unnamed_cfstring_.685@PAGE
Lloh507:
	add	x2, x2, l__unnamed_cfstring_.685@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.687@PAGE
Lloh509:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.687@PAGEOFF]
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
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh511:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh512:
	adrp	x2, l__unnamed_cfstring_.679@PAGE
Lloh513:
	add	x2, x2, l__unnamed_cfstring_.679@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh515:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB26_2
; %bb.1:
	mov	x0, x23
	bl	_objc_retain
	b	LBB26_3
LBB26_2:
Lloh516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
Lloh517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB26_3:
	adrp	x9, _clRecent@PAGE
	ldr	x8, [x9, _clRecent@PAGEOFF]
	str	x0, [x9, _clRecent@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh520:
	adrp	x2, l__unnamed_cfstring_.682@PAGE
Lloh521:
	add	x2, x2, l__unnamed_cfstring_.682@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x21, x0
	cbz	x0, LBB26_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	b	LBB26_6
LBB26_5:
Lloh522:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
Lloh523:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB26_6:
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
Lloh526:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.421@PAGE
Lloh527:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.421@PAGEOFF]
	bl	_objc_opt_new
Lloh528:
	adrp	x19, _clThumbs@PAGE
	ldr	x8, [x19, _clThumbs@PAGEOFF]
	str	x0, [x19, _clThumbs@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _clThumbs@PAGEOFF]
Lloh529:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.423@PAGE
Lloh530:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.423@PAGEOFF]
	mov	w2, #60                         ; =0x3c
	bl	_objc_msgSend
Lloh531:
	adrp	x0, l_.str.424@PAGE
Lloh532:
	add	x0, x0, l_.str.424@PAGEOFF
	bl	_rl_getClass
Lloh533:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh534:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
Lloh535:
	adrp	x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh536:
	add	x3, x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh537:
	adrp	x19, l_.str.180@PAGE
Lloh538:
	add	x19, x19, l_.str.180@PAGEOFF
Lloh539:
	adrp	x1, ___block_literal_global@PAGE
Lloh540:
	add	x1, x1, ___block_literal_global@PAGEOFF
	mov	x0, x19
	bl	_rl_native_lifecycle
Lloh541:
	adrp	x8, _clGeneration@PAGE
Lloh542:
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
Lloh543:
	adrp	x9, lCPI26_0@PAGE
Lloh544:
	ldr	d0, [x9, lCPI26_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ____logosLocalCtor_cdfa5b74_block_invoke_2@PAGE
	add	x16, x16, ____logosLocalCtor_cdfa5b74_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh545:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh546:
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
Lloh547:
	adrp	x1, ___block_literal_global.429@PAGE
Lloh548:
	add	x1, x1, ___block_literal_global.429@PAGEOFF
	mov	x0, x19
	bl	_rl_pref_changed
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdrp	Lloh516, Lloh518
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpAdrp	Lloh522, Lloh524
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpLdr	Lloh543, Lloh544
	.loh AdrpLdr	Lloh541, Lloh542
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpAdd	Lloh535, Lloh536
	.loh AdrpLdr	Lloh533, Lloh534
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpAdrp	Lloh528, Lloh537
	.loh AdrpLdr	Lloh526, Lloh527
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$
lCPI27_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$: ; @"_logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
	tbz	w8, #0, LBB27_14
; %bb.1:
Lloh549:
	adrp	x0, l_.str.180@PAGE
Lloh550:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh551:
	adrp	x1, l_.str.691@PAGE
Lloh552:
	add	x1, x1, l_.str.691@PAGEOFF
	bl	_rl_pref_choice
	cmp	w0, #1
	b.lt	LBB27_14
; %bb.2:
Ltmp210:
	mov	x22, x0
	bl	_CFAbsoluteTimeGetCurrent
Ltmp211:
; %bb.3:
	adrp	x25, _clAsked@PAGE
	ldr	d1, [x25, _clAsked@PAGEOFF]
	fsub	d0, d0, d1
	fmov	d1, #5.00000000
	fcmp	d0, d1
	b.pl	LBB27_14
; %bb.4:
Ltmp212:
Lloh553:
	adrp	x0, l_.str.692@PAGE
Lloh554:
	add	x0, x0, l_.str.692@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp213:
; %bb.5:
Ltmp214:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp215:
; %bb.6:
	tbz	w0, #0, LBB27_14
; %bb.7:
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.697@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.697@PAGEOFF]
Ltmp216:
Lloh557:
	adrp	x2, l__unnamed_cfstring_.695@PAGE
Lloh558:
	add	x2, x2, l__unnamed_cfstring_.695@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp217:
; %bb.8:
	mov	x23, x0
Lloh559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh560:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
Ltmp218:
Lloh561:
	adrp	x2, l__unnamed_cfstring_.700@PAGE
Lloh562:
	add	x2, x2, l__unnamed_cfstring_.700@PAGEOFF
	bl	_objc_msgSend
Ltmp219:
; %bb.9:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB27_14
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
Lloh563:
	adrp	x9, lCPI27_0@PAGE
Lloh564:
	ldr	d0, [x9, lCPI27_0@PAGEOFF]
	str	d0, [sp, #24]
	add	x8, x8, #16
	adrp	x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGE
	add	x16, x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh565:
	adrp	x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGE
Lloh566:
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
	b	LBB27_15
LBB27_11:
Ltmp220:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB27_17
; %bb.12:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp221:
	str	x0, [sp]
Lloh567:
	adrp	x0, l__unnamed_cfstring_.703@PAGE
Lloh568:
	add	x0, x0, l__unnamed_cfstring_.703@PAGEOFF
	bl	_rl_log
Ltmp222:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
LBB27_14:
Lloh569:
	adrp	x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh570:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
LBB27_15:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB27_16:
Ltmp223:
	mov	x22, x0
	bl	_objc_end_catch
LBB27_17:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh551, Lloh552
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpLdr	Lloh569, Lloh570
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp210-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp210
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp219-Ltmp210                ;   Call between Ltmp210 and Ltmp219
	.uleb128 Ltmp220-Lfunc_begin6           ;     jumps to Ltmp220
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp219-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp221-Ltmp219                ;   Call between Ltmp219 and Ltmp221
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp221-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp222-Ltmp221                ;   Call between Ltmp221 and Ltmp222
	.uleb128 Ltmp223-Lfunc_begin6           ;     jumps to Ltmp223
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp222-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Lfunc_end6-Ltmp222             ;   Call between Ltmp222 and Lfunc_end6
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
Ltmp542:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp542
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_cdfa5b74_block_invoke
____logosLocalCtor_cdfa5b74_block_invoke: ; @___logosLocalCtor_cdfa5b74_block_invoke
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
lCPI29_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clSetEnabled:                          ; @clSetEnabled
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
Lloh571:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh572:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh573:
	ldr	x9, [x9]
	stur	x9, [x29, #-72]
Lloh574:
	adrp	x9, _clGeneration@PAGE
	ldr	x10, [x9, _clGeneration@PAGEOFF]
	add	x20, x10, #1
	str	x20, [x9, _clGeneration@PAGEOFF]
Lloh575:
	adrp	x9, _clEnabled@PAGE
	strb	w0, [x9, _clEnabled@PAGEOFF]
	adrp	x21, _clPasteToken@PAGE
	ldr	w0, [x21, _clPasteToken@PAGEOFF]
	tbz	w8, #0, LBB29_17
; %bb.1:
	tbz	w0, #31, LBB29_7
; %bb.2:
Ltmp234:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp235:
; %bb.3:
	mov	x19, x0
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh576:
	adrp	x9, lCPI29_0@PAGE
Lloh577:
	ldr	d0, [x9, lCPI29_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___clSetEnabled_block_invoke@PAGE
	add	x16, x16, ___clSetEnabled_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh578:
	adrp	x8, "___block_descriptor_40_e8_v12?0i8l"@PAGE
Lloh579:
	add	x8, x8, "___block_descriptor_40_e8_v12?0i8l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	str	x20, [sp, #72]
Ltmp236:
Lloh580:
	adrp	x0, l_.str.721@PAGE
Lloh581:
	add	x0, x0, l_.str.721@PAGEOFF
Lloh582:
	adrp	x1, _clPasteToken@PAGE
Lloh583:
	add	x1, x1, _clPasteToken@PAGEOFF
	add	x3, sp, #40
	mov	x2, x19
	bl	_notify_register_dispatch
Ltmp237:
; %bb.4:
	cmp	w0, #0
	cset	w22, eq
Ltmp238:
	mov	x0, x19
	bl	_objc_release
Ltmp239:
; %bb.5:
	tbnz	w22, #0, LBB29_7
; %bb.6:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clPasteToken@PAGEOFF]
LBB29_7:
	adrp	x21, _clToggleToken@PAGE
	ldr	w8, [x21, _clToggleToken@PAGEOFF]
	tbz	w8, #31, LBB29_13
; %bb.8:
Ltmp240:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp241:
; %bb.9:
	mov	x19, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh584:
	adrp	x9, lCPI29_0@PAGE
Lloh585:
	ldr	d0, [x9, lCPI29_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___clSetEnabled_block_invoke_2@PAGE
	add	x16, x16, ___clSetEnabled_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh586:
	adrp	x8, "___block_descriptor_40_e8_v12?0i8l"@PAGE
Lloh587:
	add	x8, x8, "___block_descriptor_40_e8_v12?0i8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
Ltmp242:
Lloh588:
	adrp	x0, l_.str.725@PAGE
Lloh589:
	add	x0, x0, l_.str.725@PAGEOFF
Lloh590:
	adrp	x1, _clToggleToken@PAGE
Lloh591:
	add	x1, x1, _clToggleToken@PAGEOFF
	mov	x3, sp
	mov	x2, x19
	bl	_notify_register_dispatch
Ltmp243:
; %bb.10:
	cmp	w0, #0
	cset	w20, eq
Ltmp244:
	mov	x0, x19
	bl	_objc_release
Ltmp245:
; %bb.11:
	tbnz	w20, #0, LBB29_13
; %bb.12:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clToggleToken@PAGEOFF]
LBB29_13:
Lloh592:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh593:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
Ltmp246:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp247:
; %bb.14:
	mov	x19, x0
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Ltmp248:
	bl	_objc_msgSend
Ltmp249:
; %bb.15:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
Ltmp251:
	mov	x0, x19
	bl	_objc_release
Ltmp252:
LBB29_16:
Ltmp253:
	bl	_clPlaceSwipe
Ltmp254:
	b	LBB29_36
LBB29_17:
	tbnz	w0, #31, LBB29_19
; %bb.18:
	bl	_notify_cancel
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x21, _clPasteToken@PAGEOFF]
LBB29_19:
	adrp	x19, _clToggleToken@PAGE
	ldr	w0, [x19, _clToggleToken@PAGEOFF]
	tbnz	w0, #31, LBB29_21
; %bb.20:
	bl	_notify_cancel
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x19, _clToggleToken@PAGEOFF]
LBB29_21:
Lloh598:
	adrp	x8, _clQueue@PAGE
Lloh599:
	ldr	x0, [x8, _clQueue@PAGEOFF]
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.718@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.718@PAGEOFF]
	bl	_objc_msgSend
Lloh602:
	adrp	x8, _clAsked@PAGE
	str	xzr, [x8, _clAsked@PAGEOFF]
Lloh603:
	adrp	x8, _clVDown@PAGE
	ldrb	w8, [x8, _clVDown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_23
; %bb.22:
	mov	w0, #25                         ; =0x19
	mov	w1, #0                          ; =0x0
	bl	_clKey
LBB29_23:
	adrp	x8, _clCommandDown@PAGE
	ldrb	w8, [x8, _clCommandDown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_25
; %bb.24:
	mov	w0, #227                        ; =0xe3
	mov	w1, #0                          ; =0x0
	bl	_clKey
LBB29_25:
Lloh604:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh605:
	adrp	x8, _clTurn@PAGE
	ldr	w9, [x8, _clTurn@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _clTurn@PAGEOFF]
Lloh606:
	adrp	x8, _clWindow@PAGE
Lloh607:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh608:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh609:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh610:
	adrp	x8, _clSwipeMode@PAGE
	mov	w9, #3                          ; =0x3
	str	w9, [x8, _clSwipeMode@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
Lloh611:
	adrp	x8, _clSwipes@PAGE
Lloh612:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh614:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Ltmp224:
	add	x2, sp, #80
	add	x3, sp, #152
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp225:
; %bb.26:
	mov	x21, x0
	cbz	x0, LBB29_35
; %bb.27:
	ldr	x8, [sp, #96]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.720@PAGE
LBB29_28:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB29_29 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.720@PAGEOFF]
LBB29_29:                               ;   Parent Loop BB29_28 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB29_31
; %bb.30:                               ;   in Loop: Header=BB29_29 Depth=2
Ltmp226:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp227:
LBB29_31:                               ;   in Loop: Header=BB29_29 Depth=2
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x25, lsl #3]
Ltmp228:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp229:
; %bb.32:                               ;   in Loop: Header=BB29_29 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB29_29
; %bb.33:                               ;   in Loop: Header=BB29_28 Depth=1
Ltmp230:
	add	x2, sp, #80
	add	x3, sp, #152
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp231:
; %bb.34:                               ;   in Loop: Header=BB29_28 Depth=1
	mov	x21, x0
	cbnz	x0, LBB29_28
LBB29_35:
Ltmp232:
	mov	x0, x19
	bl	_objc_release
Ltmp233:
LBB29_36:
	ldur	x8, [x29, #-72]
Lloh615:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh616:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh617:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB29_38
; %bb.37:
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #368
	retab
LBB29_38:
	bl	___stack_chk_fail
LBB29_39:
Ltmp250:
	cmp	w1, #1
	b.ne	LBB29_42
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_16
LBB29_41:
Ltmp255:
LBB29_42:
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh574, Lloh575
	.loh AdrpLdrGotLdr	Lloh571, Lloh572, Lloh573
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpAdd	Lloh580, Lloh581
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpAdd	Lloh588, Lloh589
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpAdrp	Lloh592, Lloh594
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpAdrp	Lloh602, Lloh603
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdrp	Lloh598, Lloh600
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpAdrp	Lloh610, Lloh611
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpAdrp	Lloh606, Lloh608
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdrp	Lloh605, Lloh606
	.loh AdrpAdrp	Lloh604, Lloh605
	.loh AdrpLdrGotLdr	Lloh615, Lloh616, Lloh617
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp234-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp245-Ltmp234                ;   Call between Ltmp234 and Ltmp245
	.uleb128 Ltmp255-Lfunc_begin7           ;     jumps to Ltmp255
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp249-Ltmp246                ;   Call between Ltmp246 and Ltmp249
	.uleb128 Ltmp250-Lfunc_begin7           ;     jumps to Ltmp250
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp251-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp254-Ltmp251                ;   Call between Ltmp251 and Ltmp254
	.uleb128 Ltmp255-Lfunc_begin7           ;     jumps to Ltmp255
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp254-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp224-Ltmp254                ;   Call between Ltmp254 and Ltmp224
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp233-Ltmp224                ;   Call between Ltmp224 and Ltmp233
	.uleb128 Ltmp255-Lfunc_begin7           ;     jumps to Ltmp255
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp233-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Lfunc_end7-Ltmp233             ;   Call between Ltmp233 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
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
Ltmp543:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp543
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_cdfa5b74_block_invoke_2
____logosLocalCtor_cdfa5b74_block_invoke_2: ; @___logosLocalCtor_cdfa5b74_block_invoke_2
	.cfi_startproc
; %bb.0:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB30_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh618:
	adrp	x9, _clGeneration@PAGE
Lloh619:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB30_3
; %bb.2:
	mov	w0, #1                          ; =0x1
	b	_clSetEnabled
LBB30_3:
	ret
	.loh AdrpLdr	Lloh618, Lloh619
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_cdfa5b74_block_invoke_3
____logosLocalCtor_cdfa5b74_block_invoke_3: ; @___logosLocalCtor_cdfa5b74_block_invoke_3
	.cfi_startproc
; %bb.0:
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB31_2
; %bb.1:
	b	_clPlaceSwipe
LBB31_2:
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlaceSwipe
lCPI32_0:
	.quad	0x4050400000000000              ; double 65
	.quad	0x405b800000000000              ; double 110
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI32_1:
	.quad	0x4056800000000000              ; double 90
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clPlaceSwipe:                          ; @clPlaceSwipe
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
Lloh620:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh621:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh622:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	tbz	w8, #0, LBB32_9
; %bb.1:
Ltmp256:
Lloh623:
	adrp	x0, l_.str.180@PAGE
Lloh624:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh625:
	adrp	x1, l_.str.727@PAGE
Lloh626:
	add	x1, x1, l_.str.727@PAGEOFF
	bl	_rl_pref_choice
Ltmp257:
; %bb.2:
	adrp	x8, _clSwipeMode@PAGE
	str	w0, [x8, _clSwipeMode@PAGEOFF]
	cmp	w0, #3
	b.hs	LBB32_10
; %bb.3:
Lloh627:
	adrp	x8, _clPanel@PAGE
Lloh628:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbnz	x8, LBB32_7
; %bb.4:
Ltmp258:
	bl	_clShow
Ltmp259:
; %bb.5:
Lloh629:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh630:
	adrp	x8, _clWindow@PAGE
Lloh631:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp260:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp261:
; %bb.6:
Lloh634:
	adrp	x8, _clPanel@PAGE
Lloh635:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbz	x8, LBB32_71
LBB32_7:
Lloh636:
	adrp	x8, _clSwipes@PAGE
Lloh637:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	cbz	x0, LBB32_21
; %bb.8:
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh639:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
	b	LBB32_50
LBB32_9:
	adrp	x8, _clSwipeMode@PAGE
	mov	w9, #3                          ; =0x3
	str	w9, [x8, _clSwipeMode@PAGEOFF]
LBB32_10:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
Lloh640:
	adrp	x8, _clSwipes@PAGE
Lloh641:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh643:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Ltmp339:
	add	x2, sp, #208
	sub	x3, x29, #240
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp340:
; %bb.11:
	mov	x21, x0
	cbz	x0, LBB32_20
; %bb.12:
	ldr	x8, [sp, #224]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.720@PAGE
LBB32_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_14 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.720@PAGEOFF]
LBB32_14:                               ;   Parent Loop BB32_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB32_16
; %bb.15:                               ;   in Loop: Header=BB32_14 Depth=2
Ltmp342:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp343:
LBB32_16:                               ;   in Loop: Header=BB32_14 Depth=2
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x25, lsl #3]
Ltmp344:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp345:
; %bb.17:                               ;   in Loop: Header=BB32_14 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB32_14
; %bb.18:                               ;   in Loop: Header=BB32_13 Depth=1
Ltmp347:
	add	x2, sp, #208
	sub	x3, x29, #240
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp348:
; %bb.19:                               ;   in Loop: Header=BB32_13 Depth=1
	mov	x21, x0
	cbnz	x0, LBB32_13
LBB32_20:
Ltmp357:
	mov	x0, x19
	bl	_objc_release
Ltmp358:
	b	LBB32_69
LBB32_21:
Lloh644:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
Lloh645:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh646:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh647:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp262:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp263:
; %bb.22:
	adrp	x9, _clSwipes@PAGE
	ldr	x8, [x9, _clSwipes@PAGEOFF]
	str	x0, [x9, _clSwipes@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp264:
Lloh648:
	adrp	x0, l_.str.731@PAGE
Lloh649:
	add	x0, x0, l_.str.731@PAGEOFF
	bl	_rl_getClass
Ltmp265:
; %bb.23:
Lloh650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.733@PAGE
Lloh651:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.733@PAGEOFF]
Ltmp266:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp267:
; %bb.24:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh652:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGE
Lloh653:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh655:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp269:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp270:
; %bb.25:
	mov	x19, x0
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Ltmp271:
	add	x2, sp, #144
	add	x3, sp, #400
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp272:
; %bb.26:
	cbz	x0, LBB32_47
; %bb.27:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #16]              ; 16-byte Folded Spill
LBB32_28:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_29 Depth 2
                                        ;       Child Loop BB32_32 Depth 3
	mov	x20, #0                         ; =0x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
LBB32_29:                               ;   Parent Loop BB32_28 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB32_32 Depth 3
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB32_31
; %bb.30:                               ;   in Loop: Header=BB32_29 Depth=2
Ltmp274:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp275:
LBB32_31:                               ;   in Loop: Header=BB32_29 Depth=2
	mov	w25, #0                         ; =0x0
	ldr	x8, [sp, #152]
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	ldr	x9, [x8, x20, lsl #3]
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.734@PAGE
Lloh659:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.734@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh661:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	stp	x9, x8, [sp, #56]               ; 16-byte Folded Spill
Lloh662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh663:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh665:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh667:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
Lloh668:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh669:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.738@PAGE
Lloh671:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.738@PAGEOFF]
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.720@PAGE
Lloh673:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.720@PAGEOFF]
Lloh674:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.740@PAGE
Lloh675:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.740@PAGEOFF]
LBB32_32:                               ;   Parent Loop BB32_28 Depth=1
                                        ;     Parent Loop BB32_29 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Lloh676:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh677:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
Ltmp277:
	bl	_objc_alloc
Ltmp278:
; %bb.33:                               ;   in Loop: Header=BB32_32 Depth=3
Lloh678:
	adrp	x8, _clPanel@PAGE
Lloh679:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp279:
	ldp	x1, x3, [sp, #64]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp280:
; %bb.34:                               ;   in Loop: Header=BB32_32 Depth=3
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
Ltmp281:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp282:
; %bb.35:                               ;   in Loop: Header=BB32_32 Depth=3
Lloh680:
	adrp	x8, _clPanel@PAGE
Lloh681:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp283:
	mov	x0, x23
	mov	x1, x27
	bl	_objc_msgSend
Ltmp284:
; %bb.36:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp285:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp286:
; %bb.37:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp287:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp288:
; %bb.38:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp289:
	mov	x24, x0
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp290:
; %bb.39:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp291:
	mov	x0, x24
	bl	_objc_release
Ltmp292:
; %bb.40:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp293:
	mov	x0, x23
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_rl_when_app_gone
Ltmp294:
; %bb.41:                               ;   in Loop: Header=BB32_32 Depth=3
Lloh682:
	adrp	x8, _clSwipes@PAGE
Lloh683:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Ltmp295:
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
Ltmp296:
; %bb.42:                               ;   in Loop: Header=BB32_32 Depth=3
Ltmp298:
	mov	x0, x23
	bl	_objc_release
Ltmp299:
; %bb.43:                               ;   in Loop: Header=BB32_32 Depth=3
	add	w25, w25, #1
	cmp	w25, #4
	b.ne	LBB32_32
; %bb.44:                               ;   in Loop: Header=BB32_29 Depth=2
	ldp	x0, x20, [sp, #32]              ; 16-byte Folded Reload
	add	x20, x20, #1
	cmp	x20, x0
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	b.ne	LBB32_29
; %bb.45:                               ;   in Loop: Header=BB32_28 Depth=1
Ltmp300:
	add	x2, sp, #144
	add	x3, sp, #400
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp301:
; %bb.46:                               ;   in Loop: Header=BB32_28 Depth=1
	cbnz	x0, LBB32_28
LBB32_47:
Ltmp303:
	mov	x0, x19
	bl	_objc_release
Ltmp304:
; %bb.48:
Ltmp305:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp306:
; %bb.49:
Lloh684:
	adrp	x8, _clSwipes@PAGE
Lloh685:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB32_50:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	bl	_objc_retain
Ltmp307:
	add	x2, sp, #80
	add	x3, sp, #272
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp308:
; %bb.51:
	mov	x21, x0
	cbz	x0, LBB32_68
; %bb.52:
	ldr	x8, [sp, #96]
	ldr	x22, [x8]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.572@PAGE
	mov	x8, #4630544841867001856        ; =0x4043000000000000
	fmov	d8, x8
Lloh686:
	adrp	x8, lCPI32_1@PAGE
Lloh687:
	ldr	d9, [x8, lCPI32_1@PAGEOFF]
Lloh688:
	adrp	x25, l__unnamed_cfstring_.753@PAGE
Lloh689:
	add	x25, x25, l__unnamed_cfstring_.753@PAGEOFF
LBB32_53:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_54 Depth 2
	mov	x24, #0                         ; =0x0
Lloh690:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.720@PAGE
Lloh691:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.720@PAGEOFF]
Lloh692:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.742@PAGE
Lloh693:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.742@PAGEOFF]
Lloh694:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.747@PAGE
Lloh695:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.747@PAGEOFF]
LBB32_54:                               ;   Parent Loop BB32_53 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB32_56
; %bb.55:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp310:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp311:
LBB32_56:                               ;   in Loop: Header=BB32_54 Depth=2
	ldr	x8, [sp, #88]
	ldr	x28, [x8, x24, lsl #3]
Ltmp312:
	mov	x0, x28
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp313:
; %bb.57:                               ;   in Loop: Header=BB32_54 Depth=2
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.572@PAGEOFF]
Lloh696:
	adrp	x8, _clSwipeMode@PAGE
Lloh697:
	ldr	w8, [x8, _clSwipeMode@PAGEOFF]
	cmp	w8, #0
	mov	w8, #8                          ; =0x8
	csel	x8, x8, xzr, eq
Lloh698:
	adrp	x9, lCPI32_0@PAGE
Lloh699:
	add	x9, x9, lCPI32_0@PAGEOFF
	add	x8, x9, x8
	ldr	d0, [x8]
Ltmp314:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp315:
; %bb.58:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp316:
	mov	x20, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x20
Lloh700:
	adrp	x3, l__unnamed_cfstring_.745@PAGE
Lloh701:
	add	x3, x3, l__unnamed_cfstring_.745@PAGEOFF
	bl	_objc_msgSend
Ltmp317:
; %bb.59:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp318:
	mov	x0, x20
	bl	_objc_release
Ltmp319:
; %bb.60:                               ;   in Loop: Header=BB32_54 Depth=2
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.572@PAGEOFF]
Lloh702:
	adrp	x8, _clSwipeMode@PAGE
Lloh703:
	ldr	w8, [x8, _clSwipeMode@PAGEOFF]
	cmp	w8, #0
	fcsel	d0, d9, d8, eq
Ltmp320:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp321:
; %bb.61:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp322:
	mov	x20, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x20
Lloh704:
	adrp	x3, l__unnamed_cfstring_.750@PAGE
Lloh705:
	add	x3, x3, l__unnamed_cfstring_.750@PAGEOFF
	bl	_objc_msgSend
Ltmp323:
; %bb.62:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp324:
	mov	x0, x20
	bl	_objc_release
Ltmp325:
; %bb.63:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp326:
	mov	x0, x28
	mov	x1, x27
Lloh706:
	adrp	x2, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh707:
	add	x2, x2, l__unnamed_nsconstantdoublenumber_@PAGEOFF
	mov	x3, x25
	bl	_objc_msgSend
Ltmp327:
; %bb.64:                               ;   in Loop: Header=BB32_54 Depth=2
Ltmp328:
	mov	x0, x28
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp329:
; %bb.65:                               ;   in Loop: Header=BB32_54 Depth=2
	add	x24, x24, #1
	subs	x21, x21, #1
	b.ne	LBB32_54
; %bb.66:                               ;   in Loop: Header=BB32_53 Depth=1
Ltmp331:
	add	x2, sp, #80
	add	x3, sp, #272
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp332:
; %bb.67:                               ;   in Loop: Header=BB32_53 Depth=1
	mov	x21, x0
	cbnz	x0, LBB32_53
LBB32_68:
Ltmp334:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp335:
LBB32_69:
	ldur	x8, [x29, #-112]
Lloh708:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh709:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh710:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB32_72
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
LBB32_71:
Ltmp336:
Lloh711:
	adrp	x0, l__unnamed_cfstring_.730@PAGE
Lloh712:
	add	x0, x0, l__unnamed_cfstring_.730@PAGEOFF
	bl	_rl_log
Ltmp337:
	b	LBB32_69
LBB32_72:
	bl	___stack_chk_fail
LBB32_73:
Ltmp273:
	b	LBB32_83
LBB32_74:
Ltmp268:
	b	LBB32_83
LBB32_75:
Ltmp309:
	b	LBB32_83
LBB32_76:
Ltmp341:
	b	LBB32_83
LBB32_77:
Ltmp338:
	mov	x19, x0
	cbnz	w1, LBB32_87
	b	LBB32_94
LBB32_78:
Ltmp302:
	b	LBB32_83
LBB32_79:
Ltmp333:
	b	LBB32_83
LBB32_80:
Ltmp349:
	b	LBB32_83
LBB32_81:
Ltmp276:
	b	LBB32_83
LBB32_82:
Ltmp346:
LBB32_83:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB32_87
LBB32_84:
Ltmp330:
	b	LBB32_86
LBB32_85:
Ltmp297:
LBB32_86:
	mov	x19, x0
LBB32_87:
	cmp	w1, #1
	b.ne	LBB32_94
; %bb.88:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp350:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp351:
; %bb.89:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp352:
	str	x0, [sp]
Lloh713:
	adrp	x0, l__unnamed_cfstring_.84@PAGE
Lloh714:
	add	x0, x0, l__unnamed_cfstring_.84@PAGEOFF
	bl	_rl_log
Ltmp353:
; %bb.90:
Ltmp355:
	mov	x0, x19
	bl	_objc_release
Ltmp356:
; %bb.91:
	bl	_objc_end_catch
	b	LBB32_69
LBB32_92:
Ltmp354:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB32_94
LBB32_93:
Ltmp359:
	mov	x19, x0
LBB32_94:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh620, Lloh621, Lloh622
	.loh AdrpAdd	Lloh625, Lloh626
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpAdrp	Lloh630, Lloh632
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpAdrp	Lloh629, Lloh630
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpAdrp	Lloh644, Lloh646
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpLdr	Lloh650, Lloh651
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpAdrp	Lloh652, Lloh654
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpAdrp	Lloh672, Lloh674
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpAdrp	Lloh670, Lloh672
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdrp	Lloh668, Lloh670
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpAdrp	Lloh666, Lloh668
	.loh AdrpLdr	Lloh666, Lloh667
	.loh AdrpAdrp	Lloh664, Lloh666
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpAdrp	Lloh662, Lloh664
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpLdr	Lloh678, Lloh679
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpAdrp	Lloh692, Lloh694
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpAdrp	Lloh690, Lloh692
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpAdd	Lloh698, Lloh699
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpAdd	Lloh700, Lloh701
	.loh AdrpLdr	Lloh702, Lloh703
	.loh AdrpAdd	Lloh704, Lloh705
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpLdrGotLdr	Lloh708, Lloh709, Lloh710
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh713, Lloh714
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp256-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp261-Ltmp256                ;   Call between Ltmp256 and Ltmp261
	.uleb128 Ltmp338-Lfunc_begin8           ;     jumps to Ltmp338
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp261-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp339-Ltmp261                ;   Call between Ltmp261 and Ltmp339
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp340-Ltmp339                ;   Call between Ltmp339 and Ltmp340
	.uleb128 Ltmp341-Lfunc_begin8           ;     jumps to Ltmp341
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp342-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp345-Ltmp342                ;   Call between Ltmp342 and Ltmp345
	.uleb128 Ltmp346-Lfunc_begin8           ;     jumps to Ltmp346
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp347-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp348-Ltmp347                ;   Call between Ltmp347 and Ltmp348
	.uleb128 Ltmp349-Lfunc_begin8           ;     jumps to Ltmp349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp357-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp358-Ltmp357                ;   Call between Ltmp357 and Ltmp358
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp262-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp263-Ltmp262                ;   Call between Ltmp262 and Ltmp263
	.uleb128 Ltmp338-Lfunc_begin8           ;     jumps to Ltmp338
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp263-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp264-Ltmp263                ;   Call between Ltmp263 and Ltmp264
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp264-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp267-Ltmp264                ;   Call between Ltmp264 and Ltmp267
	.uleb128 Ltmp268-Lfunc_begin8           ;     jumps to Ltmp268
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp272-Ltmp269                ;   Call between Ltmp269 and Ltmp272
	.uleb128 Ltmp273-Lfunc_begin8           ;     jumps to Ltmp273
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp274-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp275-Ltmp274                ;   Call between Ltmp274 and Ltmp275
	.uleb128 Ltmp276-Lfunc_begin8           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp277-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp290-Ltmp277                ;   Call between Ltmp277 and Ltmp290
	.uleb128 Ltmp297-Lfunc_begin8           ;     jumps to Ltmp297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp291-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp293-Lfunc_begin8           ; >> Call Site 14 <<
	.uleb128 Ltmp296-Ltmp293                ;   Call between Ltmp293 and Ltmp296
	.uleb128 Ltmp297-Lfunc_begin8           ;     jumps to Ltmp297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp298-Lfunc_begin8           ; >> Call Site 15 <<
	.uleb128 Ltmp299-Ltmp298                ;   Call between Ltmp298 and Ltmp299
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp300-Lfunc_begin8           ; >> Call Site 16 <<
	.uleb128 Ltmp301-Ltmp300                ;   Call between Ltmp300 and Ltmp301
	.uleb128 Ltmp302-Lfunc_begin8           ;     jumps to Ltmp302
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp303-Lfunc_begin8           ; >> Call Site 17 <<
	.uleb128 Ltmp306-Ltmp303                ;   Call between Ltmp303 and Ltmp306
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin8           ; >> Call Site 18 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp307-Lfunc_begin8           ; >> Call Site 19 <<
	.uleb128 Ltmp308-Ltmp307                ;   Call between Ltmp307 and Ltmp308
	.uleb128 Ltmp309-Lfunc_begin8           ;     jumps to Ltmp309
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp310-Lfunc_begin8           ; >> Call Site 20 <<
	.uleb128 Ltmp317-Ltmp310                ;   Call between Ltmp310 and Ltmp317
	.uleb128 Ltmp330-Lfunc_begin8           ;     jumps to Ltmp330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp318-Lfunc_begin8           ; >> Call Site 21 <<
	.uleb128 Ltmp319-Ltmp318                ;   Call between Ltmp318 and Ltmp319
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp320-Lfunc_begin8           ; >> Call Site 22 <<
	.uleb128 Ltmp323-Ltmp320                ;   Call between Ltmp320 and Ltmp323
	.uleb128 Ltmp330-Lfunc_begin8           ;     jumps to Ltmp330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp324-Lfunc_begin8           ; >> Call Site 23 <<
	.uleb128 Ltmp325-Ltmp324                ;   Call between Ltmp324 and Ltmp325
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin8           ; >> Call Site 24 <<
	.uleb128 Ltmp329-Ltmp326                ;   Call between Ltmp326 and Ltmp329
	.uleb128 Ltmp330-Lfunc_begin8           ;     jumps to Ltmp330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp331-Lfunc_begin8           ; >> Call Site 25 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.uleb128 Ltmp333-Lfunc_begin8           ;     jumps to Ltmp333
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp334-Lfunc_begin8           ; >> Call Site 26 <<
	.uleb128 Ltmp335-Ltmp334                ;   Call between Ltmp334 and Ltmp335
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp336-Lfunc_begin8           ; >> Call Site 27 <<
	.uleb128 Ltmp337-Ltmp336                ;   Call between Ltmp336 and Ltmp337
	.uleb128 Ltmp338-Lfunc_begin8           ;     jumps to Ltmp338
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp337-Lfunc_begin8           ; >> Call Site 28 <<
	.uleb128 Ltmp350-Ltmp337                ;   Call between Ltmp337 and Ltmp350
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp350-Lfunc_begin8           ; >> Call Site 29 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin8           ; >> Call Site 30 <<
	.uleb128 Ltmp352-Ltmp351                ;   Call between Ltmp351 and Ltmp352
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp352-Lfunc_begin8           ; >> Call Site 31 <<
	.uleb128 Ltmp353-Ltmp352                ;   Call between Ltmp352 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin8           ;     jumps to Ltmp354
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp355-Lfunc_begin8           ; >> Call Site 32 <<
	.uleb128 Ltmp356-Ltmp355                ;   Call between Ltmp355 and Ltmp356
	.uleb128 Ltmp359-Lfunc_begin8           ;     jumps to Ltmp359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp356-Lfunc_begin8           ; >> Call Site 33 <<
	.uleb128 Lfunc_end8-Ltmp356             ;   Call between Ltmp356 and Lfunc_end8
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
Ltmp544:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp544
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlace
lCPI33_0:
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
Lloh715:
	adrp	x8, _clScreen.0@PAGE
Lloh716:
	ldr	d12, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d0, x8
	fminnm	d8, d12, d0
Lloh717:
	adrp	x8, _clScreen.1@PAGE
Lloh718:
	ldr	d13, [x8, _clScreen.1@PAGEOFF]
Lloh719:
	adrp	x8, lCPI33_0@PAGE
Lloh720:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	fmul	d0, d13, d0
	frinta	d9, d0
	fsub	d0, d12, d8
	fmov	d14, #0.50000000
	fmul	d10, d0, d14
	cmp	w0, #0
	movi.2d	v0, #0000000000000000
	fcsel	d0, d9, d0, ne
	fsub	d11, d13, d0
Lloh721:
	adrp	x8, _clTurned@PAGE
Lloh722:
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
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdrp	Lloh719, Lloh721
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdrp	Lloh717, Lloh719
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpLdr	Lloh715, Lloh716
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clClose_block_invoke
___clClose_block_invoke:                ; @__clClose_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh723, Lloh724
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
	.p2align	2                               ; -- Begin function __clClose_block_invoke.430
___clClose_block_invoke.430:            ; @__clClose_block_invoke.430
	.cfi_startproc
; %bb.0:
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbz	w8, #0, LBB37_2
; %bb.1:
	ret
LBB37_2:
	ldr	x0, [x0, #32]
Lloh725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh726:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
	mov	w2, #1                          ; =0x1
	b	_objc_msgSend
	.loh AdrpLdr	Lloh725, Lloh726
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLook
lCPI38_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLook:                                ; @clLook
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh727:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh728:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh729:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, _clEnabled@PAGE
	ldrb	w8, [x8, _clEnabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB38_42
; %bb.1:
Lloh730:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh731:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh733:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
Ltmp360:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp361:
; %bb.2:
	mov	x19, x0
Lloh734:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh735:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Ltmp363:
	bl	_objc_msgSend
Ltmp364:
; %bb.3:
	adrp	x8, _clSeen@PAGE
	ldr	x9, [x8, _clSeen@PAGEOFF]
	cmp	x0, x9
	b.eq	LBB38_41
; %bb.4:
	str	x0, [x8, _clSeen@PAGEOFF]
Lloh736:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh737:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
Ltmp366:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp367:
; %bb.5:
Lloh738:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh739:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp368:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp369:
; %bb.6:
	cbz	x0, LBB38_40
; %bb.7:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_retain
	mov	x23, x0
Lloh740:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh741:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Ltmp370:
	add	x2, sp, #32
	add	x3, sp, #208
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp371:
; %bb.8:
	mov	x22, x0
	cbz	x0, LBB38_20
; %bb.9:
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh742:
	adrp	x24, l__unnamed_cfstring_.481@PAGE
Lloh743:
	add	x24, x24, l__unnamed_cfstring_.481@PAGEOFF
Lloh744:
	adrp	x25, l__unnamed_cfstring_.486@PAGE
Lloh745:
	add	x25, x25, l__unnamed_cfstring_.486@PAGEOFF
LBB38_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB38_11 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x28, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
LBB38_11:                               ;   Parent Loop BB38_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB38_13
; %bb.12:                               ;   in Loop: Header=BB38_11 Depth=2
Ltmp373:
	mov	x0, x23
	bl	_objc_enumerationMutation
Ltmp374:
LBB38_13:                               ;   in Loop: Header=BB38_11 Depth=2
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x20, lsl #3]
Ltmp375:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp376:
; %bb.14:                               ;   in Loop: Header=BB38_11 Depth=2
	tbnz	w0, #0, LBB38_39
; %bb.15:                               ;   in Loop: Header=BB38_11 Depth=2
Ltmp377:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp378:
; %bb.16:                               ;   in Loop: Header=BB38_11 Depth=2
	tbnz	w0, #0, LBB38_39
; %bb.17:                               ;   in Loop: Header=BB38_11 Depth=2
	add	x20, x20, #1
	subs	x22, x22, #1
	b.ne	LBB38_11
; %bb.18:                               ;   in Loop: Header=BB38_10 Depth=1
Ltmp380:
	add	x2, sp, #32
	add	x3, sp, #208
	mov	x0, x23
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp381:
; %bb.19:                               ;   in Loop: Header=BB38_10 Depth=1
	mov	x22, x0
	cbnz	x0, LBB38_10
LBB38_20:
Ltmp385:
	mov	x0, x23
	bl	_objc_release
Ltmp386:
; %bb.21:
Ltmp387:
Lloh746:
	adrp	x0, l_.str.180@PAGE
Lloh747:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh748:
	adrp	x1, l_.str.487@PAGE
Lloh749:
	add	x1, x1, l_.str.487@PAGEOFF
	bl	_rl_pref_bool
Ltmp388:
; %bb.22:
	cbz	w0, LBB38_38
; %bb.23:
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
Ltmp389:
Lloh750:
	adrp	x0, l__unnamed_nsarray_.544@PAGE
Lloh751:
	add	x0, x0, l__unnamed_nsarray_.544@PAGEOFF
	add	x2, sp, #144
	sub	x3, x29, #224
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp390:
; %bb.24:
	mov	x24, x0
	cbz	x0, LBB38_36
; %bb.25:
	ldr	x8, [sp, #160]
	ldr	x25, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.546@PAGE
LBB38_26:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB38_27 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
LBB38_27:                               ;   Parent Loop BB38_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB38_29
; %bb.28:                               ;   in Loop: Header=BB38_27 Depth=2
Ltmp391:
Lloh752:
	adrp	x0, l__unnamed_nsarray_.544@PAGE
Lloh753:
	add	x0, x0, l__unnamed_nsarray_.544@PAGEOFF
	bl	_objc_enumerationMutation
Ltmp392:
LBB38_29:                               ;   in Loop: Header=BB38_27 Depth=2
	ldr	x8, [sp, #152]
	ldr	x27, [x8, x20, lsl #3]
Ltmp393:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp394:
; %bb.30:                               ;   in Loop: Header=BB38_27 Depth=2
Ltmp395:
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x22
	bl	_objc_msgSend
Ltmp396:
; %bb.31:                               ;   in Loop: Header=BB38_27 Depth=2
Ltmp398:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp399:
; %bb.32:                               ;   in Loop: Header=BB38_27 Depth=2
	cbnz	w21, LBB38_44
; %bb.33:                               ;   in Loop: Header=BB38_27 Depth=2
	add	x20, x20, #1
	subs	x24, x24, #1
	b.ne	LBB38_27
; %bb.34:                               ;   in Loop: Header=BB38_26 Depth=1
Ltmp400:
	add	x2, sp, #144
	sub	x3, x29, #224
Lloh754:
	adrp	x0, l__unnamed_nsarray_.544@PAGE
Lloh755:
	add	x0, x0, l__unnamed_nsarray_.544@PAGEOFF
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp401:
; %bb.35:                               ;   in Loop: Header=BB38_26 Depth=1
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.546@PAGE
	cbnz	x0, LBB38_26
LBB38_36:
Ltmp413:
	mov	x0, x23
	bl	_objc_release
Ltmp414:
; %bb.37:
Ltmp415:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp416:
LBB38_38:
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.611@PAGE
Lloh757:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.611@PAGEOFF]
Ltmp417:
Lloh758:
	adrp	x3, ___block_literal_global.626@PAGE
Lloh759:
	add	x3, x3, ___block_literal_global.626@PAGEOFF
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_clFetch
Ltmp418:
	b	LBB38_40
LBB38_39:
Ltmp383:
	mov	x0, x23
	bl	_objc_release
Ltmp384:
LBB38_40:
Ltmp427:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp428:
LBB38_41:
Ltmp429:
	mov	x0, x19
	bl	_objc_release
Ltmp430:
LBB38_42:
	ldur	x8, [x29, #-96]
Lloh760:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh761:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh762:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB38_49
; %bb.43:
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB38_44:
Ltmp403:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp404:
; %bb.45:
	mov	x21, x0
Lloh763:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh764:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
	add	x8, sp, #104
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #104]
Lloh765:
	adrp	x9, lCPI38_0@PAGE
Lloh766:
	ldr	d0, [x9, lCPI38_0@PAGEOFF]
	str	d0, [sp, #112]
	add	x8, x8, #16
	adrp	x16, ___clTakeImage_block_invoke@PAGE
	add	x16, x16, ___clTakeImage_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh767:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGE
Lloh768:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGEOFF
	stp	x16, x8, [sp, #120]
	str	x27, [sp, #136]
Ltmp405:
	add	x3, sp, #104
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x21
	bl	_clFetch
Ltmp406:
; %bb.46:
Ltmp407:
	mov	x0, x21
	bl	_objc_release
Ltmp408:
; %bb.47:
Ltmp409:
	mov	x0, x23
	bl	_objc_release
Ltmp410:
; %bb.48:
Ltmp411:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp412:
	b	LBB38_40
LBB38_49:
	bl	___stack_chk_fail
LBB38_50:
Ltmp402:
	b	LBB38_58
LBB38_51:
Ltmp382:
	b	LBB38_58
LBB38_52:
Ltmp372:
	b	LBB38_58
LBB38_53:
Ltmp365:
	b	LBB38_58
LBB38_54:
Ltmp362:
	b	LBB38_58
LBB38_55:
Ltmp419:
	b	LBB38_58
LBB38_56:
Ltmp397:
	b	LBB38_58
LBB38_57:
Ltmp379:
LBB38_58:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB38_65
; %bb.59:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp420:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp421:
; %bb.60:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp422:
	str	x0, [sp]
Lloh769:
	adrp	x0, l__unnamed_cfstring_.490@PAGE
Lloh770:
	add	x0, x0, l__unnamed_cfstring_.490@PAGEOFF
	bl	_rl_log
Ltmp423:
; %bb.61:
Ltmp425:
	mov	x0, x19
	bl	_objc_release
Ltmp426:
; %bb.62:
	bl	_objc_end_catch
	b	LBB38_42
LBB38_63:
Ltmp424:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB38_65
LBB38_64:
Ltmp431:
	mov	x19, x0
LBB38_65:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh727, Lloh728, Lloh729
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpAdrp	Lloh730, Lloh732
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpAdd	Lloh744, Lloh745
	.loh AdrpAdd	Lloh742, Lloh743
	.loh AdrpAdd	Lloh748, Lloh749
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpAdd	Lloh750, Lloh751
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpLdrGotLdr	Lloh760, Lloh761, Lloh762
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpLdr	Lloh765, Lloh766
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpAdd	Lloh769, Lloh770
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table38:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp360-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp361-Ltmp360                ;   Call between Ltmp360 and Ltmp361
	.uleb128 Ltmp362-Lfunc_begin9           ;     jumps to Ltmp362
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp365-Lfunc_begin9           ;     jumps to Ltmp365
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp366-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp369-Ltmp366                ;   Call between Ltmp366 and Ltmp369
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp369-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp370-Ltmp369                ;   Call between Ltmp369 and Ltmp370
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp370-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp371-Ltmp370                ;   Call between Ltmp370 and Ltmp371
	.uleb128 Ltmp372-Lfunc_begin9           ;     jumps to Ltmp372
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp373-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp378-Ltmp373                ;   Call between Ltmp373 and Ltmp378
	.uleb128 Ltmp379-Lfunc_begin9           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp380-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp381-Ltmp380                ;   Call between Ltmp380 and Ltmp381
	.uleb128 Ltmp382-Lfunc_begin9           ;     jumps to Ltmp382
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp387-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp388-Ltmp387                ;   Call between Ltmp387 and Ltmp388
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp390-Ltmp389                ;   Call between Ltmp389 and Ltmp390
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp391-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp396-Ltmp391                ;   Call between Ltmp391 and Ltmp396
	.uleb128 Ltmp397-Lfunc_begin9           ;     jumps to Ltmp397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp398-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp401-Ltmp400                ;   Call between Ltmp400 and Ltmp401
	.uleb128 Ltmp402-Lfunc_begin9           ;     jumps to Ltmp402
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp413-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp416-Ltmp413                ;   Call between Ltmp413 and Ltmp416
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp417-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp383-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp430-Ltmp383                ;   Call between Ltmp383 and Ltmp430
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp406-Ltmp403                ;   Call between Ltmp403 and Ltmp406
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp407-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp412-Ltmp407                ;   Call between Ltmp407 and Ltmp412
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp412-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp420-Ltmp412                ;   Call between Ltmp412 and Ltmp420
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp420-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp421-Ltmp420                ;   Call between Ltmp420 and Ltmp421
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp421-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp422-Ltmp421                ;   Call between Ltmp421 and Ltmp422
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp422-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp423-Ltmp422                ;   Call between Ltmp422 and Ltmp423
	.uleb128 Ltmp424-Lfunc_begin9           ;     jumps to Ltmp424
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp425-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp426-Ltmp425                ;   Call between Ltmp425 and Ltmp426
	.uleb128 Ltmp431-Lfunc_begin9           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp426-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Lfunc_end9-Ltmp426             ;   Call between Ltmp426 and Lfunc_end9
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
Ltmp545:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp545
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clScene
_clScene:                               ; @clScene
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh771:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh772:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh773:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh774:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh775:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh777:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp432:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp433:
; %bb.1:
	mov	x20, x0
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.628@PAGE
Lloh779:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.628@PAGEOFF]
Ltmp434:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp435:
; %bb.2:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.630@PAGE
Lloh781:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.630@PAGEOFF]
Ltmp437:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp438:
; %bb.3:
	mov	x26, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x26, LBB39_27
LBB39_4:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Ltmp440:
Lloh782:
	adrp	x0, l_.str.631@PAGE
Lloh783:
	add	x0, x0, l_.str.631@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp441:
; %bb.5:
	mov	x19, x0
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Ltmp442:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp443:
; %bb.6:
	mov	x20, #0                         ; =0x0
	mov	x22, x0
	cbz	x0, LBB39_23
; %bb.7:
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.462@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.635@PAGE
LBB39_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB39_9 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.633@PAGEOFF]
	ldr	x24, [x9, _OBJC_SELECTOR_REFERENCES_.462@PAGEOFF]
	ldr	x25, [x10, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
LBB39_9:                                ;   Parent Loop BB39_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB39_11
; %bb.10:                               ;   in Loop: Header=BB39_9 Depth=2
Ltmp444:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp445:
LBB39_11:                               ;   in Loop: Header=BB39_9 Depth=2
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x21, lsl #3]
Ltmp446:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp447:
; %bb.12:                               ;   in Loop: Header=BB39_9 Depth=2
Ltmp448:
	mov	x27, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp449:
; %bb.13:                               ;   in Loop: Header=BB39_9 Depth=2
Ltmp450:
	mov	x26, x0
	mov	x0, x27
	bl	_objc_release
Ltmp451:
; %bb.14:                               ;   in Loop: Header=BB39_9 Depth=2
	cbz	x26, LBB39_19
; %bb.15:                               ;   in Loop: Header=BB39_9 Depth=2
	cbnz	x20, LBB39_17
; %bb.16:                               ;   in Loop: Header=BB39_9 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x20, x0
LBB39_17:                               ;   in Loop: Header=BB39_9 Depth=2
Ltmp452:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp453:
; %bb.18:                               ;   in Loop: Header=BB39_9 Depth=2
	cbz	x0, LBB39_25
LBB39_19:                               ;   in Loop: Header=BB39_9 Depth=2
Ltmp456:
	mov	x0, x26
	bl	_objc_release
Ltmp457:
; %bb.20:                               ;   in Loop: Header=BB39_9 Depth=2
	add	x21, x21, #1
	subs	x22, x22, #1
	b.ne	LBB39_9
; %bb.21:                               ;   in Loop: Header=BB39_8 Depth=1
Ltmp458:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp459:
; %bb.22:                               ;   in Loop: Header=BB39_8 Depth=1
	mov	x22, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.462@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.635@PAGE
	cbnz	x0, LBB39_8
LBB39_23:
Ltmp460:
	mov	x0, x19
	bl	_objc_release
Ltmp461:
; %bb.24:
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x26, x0
	b	LBB39_26
LBB39_25:
Ltmp454:
	mov	x0, x19
	bl	_objc_release
Ltmp455:
LBB39_26:
Ltmp462:
	mov	x0, x20
	bl	_objc_release
Ltmp463:
LBB39_27:
	ldur	x8, [x29, #-96]
Lloh786:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh787:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh788:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB39_29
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
	tbz	x16, #62, Ltmp546
	brk	#0xc471
Ltmp546:
	b	_objc_autoreleaseReturnValue
LBB39_29:
	bl	___stack_chk_fail
LBB39_30:
Ltmp439:
	b	LBB39_32
LBB39_31:
Ltmp436:
LBB39_32:
	cmp	w1, #1
	b.ne	LBB39_35
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB39_4
LBB39_34:
Ltmp464:
LBB39_35:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpAdrp	Lloh774, Lloh776
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdrGotLdr	Lloh771, Lloh772, Lloh773
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpLdrGotLdr	Lloh786, Lloh787, Lloh788
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp432-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp435-Ltmp432                ;   Call between Ltmp432 and Ltmp435
	.uleb128 Ltmp436-Lfunc_begin10          ;     jumps to Ltmp436
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp435-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp437-Ltmp435                ;   Call between Ltmp435 and Ltmp437
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp438-Ltmp437                ;   Call between Ltmp437 and Ltmp438
	.uleb128 Ltmp439-Lfunc_begin10          ;     jumps to Ltmp439
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp438-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp440-Ltmp438                ;   Call between Ltmp438 and Ltmp440
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp440-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp451-Ltmp440                ;   Call between Ltmp440 and Ltmp451
	.uleb128 Ltmp464-Lfunc_begin10          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp452-Ltmp451                ;   Call between Ltmp451 and Ltmp452
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp452-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp461-Ltmp452                ;   Call between Ltmp452 and Ltmp461
	.uleb128 Ltmp464-Lfunc_begin10          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp454-Ltmp461                ;   Call between Ltmp461 and Ltmp454
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp463-Ltmp454                ;   Call between Ltmp454 and Ltmp463
	.uleb128 Ltmp464-Lfunc_begin10          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp463-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Lfunc_end10-Ltmp463            ;   Call between Ltmp463 and Lfunc_end10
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
Ltmp547:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp547
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLayPanel
lCPI40_0:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI40_1:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI40_2:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI40_3:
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
Lloh789:
	adrp	x8, _clScreen.0@PAGE
Lloh790:
	ldr	d0, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d8, d0, d1
Lloh791:
	adrp	x8, _clScreen.1@PAGE
Lloh792:
	ldr	d0, [x8, _clScreen.1@PAGEOFF]
Lloh793:
	adrp	x8, lCPI40_0@PAGE
Lloh794:
	ldr	d1, [x8, lCPI40_0@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d9, d0
	adrp	x21, _clTurned@PAGE
	ldr	x22, [x21, _clTurned@PAGEOFF]
	adrp	x20, _clPanel@PAGE
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh795:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh796:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh798:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	add	x2, sp, #48
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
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
Lloh801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.641@PAGE
Lloh802:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.641@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x21, _clTurned@PAGEOFF]
	cmp	x8, #2
	b.eq	LBB40_3
; %bb.1:
	cmp	x8, #3
	b.ne	LBB40_4
; %bb.2:
Lloh803:
	adrp	x8, lCPI40_2@PAGE
Lloh804:
	ldr	d0, [x8, lCPI40_2@PAGEOFF]
	b	LBB40_5
LBB40_3:
Lloh805:
	adrp	x8, lCPI40_1@PAGE
Lloh806:
	ldr	d0, [x8, lCPI40_1@PAGEOFF]
	b	LBB40_5
LBB40_4:
	cmp	x8, #4
Lloh807:
	adrp	x8, lCPI40_3@PAGE
Lloh808:
	ldr	d0, [x8, lCPI40_3@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d0, d1, eq
LBB40_5:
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
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpLdr	Lloh799, Lloh800
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpLdrGot	Lloh795, Lloh796
	.loh AdrpAdrp	Lloh793, Lloh795
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpAdrp	Lloh791, Lloh793
	.loh AdrpLdr	Lloh791, Lloh792
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdr	Lloh807, Lloh808
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWatch
lCPI41_0:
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
Lloh809:
	adrp	x9, lCPI41_0@PAGE
Lloh810:
	ldr	d0, [x9, lCPI41_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clWatch_block_invoke@PAGE
	add	x16, x16, ___clWatch_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh811:
	adrp	x8, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh812:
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
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clShow_block_invoke
___clShow_block_invoke:                 ; @__clShow_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh813:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh814:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh813, Lloh814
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
	mov	x21, x3
	mov	x20, x2
	mov	x22, x1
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
	cmp	w8, #1
	b.ne	LBB43_6
; %bb.1:
	adrp	x23, _clQueue@PAGE
	ldr	x8, [x23, _clQueue@PAGEOFF]
	cbnz	x8, LBB43_3
; %bb.2:
Lloh815:
	adrp	x0, l_.str.586@PAGE
Lloh816:
	add	x0, x0, l_.str.586@PAGEOFF
	bl	_rl_getClass
	bl	_objc_opt_new
	ldr	x8, [x23, _clQueue@PAGEOFF]
	str	x0, [x23, _clQueue@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _clQueue@PAGEOFF]
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.588@PAGE
Lloh818:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.588@PAGEOFF]
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
LBB43_3:
Lloh819:
	adrp	x0, l_.str.589@PAGE
Lloh820:
	add	x0, x0, l_.str.589@PAGEOFF
	bl	_rl_getClass
	bl	_objc_alloc
Lloh821:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.591@PAGE
Lloh822:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.591@PAGEOFF]
	mov	x2, x19
	mov	x3, x22
	mov	x4, x20
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x0, LBB43_5
; %bb.4:
	bl	_CFAbsoluteTimeGetCurrent
Lloh823:
	adrp	x8, _clAsked@PAGE
	str	d0, [x8, _clAsked@PAGEOFF]
	ldr	x0, [x23, _clQueue@PAGEOFF]
Lloh824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
Lloh826:
	adrp	x8, _clSeen@PAGE
Lloh827:
	ldr	x1, [x8, _clSeen@PAGEOFF]
	mov	x0, x22
	mov	w2, #80                         ; =0x50
	mov	x3, x21
	bl	_clWait
LBB43_5:
	mov	x0, x22
	bl	_objc_release
LBB43_6:
	mov	x0, x21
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
	tbz	x16, #62, Ltmp548
	brk	#0xc471
Ltmp548:
	b	_objc_release
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpAdd	Lloh815, Lloh816
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdrp	Lloh823, Lloh824
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __clTakeImage_block_invoke
lCPI44_0:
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
Lloh828:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh829:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh830:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	_objc_retain
	mov	x19, x0
Lloh831:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGE
Lloh832:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGEOFF]
Lloh833:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGE
Lloh834:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGEOFF]
Lloh835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh836:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh837:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh838:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
	bl	_objc_msgSend
Lloh839:
	adrp	x8, lCPI44_0@PAGE
Lloh840:
	ldr	d1, [x8, lCPI44_0@PAGEOFF]
	fmul	d8, d0, d1
	ldr	x0, [x22, #32]
Lloh841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh842:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh844:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
	str	x0, [sp, #8]
	str	d8, [sp]
Lloh845:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh846:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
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
Lloh847:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh848:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
Lloh849:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh850:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
	mov	x0, x19
	mov	x1, x25
	bl	_objc_msgSend
	cbz	x0, LBB44_6
; %bb.1:
Lloh851:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh852:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	tbz	w0, #0, LBB44_6
; %bb.2:
Lloh853:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.604@PAGE
Lloh854:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.604@PAGEOFF]
Lloh855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh856:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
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
	cbz	x0, LBB44_7
; %bb.3:
	stp	x24, x23, [sp, #24]             ; 16-byte Folded Spill
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x26
	bl	_objc_retainAutorelease
Lloh857:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.608@PAGE
Lloh858:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.608@PAGEOFF]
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
Lloh859:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.609@PAGE
Lloh860:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.609@PAGEOFF]
Lloh861:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.611@PAGE
Lloh862:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.611@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x22, #0                         ; =0x0
Lloh863:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.616@PAGE
Lloh864:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.616@PAGEOFF]
	mov	w23, #16                        ; =0x10
Lloh865:
	adrp	x28, l__unnamed_cfstring_.614@PAGE
Lloh866:
	add	x28, x28, l__unnamed_cfstring_.614@PAGEOFF
LBB44_4:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w8, [x24, x22]
	str	x8, [sp]
	mov	x0, x25
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB44_4
; %bb.5:
	ldp	x23, x22, [sp, #32]             ; 16-byte Folded Reload
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB44_8
LBB44_6:
Lloh867:
	adrp	x0, l__unnamed_cfstring_.560@PAGE
Lloh868:
	add	x0, x0, l__unnamed_cfstring_.560@PAGEOFF
	bl	_rl_log
	b	LBB44_13
LBB44_7:
	mov	x25, #0                         ; =0x0
LBB44_8:
	mov	x0, x26
	bl	_objc_release
	cbz	x25, LBB44_11
; %bb.9:
	mov	w8, #50049                      ; =0xc381
	movk	w8, #457, lsl #16
	cmp	x24, x8
	b.hs	LBB44_11
; %bb.10:
Lloh869:
	adrp	x8, l__unnamed_cfstring_.104@PAGE
Lloh870:
	add	x8, x8, l__unnamed_cfstring_.104@PAGEOFF
	str	x20, [sp, #80]
Lloh871:
	adrp	x9, l__unnamed_cfstring_.568@PAGE
Lloh872:
	add	x9, x9, l__unnamed_cfstring_.568@PAGEOFF
	stp	x8, x9, [sp, #48]
	ldr	x0, [x22, #32]
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh873:
	adrp	x8, l__unnamed_cfstring_.571@PAGE
Lloh874:
	add	x8, x8, l__unnamed_cfstring_.571@PAGEOFF
	stp	x0, x25, [sp, #88]
Lloh875:
	adrp	x9, l__unnamed_cfstring_.164@PAGE
Lloh876:
	add	x9, x9, l__unnamed_cfstring_.164@PAGEOFF
	stp	x8, x9, [sp, #64]
Lloh877:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.572@PAGE
Lloh878:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.572@PAGEOFF]
Lloh879:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.574@PAGE
Lloh880:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.574@PAGEOFF]
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
Lloh881:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGE
Lloh882:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGEOFF]
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
	add	x2, sp, #80
	add	x3, sp, #48
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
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
Lloh887:
	adrp	x0, l__unnamed_cfstring_.582@PAGE
Lloh888:
	add	x0, x0, l__unnamed_cfstring_.582@PAGEOFF
	b	LBB44_12
LBB44_11:
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.562@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.562@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	str	x24, [sp]
Lloh891:
	adrp	x0, l__unnamed_cfstring_.565@PAGE
Lloh892:
	add	x0, x0, l__unnamed_cfstring_.565@PAGEOFF
LBB44_12:
	bl	_rl_log
	mov	x0, x25
	bl	_objc_release
LBB44_13:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh893:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh894:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh895:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB44_15
; %bb.14:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB44_15:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpLdr	Lloh843, Lloh844
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpAdrp	Lloh839, Lloh841
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpAdrp	Lloh833, Lloh835
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpAdrp	Lloh831, Lloh833
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpLdrGotLdr	Lloh828, Lloh829, Lloh830
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpLdr	Lloh855, Lloh856
	.loh AdrpAdrp	Lloh853, Lloh855
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpLdr	Lloh863, Lloh864
	.loh AdrpLdr	Lloh861, Lloh862
	.loh AdrpAdrp	Lloh859, Lloh861
	.loh AdrpLdr	Lloh859, Lloh860
	.loh AdrpLdr	Lloh857, Lloh858
	.loh AdrpAdd	Lloh867, Lloh868
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpAdrp	Lloh881, Lloh883
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpLdr	Lloh879, Lloh880
	.loh AdrpAdrp	Lloh877, Lloh879
	.loh AdrpLdr	Lloh877, Lloh878
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpAdd	Lloh873, Lloh874
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpAdd	Lloh869, Lloh870
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpLdrGotLdr	Lloh893, Lloh894, Lloh895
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
	cbnz	x0, LBB45_2
; %bb.1:
	mov	w0, #5                          ; =0x5
	mov	w1, #1                          ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh897:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh898:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh899:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
Lloh900:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh901:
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
LBB45_2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp549
	brk	#0xc471
Ltmp549:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpLdr	Lloh896, Lloh897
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
Lloh902:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh903:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh904:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x27, x0
Lloh905:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh906:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh907:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh908:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh909:
	adrp	x8, l__unnamed_cfstring_.571@PAGE
Lloh910:
	add	x8, x8, l__unnamed_cfstring_.571@PAGEOFF
Lloh911:
	adrp	x9, l__unnamed_cfstring_.112@PAGE
Lloh912:
	add	x9, x9, l__unnamed_cfstring_.112@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh913:
	adrp	x8, _clKept@PAGE
Lloh914:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_retain
	mov	x23, x0
Lloh915:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh916:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB46_8
; %bb.1:
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x22, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
LBB46_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB46_3 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
LBB46_3:                                ;   Parent Loop BB46_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB46_5
; %bb.4:                                ;   in Loop: Header=BB46_3 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB46_5:                                ;   in Loop: Header=BB46_3 Depth=2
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
	cbnz	w28, LBB46_24
; %bb.6:                                ;   in Loop: Header=BB46_3 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	mov	x27, x19
	b.ne	LBB46_3
; %bb.7:                                ;   in Loop: Header=BB46_2 Depth=1
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
	cbnz	x0, LBB46_2
LBB46_8:
	str	x27, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh917:
	adrp	x8, _clRecent@PAGE
Lloh918:
	ldr	x0, [x8, _clRecent@PAGEOFF]
Lloh919:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.619@PAGE
Lloh920:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.619@PAGEOFF]
	bl	_objc_msgSend
	add	x2, sp, #32
	add	x3, sp, #160
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB46_17
; %bb.9:
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
LBB46_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB46_11 Depth 2
	mov	x21, #0                         ; =0x0
Lloh921:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh922:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
Lloh923:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh924:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
LBB46_11:                               ;   Parent Loop BB46_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB46_13
; %bb.12:                               ;   in Loop: Header=BB46_11 Depth=2
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB46_13:                               ;   in Loop: Header=BB46_11 Depth=2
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
	cbz	w19, LBB46_15
; %bb.14:                               ;   in Loop: Header=BB46_11 Depth=2
	mov	x0, x27
	bl	_clDrop
Lloh925:
	adrp	x8, _clRecent@PAGE
Lloh926:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
LBB46_15:                               ;   in Loop: Header=BB46_11 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	b.ne	LBB46_11
; %bb.16:                               ;   in Loop: Header=BB46_10 Depth=1
	add	x2, sp, #32
	add	x3, sp, #160
	ldp	x1, x0, [sp]                    ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB46_10
LBB46_17:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Lloh927:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGE
Lloh928:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGEOFF]
Lloh929:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh930:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh931:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh932:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Lloh933:
	adrp	x3, l__unnamed_cfstring_.133@PAGE
Lloh934:
	add	x3, x3, l__unnamed_cfstring_.133@PAGEOFF
	ldr	x21, [sp, #16]                  ; 8-byte Folded Reload
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	adrp	x9, _clRecent@PAGE
	ldr	x0, [x9, _clRecent@PAGEOFF]
Lloh935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.207@PAGE
Lloh936:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.207@PAGEOFF]
	mov	x2, x21
	mov	x21, x9
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh937:
	adrp	x0, l_.str.180@PAGE
Lloh938:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh939:
	adrp	x1, l_.str.622@PAGE
Lloh940:
	add	x1, x1, l_.str.622@PAGEOFF
	bl	_rl_pref_double
	fcvtzs	x8, d0
	cmp	x8, #10
	mov	w9, #100                        ; =0x64
	csel	x28, x9, x8, lt
Lloh941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh942:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #1
	b.lt	LBB46_23
; %bb.18:
	mov	x23, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
Lloh943:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh944:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
Lloh945:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh946:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
	str	x8, [sp, #8]                    ; 8-byte Folded Spill
Lloh947:
	adrp	x26, l__unnamed_cfstring_.104@PAGE
Lloh948:
	add	x26, x26, l__unnamed_cfstring_.104@PAGEOFF
LBB46_19:                               ; =>This Inner Loop Header: Depth=1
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
	b.ge	LBB46_21
; %bb.20:                               ;   in Loop: Header=BB46_19 Depth=1
	cbz	w8, LBB46_22
LBB46_21:                               ;   in Loop: Header=BB46_19 Depth=1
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
LBB46_22:                               ;   in Loop: Header=BB46_19 Depth=1
	add	x23, x23, #1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x23, x0
	b.lt	LBB46_19
LBB46_23:
	bl	_clSave
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	b	LBB46_25
LBB46_24:
	mov	x0, x19
	bl	_clDrop
	mov	x0, x23
	bl	_objc_release
LBB46_25:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh949:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh950:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh951:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB46_27
; %bb.26:
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB46_27:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpLdr	Lloh913, Lloh914
	.loh AdrpAdd	Lloh911, Lloh912
	.loh AdrpAdd	Lloh909, Lloh910
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpLdrGotLdr	Lloh902, Lloh903, Lloh904
	.loh AdrpLdr	Lloh919, Lloh920
	.loh AdrpAdrp	Lloh917, Lloh919
	.loh AdrpLdr	Lloh917, Lloh918
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdrp	Lloh921, Lloh923
	.loh AdrpLdr	Lloh921, Lloh922
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpAdd	Lloh939, Lloh940
	.loh AdrpAdd	Lloh937, Lloh938
	.loh AdrpLdr	Lloh935, Lloh936
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpLdr	Lloh931, Lloh932
	.loh AdrpLdr	Lloh929, Lloh930
	.loh AdrpAdrp	Lloh927, Lloh929
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpAdd	Lloh947, Lloh948
	.loh AdrpLdr	Lloh945, Lloh946
	.loh AdrpAdrp	Lloh943, Lloh945
	.loh AdrpLdr	Lloh943, Lloh944
	.loh AdrpLdrGotLdr	Lloh949, Lloh950, Lloh951
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWait
lCPI47_0:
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
Lloh952:
	adrp	x8, _clGeneration@PAGE
Lloh953:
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
Lloh954:
	adrp	x9, lCPI47_0@PAGE
Lloh955:
	ldr	d0, [x9, lCPI47_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clWait_block_invoke@PAGE
	add	x16, x16, ___clWait_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh956:
	adrp	x8, "___block_descriptor_68_e8_32s40bs_e5_v8?0l"@PAGE
Lloh957:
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
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpLdr	Lloh952, Lloh953
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWait_block_invoke
___clWait_block_invoke:                 ; @__clWait_block_invoke
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
	b.ne	LBB48_14
; %bb.1:
	mov	x19, x0
	ldr	x8, [x0, #48]
Lloh958:
	adrp	x9, _clGeneration@PAGE
Lloh959:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB48_14
; %bb.2:
	ldr	x8, [x19, #56]
Lloh960:
	adrp	x9, _clSeen@PAGE
Lloh961:
	ldr	x9, [x9, _clSeen@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB48_14
; %bb.3:
	ldr	x0, [x19, #32]
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.595@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.595@PAGEOFF]
Ltmp465:
	bl	_objc_msgSend
Ltmp466:
; %bb.4:
	tbz	w0, #0, LBB48_11
; %bb.5:
	ldp	x0, x20, [x19, #32]
Lloh964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh965:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
Ltmp471:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp472:
; %bb.6:
	mov	x19, x0
	mov	x8, x20
	ldr	x9, [x8, #16]!
Ltmp473:
	mov	x0, x20
	mov	x1, x19
	blraa	x9, x8
Ltmp474:
; %bb.7:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB48_14
; %bb.8:
Lloh966:
	adrp	x8, _clPanel@PAGE
Lloh967:
	ldr	x0, [x8, _clPanel@PAGEOFF]
Lloh968:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh969:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp475:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp476:
; %bb.9:
	mov	x19, x0
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp477:
	bl	_objc_msgSend
Ltmp478:
; %bb.10:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp550
	brk	#0xc471
Ltmp550:
	b	_objc_release
LBB48_11:
	ldr	w8, [x19, #64]
	subs	w2, w8, #1
	b.lt	LBB48_13
; %bb.12:
	ldr	x1, [x19, #56]
	ldp	x0, x3, [x19, #32]
Ltmp469:
	bl	_clWait
Ltmp470:
	b	LBB48_14
LBB48_13:
Ltmp467:
Lloh972:
	adrp	x0, l__unnamed_cfstring_.598@PAGE
Lloh973:
	add	x0, x0, l__unnamed_cfstring_.598@PAGEOFF
	bl	_rl_log
Ltmp468:
LBB48_14:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB48_15:
Ltmp479:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB48_19
; %bb.16:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp480:
	str	x0, [sp]
Lloh974:
	adrp	x0, l__unnamed_cfstring_.490@PAGE
Lloh975:
	add	x0, x0, l__unnamed_cfstring_.490@PAGEOFF
	bl	_rl_log
Ltmp481:
; %bb.17:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp551
	brk	#0xc471
Ltmp551:
	b	_objc_end_catch
LBB48_18:
Ltmp482:
	mov	x19, x0
	bl	_objc_end_catch
LBB48_19:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpAdrp	Lloh966, Lloh968
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdd	Lloh972, Lloh973
	.loh AdrpAdd	Lloh974, Lloh975
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table48:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp465-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp474-Ltmp465                ;   Call between Ltmp465 and Ltmp474
	.uleb128 Ltmp479-Lfunc_begin11          ;     jumps to Ltmp479
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp474-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp475-Ltmp474                ;   Call between Ltmp474 and Ltmp475
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp475-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp478-Ltmp475                ;   Call between Ltmp475 and Ltmp478
	.uleb128 Ltmp479-Lfunc_begin11          ;     jumps to Ltmp479
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp478-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp469-Ltmp478                ;   Call between Ltmp478 and Ltmp469
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp469-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp468-Ltmp469                ;   Call between Ltmp469 and Ltmp468
	.uleb128 Ltmp479-Lfunc_begin11          ;     jumps to Ltmp479
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp468-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp480-Ltmp468                ;   Call between Ltmp468 and Ltmp480
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp481-Ltmp480                ;   Call between Ltmp480 and Ltmp481
	.uleb128 Ltmp482-Lfunc_begin11          ;     jumps to Ltmp482
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp481-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Lfunc_end11-Ltmp481            ;   Call between Ltmp481 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp552:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp552
Lttbase11:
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
	tbz	x16, #62, Ltmp553
	brk	#0xc471
Ltmp553:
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
Lloh976:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh977:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh978:
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	_objc_retain
	mov	x19, x0
Lloh979:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh980:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB50_3
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	lsr	x8, x0, #5
	cmp	x8, #3124
	b.hi	LBB50_3
; %bb.2:
Lloh981:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh982:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #8]
Lloh983:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.619@PAGE
Lloh984:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.619@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	str	x0, [sp, #16]
Lloh985:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGE
Lloh986:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.575@PAGEOFF]
Lloh987:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh988:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh989:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh990:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	bl	_clAdd
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB50_3:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #24]
Lloh991:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh992:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh993:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB50_5
; %bb.4:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB50_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh979, Lloh980
	.loh AdrpLdrGotLdr	Lloh976, Lloh977, Lloh978
	.loh AdrpLdr	Lloh989, Lloh990
	.loh AdrpLdr	Lloh987, Lloh988
	.loh AdrpAdrp	Lloh985, Lloh987
	.loh AdrpLdr	Lloh985, Lloh986
	.loh AdrpLdr	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpLdrGotLdr	Lloh991, Lloh992, Lloh993
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWatch_block_invoke
___clWatch_block_invoke:                ; @__clWatch_block_invoke
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
	b.ne	LBB51_17
; %bb.1:
	mov	x19, x0
	ldr	w8, [x0, #32]
Lloh994:
	adrp	x9, _clTurn@PAGE
Lloh995:
	ldr	w9, [x9, _clTurn@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB51_17
; %bb.2:
Ltmp483:
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp484:
; %bb.3:
	mov	x20, x0
Lloh996:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh997:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp486:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp487:
; %bb.4:
	mov	x21, x0
Lloh998:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh999:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
Ltmp488:
	bl	_objc_msgSend
Ltmp489:
; %bb.5:
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x21
	bl	_objc_release
Ltmp491:
	bl	_clOrientation
Ltmp492:
; %bb.6:
	mov	x21, x0
	adrp	x25, _clWindow@PAGE
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1000:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.462@PAGE
Lloh1001:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.462@PAGEOFF]
Ltmp493:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp494:
; %bb.7:
	mov	x22, x0
Lloh1002:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh1003:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
Ltmp495:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp496:
; %bb.8:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB51_18
; %bb.9:
	adrp	x8, _clTurned@PAGE
	ldr	x11, [x8, _clTurned@PAGEOFF]
	adrp	x9, _clScreen.0@PAGE
	adrp	x10, _clScreen.1@PAGE
	cmp	x21, x11
	b.ne	LBB51_12
; %bb.10:
	ldr	d0, [x9, _clScreen.0@PAGEOFF]
	fcmp	d8, d0
	b.ne	LBB51_12
; %bb.11:
	ldr	d0, [x10, _clScreen.1@PAGEOFF]
	fcmp	d9, d0
	b.eq	LBB51_15
LBB51_12:
	str	d8, [x9, _clScreen.0@PAGEOFF]
	str	d9, [x10, _clScreen.1@PAGEOFF]
	str	x21, [x8, _clTurned@PAGEOFF]
Ltmp499:
	mov	w0, #1                          ; =0x1
	bl	_clPlace
Ltmp500:
; %bb.13:
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1004:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh1005:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
Ltmp501:
	bl	_objc_msgSend
Ltmp502:
; %bb.14:
Ltmp503:
	bl	_clLayPanel
Ltmp504:
LBB51_15:
	mov	x0, x20
	bl	_objc_release
LBB51_16:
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
	tbz	x16, #62, Ltmp554
	brk	#0xc471
Ltmp554:
	b	_clWatch
LBB51_17:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB51_18:
	strb	wzr, [x24, _clOpen@PAGEOFF]
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh1006:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh1007:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp497:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp498:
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
	tbz	x16, #62, Ltmp555
	brk	#0xc471
Ltmp555:
	b	_objc_release
LBB51_20:
Ltmp485:
	b	LBB51_23
LBB51_21:
Ltmp490:
	b	LBB51_23
LBB51_22:
Ltmp505:
LBB51_23:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB51_27
; %bb.24:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp506:
	str	x0, [sp]
Lloh1008:
	adrp	x0, l__unnamed_cfstring_.644@PAGE
Lloh1009:
	add	x0, x0, l__unnamed_cfstring_.644@PAGEOFF
	bl	_rl_log
Ltmp507:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB51_16
LBB51_26:
Ltmp508:
	mov	x20, x0
	bl	_objc_end_catch
LBB51_27:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh994, Lloh995
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpLdr	Lloh1002, Lloh1003
	.loh AdrpLdr	Lloh1004, Lloh1005
	.loh AdrpLdr	Lloh1006, Lloh1007
	.loh AdrpAdd	Lloh1008, Lloh1009
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table51:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp483-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp484-Ltmp483                ;   Call between Ltmp483 and Ltmp484
	.uleb128 Ltmp485-Lfunc_begin12          ;     jumps to Ltmp485
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp486-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp489-Ltmp486                ;   Call between Ltmp486 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin12          ;     jumps to Ltmp490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp489-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp491-Ltmp489                ;   Call between Ltmp489 and Ltmp491
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp496-Ltmp491                ;   Call between Ltmp491 and Ltmp496
	.uleb128 Ltmp505-Lfunc_begin12          ;     jumps to Ltmp505
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp496-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp499-Ltmp496                ;   Call between Ltmp496 and Ltmp499
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp504-Ltmp499                ;   Call between Ltmp499 and Ltmp504
	.uleb128 Ltmp505-Lfunc_begin12          ;     jumps to Ltmp505
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp504-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp497-Ltmp504                ;   Call between Ltmp504 and Ltmp497
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp498-Ltmp497                ;   Call between Ltmp497 and Ltmp498
	.uleb128 Ltmp505-Lfunc_begin12          ;     jumps to Ltmp505
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp498-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp506-Ltmp498                ;   Call between Ltmp498 and Ltmp506
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp507-Ltmp506                ;   Call between Ltmp506 and Ltmp507
	.uleb128 Ltmp508-Lfunc_begin12          ;     jumps to Ltmp508
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp507-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Lfunc_end12-Ltmp507            ;   Call between Ltmp507 and Lfunc_end12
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
Ltmp556:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp556
Lttbase12:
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
	b.ne	LBB52_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1010:
	adrp	x9, _clGeneration@PAGE
Lloh1011:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB52_3
; %bb.2:
Lloh1012:
	adrp	x8, _clPaste.keys@PAGE
Lloh1013:
	add	x8, x8, _clPaste.keys@PAGEOFF
	ldrsw	x9, [x0, #40]
	add	x8, x8, x9, lsl #3
	ldp	w0, w1, [x8]
	b	_clKey
LBB52_3:
	ret
	.loh AdrpLdr	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1012, Lloh1013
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
	cbnz	x8, LBB53_2
; %bb.1:
	str	xzr, [sp]
Lloh1014:
	adrp	x0, l_.str.668@PAGE
Lloh1015:
	add	x0, x0, l_.str.668@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [x22, _clKey.client@PAGEOFF]
	cbz	x0, LBB53_8
LBB53_2:
Lloh1016:
	adrp	x0, l_.str.670@PAGE
Lloh1017:
	add	x0, x0, l_.str.670@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
	sxtw	x8, w20
	sxtw	x9, w19
	stp	x9, xzr, [sp, #32]
	mov	w9, #7                          ; =0x7
	stp	x9, x8, [sp, #16]
	stp	xzr, x0, [sp]
Lloh1018:
	adrp	x0, l_.str.669@PAGE
Lloh1019:
	add	x0, x0, l_.str.669@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
	cbz	x0, LBB53_6
; %bb.3:
	mov	x21, x0
	mov	x8, #37749                      ; =0x9375
	movk	x8, #5937, lsl #16
	movk	x8, #8, lsl #32
	movk	x8, #32768, lsl #48
	stp	x0, x8, [sp]
Lloh1020:
	adrp	x0, l_.str.674@PAGE
Lloh1021:
	add	x0, x0, l_.str.674@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	ldr	x8, [x22, _clKey.client@PAGEOFF]
	stp	x8, x21, [sp]
Lloh1022:
	adrp	x0, l_.str.675@PAGE
Lloh1023:
	add	x0, x0, l_.str.675@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	str	x21, [sp]
Lloh1024:
	adrp	x0, l_.str.676@PAGE
Lloh1025:
	add	x0, x0, l_.str.676@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	cmp	w20, #25
	b.eq	LBB53_7
; %bb.4:
	cmp	w20, #227
	b.ne	LBB53_8
; %bb.5:
	cmp	w19, #0
	cset	w8, ne
	adrp	x9, _clCommandDown@PAGE
	strb	w8, [x9, _clCommandDown@PAGEOFF]
	b	LBB53_8
LBB53_6:
Lloh1026:
	adrp	x0, l__unnamed_cfstring_.673@PAGE
Lloh1027:
	add	x0, x0, l__unnamed_cfstring_.673@PAGEOFF
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp557
	brk	#0xc471
Ltmp557:
	b	_rl_log
LBB53_7:
	cmp	w19, #0
	cset	w8, ne
	adrp	x9, _clVDown@PAGE
	strb	w8, [x9, _clVDown@PAGEOFF]
LBB53_8:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpAdd	Lloh1014, Lloh1015
	.loh AdrpAdd	Lloh1018, Lloh1019
	.loh AdrpAdd	Lloh1016, Lloh1017
	.loh AdrpAdd	Lloh1024, Lloh1025
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpAdd	Lloh1020, Lloh1021
	.loh AdrpAdd	Lloh1026, Lloh1027
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke
____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke: ; @"___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke"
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
	ldr	x0, [x0, #32]
	ldr	w8, [x19, #40]
	cmp	w8, #1
	cset	w2, eq
Lloh1028:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.705@PAGE
Lloh1029:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.705@PAGEOFF]
Ltmp509:
	bl	_objc_msgSend
Ltmp510:
; %bb.1:
	ldr	w8, [x19, #40]
Lloh1030:
	adrp	x9, l__unnamed_cfstring_.714@PAGE
Lloh1031:
	add	x9, x9, l__unnamed_cfstring_.714@PAGEOFF
Lloh1032:
	adrp	x10, l__unnamed_cfstring_.711@PAGE
Lloh1033:
	add	x10, x10, l__unnamed_cfstring_.711@PAGEOFF
	cmp	w8, #1
	csel	x8, x10, x9, eq
Ltmp511:
	str	x8, [sp]
Lloh1034:
	adrp	x0, l__unnamed_cfstring_.708@PAGE
Lloh1035:
	add	x0, x0, l__unnamed_cfstring_.708@PAGEOFF
	bl	_rl_log
Ltmp512:
; %bb.2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB54_3:
Ltmp513:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB54_7
; %bb.4:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp514:
	str	x0, [sp]
Lloh1036:
	adrp	x0, l__unnamed_cfstring_.703@PAGE
Lloh1037:
	add	x0, x0, l__unnamed_cfstring_.703@PAGEOFF
	bl	_rl_log
Ltmp515:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp558
	brk	#0xc471
Ltmp558:
	b	_objc_end_catch
LBB54_6:
Ltmp516:
	mov	x19, x0
	bl	_objc_end_catch
LBB54_7:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1028, Lloh1029
	.loh AdrpAdd	Lloh1034, Lloh1035
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpAdd	Lloh1030, Lloh1031
	.loh AdrpAdd	Lloh1036, Lloh1037
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table54:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp509-Lfunc_begin13          ; >> Call Site 1 <<
	.uleb128 Ltmp512-Ltmp509                ;   Call between Ltmp509 and Ltmp512
	.uleb128 Ltmp513-Lfunc_begin13          ;     jumps to Ltmp513
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp512-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp514-Ltmp512                ;   Call between Ltmp512 and Ltmp514
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp514-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp515-Ltmp514                ;   Call between Ltmp514 and Ltmp515
	.uleb128 Ltmp516-Lfunc_begin13          ;     jumps to Ltmp516
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Lfunc_end13-Ltmp515            ;   Call between Ltmp515 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp559:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp559
Lttbase13:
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
	b.ne	LBB55_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1038:
	adrp	x9, _clGeneration@PAGE
Lloh1039:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB55_3
; %bb.2:
Lloh1040:
	adrp	x0, l_.str.180@PAGE
Lloh1041:
	add	x0, x0, l_.str.180@PAGEOFF
Lloh1042:
	adrp	x1, l_.str.722@PAGE
Lloh1043:
	add	x1, x1, l_.str.722@PAGEOFF
	bl	_rl_pref_bool
	tbz	w0, #0, LBB55_4
LBB55_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB55_4:
	bl	_clLook
Lloh1044:
	adrp	x8, _clSeen@PAGE
Lloh1045:
	ldr	x0, [x8, _clSeen@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp560
	brk	#0xc471
Ltmp560:
	b	_clLookAgain
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpAdd	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1044, Lloh1045
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLookAgain
lCPI56_0:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI56_1:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLookAgain:                           ; @clLookAgain
	.cfi_startproc
; %bb.0:
	cmp	w1, #2
	b.gt	LBB56_2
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
Lloh1046:
	adrp	x8, _clGeneration@PAGE
Lloh1047:
	adrp	x9, _clLookAgain.after@PAGE
Lloh1048:
	add	x9, x9, _clLookAgain.after@PAGEOFF
	ldr	d0, [x9, w1, sxtw #3]
Lloh1049:
	ldr	x23, [x8, _clGeneration@PAGEOFF]
Lloh1050:
	adrp	x8, lCPI56_0@PAGE
Lloh1051:
	ldr	d1, [x8, lCPI56_0@PAGEOFF]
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
Lloh1052:
	adrp	x9, lCPI56_1@PAGE
Lloh1053:
	ldr	d0, [x9, lCPI56_1@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clLookAgain_block_invoke@PAGE
	add	x16, x16, ___clLookAgain_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh1054:
	adrp	x8, "___block_descriptor_52_e5_v8?0l"@PAGE
Lloh1055:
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
LBB56_2:
	ret
	.loh AdrpAdd	Lloh1054, Lloh1055
	.loh AdrpLdr	Lloh1052, Lloh1053
	.loh AdrpLdr	Lloh1050, Lloh1051
	.loh AdrpAdd	Lloh1047, Lloh1048
	.loh AdrpAdrp	Lloh1046, Lloh1050
	.loh AdrpLdr	Lloh1046, Lloh1049
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clSetEnabled_block_invoke_2
___clSetEnabled_block_invoke_2:         ; @__clSetEnabled_block_invoke_2
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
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
	b.ne	LBB57_3
; %bb.1:
	ldr	x8, [x0, #32]
Lloh1056:
	adrp	x9, _clGeneration@PAGE
Lloh1057:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB57_3
; %bb.2:
Ltmp517:
	bl	_clShow
Ltmp518:
LBB57_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB57_4:
Ltmp519:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB57_8
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp520:
	str	x0, [sp]
Lloh1058:
	adrp	x0, l__unnamed_cfstring_.90@PAGE
Lloh1059:
	add	x0, x0, l__unnamed_cfstring_.90@PAGEOFF
	bl	_rl_log
Ltmp521:
; %bb.6:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp561
	brk	#0xc471
Ltmp561:
	b	_objc_end_catch
LBB57_7:
Ltmp522:
	mov	x19, x0
	bl	_objc_end_catch
LBB57_8:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1056, Lloh1057
	.loh AdrpAdd	Lloh1058, Lloh1059
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table57:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp517-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp518-Ltmp517                ;   Call between Ltmp517 and Ltmp518
	.uleb128 Ltmp519-Lfunc_begin14          ;     jumps to Ltmp519
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp518-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp520-Ltmp518                ;   Call between Ltmp518 and Ltmp520
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp521-Ltmp520                ;   Call between Ltmp520 and Ltmp521
	.uleb128 Ltmp522-Lfunc_begin14          ;     jumps to Ltmp522
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp521-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Lfunc_end14-Ltmp521            ;   Call between Ltmp521 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp562:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp562
Lttbase14:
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
	b.ne	LBB58_5
; %bb.1:
	mov	x19, x0
	ldr	x8, [x0, #32]
Lloh1060:
	adrp	x9, _clGeneration@PAGE
Lloh1061:
	ldr	x9, [x9, _clGeneration@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB58_5
; %bb.2:
	adrp	x20, _clSeen@PAGE
	ldr	x8, [x20, _clSeen@PAGEOFF]
	ldr	x9, [x19, #40]
	cmp	x8, x9
	b.ne	LBB58_5
; %bb.3:
	bl	_clLook
	ldr	x0, [x20, _clSeen@PAGEOFF]
	ldr	x8, [x19, #40]
	cmp	x0, x8
	b.ne	LBB58_5
; %bb.4:
	ldr	w8, [x19, #48]
	add	w1, w8, #1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp563
	brk	#0xc471
Ltmp563:
	b	_clLookAgain
LBB58_5:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1060, Lloh1061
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

.zerofill __DATA,__bss,_clOpen,1,0      ; @clOpen
	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"[ClipLog] keyboard swipe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"[ClipLog] panel: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_clRecent,8,3    ; @clRecent
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

.zerofill __DATA,__bss,_clKept,8,3      ; @clKept
	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"Recent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.97:                              ; @.str.97
	.asciz	"Nothing copied yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.98
l__unnamed_cfstring_.98:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.97
	.quad	18                              ; 0x12

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.100
l_.str.100:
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
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.100
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.103:                             ; @.str.103
	.asciz	"file"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.104
l__unnamed_cfstring_.104:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.103
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"dequeueReusableCellWithIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.115"
_OBJC_CLASSLIST_REFERENCES_$_.115:
	.quad	_OBJC_CLASS_$_UITableViewCell

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"initWithStyle:reuseIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"textLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"detailTextLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"systemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"secondaryLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.130"
_OBJC_CLASSLIST_REFERENCES_$_.130:
	.quad	_OBJC_CLASS_$_NSDateFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"date"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.134"
_OBJC_CLASSLIST_REFERENCES_$_.134:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.136
_OBJC_SELECTOR_REFERENCES_.136:
	.quad	l_OBJC_METH_VAR_NAME_.135

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.137:              ; @OBJC_METH_VAR_NAME_.137
	.asciz	"localizedStringFromDate:dateStyle:timeStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.138
_OBJC_SELECTOR_REFERENCES_.138:
	.quad	l_OBJC_METH_VAR_NAME_.137

.zerofill __DATA,__bss,_clThumbs,8,3    ; @clThumbs
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.140
_OBJC_SELECTOR_REFERENCES_.140:
	.quad	l_OBJC_METH_VAR_NAME_.139

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.141"
_OBJC_CLASSLIST_REFERENCES_$_.141:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"imageWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"size"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"imageByPreparingThumbnailOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"imageView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"Image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	5                               ; 0x5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.157"
_OBJC_CLASSLIST_REFERENCES_$_.157:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"%@, %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	6                               ; 0x6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.161"
_OBJC_CLASSLIST_REFERENCES_$_.161:
	.quad	_OBJC_CLASS_$_NSByteCountFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.163:                             ; @.str.163
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.164
l__unnamed_cfstring_.164:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.163
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"longLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"stringFromByteCount:countStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.172
_OBJC_SELECTOR_REFERENCES_.172:
	.quad	l_OBJC_METH_VAR_NAME_.171

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"substringToIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.174
_OBJC_SELECTOR_REFERENCES_.174:
	.quad	l_OBJC_METH_VAR_NAME_.173

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"[ClipLog] row: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"deselectRowAtIndexPath:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.179
_OBJC_SELECTOR_REFERENCES_.179:
	.quad	l_OBJC_METH_VAR_NAME_.178

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"ClipLog"

l_.str.181:                             ; @.str.181
	.asciz	"paste"

.zerofill __DATA,__bss,_clGeneration,8,3 ; @clGeneration
l_.str.182:                             ; @.str.182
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
	.quad	l_.str.182
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__TEXT,__cstring,cstring_literals
l_.str.184:                             ; @.str.184
	.asciz	"[ClipLog] pick: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.185
l__unnamed_cfstring_.185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.184
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"section"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.188"
_OBJC_CLASSLIST_REFERENCES_$_.188:
	.quad	_OBJC_CLASS_$_UIContextualAction

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"Delete"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"reloadData"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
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
	.quad	l_.str.196
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"contextualActionWithStyle:title:handler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_.197

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.200
l_.str.200:
	.short	9734                            ; 0x2606
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.200
	.quad	1                               ; 0x1

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.203
l_.str.203:
	.short	9733                            ; 0x2605
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.203
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"insertObject:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.207
_OBJC_SELECTOR_REFERENCES_.207:
	.quad	l_OBJC_METH_VAR_NAME_.206

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.208"
_OBJC_CLASSLIST_REFERENCES_$_.208:
	.quad	_OBJC_CLASS_$_UISwipeActionsConfiguration

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.209"
_OBJC_CLASSLIST_REFERENCES_$_.209:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"configurationWithActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.private_extern	_OBJC_IVAR_$_CLPanel._table ; @"OBJC_IVAR_$_CLPanel._table"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_CLPanel._table
	.p2align	2, 0x0
_OBJC_IVAR_$_CLPanel._table:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"CLPanel"

l_OBJC_CLASS_NAME_.214:                 ; @OBJC_CLASS_NAME_.214
	.asciz	"UITableViewDataSource"

l_OBJC_CLASS_NAME_.215:                 ; @OBJC_CLASS_NAME_.215
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.216:              ; @OBJC_METH_VAR_NAME_.216
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.218:              ; @OBJC_METH_VAR_TYPE_.218
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.220:              ; @OBJC_METH_VAR_TYPE_.220
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.221:              ; @OBJC_METH_VAR_NAME_.221
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.222:              ; @OBJC_METH_VAR_TYPE_.222
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.224:              ; @OBJC_METH_VAR_TYPE_.224
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.226:              ; @OBJC_METH_VAR_TYPE_.226
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.228:              ; @OBJC_METH_VAR_TYPE_.228
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.230:              ; @OBJC_METH_VAR_TYPE_.230
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.234:              ; @OBJC_METH_VAR_TYPE_.234
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.237:              ; @OBJC_METH_VAR_TYPE_.237
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.240:              ; @OBJC_METH_VAR_TYPE_.240
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.242:              ; @OBJC_METH_VAR_TYPE_.242
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.245:              ; @OBJC_METH_VAR_NAME_.245
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.216
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.217
	.quad	l_OBJC_METH_VAR_TYPE_.218
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.219
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.221
	.quad	l_OBJC_METH_VAR_TYPE_.222
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.223
	.quad	l_OBJC_METH_VAR_TYPE_.224
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.225
	.quad	l_OBJC_METH_VAR_TYPE_.226
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.227
	.quad	l_OBJC_METH_VAR_TYPE_.228
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.229
	.quad	l_OBJC_METH_VAR_TYPE_.230
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.231
	.quad	l_OBJC_METH_VAR_TYPE_.230
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.233
	.quad	l_OBJC_METH_VAR_TYPE_.234
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.235
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.239
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.241
	.quad	l_OBJC_METH_VAR_TYPE_.242
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.243
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.244
	.quad	l_OBJC_METH_VAR_TYPE_.218
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.245
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.247:             ; @OBJC_PROP_NAME_ATTR_.247
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.248:             ; @OBJC_PROP_NAME_ATTR_.248
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.249:             ; @OBJC_PROP_NAME_ATTR_.249
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.250:             ; @OBJC_PROP_NAME_ATTR_.250
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.251:             ; @OBJC_PROP_NAME_ATTR_.251
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.252:             ; @OBJC_PROP_NAME_ATTR_.252
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.253:             ; @OBJC_PROP_NAME_ATTR_.253
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.247
	.quad	l_OBJC_PROP_NAME_ATTR_.248
	.quad	l_OBJC_PROP_NAME_ATTR_.249
	.quad	l_OBJC_PROP_NAME_ATTR_.250
	.quad	l_OBJC_PROP_NAME_ATTR_.251
	.quad	l_OBJC_PROP_NAME_ATTR_.252
	.quad	l_OBJC_PROP_NAME_ATTR_.253

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.254:              ; @OBJC_METH_VAR_TYPE_.254
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.255:              ; @OBJC_METH_VAR_TYPE_.255
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.218
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	l_OBJC_METH_VAR_TYPE_.222
	.quad	l_OBJC_METH_VAR_TYPE_.224
	.quad	l_OBJC_METH_VAR_TYPE_.226
	.quad	l_OBJC_METH_VAR_TYPE_.228
	.quad	l_OBJC_METH_VAR_TYPE_.230
	.quad	l_OBJC_METH_VAR_TYPE_.230
	.quad	l_OBJC_METH_VAR_TYPE_.254
	.quad	l_OBJC_METH_VAR_TYPE_.234
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.242
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.218
	.quad	l_OBJC_METH_VAR_TYPE_.255
	.quad	l_OBJC_METH_VAR_TYPE_.255

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.215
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
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"tableView:numberOfRowsInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.257:              ; @OBJC_METH_VAR_TYPE_.257
	.asciz	"q32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"tableView:cellForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.259:              ; @OBJC_METH_VAR_TYPE_.259
	.asciz	"@32@0:8@16@24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.256
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.258
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"numberOfSectionsInTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.261:              ; @OBJC_METH_VAR_TYPE_.261
	.asciz	"q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"tableView:titleForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.263:              ; @OBJC_METH_VAR_TYPE_.263
	.asciz	"@32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"tableView:titleForFooterInSection:"

l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"tableView:canEditRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.266:              ; @OBJC_METH_VAR_TYPE_.266
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"tableView:canMoveRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"sectionIndexTitlesForTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.269:              ; @OBJC_METH_VAR_TYPE_.269
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"tableView:sectionForSectionIndexTitle:atIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.271:              ; @OBJC_METH_VAR_TYPE_.271
	.asciz	"q40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"tableView:commitEditingStyle:forRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.273:              ; @OBJC_METH_VAR_TYPE_.273
	.asciz	"v40@0:8@16q24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"tableView:moveRowAtIndexPath:toIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.275:              ; @OBJC_METH_VAR_TYPE_.275
	.asciz	"v40@0:8@16@24@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	9                               ; 0x9
	.quad	l_OBJC_METH_VAR_NAME_.260
	.quad	l_OBJC_METH_VAR_TYPE_.261
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.262
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.264
	.quad	l_OBJC_METH_VAR_TYPE_.263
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
	.quad	l_OBJC_METH_VAR_TYPE_.271
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.272
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.274
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.276:              ; @OBJC_METH_VAR_TYPE_.276
	.asciz	"q32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.277:              ; @OBJC_METH_VAR_TYPE_.277
	.asciz	"@\"UITableViewCell\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.278:              ; @OBJC_METH_VAR_TYPE_.278
	.asciz	"q24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.279:              ; @OBJC_METH_VAR_TYPE_.279
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.280:              ; @OBJC_METH_VAR_TYPE_.280
	.asciz	"B32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.281:              ; @OBJC_METH_VAR_TYPE_.281
	.asciz	"@\"NSArray\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.282:              ; @OBJC_METH_VAR_TYPE_.282
	.asciz	"q40@0:8@\"UITableView\"16@\"NSString\"24q32"

l_OBJC_METH_VAR_TYPE_.283:              ; @OBJC_METH_VAR_TYPE_.283
	.asciz	"v40@0:8@\"UITableView\"16q24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.284:              ; @OBJC_METH_VAR_TYPE_.284
	.asciz	"v40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource:
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.quad	l_OBJC_METH_VAR_TYPE_.277
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	l_OBJC_METH_VAR_TYPE_.279
	.quad	l_OBJC_METH_VAR_TYPE_.279
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.281
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.284

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDataSource ; @"_OBJC_PROTOCOL_$_UITableViewDataSource"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDataSource
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDataSource
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDataSource:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.214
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
l_OBJC_CLASS_NAME_.285:                 ; @OBJC_CLASS_NAME_.285
	.asciz	"UITableViewDelegate"

l_OBJC_CLASS_NAME_.286:                 ; @OBJC_CLASS_NAME_.286
	.asciz	"UIScrollViewDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.287:              ; @OBJC_METH_VAR_NAME_.287
	.asciz	"scrollViewDidScroll:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.288:              ; @OBJC_METH_VAR_TYPE_.288
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.289:              ; @OBJC_METH_VAR_NAME_.289
	.asciz	"scrollViewDidZoom:"

l_OBJC_METH_VAR_NAME_.290:              ; @OBJC_METH_VAR_NAME_.290
	.asciz	"scrollViewWillBeginDragging:"

l_OBJC_METH_VAR_NAME_.291:              ; @OBJC_METH_VAR_NAME_.291
	.asciz	"scrollViewWillEndDragging:withVelocity:targetContentOffset:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.292:              ; @OBJC_METH_VAR_TYPE_.292
	.asciz	"v48@0:8@16{CGPoint=dd}24N^{CGPoint=dd}40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.293:              ; @OBJC_METH_VAR_NAME_.293
	.asciz	"scrollViewDidEndDragging:willDecelerate:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.294:              ; @OBJC_METH_VAR_TYPE_.294
	.asciz	"v28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"scrollViewWillBeginDecelerating:"

l_OBJC_METH_VAR_NAME_.296:              ; @OBJC_METH_VAR_NAME_.296
	.asciz	"scrollViewDidEndDecelerating:"

l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"scrollViewDidEndScrollingAnimation:"

l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"viewForZoomingInScrollView:"

l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"scrollViewWillBeginZooming:withView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.300:              ; @OBJC_METH_VAR_TYPE_.300
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.301:              ; @OBJC_METH_VAR_NAME_.301
	.asciz	"scrollViewDidEndZooming:withView:atScale:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.302:              ; @OBJC_METH_VAR_TYPE_.302
	.asciz	"v40@0:8@16@24d32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.303:              ; @OBJC_METH_VAR_NAME_.303
	.asciz	"scrollViewShouldScrollToTop:"

l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"scrollViewDidScrollToTop:"

l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"scrollViewDidChangeAdjustedContentInset:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_.287
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.289
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.290
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.291
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.293
	.quad	l_OBJC_METH_VAR_TYPE_.294
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.295
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.296
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.297
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.298
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.299
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.301
	.quad	l_OBJC_METH_VAR_TYPE_.302
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.303
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.304
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.305
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.306:              ; @OBJC_METH_VAR_TYPE_.306
	.asciz	"v24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.307:              ; @OBJC_METH_VAR_TYPE_.307
	.asciz	"v48@0:8@\"UIScrollView\"16{CGPoint=dd}24N^{CGPoint=dd}40"

l_OBJC_METH_VAR_TYPE_.308:              ; @OBJC_METH_VAR_TYPE_.308
	.asciz	"v28@0:8@\"UIScrollView\"16B24"

l_OBJC_METH_VAR_TYPE_.309:              ; @OBJC_METH_VAR_TYPE_.309
	.asciz	"@\"UIView\"24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.310:              ; @OBJC_METH_VAR_TYPE_.310
	.asciz	"v32@0:8@\"UIScrollView\"16@\"UIView\"24"

l_OBJC_METH_VAR_TYPE_.311:              ; @OBJC_METH_VAR_TYPE_.311
	.asciz	"v40@0:8@\"UIScrollView\"16@\"UIView\"24d32"

l_OBJC_METH_VAR_TYPE_.312:              ; @OBJC_METH_VAR_TYPE_.312
	.asciz	"B24@0:8@\"UIScrollView\"16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	l_OBJC_METH_VAR_TYPE_.308
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	l_OBJC_METH_VAR_TYPE_.310
	.quad	l_OBJC_METH_VAR_TYPE_.311
	.quad	l_OBJC_METH_VAR_TYPE_.312
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306

	.private_extern	__OBJC_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIScrollViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.286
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
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"tableView:willDisplayCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.314:              ; @OBJC_METH_VAR_NAME_.314
	.asciz	"tableView:willDisplayHeaderView:forSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.315:              ; @OBJC_METH_VAR_TYPE_.315
	.asciz	"v40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.316:              ; @OBJC_METH_VAR_NAME_.316
	.asciz	"tableView:willDisplayFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"tableView:didEndDisplayingCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.318:              ; @OBJC_METH_VAR_NAME_.318
	.asciz	"tableView:didEndDisplayingHeaderView:forSection:"

l_OBJC_METH_VAR_NAME_.319:              ; @OBJC_METH_VAR_NAME_.319
	.asciz	"tableView:didEndDisplayingFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.320:              ; @OBJC_METH_VAR_NAME_.320
	.asciz	"tableView:heightForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.321:              ; @OBJC_METH_VAR_TYPE_.321
	.asciz	"d32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.322:              ; @OBJC_METH_VAR_NAME_.322
	.asciz	"tableView:heightForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.323:              ; @OBJC_METH_VAR_TYPE_.323
	.asciz	"d32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.324:              ; @OBJC_METH_VAR_NAME_.324
	.asciz	"tableView:heightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"tableView:estimatedHeightForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.326:              ; @OBJC_METH_VAR_NAME_.326
	.asciz	"tableView:estimatedHeightForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"tableView:estimatedHeightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"tableView:viewForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"tableView:viewForFooterInSection:"

l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"tableView:accessoryTypeForRowWithIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.331:              ; @OBJC_METH_VAR_TYPE_.331
	.asciz	"q32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"tableView:accessoryButtonTappedForRowWithIndexPath:"

l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"tableView:shouldHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"tableView:didHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.335:              ; @OBJC_METH_VAR_NAME_.335
	.asciz	"tableView:didUnhighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"tableView:willSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.337:              ; @OBJC_METH_VAR_NAME_.337
	.asciz	"tableView:willDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"tableView:didSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"tableView:didDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"tableView:canPerformPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"tableView:performPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.342:              ; @OBJC_METH_VAR_NAME_.342
	.asciz	"tableView:editingStyleForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.343:              ; @OBJC_METH_VAR_NAME_.343
	.asciz	"tableView:titleForDeleteConfirmationButtonForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"tableView:editActionsForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"tableView:leadingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.346:              ; @OBJC_METH_VAR_NAME_.346
	.asciz	"tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"tableView:shouldIndentWhileEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.348:              ; @OBJC_METH_VAR_NAME_.348
	.asciz	"tableView:willBeginEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"tableView:didEndEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"tableView:targetIndexPathForMoveFromRowAtIndexPath:toProposedIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.351:              ; @OBJC_METH_VAR_TYPE_.351
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"tableView:indentationLevelForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"tableView:shouldShowMenuForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"tableView:canPerformAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.355:              ; @OBJC_METH_VAR_TYPE_.355
	.asciz	"B48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"tableView:performAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.357:              ; @OBJC_METH_VAR_TYPE_.357
	.asciz	"v48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"tableView:canFocusRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"tableView:shouldUpdateFocusInContext:"

l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"tableView:didUpdateFocusInContext:withAnimationCoordinator:"

l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"indexPathForPreferredFocusedViewInTableView:"

l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"tableView:selectionFollowsFocusForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"tableView:shouldSpringLoadRowAtIndexPath:withContext:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.364:              ; @OBJC_METH_VAR_TYPE_.364
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"tableView:shouldBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.366:              ; @OBJC_METH_VAR_NAME_.366
	.asciz	"tableView:didBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"tableViewDidEndMultipleSelectionInteraction:"

l_OBJC_METH_VAR_NAME_.368:              ; @OBJC_METH_VAR_NAME_.368
	.asciz	"tableView:contextMenuConfigurationForRowAtIndexPath:point:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.369:              ; @OBJC_METH_VAR_TYPE_.369
	.asciz	"@48@0:8@16@24{CGPoint=dd}32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.370:              ; @OBJC_METH_VAR_NAME_.370
	.asciz	"tableView:previewForHighlightingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"tableView:previewForDismissingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.372:              ; @OBJC_METH_VAR_NAME_.372
	.asciz	"tableView:willPerformPreviewActionForMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"tableView:willDisplayContextMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"tableView:willEndContextMenuInteractionWithConfiguration:animator:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate:
	.long	24                              ; 0x18
	.long	53                              ; 0x35
	.quad	l_OBJC_METH_VAR_NAME_.313
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.314
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.316
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.317
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.318
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.319
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.320
	.quad	l_OBJC_METH_VAR_TYPE_.321
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.322
	.quad	l_OBJC_METH_VAR_TYPE_.323
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.324
	.quad	l_OBJC_METH_VAR_TYPE_.323
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.325
	.quad	l_OBJC_METH_VAR_TYPE_.321
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.326
	.quad	l_OBJC_METH_VAR_TYPE_.323
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.323
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.328
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.330
	.quad	l_OBJC_METH_VAR_TYPE_.331
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.332
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.333
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.334
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.335
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.336
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.337
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.338
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.339
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.340
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.341
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.342
	.quad	l_OBJC_METH_VAR_TYPE_.331
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.343
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.344
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.345
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.346
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.347
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.348
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.350
	.quad	l_OBJC_METH_VAR_TYPE_.351
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.352
	.quad	l_OBJC_METH_VAR_TYPE_.331
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.353
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.354
	.quad	l_OBJC_METH_VAR_TYPE_.355
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.356
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.358
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.359
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.360
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.361
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.362
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.363
	.quad	l_OBJC_METH_VAR_TYPE_.364
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.365
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.366
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.367
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.368
	.quad	l_OBJC_METH_VAR_TYPE_.369
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.370
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.371
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.372
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.373
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.374
	.quad	l_OBJC_METH_VAR_TYPE_.275
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.375:              ; @OBJC_METH_VAR_TYPE_.375
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewCell\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.376:              ; @OBJC_METH_VAR_TYPE_.376
	.asciz	"v40@0:8@\"UITableView\"16@\"UIView\"24q32"

l_OBJC_METH_VAR_TYPE_.377:              ; @OBJC_METH_VAR_TYPE_.377
	.asciz	"d32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.378:              ; @OBJC_METH_VAR_TYPE_.378
	.asciz	"d32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.379:              ; @OBJC_METH_VAR_TYPE_.379
	.asciz	"@\"UIView\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.380:              ; @OBJC_METH_VAR_TYPE_.380
	.asciz	"q32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.381:              ; @OBJC_METH_VAR_TYPE_.381
	.asciz	"v32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.382:              ; @OBJC_METH_VAR_TYPE_.382
	.asciz	"@\"NSIndexPath\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.383:              ; @OBJC_METH_VAR_TYPE_.383
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.384:              ; @OBJC_METH_VAR_TYPE_.384
	.asciz	"@\"NSArray\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.385:              ; @OBJC_METH_VAR_TYPE_.385
	.asciz	"@\"UISwipeActionsConfiguration\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.386:              ; @OBJC_METH_VAR_TYPE_.386
	.asciz	"@\"NSIndexPath\"40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.387:              ; @OBJC_METH_VAR_TYPE_.387
	.asciz	"B48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.388:              ; @OBJC_METH_VAR_TYPE_.388
	.asciz	"v48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.389:              ; @OBJC_METH_VAR_TYPE_.389
	.asciz	"B32@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24"

l_OBJC_METH_VAR_TYPE_.390:              ; @OBJC_METH_VAR_TYPE_.390
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24@\"UIFocusAnimationCoordinator\"32"

l_OBJC_METH_VAR_TYPE_.391:              ; @OBJC_METH_VAR_TYPE_.391
	.asciz	"@\"NSIndexPath\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.392:              ; @OBJC_METH_VAR_TYPE_.392
	.asciz	"B40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"<UISpringLoadedInteractionContext>\"32"

l_OBJC_METH_VAR_TYPE_.393:              ; @OBJC_METH_VAR_TYPE_.393
	.asciz	"v24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.394:              ; @OBJC_METH_VAR_TYPE_.394
	.asciz	"@\"UIContextMenuConfiguration\"48@0:8@\"UITableView\"16@\"NSIndexPath\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.395:              ; @OBJC_METH_VAR_TYPE_.395
	.asciz	"@\"UITargetedPreview\"32@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24"

l_OBJC_METH_VAR_TYPE_.396:              ; @OBJC_METH_VAR_TYPE_.396
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionCommitAnimating>\"32"

l_OBJC_METH_VAR_TYPE_.397:              ; @OBJC_METH_VAR_TYPE_.397
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionAnimating>\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.375
	.quad	l_OBJC_METH_VAR_TYPE_.376
	.quad	l_OBJC_METH_VAR_TYPE_.376
	.quad	l_OBJC_METH_VAR_TYPE_.375
	.quad	l_OBJC_METH_VAR_TYPE_.376
	.quad	l_OBJC_METH_VAR_TYPE_.376
	.quad	l_OBJC_METH_VAR_TYPE_.377
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.377
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.378
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.quad	l_OBJC_METH_VAR_TYPE_.380
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.380
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	l_OBJC_METH_VAR_TYPE_.380
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.389
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	l_OBJC_METH_VAR_TYPE_.391
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.392
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	l_OBJC_METH_VAR_TYPE_.381
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	l_OBJC_METH_VAR_TYPE_.394
	.quad	l_OBJC_METH_VAR_TYPE_.395
	.quad	l_OBJC_METH_VAR_TYPE_.395
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.quad	l_OBJC_METH_VAR_TYPE_.397
	.quad	l_OBJC_METH_VAR_TYPE_.397

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDelegate ; @"_OBJC_PROTOCOL_$_UITableViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.285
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
l_OBJC_CLASS_NAME_.398:                 ; @OBJC_CLASS_NAME_.398
	.asciz	"UIGestureRecognizerDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"gestureRecognizerShouldBegin:"

l_OBJC_METH_VAR_NAME_.400:              ; @OBJC_METH_VAR_NAME_.400
	.asciz	"gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"gestureRecognizer:shouldRequireFailureOfGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.403:              ; @OBJC_METH_VAR_NAME_.403
	.asciz	"gestureRecognizer:shouldReceiveTouch:"

l_OBJC_METH_VAR_NAME_.404:              ; @OBJC_METH_VAR_NAME_.404
	.asciz	"gestureRecognizer:shouldReceivePress:"

l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"gestureRecognizer:shouldReceiveEvent:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate:
	.long	24                              ; 0x18
	.long	7                               ; 0x7
	.quad	l_OBJC_METH_VAR_NAME_.399
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.400
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.401
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.402
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.403
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.404
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.405
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.406:              ; @OBJC_METH_VAR_TYPE_.406
	.asciz	"B24@0:8@\"UIGestureRecognizer\"16"

l_OBJC_METH_VAR_TYPE_.407:              ; @OBJC_METH_VAR_TYPE_.407
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIGestureRecognizer\"24"

l_OBJC_METH_VAR_TYPE_.408:              ; @OBJC_METH_VAR_TYPE_.408
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UITouch\"24"

l_OBJC_METH_VAR_TYPE_.409:              ; @OBJC_METH_VAR_TYPE_.409
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIPress\"24"

l_OBJC_METH_VAR_TYPE_.410:              ; @OBJC_METH_VAR_TYPE_.410
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIEvent\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.406
	.quad	l_OBJC_METH_VAR_TYPE_.407
	.quad	l_OBJC_METH_VAR_TYPE_.407
	.quad	l_OBJC_METH_VAR_TYPE_.407
	.quad	l_OBJC_METH_VAR_TYPE_.408
	.quad	l_OBJC_METH_VAR_TYPE_.409
	.quad	l_OBJC_METH_VAR_TYPE_.410

	.private_extern	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate ; @"_OBJC_PROTOCOL_$_UIGestureRecognizerDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.398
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
l_OBJC_LAYOUT_BITMAP_.411:              ; @OBJC_LAYOUT_BITMAP_.411
	.asciz	"\001"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.412:              ; @OBJC_METH_VAR_TYPE_.412
	.asciz	"@48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.413:              ; @OBJC_METH_VAR_NAME_.413
	.asciz	"cl_keyboard:"

l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"cl_swiped:"

l_OBJC_METH_VAR_NAME_.415:              ; @OBJC_METH_VAR_NAME_.415
	.asciz	".cxx_destruct"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.416:              ; @OBJC_METH_VAR_TYPE_.416
	.asciz	"v16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_CLPanel"
__OBJC_$_INSTANCE_METHODS_CLPanel:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_.412
	.quad	"-[CLPanel initWithFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.33
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[CLPanel cl_close:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.399
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[CLPanel gestureRecognizerShouldBegin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.413
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[CLPanel cl_keyboard:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.414
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[CLPanel cl_swiped:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.260
	.quad	l_OBJC_METH_VAR_TYPE_.261
	.quad	"-[CLPanel numberOfSectionsInTableView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.256
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	"-[CLPanel tableView:numberOfRowsInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.262
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[CLPanel tableView:titleForHeaderInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.258
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	"-[CLPanel tableView:cellForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.338
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	"-[CLPanel tableView:didSelectRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.346
	.quad	l_OBJC_METH_VAR_TYPE_.259
	.quad	"-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.49
	.quad	l_OBJC_METH_VAR_TYPE_.220
	.quad	"-[CLPanel table]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.47
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[CLPanel setTable:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.415
	.quad	l_OBJC_METH_VAR_TYPE_.416
	.quad	"-[CLPanel .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"_table"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.418:              ; @OBJC_METH_VAR_TYPE_.418
	.asciz	"@\"UITableView\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_CLPanel"
__OBJC_$_INSTANCE_VARIABLES_CLPanel:
	.long	32                              ; 0x20
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_CLPanel._table
	.quad	l_OBJC_METH_VAR_NAME_.417
	.quad	l_OBJC_METH_VAR_TYPE_.418
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.419:             ; @OBJC_PROP_NAME_ATTR_.419
	.asciz	"table"

l_OBJC_PROP_NAME_ATTR_.420:             ; @OBJC_PROP_NAME_ATTR_.420
	.asciz	"T@\"UITableView\",&,N,V_table"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_CLPanel"
__OBJC_$_PROP_LIST_CLPanel:
	.long	16                              ; 0x10
	.long	5                               ; 0x5
	.quad	l_OBJC_PROP_NAME_ATTR_.419
	.quad	l_OBJC_PROP_NAME_ATTR_.420
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.247
	.quad	l_OBJC_PROP_NAME_ATTR_.248
	.quad	l_OBJC_PROP_NAME_ATTR_.249
	.quad	l_OBJC_PROP_NAME_ATTR_.250
	.quad	l_OBJC_PROP_NAME_ATTR_.251
	.quad	l_OBJC_PROP_NAME_ATTR_.252
	.quad	l_OBJC_PROP_NAME_ATTR_.253

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_CLPanel"
__OBJC_CLASS_RO_$_CLPanel:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	16                              ; 0x10
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_.411
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_CLPanel@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_CLPanel
	.quad	__OBJC_$_INSTANCE_VARIABLES_CLPanel
	.quad	0
	.quad	__OBJC_$_PROP_LIST_CLPanel

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.421"
_OBJC_CLASSLIST_REFERENCES_$_.421:
	.quad	_OBJC_CLASS_$_NSCache

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.422:              ; @OBJC_METH_VAR_NAME_.422
	.asciz	"setCountLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.423
_OBJC_SELECTOR_REFERENCES_.423:
	.quad	l_OBJC_METH_VAR_NAME_.422

	.section	__TEXT,__cstring,cstring_literals
l_.str.424:                             ; @.str.424
	.asciz	"SBAlertItemsController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"activateAlertItem:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$,8,3 ; @"_logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.427:                             ; @.str.427
	.asciz	"B12@?0B8"

	.private_extern	"___block_descriptor_32_e8_B12?0B8l" ; @"__block_descriptor_32_e8_B12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_B12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_B12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_B12?0B8l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.427
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_cdfa5b74_block_invoke@AUTH(ia,0,addr)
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
	.quad	l_.str.182
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.429
___block_literal_global.429:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_cdfa5b74_block_invoke_3@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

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
	.quad	l_.str.182
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__TEXT,__cstring,cstring_literals
l_.str.433:                             ; @.str.433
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
	.quad	l_.str.433
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.436:              ; @OBJC_METH_VAR_NAME_.436
	.asciz	"animateWithDuration:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.437
_OBJC_SELECTOR_REFERENCES_.437:
	.quad	l_OBJC_METH_VAR_NAME_.436

.zerofill __DATA,__bss,_clScreen.0,8,3  ; @clScreen.0
.zerofill __DATA,__bss,_clScreen.1,8,3  ; @clScreen.1
.zerofill __DATA,__bss,_clTurned,8,3    ; @clTurned
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.438:              ; @OBJC_METH_VAR_NAME_.438
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.439
_OBJC_SELECTOR_REFERENCES_.439:
	.quad	l_OBJC_METH_VAR_NAME_.438

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @clSwipeIsUp.up
_clSwipeIsUp.up:
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	3                               ; 0x3
	.long	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.440"
_OBJC_CLASSLIST_REFERENCES_$_.440:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.441:              ; @OBJC_METH_VAR_NAME_.441
	.asciz	"screens"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.442
_OBJC_SELECTOR_REFERENCES_.442:
	.quad	l_OBJC_METH_VAR_NAME_.441

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.443:              ; @OBJC_METH_VAR_NAME_.443
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.444
_OBJC_SELECTOR_REFERENCES_.444:
	.quad	l_OBJC_METH_VAR_NAME_.443

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.445:              ; @OBJC_METH_VAR_NAME_.445
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.446
_OBJC_SELECTOR_REFERENCES_.446:
	.quad	l_OBJC_METH_VAR_NAME_.445

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.447:              ; @OBJC_METH_VAR_NAME_.447
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.448
_OBJC_SELECTOR_REFERENCES_.448:
	.quad	l_OBJC_METH_VAR_NAME_.447

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.451"
_OBJC_CLASSLIST_REFERENCES_$_.451:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.454:              ; @OBJC_METH_VAR_NAME_.454
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.455
_OBJC_SELECTOR_REFERENCES_.455:
	.quad	l_OBJC_METH_VAR_NAME_.454

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.456:              ; @OBJC_METH_VAR_NAME_.456
	.asciz	"setTag:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.457
_OBJC_SELECTOR_REFERENCES_.457:
	.quad	l_OBJC_METH_VAR_NAME_.456

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.460"
_OBJC_CLASSLIST_REFERENCES_$_.460:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.461:              ; @OBJC_METH_VAR_NAME_.461
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.462
_OBJC_SELECTOR_REFERENCES_.462:
	.quad	l_OBJC_METH_VAR_NAME_.461

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.463:              ; @OBJC_METH_VAR_NAME_.463
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.464
_OBJC_SELECTOR_REFERENCES_.464:
	.quad	l_OBJC_METH_VAR_NAME_.463

.zerofill __DATA,__bss,_clTurn,4,2      ; @clTurn
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.465:              ; @OBJC_METH_VAR_NAME_.465
	.asciz	"animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.466
_OBJC_SELECTOR_REFERENCES_.466:
	.quad	l_OBJC_METH_VAR_NAME_.465

	.section	__TEXT,__cstring,cstring_literals
l_.str.468:                             ; @.str.468
	.asciz	"[ClipLog] panel: screen %.0fx%.0f, orientation %ld, window %.0f,%.0f %.0fx%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.469
l__unnamed_cfstring_.469:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.468
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.470"
_OBJC_CLASSLIST_REFERENCES_$_.470:
	.quad	_OBJC_CLASS_$_UIPasteboard

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.471:              ; @OBJC_METH_VAR_NAME_.471
	.asciz	"generalPasteboard"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.472
_OBJC_SELECTOR_REFERENCES_.472:
	.quad	l_OBJC_METH_VAR_NAME_.471

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.473:              ; @OBJC_METH_VAR_NAME_.473
	.asciz	"changeCount"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.474
_OBJC_SELECTOR_REFERENCES_.474:
	.quad	l_OBJC_METH_VAR_NAME_.473

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @clSeen
_clSeen:
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.475:              ; @OBJC_METH_VAR_NAME_.475
	.asciz	"pasteboardTypes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.476
_OBJC_SELECTOR_REFERENCES_.476:
	.quad	l_OBJC_METH_VAR_NAME_.475

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.477:              ; @OBJC_METH_VAR_NAME_.477
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.478
_OBJC_SELECTOR_REFERENCES_.478:
	.quad	l_OBJC_METH_VAR_NAME_.477

	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"ConcealedType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.482:              ; @OBJC_METH_VAR_NAME_.482
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.483
_OBJC_SELECTOR_REFERENCES_.483:
	.quad	l_OBJC_METH_VAR_NAME_.482

	.section	__TEXT,__cstring,cstring_literals
l_.str.485:                             ; @.str.485
	.asciz	"TransientType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.487:                             ; @.str.487
	.asciz	"images"

l_.str.489:                             ; @.str.489
	.asciz	"[ClipLog] pasteboard: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.490
l__unnamed_cfstring_.490:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.489
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"com.compuserve.gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.493
	.quad	l__unnamed_cfstring_.496

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"public.png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.502
l__unnamed_cfstring_.502:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.501
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.504
__unnamed_array_storage.504:
	.quad	l__unnamed_cfstring_.499
	.quad	l__unnamed_cfstring_.502

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.505
l__unnamed_nsarray_.505:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.504

	.section	__TEXT,__cstring,cstring_literals
l_.str.507:                             ; @.str.507
	.asciz	"public.jpeg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"jpg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.511
l__unnamed_cfstring_.511:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.510
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.513
__unnamed_array_storage.513:
	.quad	l__unnamed_cfstring_.508
	.quad	l__unnamed_cfstring_.511

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.514
l__unnamed_nsarray_.514:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.513

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"public.heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.522
__unnamed_array_storage.522:
	.quad	l__unnamed_cfstring_.517
	.quad	l__unnamed_cfstring_.520

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.523
l__unnamed_nsarray_.523:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.522

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"org.webmproject.webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.531
__unnamed_array_storage.531:
	.quad	l__unnamed_cfstring_.526
	.quad	l__unnamed_cfstring_.529

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.532
l__unnamed_nsarray_.532:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.531

	.section	__TEXT,__cstring,cstring_literals
l_.str.534:                             ; @.str.534
	.asciz	"public.tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.538
l__unnamed_cfstring_.538:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.537
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.540
__unnamed_array_storage.540:
	.quad	l__unnamed_cfstring_.535
	.quad	l__unnamed_cfstring_.538

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.541
l__unnamed_nsarray_.541:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.540

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.543
__unnamed_array_storage.543:
	.quad	l__unnamed_nsarray_
	.quad	l__unnamed_nsarray_.505
	.quad	l__unnamed_nsarray_.514
	.quad	l__unnamed_nsarray_.523
	.quad	l__unnamed_nsarray_.532
	.quad	l__unnamed_nsarray_.541

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.544
l__unnamed_nsarray_.544:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	6                               ; 0x6
	.quad	__unnamed_array_storage.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.547:              ; @OBJC_METH_VAR_NAME_.547
	.asciz	"dataForPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.548
_OBJC_SELECTOR_REFERENCES_.548:
	.quad	l_OBJC_METH_VAR_NAME_.547

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"%.0f.%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.554:              ; @OBJC_METH_VAR_NAME_.554
	.asciz	"stringByAppendingPathComponent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.555
_OBJC_SELECTOR_REFERENCES_.555:
	.quad	l_OBJC_METH_VAR_NAME_.554

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"writeToFile:atomically:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"[ClipLog] no image data"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.561:              ; @OBJC_METH_VAR_NAME_.561
	.asciz	"fileSystemRepresentation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.562
_OBJC_SELECTOR_REFERENCES_.562:
	.quad	l_OBJC_METH_VAR_NAME_.561

	.section	__TEXT,__cstring,cstring_literals
l_.str.564:                             ; @.str.564
	.asciz	"[ClipLog] image left out (%llu bytes)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.565
l__unnamed_cfstring_.565:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.564
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.567:                             ; @.str.567
	.asciz	"type"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.568
l__unnamed_cfstring_.568:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.567
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.570:                             ; @.str.570
	.asciz	"hash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.571
l__unnamed_cfstring_.571:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.570
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.572"
_OBJC_CLASSLIST_REFERENCES_$_.572:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.573:              ; @OBJC_METH_VAR_NAME_.573
	.asciz	"numberWithUnsignedLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.574
_OBJC_SELECTOR_REFERENCES_.574:
	.quad	l_OBJC_METH_VAR_NAME_.573

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.575"
_OBJC_CLASSLIST_REFERENCES_$_.575:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.576:              ; @OBJC_METH_VAR_NAME_.576
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.577
_OBJC_SELECTOR_REFERENCES_.577:
	.quad	l_OBJC_METH_VAR_NAME_.576

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.578:              ; @OBJC_METH_VAR_NAME_.578
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.579
_OBJC_SELECTOR_REFERENCES_.579:
	.quad	l_OBJC_METH_VAR_NAME_.578

	.section	__TEXT,__cstring,cstring_literals
l_.str.581:                             ; @.str.581
	.asciz	"[ClipLog] image, %llu KB"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.582
l__unnamed_cfstring_.582:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.581
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.583:                             ; @.str.583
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
	.quad	l_.str.583
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.586:                             ; @.str.586
	.asciz	"NSOperationQueue"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.587:              ; @OBJC_METH_VAR_NAME_.587
	.asciz	"setMaxConcurrentOperationCount:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.588
_OBJC_SELECTOR_REFERENCES_.588:
	.quad	l_OBJC_METH_VAR_NAME_.587

	.section	__TEXT,__cstring,cstring_literals
l_.str.589:                             ; @.str.589
	.asciz	"NSInvocationOperation"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.590:              ; @OBJC_METH_VAR_NAME_.590
	.asciz	"initWithTarget:selector:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.591
_OBJC_SELECTOR_REFERENCES_.591:
	.quad	l_OBJC_METH_VAR_NAME_.590

.zerofill __DATA,__bss,_clAsked,8,3     ; @clAsked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.592:              ; @OBJC_METH_VAR_NAME_.592
	.asciz	"addOperation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.593
_OBJC_SELECTOR_REFERENCES_.593:
	.quad	l_OBJC_METH_VAR_NAME_.592

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.594:              ; @OBJC_METH_VAR_NAME_.594
	.asciz	"isFinished"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.595
_OBJC_SELECTOR_REFERENCES_.595:
	.quad	l_OBJC_METH_VAR_NAME_.594

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"[ClipLog] the app that copied did not hand it over"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.599:              ; @OBJC_METH_VAR_NAME_.599
	.asciz	"result"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.600
_OBJC_SELECTOR_REFERENCES_.600:
	.quad	l_OBJC_METH_VAR_NAME_.599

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
	.quad	l_.str.182
	.quad	512                             ; 0x200

.zerofill __DATA,__bss,_clFolder.f,8,3  ; @clFolder.f
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.602:              ; @OBJC_METH_VAR_NAME_.602
	.asciz	"firstObject"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.603
_OBJC_SELECTOR_REFERENCES_.603:
	.quad	l_OBJC_METH_VAR_NAME_.602

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.604"
_OBJC_CLASSLIST_REFERENCES_$_.604:
	.quad	_OBJC_CLASS_$_NSData

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.605:              ; @OBJC_METH_VAR_NAME_.605
	.asciz	"dataWithContentsOfFile:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.606
_OBJC_SELECTOR_REFERENCES_.606:
	.quad	l_OBJC_METH_VAR_NAME_.605

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.607:              ; @OBJC_METH_VAR_NAME_.607
	.asciz	"bytes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.608
_OBJC_SELECTOR_REFERENCES_.608:
	.quad	l_OBJC_METH_VAR_NAME_.607

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.609"
_OBJC_CLASSLIST_REFERENCES_$_.609:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.610:              ; @OBJC_METH_VAR_NAME_.610
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.611
_OBJC_SELECTOR_REFERENCES_.611:
	.quad	l_OBJC_METH_VAR_NAME_.610

	.section	__TEXT,__cstring,cstring_literals
l_.str.613:                             ; @.str.613
	.asciz	"%02x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.614
l__unnamed_cfstring_.614:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.613
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.615:              ; @OBJC_METH_VAR_NAME_.615
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.616
_OBJC_SELECTOR_REFERENCES_.616:
	.quad	l_OBJC_METH_VAR_NAME_.615

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.617
_OBJC_SELECTOR_REFERENCES_.617:
	.quad	l_OBJC_METH_VAR_NAME_.216

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.618:              ; @OBJC_METH_VAR_NAME_.618
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.619
_OBJC_SELECTOR_REFERENCES_.619:
	.quad	l_OBJC_METH_VAR_NAME_.618

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.620:              ; @OBJC_METH_VAR_NAME_.620
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.621
_OBJC_SELECTOR_REFERENCES_.621:
	.quad	l_OBJC_METH_VAR_NAME_.620

	.section	__TEXT,__cstring,cstring_literals
l_.str.622:                             ; @.str.622
	.asciz	"items"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.623:              ; @OBJC_METH_VAR_NAME_.623
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.624
_OBJC_SELECTOR_REFERENCES_.624:
	.quad	l_OBJC_METH_VAR_NAME_.623

	.private_extern	"___block_descriptor_32_e8_v16?08l" ; @"__block_descriptor_32_e8_v16\01?0\018l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_v16?08l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_v16?08l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_v16?08l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.583
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.626
___block_literal_global.626:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___clTakeText_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_v16?08l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.627:              ; @OBJC_METH_VAR_NAME_.627
	.asciz	"windowSceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.628
_OBJC_SELECTOR_REFERENCES_.628:
	.quad	l_OBJC_METH_VAR_NAME_.627

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.629:              ; @OBJC_METH_VAR_NAME_.629
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.630
_OBJC_SELECTOR_REFERENCES_.630:
	.quad	l_OBJC_METH_VAR_NAME_.629

	.section	__TEXT,__cstring,cstring_literals
l_.str.631:                             ; @.str.631
	.asciz	"SBRootFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.632:              ; @OBJC_METH_VAR_NAME_.632
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.633
_OBJC_SELECTOR_REFERENCES_.633:
	.quad	l_OBJC_METH_VAR_NAME_.632

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.638:              ; @OBJC_METH_VAR_NAME_.638
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.639
_OBJC_SELECTOR_REFERENCES_.639:
	.quad	l_OBJC_METH_VAR_NAME_.638

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.640:              ; @OBJC_METH_VAR_NAME_.640
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.641
_OBJC_SELECTOR_REFERENCES_.641:
	.quad	l_OBJC_METH_VAR_NAME_.640

	.section	__TEXT,__cstring,cstring_literals
l_.str.643:                             ; @.str.643
	.asciz	"[ClipLog] turn: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.644
l__unnamed_cfstring_.644:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.643
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.645:              ; @OBJC_LAYOUT_BITMAP_.645
	.space	1

	.private_extern	"___block_descriptor_36_e5_v8?0l" ; @"__block_descriptor_36_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_36_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_36_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_36_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	36                              ; 0x24
	.quad	l_.str.182
	.quad	l_OBJC_LAYOUT_BITMAP_.645

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.646:              ; @OBJC_METH_VAR_NAME_.646
	.asciz	"row"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.647
_OBJC_SELECTOR_REFERENCES_.647:
	.quad	l_OBJC_METH_VAR_NAME_.646

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.648:              ; @OBJC_METH_VAR_NAME_.648
	.asciz	"lastPathComponent"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.649
_OBJC_SELECTOR_REFERENCES_.649:
	.quad	l_OBJC_METH_VAR_NAME_.648

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.650"
_OBJC_CLASSLIST_REFERENCES_$_.650:
	.quad	_OBJC_CLASS_$_NSURL

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.651:              ; @OBJC_METH_VAR_NAME_.651
	.asciz	"fileURLWithPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.652
_OBJC_SELECTOR_REFERENCES_.652:
	.quad	l_OBJC_METH_VAR_NAME_.651

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.653"
_OBJC_CLASSLIST_REFERENCES_$_.653:
	.quad	_OBJC_CLASS_$_NSItemProvider

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.654:              ; @OBJC_METH_VAR_NAME_.654
	.asciz	"initWithContentsOfURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.655
_OBJC_SELECTOR_REFERENCES_.655:
	.quad	l_OBJC_METH_VAR_NAME_.654

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.656:              ; @OBJC_METH_VAR_NAME_.656
	.asciz	"dataWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.657
_OBJC_SELECTOR_REFERENCES_.657:
	.quad	l_OBJC_METH_VAR_NAME_.656

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.658:              ; @OBJC_METH_VAR_NAME_.658
	.asciz	"setData:forPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.659
_OBJC_SELECTOR_REFERENCES_.659:
	.quad	l_OBJC_METH_VAR_NAME_.658

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.660:              ; @OBJC_METH_VAR_NAME_.660
	.asciz	"setItemProviders:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.661
_OBJC_SELECTOR_REFERENCES_.661:
	.quad	l_OBJC_METH_VAR_NAME_.660

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.662:              ; @OBJC_METH_VAR_NAME_.662
	.asciz	"setString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.663
_OBJC_SELECTOR_REFERENCES_.663:
	.quad	l_OBJC_METH_VAR_NAME_.662

	.section	__TEXT,__cstring,cstring_literals
l_.str.665:                             ; @.str.665
	.asciz	"[ClipLog] %@ is on the pasteboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.666
l__unnamed_cfstring_.666:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.665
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
l_OBJC_LAYOUT_BITMAP_.667:              ; @OBJC_LAYOUT_BITMAP_.667
	.space	1

	.private_extern	"___block_descriptor_44_e5_v8?0l" ; @"__block_descriptor_44_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	l_.str.182
	.quad	l_OBJC_LAYOUT_BITMAP_.667

.zerofill __DATA,__bss,_clKey.client,8,3 ; @clKey.client
	.section	__TEXT,__cstring,cstring_literals
l_.str.668:                             ; @.str.668
	.asciz	"IOHIDEventSystemClientCreate"

l_.str.669:                             ; @.str.669
	.asciz	"IOHIDEventCreateKeyboardEvent"

l_.str.670:                             ; @.str.670
	.asciz	"mach_absolute_time"

l_.str.672:                             ; @.str.672
	.asciz	"[ClipLog] no key event"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.674:                             ; @.str.674
	.asciz	"IOHIDEventSetSenderID"

l_.str.675:                             ; @.str.675
	.asciz	"IOHIDEventSystemClientDispatchEvent"

l_.str.676:                             ; @.str.676
	.asciz	"CFRelease"

.zerofill __DATA,__bss,_clCommandDown,1,0 ; @clCommandDown
.zerofill __DATA,__bss,_clVDown,1,0     ; @clVDown
l_.str.678:                             ; @.str.678
	.asciz	"recents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.679
l__unnamed_cfstring_.679:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.678
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"favorites"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.682
l__unnamed_cfstring_.682:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.681
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.684:                             ; @.str.684
	.asciz	"history.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.686:              ; @OBJC_METH_VAR_NAME_.686
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.687
_OBJC_SELECTOR_REFERENCES_.687:
	.quad	l_OBJC_METH_VAR_NAME_.686

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.688"
_OBJC_CLASSLIST_REFERENCES_$_.688:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__TEXT,__cstring,cstring_literals
l_.str.691:                             ; @.str.691
	.asciz	"allow"

l_.str.692:                             ; @.str.692
	.asciz	"SBUserNotificationAlert"

l_.str.694:                             ; @.str.694
	.asciz	"alertSource"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.695
l__unnamed_cfstring_.695:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.694
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.696:              ; @OBJC_METH_VAR_NAME_.696
	.asciz	"valueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.697
_OBJC_SELECTOR_REFERENCES_.697:
	.quad	l_OBJC_METH_VAR_NAME_.696

	.section	__TEXT,__cstring,cstring_literals
l_.str.699:                             ; @.str.699
	.asciz	"pasted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.700
l__unnamed_cfstring_.700:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.699
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.702:                             ; @.str.702
	.asciz	"[ClipLog] question: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.703
l__unnamed_cfstring_.703:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.702
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.704:              ; @OBJC_METH_VAR_NAME_.704
	.asciz	"_sendResponseAndCleanUp:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.705
_OBJC_SELECTOR_REFERENCES_.705:
	.quad	l_OBJC_METH_VAR_NAME_.704

	.section	__TEXT,__cstring,cstring_literals
l_.str.707:                             ; @.str.707
	.asciz	"[ClipLog] the paste was %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.708
l__unnamed_cfstring_.708:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.707
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.710:                             ; @.str.710
	.asciz	"allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.711
l__unnamed_cfstring_.711:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.710
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.713:                             ; @.str.713
	.asciz	"not allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.714
l__unnamed_cfstring_.714:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.713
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
	.quad	l_.str.182
	.quad	256                             ; 0x100

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @clPasteToken
_clPasteToken:
	.long	4294967295                      ; 0xffffffff

	.p2align	2, 0x0                          ; @clToggleToken
_clToggleToken:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.717:              ; @OBJC_METH_VAR_NAME_.717
	.asciz	"cancelAllOperations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.718
_OBJC_SELECTOR_REFERENCES_.718:
	.quad	l_OBJC_METH_VAR_NAME_.717

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.719:              ; @OBJC_METH_VAR_NAME_.719
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.720
_OBJC_SELECTOR_REFERENCES_.720:
	.quad	l_OBJC_METH_VAR_NAME_.719

	.section	__TEXT,__cstring,cstring_literals
l_.str.721:                             ; @.str.721
	.asciz	"com.apple.pasteboard.notify.changed"

l_.str.722:                             ; @.str.722
	.asciz	"late"

l_.str.723:                             ; @.str.723
	.asciz	"v12@?0i8"

l_OBJC_LAYOUT_BITMAP_.724:              ; @OBJC_LAYOUT_BITMAP_.724
	.space	1

	.private_extern	"___block_descriptor_40_e8_v12?0i8l" ; @"__block_descriptor_40_e8_v12\01?0i8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_v12?0i8l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_v12?0i8l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_v12?0i8l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	l_.str.723
	.quad	l_OBJC_LAYOUT_BITMAP_.724

	.section	__TEXT,__cstring,cstring_literals
l_.str.725:                             ; @.str.725
	.asciz	"com.34306.cliplog.toggle"

	.section	__TEXT,__const
	.p2align	3, 0x0                          ; @clLookAgain.after
_clLookAgain.after:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
	.quad	0x4000000000000000              ; double 2

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.726:              ; @OBJC_LAYOUT_BITMAP_.726
	.space	1

	.private_extern	"___block_descriptor_52_e5_v8?0l" ; @"__block_descriptor_52_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_52_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_52_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_52_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	52                              ; 0x34
	.quad	l_.str.182
	.quad	l_OBJC_LAYOUT_BITMAP_.726

	.section	__TEXT,__cstring,cstring_literals
l_.str.727:                             ; @.str.727
	.asciz	"open"

l_.str.729:                             ; @.str.729
	.asciz	"[ClipLog] no panel yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.730
l__unnamed_cfstring_.730:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.729
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.731:                             ; @.str.731
	.asciz	"_UISystemGestureManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.732:              ; @OBJC_METH_VAR_NAME_.732
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.733
_OBJC_SELECTOR_REFERENCES_.733:
	.quad	l_OBJC_METH_VAR_NAME_.732

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.734
_OBJC_SELECTOR_REFERENCES_.734:
	.quad	l_OBJC_METH_VAR_NAME_.413

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.735:              ; @OBJC_METH_VAR_NAME_.735
	.asciz	"setDelaysTouchesEnded:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.736
_OBJC_SELECTOR_REFERENCES_.736:
	.quad	l_OBJC_METH_VAR_NAME_.735

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.737:              ; @OBJC_METH_VAR_NAME_.737
	.asciz	"addGestureRecognizer:toDisplayWithIdentity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.738
_OBJC_SELECTOR_REFERENCES_.738:
	.quad	l_OBJC_METH_VAR_NAME_.737

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.739:              ; @OBJC_METH_VAR_NAME_.739
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.740
_OBJC_SELECTOR_REFERENCES_.740:
	.quad	l_OBJC_METH_VAR_NAME_.739

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.741:              ; @OBJC_METH_VAR_NAME_.741
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.742
_OBJC_SELECTOR_REFERENCES_.742:
	.quad	l_OBJC_METH_VAR_NAME_.741

	.section	__TEXT,__cstring,cstring_literals
l_.str.744:                             ; @.str.744
	.asciz	"minimumPrimaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.745
l__unnamed_cfstring_.745:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.744
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.746:              ; @OBJC_METH_VAR_NAME_.746
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.747
_OBJC_SELECTOR_REFERENCES_.747:
	.quad	l_OBJC_METH_VAR_NAME_.746

	.section	__TEXT,__cstring,cstring_literals
l_.str.749:                             ; @.str.749
	.asciz	"maximumSecondaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.750
l__unnamed_cfstring_.750:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.749
	.quad	24                              ; 0x18

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x3fe999999999999a              ; double 0.80000000000000004

	.section	__TEXT,__cstring,cstring_literals
l_.str.752:                             ; @.str.752
	.asciz	"maximumDuration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.753
l__unnamed_cfstring_.753:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.752
	.quad	15                              ; 0xf

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_cdfa5b74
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
