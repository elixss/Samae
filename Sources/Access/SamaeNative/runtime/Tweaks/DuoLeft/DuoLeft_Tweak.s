	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_633ce5b8
lCPI0_0:
	.long	536870912                       ; 0x20000000
	.long	32                              ; 0x20
lCPI0_1:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI0_2:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_633ce5b8:              ; @_logosLocalCtor_633ce5b8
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
	sub	sp, sp, #1120
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
Lloh3:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh4:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	adrp	x9, _dlStockInsets@PAGE
	ldr	x8, [x9, _dlStockInsets@PAGEOFF]
	str	x0, [x9, _dlStockInsets@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh7:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh8:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.3@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.3@PAGEOFF]
Ltmp2:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp3:
; %bb.2:
	adrp	x9, _dlCameras@PAGE
	ldr	x8, [x9, _dlCameras@PAGEOFF]
	str	x0, [x9, _dlCameras@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	add	x8, sp, #56
	stp	xzr, x8, [sp, #56]
Lloh11:
	adrp	x8, lCPI0_0@PAGE
Lloh12:
	ldr	d0, [x8, lCPI0_0@PAGEOFF]
	str	d0, [sp, #72]
	mov	w8, #1                          ; =0x1
	strb	w8, [sp, #80]
Ltmp4:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp5:
; %bb.3:
	mov	x19, x0
Lloh13:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh14:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	adrp	x21, _dlTimer@PAGE
	ldr	x8, [x21, _dlTimer@PAGEOFF]
	str	x0, [x21, _dlTimer@PAGEOFF]
Ltmp6:
	mov	x0, x8
	bl	_objc_release
Ltmp7:
; %bb.4:
Ltmp8:
	mov	x0, x19
	bl	_objc_release
Ltmp9:
; %bb.5:
	ldr	x19, [x21, _dlTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #25856                      ; =0x6500
	movk	w1, #7629, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #10240                      ; =0x2800
	movk	w2, #61035, lsl #16
	mov	w3, #51712                      ; =0xca00
	movk	w3, #15258, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _dlTimer@PAGEOFF]
	add	x8, sp, #16
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #16]
Lloh15:
	adrp	x9, lCPI0_1@PAGE
Lloh16:
	ldr	d0, [x9, lCPI0_1@PAGEOFF]
	str	d0, [sp, #24]
	add	x8, x8, #16
Lloh17:
	adrp	x9, "___block_descriptor_40_e8_32r_e5_v8?0l"@PAGE
Lloh18:
	add	x9, x9, "___block_descriptor_40_e8_32r_e5_v8?0l"@PAGEOFF
	adrp	x16, ____logosLocalCtor_633ce5b8_block_invoke@PAGE
	add	x16, x16, ____logosLocalCtor_633ce5b8_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #32]
	add	x8, sp, #56
	str	x8, [sp, #48]
Ltmp10:
	add	x0, sp, #16
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp11:
; %bb.6:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_source_set_event_handler
Ltmp12:
	mov	x0, x20
	bl	_objc_release
Ltmp13:
; %bb.7:
	ldr	x0, [x21, _dlTimer@PAGEOFF]
	bl	_dispatch_resume
Ltmp15:
Lloh19:
	adrp	x0, l_.str.11@PAGE
Lloh20:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh21:
	adrp	x1, ___block_literal_global@PAGE
Lloh22:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp16:
; %bb.8:
Ltmp18:
Lloh23:
	adrp	x0, l_.str.13@PAGE
Lloh24:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	_rl_getClass
Ltmp19:
; %bb.9:
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh26:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp20:
Lloh27:
	adrp	x3, __logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGE
Lloh28:
	add	x3, x3, __logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp21:
; %bb.10:
Ltmp23:
Lloh29:
	adrp	x0, l_.str.16@PAGE
Lloh30:
	add	x0, x0, l_.str.16@PAGEOFF
	bl	_rl_getClass
Ltmp24:
; %bb.11:
	mov	x19, x0
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Ltmp25:
Lloh33:
	adrp	x3, __logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGE
Lloh34:
	add	x3, x3, __logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp26:
; %bb.12:
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh36:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
Ltmp27:
Lloh37:
	adrp	x3, __logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGE
Lloh38:
	add	x3, x3, __logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Ltmp28:
; %bb.13:
Ltmp30:
Lloh39:
	adrp	x0, l_.str.21@PAGE
Lloh40:
	add	x0, x0, l_.str.21@PAGEOFF
	bl	_rl_getClass
Ltmp31:
; %bb.14:
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp32:
Lloh43:
	adrp	x3, __logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGE
Lloh44:
	add	x3, x3, __logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp33:
; %bb.15:
Ltmp35:
Lloh45:
	adrp	x0, l_.str.24@PAGE
Lloh46:
	add	x0, x0, l_.str.24@PAGEOFF
	bl	_rl_getClass
Ltmp36:
; %bb.16:
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Ltmp37:
Lloh49:
	adrp	x3, __logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGE
Lloh50:
	add	x3, x3, __logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp38:
; %bb.17:
Ltmp40:
Lloh51:
	adrp	x0, l_.str.27@PAGE
Lloh52:
	add	x0, x0, l_.str.27@PAGEOFF
	bl	_rl_getClass
Ltmp41:
; %bb.18:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp42:
Lloh55:
	adrp	x3, __logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGE
Lloh56:
	add	x3, x3, __logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp43:
; %bb.19:
Ltmp45:
Lloh57:
	adrp	x0, l_.str.30@PAGE
Lloh58:
	add	x0, x0, l_.str.30@PAGEOFF
	bl	_rl_getClass
Ltmp46:
; %bb.20:
	mov	x19, x0
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp47:
Lloh61:
	adrp	x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGE
Lloh62:
	add	x3, x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp48:
; %bb.21:
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp49:
Lloh65:
	adrp	x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGE
Lloh66:
	add	x3, x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Ltmp50:
; %bb.22:
Ltmp52:
Lloh67:
	adrp	x0, l_.str.35@PAGE
Lloh68:
	add	x0, x0, l_.str.35@PAGEOFF
	bl	_rl_getClass
Ltmp53:
; %bb.23:
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Ltmp54:
Lloh71:
	adrp	x3, __logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGE
Lloh72:
	add	x3, x3, __logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp55:
; %bb.24:
Ltmp57:
Lloh73:
	adrp	x0, l_.str.38@PAGE
Lloh74:
	add	x0, x0, l_.str.38@PAGEOFF
	bl	_rl_getClass
Ltmp58:
; %bb.25:
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh76:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
Ltmp59:
Lloh77:
	adrp	x3, __logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGE
Lloh78:
	add	x3, x3, __logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp60:
; %bb.26:
Ltmp62:
Lloh79:
	adrp	x0, l_.str.41@PAGE
Lloh80:
	add	x0, x0, l_.str.41@PAGEOFF
	bl	_rl_getClass
Ltmp63:
; %bb.27:
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp64:
Lloh83:
	adrp	x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGE
Lloh84:
	add	x3, x3, __logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp65:
; %bb.28:
Ltmp67:
Lloh85:
	adrp	x0, l_.str.44@PAGE
Lloh86:
	add	x0, x0, l_.str.44@PAGEOFF
	bl	_rl_getClass
Ltmp68:
; %bb.29:
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Ltmp69:
Lloh89:
	adrp	x3, __logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGE
Lloh90:
	add	x3, x3, __logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGE
	add	x16, x16, __logos_method$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp70:
; %bb.30:
Ltmp72:
Lloh91:
	adrp	x0, l_.str.47@PAGE
Lloh92:
	add	x0, x0, l_.str.47@PAGEOFF
	bl	_rl_getClass
Ltmp73:
; %bb.31:
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Ltmp74:
Lloh95:
	adrp	x3, __logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGE
Lloh96:
	add	x3, x3, __logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGE
	add	x16, x16, __logos_method$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp75:
; %bb.32:
Ltmp77:
Lloh97:
	adrp	x0, l_.str.50@PAGE
Lloh98:
	add	x0, x0, l_.str.50@PAGEOFF
	bl	_rl_getClass
Ltmp78:
; %bb.33:
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp79:
Lloh101:
	adrp	x3, __logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGE
Lloh102:
	add	x3, x3, __logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp80:
; %bb.34:
Ltmp82:
Lloh103:
	adrp	x0, l_.str.53@PAGE
Lloh104:
	add	x0, x0, l_.str.53@PAGEOFF
	bl	_rl_getClass
Ltmp83:
; %bb.35:
	mov	x19, x0
Lloh105:
	adrp	x8, lCPI0_2@PAGE
Lloh106:
	ldr	d0, [x8, lCPI0_2@PAGEOFF]
	str	q0, [sp]                        ; 16-byte Folded Spill
	str	s0, [sp, #88]
	strb	wzr, [sp, #92]
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp85:
	adrp	x16, __logos_method$_ungrouped$UIWindow$dl_edgeTapped$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIWindow$dl_edgeTapped$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #88
	bl	_rl_class_addMethod
Ltmp86:
; %bb.36:
	ldr	q0, [sp]                        ; 16-byte Folded Reload
	str	s0, [sp, #88]
	strb	wzr, [sp, #92]
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp88:
	adrp	x16, __logos_method$_ungrouped$UIWindow$dl_clusterTapped$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIWindow$dl_clusterTapped$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #88
	mov	x0, x19
	bl	_rl_class_addMethod
Ltmp89:
; %bb.37:
Ltmp91:
Lloh111:
	adrp	x0, l_.str.58@PAGE
Lloh112:
	add	x0, x0, l_.str.58@PAGEOFF
	bl	_rl_getClass
Ltmp92:
; %bb.38:
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Ltmp93:
Lloh115:
	adrp	x3, __logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGE
Lloh116:
	add	x3, x3, __logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp94:
; %bb.39:
	add	x0, sp, #56
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldur	x8, [x29, #-40]
Lloh117:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh118:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh119:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_41
; %bb.40:
	add	sp, sp, #1120
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB0_41:
	bl	___stack_chk_fail
LBB0_42:
Ltmp90:
	b	LBB0_59
LBB0_43:
Ltmp87:
	b	LBB0_59
LBB0_44:
Ltmp84:
	b	LBB0_59
LBB0_45:
Ltmp95:
	b	LBB0_59
LBB0_46:
Ltmp81:
	b	LBB0_59
LBB0_47:
Ltmp76:
	b	LBB0_59
LBB0_48:
Ltmp71:
	b	LBB0_59
LBB0_49:
Ltmp66:
	b	LBB0_59
LBB0_50:
Ltmp61:
	b	LBB0_59
LBB0_51:
Ltmp56:
	b	LBB0_59
LBB0_52:
Ltmp44:
	b	LBB0_59
LBB0_53:
Ltmp39:
	b	LBB0_59
LBB0_54:
Ltmp34:
	b	LBB0_59
LBB0_55:
Ltmp22:
	b	LBB0_59
LBB0_56:
Ltmp51:
	b	LBB0_59
LBB0_57:
Ltmp29:
	b	LBB0_59
LBB0_58:
Ltmp17:
LBB0_59:
	mov	x19, x0
	add	x0, sp, #56
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
LBB0_60:
	mov	x0, x19
	bl	__Unwind_Resume
LBB0_61:
Ltmp14:
	mov	x19, x0
	b	LBB0_60
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpAdrp	Lloh3, Lloh5
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpAdrp	Lloh7, Lloh9
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdrGot	Lloh13, Lloh14
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpAdd	Lloh45, Lloh46
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdd	Lloh51, Lloh52
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpAdrp	Lloh105, Lloh107
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdrGotLdr	Lloh117, Lloh118, Lloh119
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp2-Ltmp1                    ;   Call between Ltmp1 and Ltmp2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp3-Ltmp2                    ;   Call between Ltmp2 and Ltmp3
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp5-Ltmp4                    ;   Call between Ltmp4 and Ltmp5
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Ltmp9-Ltmp6                    ;   Call between Ltmp6 and Ltmp9
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp11-Ltmp10                  ;   Call between Ltmp10 and Ltmp11
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp21-Ltmp18                  ;   Call between Ltmp18 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp28-Ltmp23                  ;   Call between Ltmp23 and Ltmp28
	.uleb128 Ltmp29-Lfunc_begin0            ;     jumps to Ltmp29
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp33-Ltmp30                  ;   Call between Ltmp30 and Ltmp33
	.uleb128 Ltmp34-Lfunc_begin0            ;     jumps to Ltmp34
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp38-Ltmp35                  ;   Call between Ltmp35 and Ltmp38
	.uleb128 Ltmp39-Lfunc_begin0            ;     jumps to Ltmp39
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp43-Ltmp40                  ;   Call between Ltmp40 and Ltmp43
	.uleb128 Ltmp44-Lfunc_begin0            ;     jumps to Ltmp44
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp50-Ltmp45                  ;   Call between Ltmp45 and Ltmp50
	.uleb128 Ltmp51-Lfunc_begin0            ;     jumps to Ltmp51
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp52-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp55-Ltmp52                  ;   Call between Ltmp52 and Ltmp55
	.uleb128 Ltmp56-Lfunc_begin0            ;     jumps to Ltmp56
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp60-Ltmp57                  ;   Call between Ltmp57 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp65-Ltmp62                  ;   Call between Ltmp62 and Ltmp65
	.uleb128 Ltmp66-Lfunc_begin0            ;     jumps to Ltmp66
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp70-Ltmp67                  ;   Call between Ltmp67 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin0            ;     jumps to Ltmp71
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp75-Ltmp72                  ;   Call between Ltmp72 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin0            ;     jumps to Ltmp76
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp80-Ltmp77                  ;   Call between Ltmp77 and Ltmp80
	.uleb128 Ltmp81-Lfunc_begin0            ;     jumps to Ltmp81
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp82-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp83-Ltmp82                  ;   Call between Ltmp82 and Ltmp83
	.uleb128 Ltmp84-Lfunc_begin0            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp85-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp86-Ltmp85                  ;   Call between Ltmp85 and Ltmp86
	.uleb128 Ltmp87-Lfunc_begin0            ;     jumps to Ltmp87
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp88-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Ltmp89-Ltmp88                  ;   Call between Ltmp88 and Ltmp89
	.uleb128 Ltmp90-Lfunc_begin0            ;     jumps to Ltmp90
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp91-Lfunc_begin0            ; >> Call Site 25 <<
	.uleb128 Ltmp94-Ltmp91                  ;   Call between Ltmp91 and Ltmp94
	.uleb128 Ltmp95-Lfunc_begin0            ;     jumps to Ltmp95
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp94-Lfunc_begin0            ; >> Call Site 26 <<
	.uleb128 Lfunc_end0-Ltmp94              ;   Call between Ltmp94 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_633ce5b8_block_invoke
____logosLocalCtor_633ce5b8_block_invoke: ; @___logosLocalCtor_633ce5b8_block_invoke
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
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cmp	w8, #1
	b.ne	LBB1_2
; %bb.1:
	bl	_dlApps
	b	LBB1_3
LBB1_2:
	mov	w0, #0                          ; =0x0
LBB1_3:
	bl	_dlApply
	bl	_dlClosed
	mov	x20, x0
	ldr	x8, [x19, #32]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	adrp	x21, __block_invoke.was@PAGE
	cmp	w8, #1
	b.eq	LBB1_9
; %bb.4:
	ldrb	w8, [x21, __block_invoke.was@PAGEOFF]
	cmp	w8, w20
	b.eq	LBB1_9
; %bb.5:
Lloh120:
	adrp	x8, l__unnamed_cfstring_.9@PAGE
Lloh121:
	add	x8, x8, l__unnamed_cfstring_.9@PAGEOFF
Lloh122:
	adrp	x9, l__unnamed_cfstring_.6@PAGE
Lloh123:
	add	x9, x9, l__unnamed_cfstring_.6@PAGEOFF
	cmp	w20, #0
	csel	x8, x9, x8, ne
	str	x8, [sp]
Lloh124:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh125:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
	cbz	w20, LBB1_9
; %bb.6:
	bl	_dlApps
	cbz	w0, LBB1_8
; %bb.7:
	bl	_dlTellApps
LBB1_8:
	mov	w20, #1                         ; =0x1
LBB1_9:
	strb	w20, [x21, __block_invoke.was@PAGEOFF]
	ldr	x8, [x19, #32]
	ldr	x8, [x8, #8]
	strb	wzr, [x8, #24]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh120, Lloh121
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlApply
lCPI2_0:
	.quad	0x4072c00000000000              ; double 300
lCPI2_1:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlApply:                               ; @dlApply
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #1872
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
	str	w0, [sp, #52]                   ; 4-byte Folded Spill
Lloh126:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh127:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh128:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh129:
	adrp	x8, _dlDocks@PAGE
Lloh130:
	ldr	x0, [x8, _dlDocks@PAGEOFF]
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.64@PAGE
	adrp	x19, _dlSearched@PAGE
	cbz	x0, LBB2_17
; %bb.1:
Lloh133:
	adrp	x8, _dlRoots@PAGE
Lloh134:
	ldr	x0, [x8, _dlRoots@PAGEOFF]
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	cbz	x0, LBB2_17
; %bb.2:
	bl	_CFAbsoluteTimeGetCurrent
	ldr	d1, [x19, _dlSearched@PAGEOFF]
	fsub	d0, d0, d1
Lloh135:
	adrp	x8, lCPI2_0@PAGE
Lloh136:
	ldr	d1, [x8, lCPI2_0@PAGEOFF]
	fcmp	d0, d1
	b.gt	LBB2_17
; %bb.3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #432]
Lloh137:
	adrp	x8, _dlDocks@PAGE
Lloh138:
	ldr	x0, [x8, _dlDocks@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp96:
	add	x2, sp, #432
	add	x3, sp, #1344
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp97:
; %bb.4:
	mov	x22, x0
	cbz	x0, LBB2_289
; %bb.5:
	ldr	x8, [sp, #448]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.66@PAGE
LBB2_6:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_7 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x21, [x25, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
LBB2_7:                                 ;   Parent Loop BB2_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB2_9
; %bb.8:                                ;   in Loop: Header=BB2_7 Depth=2
Ltmp99:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp100:
LBB2_9:                                 ;   in Loop: Header=BB2_7 Depth=2
	ldr	x8, [sp, #440]
	ldr	x0, [x8, x20, lsl #3]
Ltmp101:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.10:                               ;   in Loop: Header=BB2_7 Depth=2
	cmp	x0, #0
	cset	w26, eq
Ltmp104:
	bl	_objc_release
Ltmp105:
; %bb.11:                               ;   in Loop: Header=BB2_7 Depth=2
	cbnz	w26, LBB2_16
; %bb.12:                               ;   in Loop: Header=BB2_7 Depth=2
	add	x20, x20, #1
	subs	x22, x22, #1
	b.ne	LBB2_7
; %bb.13:                               ;   in Loop: Header=BB2_6 Depth=1
Ltmp106:
	add	x2, sp, #432
	add	x3, sp, #1344
	mov	x0, x19
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp107:
; %bb.14:                               ;   in Loop: Header=BB2_6 Depth=1
	mov	x22, x0
	cbnz	x0, LBB2_6
; %bb.15:
Ltmp113:
	mov	x0, x19
	bl	_objc_release
Ltmp114:
	b	LBB2_103
LBB2_16:
Ltmp115:
	mov	x0, x19
	bl	_objc_release
Ltmp116:
LBB2_17:
Ltmp119:
Lloh139:
	adrp	x0, l_.str.111@PAGE
Lloh140:
	add	x0, x0, l_.str.111@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp120:
; %bb.18:
	adrp	x9, _dlDocks@PAGE
	ldr	x8, [x9, _dlDocks@PAGEOFF]
	str	x0, [x9, _dlDocks@PAGEOFF]
Ltmp121:
	mov	x0, x8
	bl	_objc_release
Ltmp122:
; %bb.19:
Ltmp123:
Lloh141:
	adrp	x0, l_.str.112@PAGE
Lloh142:
	add	x0, x0, l_.str.112@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp124:
; %bb.20:
	adrp	x9, _dlRoots@PAGE
	ldr	x8, [x9, _dlRoots@PAGEOFF]
	str	x0, [x9, _dlRoots@PAGEOFF]
Ltmp125:
	mov	x0, x8
	bl	_objc_release
Ltmp126:
; %bb.21:
Ltmp127:
Lloh143:
	adrp	x0, l_.str.113@PAGE
Lloh144:
	add	x0, x0, l_.str.113@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp128:
; %bb.22:
	adrp	x9, _dlBars@PAGE
	ldr	x8, [x9, _dlBars@PAGEOFF]
	str	x0, [x9, _dlBars@PAGEOFF]
Ltmp129:
	mov	x0, x8
	bl	_objc_release
Ltmp130:
; %bb.23:
Ltmp131:
Lloh145:
	adrp	x0, l_.str.114@PAGE
Lloh146:
	add	x0, x0, l_.str.114@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp132:
; %bb.24:
	adrp	x9, _dlLibrary@PAGE
	ldr	x8, [x9, _dlLibrary@PAGEOFF]
	str	x0, [x9, _dlLibrary@PAGEOFF]
Ltmp133:
	mov	x0, x8
	bl	_objc_release
Ltmp134:
; %bb.25:
Lloh147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh148:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh150:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp135:
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp136:
; %bb.26:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #624]
Ltmp137:
Lloh151:
	adrp	x0, l_.str.118@PAGE
Lloh152:
	add	x0, x0, l_.str.118@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp138:
; %bb.27:
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp139:
	add	x2, sp, #624
	add	x3, sp, #1728
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp140:
; %bb.28:
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.123@PAGE
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x8, LBB2_56
; %bb.29:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
Lloh153:
	adrp	x25, l_.str.121@PAGE
Lloh154:
	add	x25, x25, l_.str.121@PAGEOFF
LBB2_30:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_31 Depth 2
                                        ;       Child Loop BB2_37 Depth 3
                                        ;         Child Loop BB2_38 Depth 4
	mov	x24, #0                         ; =0x0
Lloh155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh156:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
LBB2_31:                                ;   Parent Loop BB2_30 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_37 Depth 3
                                        ;         Child Loop BB2_38 Depth 4
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB2_33
; %bb.32:                               ;   in Loop: Header=BB2_31 Depth=2
Ltmp141:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp142:
LBB2_33:                                ;   in Loop: Header=BB2_31 Depth=2
	ldr	x8, [sp, #632]
	ldr	x0, [x8, x24, lsl #3]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #592]
Ltmp143:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp144:
; %bb.34:                               ;   in Loop: Header=BB2_31 Depth=2
Ltmp145:
	mov	x27, x0
	add	x2, sp, #560
	add	x3, sp, #1600
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp146:
; %bb.35:                               ;   in Loop: Header=BB2_31 Depth=2
	mov	x28, x0
	cbz	x0, LBB2_47
; %bb.36:                               ;   in Loop: Header=BB2_31 Depth=2
	ldr	x8, [sp, #576]
	ldr	x26, [x8]
LBB2_37:                                ;   Parent Loop BB2_30 Depth=1
                                        ;     Parent Loop BB2_31 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB2_38 Depth 4
	mov	x20, #0                         ; =0x0
	ldr	x21, [x19, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
LBB2_38:                                ;   Parent Loop BB2_30 Depth=1
                                        ;     Parent Loop BB2_31 Depth=2
                                        ;       Parent Loop BB2_37 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB2_40
; %bb.39:                               ;   in Loop: Header=BB2_38 Depth=4
Ltmp148:
	mov	x0, x27
	bl	_objc_enumerationMutation
Ltmp149:
LBB2_40:                                ;   in Loop: Header=BB2_38 Depth=4
	ldr	x8, [sp, #568]
	ldr	x23, [x8, x20, lsl #3]
Ltmp150:
	mov	x0, x25
	bl	_rl_getClass
	mov	x1, x0
Ltmp151:
; %bb.41:                               ;   in Loop: Header=BB2_38 Depth=4
Ltmp152:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp153:
; %bb.42:                               ;   in Loop: Header=BB2_38 Depth=4
	tbz	w0, #0, LBB2_44
; %bb.43:                               ;   in Loop: Header=BB2_38 Depth=4
Ltmp154:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
Ltmp155:
LBB2_44:                                ;   in Loop: Header=BB2_38 Depth=4
	add	x20, x20, #1
	subs	x28, x28, #1
	b.ne	LBB2_38
; %bb.45:                               ;   in Loop: Header=BB2_37 Depth=3
Ltmp157:
	add	x2, sp, #560
	add	x3, sp, #1600
	mov	x0, x27
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp158:
; %bb.46:                               ;   in Loop: Header=BB2_37 Depth=3
	mov	x28, x0
	cbnz	x0, LBB2_37
LBB2_47:                                ;   in Loop: Header=BB2_31 Depth=2
Ltmp160:
	mov	x0, x27
	bl	_objc_release
Ltmp161:
LBB2_48:                                ;   in Loop: Header=BB2_31 Depth=2
	add	x24, x24, #1
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x24, x8
	b.ne	LBB2_31
	b	LBB2_54
LBB2_49:                                ;   in Loop: Header=BB2_31 Depth=2
Ltmp147:
	b	LBB2_52
LBB2_50:                                ;   in Loop: Header=BB2_31 Depth=2
Ltmp159:
	b	LBB2_52
LBB2_51:                                ;   in Loop: Header=BB2_31 Depth=2
Ltmp156:
LBB2_52:                                ;   in Loop: Header=BB2_31 Depth=2
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.53:                               ;   in Loop: Header=BB2_31 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB2_48
LBB2_54:                                ;   in Loop: Header=BB2_30 Depth=1
Ltmp162:
	add	x2, sp, #624
	add	x3, sp, #1728
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp163:
; %bb.55:                               ;   in Loop: Header=BB2_30 Depth=1
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cbnz	x8, LBB2_30
LBB2_56:
Ltmp164:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp165:
; %bb.57:
Ltmp166:
Lloh157:
	adrp	x0, _dlToday@PAGE
Lloh158:
	add	x0, x0, _dlToday@PAGEOFF
	mov	x1, x22
	bl	_objc_storeStrong
Ltmp167:
; %bb.58:
Lloh159:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh160:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp168:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp169:
; %bb.59:
Ltmp170:
Lloh161:
	adrp	x0, l_.str.24@PAGE
Lloh162:
	add	x0, x0, l_.str.24@PAGEOFF
	bl	_rl_getClass
Ltmp171:
; %bb.60:
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #496]
Ltmp172:
Lloh163:
	adrp	x0, l_.str.21@PAGE
Lloh164:
	add	x0, x0, l_.str.21@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp173:
; %bb.61:
Ltmp174:
	add	x2, sp, #496
	add	x3, sp, #1472
	ldp	x0, x1, [sp, #96]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp175:
; %bb.62:
	mov	x25, x0
	cbz	x0, LBB2_91
; %bb.63:
	ldr	x8, [sp, #512]
	ldr	x26, [x8]
LBB2_64:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_65 Depth 2
                                        ;       Child Loop BB2_69 Depth 3
	mov	x24, #0                         ; =0x0
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh166:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	ldr	x8, [x19, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
LBB2_65:                                ;   Parent Loop BB2_64 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_69 Depth 3
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB2_67
; %bb.66:                               ;   in Loop: Header=BB2_65 Depth=2
Ltmp176:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp177:
LBB2_67:                                ;   in Loop: Header=BB2_65 Depth=2
	ldr	x8, [sp, #504]
	ldr	x0, [x8, x24, lsl #3]
	bl	_objc_retain
	cbz	x0, LBB2_76
; %bb.68:                               ;   in Loop: Header=BB2_65 Depth=2
	mov	x28, x0
	mov	w20, #0                         ; =0x0
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh168:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
LBB2_69:                                ;   Parent Loop BB2_64 Depth=1
                                        ;     Parent Loop BB2_65 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Ltmp178:
	mov	x0, x28
	mov	x1, x23
	bl	_objc_opt_isKindOfClass
Ltmp179:
; %bb.70:                               ;   in Loop: Header=BB2_69 Depth=3
	tbnz	w0, #0, LBB2_77
; %bb.71:                               ;   in Loop: Header=BB2_69 Depth=3
Ltmp180:
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp181:
; %bb.72:                               ;   in Loop: Header=BB2_69 Depth=3
Ltmp183:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
Ltmp184:
; %bb.73:                               ;   in Loop: Header=BB2_69 Depth=3
	cbz	x27, LBB2_75
; %bb.74:                               ;   in Loop: Header=BB2_69 Depth=3
	mov	x28, x27
	cmp	w20, #11
	add	w20, w20, #1
	b.lo	LBB2_69
LBB2_75:                                ;   in Loop: Header=BB2_65 Depth=2
	cbnz	x27, LBB2_78
	b	LBB2_83
LBB2_76:                                ;   in Loop: Header=BB2_65 Depth=2
	mov	x27, #0                         ; =0x0
	b	LBB2_83
LBB2_77:                                ;   in Loop: Header=BB2_65 Depth=2
	mov	x27, x28
LBB2_78:                                ;   in Loop: Header=BB2_65 Depth=2
Ltmp185:
	mov	x0, x27
	mov	x1, x23
	bl	_objc_opt_isKindOfClass
Ltmp186:
; %bb.79:                               ;   in Loop: Header=BB2_65 Depth=2
	tbz	w0, #0, LBB2_83
; %bb.80:                               ;   in Loop: Header=BB2_65 Depth=2
Ltmp187:
	ldp	x1, x0, [sp, #80]               ; 16-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp188:
; %bb.81:                               ;   in Loop: Header=BB2_65 Depth=2
	tbnz	w0, #0, LBB2_83
; %bb.82:                               ;   in Loop: Header=BB2_65 Depth=2
Ltmp189:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp190:
LBB2_83:                                ;   in Loop: Header=BB2_65 Depth=2
Ltmp192:
	mov	x0, x27
	bl	_objc_release
Ltmp193:
LBB2_84:                                ;   in Loop: Header=BB2_65 Depth=2
	add	x24, x24, #1
	cmp	x24, x25
	b.ne	LBB2_65
	b	LBB2_89
LBB2_85:                                ;   in Loop: Header=BB2_65 Depth=2
Ltmp191:
	b	LBB2_87
LBB2_86:                                ;   in Loop: Header=BB2_65 Depth=2
Ltmp182:
LBB2_87:                                ;   in Loop: Header=BB2_65 Depth=2
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.88:                               ;   in Loop: Header=BB2_65 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB2_84
LBB2_89:                                ;   in Loop: Header=BB2_64 Depth=1
Ltmp194:
	add	x2, sp, #496
	add	x3, sp, #1472
	ldp	x0, x1, [sp, #96]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp195:
; %bb.90:                               ;   in Loop: Header=BB2_64 Depth=1
	mov	x25, x0
	cbnz	x0, LBB2_64
LBB2_91:
Ltmp196:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp197:
; %bb.92:
	adrp	x8, _dlIslands@PAGE
	ldr	x21, [x8, _dlIslands@PAGEOFF]
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	str	x0, [x8, _dlIslands@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Ltmp198:
	mov	x0, x21
	bl	_objc_release
Ltmp199:
; %bb.93:
Ltmp200:
	bl	_CFAbsoluteTimeGetCurrent
Ltmp201:
; %bb.94:
Lloh169:
	adrp	x8, _dlSearched@PAGE
	str	d0, [x8, _dlSearched@PAGEOFF]
Lloh170:
	adrp	x8, _dlLibrary@PAGE
Lloh171:
	ldr	x0, [x8, _dlLibrary@PAGEOFF]
Ltmp202:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp203:
; %bb.95:
	mov	x23, x0
Lloh172:
	adrp	x8, _dlToday@PAGE
Lloh173:
	ldr	x0, [x8, _dlToday@PAGEOFF]
Ltmp204:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp205:
; %bb.96:
	mov	x24, x0
Lloh174:
	adrp	x8, _dlDocks@PAGE
Lloh175:
	ldr	x0, [x8, _dlDocks@PAGEOFF]
Ltmp206:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp207:
; %bb.97:
	mov	x21, x0
Lloh176:
	adrp	x8, _dlRoots@PAGE
Lloh177:
	ldr	x0, [x8, _dlRoots@PAGEOFF]
Ltmp208:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp209:
; %bb.98:
	mov	x25, x0
Lloh178:
	adrp	x8, _dlBars@PAGE
Lloh179:
	ldr	x0, [x8, _dlBars@PAGEOFF]
Ltmp210:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp211:
; %bb.99:
Ltmp212:
	mov	x26, x0
	mov	x0, x19
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp213:
; %bb.100:
Ltmp214:
	mov	x27, x0
	mov	x0, x19
	bl	_objc_release
Ltmp215:
; %bb.101:
Ltmp216:
	stp	x26, x27, [sp, #32]
	stp	x21, x25, [sp, #16]
	stp	x23, x24, [sp]
Lloh180:
	adrp	x0, l__unnamed_cfstring_.130@PAGE
Lloh181:
	add	x0, x0, l__unnamed_cfstring_.130@PAGEOFF
	bl	_rl_log
Ltmp217:
; %bb.102:
Ltmp218:
	mov	x0, x22
	bl	_objc_release
Ltmp219:
LBB2_103:
	adrp	x26, _dlApply.side@PAGE
	ldr	w19, [x26, _dlApply.side@PAGEOFF]
	tbnz	w19, #31, LBB2_106
; %bb.104:
Ltmp220:
Lloh182:
	adrp	x0, l_.str.11@PAGE
Lloh183:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh184:
	adrp	x1, l_.str.131@PAGE
Lloh185:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp221:
; %bb.105:
	cmp	w19, w0
	cset	w8, ne
	str	w8, [sp, #56]                   ; 4-byte Folded Spill
	b	LBB2_107
LBB2_106:
	str	wzr, [sp, #56]                  ; 4-byte Folded Spill
LBB2_107:
Ltmp222:
Lloh186:
	adrp	x0, l_.str.11@PAGE
Lloh187:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh188:
	adrp	x1, l_.str.131@PAGE
Lloh189:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp223:
; %bb.108:
	mov	x22, x0
	cmp	w0, #0
	str	w0, [x26, _dlApply.side@PAGEOFF]
	mov	w8, #8                          ; =0x8
	mov	w9, #2                          ; =0x2
	csel	x8, x9, x8, ne
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh190:
	adrp	x20, l__unnamed_cfstring_.72@PAGE
Lloh191:
	add	x20, x20, l__unnamed_cfstring_.72@PAGEOFF
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	cbz	w8, LBB2_137
; %bb.109:
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #1600]
	str	q0, [sp, #1616]
	str	q0, [sp, #1632]
	str	q0, [sp, #1648]
Lloh192:
	adrp	x8, _dlRoots@PAGE
Lloh193:
	ldr	x0, [x8, _dlRoots@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Ltmp224:
	add	x2, sp, #1600
	add	x3, sp, #1728
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp225:
; %bb.110:
	mov	x23, x0
	cbz	x0, LBB2_134
; %bb.111:
	ldr	x8, [sp, #1616]
	ldr	x8, [x8]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.133@PAGE
LBB2_112:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_113 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh195:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
LBB2_113:                               ;   Parent Loop BB2_112 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #1616]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB2_115
; %bb.114:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp226:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp227:
LBB2_115:                               ;   in Loop: Header=BB2_113 Depth=2
	ldr	x8, [sp, #1608]
	ldr	x21, [x8, x27, lsl #3]
Ltmp228:
	mov	x0, x21
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp229:
; %bb.116:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp230:
	mov	x25, x0
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp231:
; %bb.117:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp232:
	mov	x24, x0
	bl	_dlCamera
Ltmp233:
; %bb.118:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp234:
	bl	_CGRectIsEmpty
Ltmp235:
; %bb.119:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp236:
	mov	x28, x0
	mov	x0, x24
	bl	_objc_release
Ltmp237:
; %bb.120:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp238:
	mov	x0, x25
	bl	_objc_release
Ltmp239:
; %bb.121:                              ;   in Loop: Header=BB2_113 Depth=2
	tbz	w28, #0, LBB2_123
LBB2_122:                               ;   in Loop: Header=BB2_113 Depth=2
	add	x27, x27, #1
	subs	x23, x23, #1
	b.ne	LBB2_113
	b	LBB2_131
LBB2_123:                               ;   in Loop: Header=BB2_113 Depth=2
Ltmp240:
	mov	x0, x21
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp241:
; %bb.124:                              ;   in Loop: Header=BB2_113 Depth=2
	adrp	x8, _dlHeldPage@PAGE
	str	x0, [x8, _dlHeldPage@PAGEOFF]
Ltmp242:
Lloh196:
	adrp	x0, _dlHeld@PAGE
Lloh197:
	add	x0, x0, _dlHeld@PAGEOFF
	mov	x1, x21
	bl	_objc_storeStrong
Ltmp243:
; %bb.125:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp244:
	bl	_CFAbsoluteTimeGetCurrent
Ltmp245:
	b	LBB2_133
LBB2_126:                               ;   in Loop: Header=BB2_113 Depth=2
Ltmp246:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB2_291
; %bb.127:                              ;   in Loop: Header=BB2_113 Depth=2
	mov	x0, x21
	bl	_objc_begin_catch
Ltmp247:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp248:
; %bb.128:                              ;   in Loop: Header=BB2_113 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp249:
	str	x0, [sp]
Lloh198:
	adrp	x0, l__unnamed_cfstring_.136@PAGE
Lloh199:
	add	x0, x0, l__unnamed_cfstring_.136@PAGEOFF
	bl	_rl_log
Ltmp250:
; %bb.129:                              ;   in Loop: Header=BB2_113 Depth=2
Ltmp252:
	mov	x0, x21
	bl	_objc_release
Ltmp253:
; %bb.130:                              ;   in Loop: Header=BB2_113 Depth=2
	bl	_objc_end_catch
	b	LBB2_122
LBB2_131:                               ;   in Loop: Header=BB2_112 Depth=1
Ltmp254:
	add	x2, sp, #1600
	add	x3, sp, #1728
	mov	x0, x19
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp255:
; %bb.132:                              ;   in Loop: Header=BB2_112 Depth=1
	mov	x23, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.133@PAGE
	cbnz	x0, LBB2_112
	b	LBB2_134
LBB2_133:
	fmov	d1, #3.00000000
	fadd	d0, d0, d1
	adrp	x8, _dlHeldUntil@PAGE
	str	d0, [x8, _dlHeldUntil@PAGEOFF]
LBB2_134:
Ltmp256:
	mov	x0, x19
	bl	_objc_release
Ltmp257:
; %bb.135:
	ldr	w8, [x26, _dlApply.side@PAGEOFF]
	cmp	w8, #0
Lloh200:
	adrp	x8, l__unnamed_cfstring_.75@PAGE
Lloh201:
	add	x8, x8, l__unnamed_cfstring_.75@PAGEOFF
	csel	x8, x8, x20, eq
Ltmp258:
	str	x8, [sp]
Lloh202:
	adrp	x0, l__unnamed_cfstring_.69@PAGE
Lloh203:
	add	x0, x0, l__unnamed_cfstring_.69@PAGEOFF
	bl	_rl_log
Ltmp259:
; %bb.136:
Lloh204:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.145@PAGE
Lloh205:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.145@PAGEOFF]
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
Ltmp260:
Lloh208:
	adrp	x3, ___block_literal_global.138@PAGE
Lloh209:
	add	x3, x3, ___block_literal_global.138@PAGEOFF
Lloh210:
	adrp	x8, lCPI2_1@PAGE
Lloh211:
	ldr	d0, [x8, lCPI2_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	mov	w2, #6                          ; =0x6
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp261:
LBB2_137:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
Lloh212:
	adrp	x8, _dlDocks@PAGE
Lloh213:
	ldr	x0, [x8, _dlDocks@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Ltmp262:
	add	x2, sp, #368
	add	x3, sp, #1216
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp263:
; %bb.138:
	mov	x23, x0
	cbz	x0, LBB2_169
; %bb.139:
	ldr	x8, [sp, #384]
	cmp	w22, #0
	ldr	x24, [x8]
Lloh214:
	adrp	x8, l__unnamed_cfstring_.75@PAGE
Lloh215:
	add	x8, x8, l__unnamed_cfstring_.75@PAGEOFF
	csel	x20, x20, x8, ne
LBB2_140:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_141 Depth 2
	mov	x28, #0                         ; =0x0
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh217:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh219:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh221:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh223:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh225:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
	stp	x8, x9, [sp, #80]               ; 16-byte Folded Spill
LBB2_141:                               ;   Parent Loop BB2_140 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB2_143
; %bb.142:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp264:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp265:
LBB2_143:                               ;   in Loop: Header=BB2_141 Depth=2
	ldr	x8, [sp, #376]
	ldr	x0, [x8, x28, lsl #3]
Ltmp266:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp267:
; %bb.144:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp268:
	mov	x22, x0
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp269:
; %bb.145:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp270:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp271:
; %bb.146:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp272:
	mov	x0, x21
	bl	_dlCamera
Ltmp273:
; %bb.147:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp274:
	bl	_CGRectIsEmpty
Ltmp275:
; %bb.148:                              ;   in Loop: Header=BB2_141 Depth=2
	tbnz	w0, #0, LBB2_157
; %bb.149:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp277:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.150:                              ;   in Loop: Header=BB2_141 Depth=2
	mov	x22, x0
	cbz	x0, LBB2_156
; %bb.151:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp280:
	mov	x0, x22
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp281:
; %bb.152:                              ;   in Loop: Header=BB2_141 Depth=2
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x0, x8
	b.eq	LBB2_156
; %bb.153:                              ;   in Loop: Header=BB2_141 Depth=2
	cmp	x0, #2
	ccmp	x0, #8, #4, ne
	b.ne	LBB2_156
; %bb.154:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp282:
	mov	x0, x22
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp283:
; %bb.155:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp284:
	str	x20, [sp]
Lloh226:
	adrp	x0, l__unnamed_cfstring_.86@PAGE
Lloh227:
	add	x0, x0, l__unnamed_cfstring_.86@PAGEOFF
	bl	_rl_log
Ltmp285:
LBB2_156:                               ;   in Loop: Header=BB2_141 Depth=2
Ltmp294:
	mov	x0, x22
	bl	_objc_release
Ltmp295:
LBB2_157:                               ;   in Loop: Header=BB2_141 Depth=2
Ltmp296:
	mov	x0, x21
	bl	_objc_release
Ltmp297:
LBB2_158:                               ;   in Loop: Header=BB2_141 Depth=2
	add	x28, x28, #1
	subs	x23, x23, #1
	b.ne	LBB2_141
	b	LBB2_167
LBB2_159:                               ;   in Loop: Header=BB2_141 Depth=2
Ltmp279:
	b	LBB2_162
LBB2_160:                               ;   in Loop: Header=BB2_141 Depth=2
Ltmp286:
	b	LBB2_162
LBB2_161:                               ;   in Loop: Header=BB2_141 Depth=2
Ltmp276:
LBB2_162:                               ;   in Loop: Header=BB2_141 Depth=2
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.163:                              ;   in Loop: Header=BB2_141 Depth=2
	bl	_objc_begin_catch
Ltmp287:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp288:
; %bb.164:                              ;   in Loop: Header=BB2_141 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp289:
	str	x0, [sp]
Lloh228:
	adrp	x0, l__unnamed_cfstring_.89@PAGE
Lloh229:
	add	x0, x0, l__unnamed_cfstring_.89@PAGEOFF
	bl	_rl_log
Ltmp290:
; %bb.165:                              ;   in Loop: Header=BB2_141 Depth=2
Ltmp292:
	mov	x0, x21
	bl	_objc_release
Ltmp293:
; %bb.166:                              ;   in Loop: Header=BB2_141 Depth=2
	bl	_objc_end_catch
	b	LBB2_158
LBB2_167:                               ;   in Loop: Header=BB2_140 Depth=1
Ltmp298:
	add	x2, sp, #368
	add	x3, sp, #1216
	mov	x0, x19
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp299:
; %bb.168:                              ;   in Loop: Header=BB2_140 Depth=1
	mov	x23, x0
	cbnz	x0, LBB2_140
LBB2_169:
Ltmp300:
	mov	x0, x19
	bl	_objc_release
Ltmp301:
; %bb.170:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
Lloh230:
	adrp	x8, _dlRoots@PAGE
Lloh231:
	ldr	x0, [x8, _dlRoots@PAGEOFF]
	bl	_objc_retain
Ltmp302:
	add	x2, sp, #304
	add	x3, sp, #1088
	mov	x20, x0
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp303:
; %bb.171:
	mov	x23, x0
	cbz	x0, LBB2_210
; %bb.172:
	ldr	x8, [sp, #320]
	ldr	x24, [x8]
	fmov	d13, #6.00000000
	mov	x8, #4632796641680687104        ; =0x404b000000000000
	fmov	d8, x8
LBB2_173:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_174 Depth 2
	mov	x22, #0                         ; =0x0
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh233:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh235:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh237:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh239:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh241:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh243:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	stp	x8, x10, [sp, #64]              ; 16-byte Folded Spill
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh245:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	stp	x8, x9, [sp, #80]               ; 16-byte Folded Spill
LBB2_174:                               ;   Parent Loop BB2_173 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB2_176
; %bb.175:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp304:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp305:
LBB2_176:                               ;   in Loop: Header=BB2_174 Depth=2
	ldr	x8, [sp, #312]
	ldr	x21, [x8, x22, lsl #3]
Ltmp306:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp307:
; %bb.177:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp309:
	mov	x25, x0
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp310:
; %bb.178:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp311:
	mov	x26, x0
	bl	_dlCamera
Ltmp312:
; %bb.179:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp313:
	mov.16b	v9, v0
	mov.16b	v10, v1
	mov.16b	v11, v2
	mov.16b	v12, v3
	mov	x0, x26
	bl	_objc_release
Ltmp314:
; %bb.180:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp315:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectIsEmpty
Ltmp316:
; %bb.181:                              ;   in Loop: Header=BB2_174 Depth=2
	tbnz	w0, #0, LBB2_197
; %bb.182:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp318:
	mov	x0, x25
	mov	x1, x19
	bl	_objc_msgSend
Ltmp319:
; %bb.183:                              ;   in Loop: Header=BB2_174 Depth=2
	fcmp	d2, #0.0
	fccmp	d2, d3, #0, gt
	b.pl	LBB2_197
; %bb.184:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp321:
	mov	x0, x21
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp322:
; %bb.185:                              ;   in Loop: Header=BB2_174 Depth=2
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x0, x8
	b.eq	LBB2_190
; %bb.186:                              ;   in Loop: Header=BB2_174 Depth=2
	cmp	x0, #8
	b.eq	LBB2_188
; %bb.187:                              ;   in Loop: Header=BB2_174 Depth=2
	cmp	x0, #2
	b.ne	LBB2_190
LBB2_188:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp323:
	mov	x0, x21
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp324:
; %bb.189:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp325:
	mov	x0, x21
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp326:
LBB2_190:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp327:
	mov	x0, x21
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp328:
; %bb.191:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp329:
	mov	x21, x0
Lloh246:
	adrp	x0, l_.str.11@PAGE
Lloh247:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh248:
	adrp	x1, l_.str.98@PAGE
Lloh249:
	add	x1, x1, l_.str.98@PAGEOFF
	bl	_rl_pref_bool
Ltmp330:
; %bb.192:                              ;   in Loop: Header=BB2_174 Depth=2
	movi.2d	v1, #0000000000000000
	cbz	w0, LBB2_195
; %bb.193:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp331:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectGetMaxY
Ltmp332:
; %bb.194:                              ;   in Loop: Header=BB2_174 Depth=2
	fadd	d1, d0, d13
LBB2_195:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp333:
	mov	x0, x21
	mov.16b	v0, v8
	bl	_dlGrid
Ltmp334:
; %bb.196:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp343:
	mov	x0, x21
	bl	_objc_release
Ltmp344:
LBB2_197:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp345:
	mov	x0, x25
	bl	_objc_release
Ltmp346:
LBB2_198:                               ;   in Loop: Header=BB2_174 Depth=2
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB2_174
	b	LBB2_208
LBB2_199:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp320:
	b	LBB2_203
LBB2_200:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp308:
	b	LBB2_203
LBB2_201:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp335:
	b	LBB2_203
LBB2_202:                               ;   in Loop: Header=BB2_174 Depth=2
Ltmp317:
LBB2_203:                               ;   in Loop: Header=BB2_174 Depth=2
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.204:                              ;   in Loop: Header=BB2_174 Depth=2
	bl	_objc_begin_catch
Ltmp336:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp337:
; %bb.205:                              ;   in Loop: Header=BB2_174 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp338:
	str	x0, [sp]
Lloh250:
	adrp	x0, l__unnamed_cfstring_.101@PAGE
Lloh251:
	add	x0, x0, l__unnamed_cfstring_.101@PAGEOFF
	bl	_rl_log
Ltmp339:
; %bb.206:                              ;   in Loop: Header=BB2_174 Depth=2
Ltmp341:
	mov	x0, x21
	bl	_objc_release
Ltmp342:
; %bb.207:                              ;   in Loop: Header=BB2_174 Depth=2
	bl	_objc_end_catch
	b	LBB2_198
LBB2_208:                               ;   in Loop: Header=BB2_173 Depth=1
Ltmp347:
	add	x2, sp, #304
	add	x3, sp, #1088
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp348:
; %bb.209:                              ;   in Loop: Header=BB2_173 Depth=1
	mov	x23, x0
	cbnz	x0, LBB2_173
LBB2_210:
Ltmp349:
	mov	x0, x20
	bl	_objc_release
Ltmp350:
; %bb.211:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
Lloh252:
	adrp	x8, _dlLibrary@PAGE
Lloh253:
	ldr	x0, [x8, _dlLibrary@PAGEOFF]
	bl	_objc_retain
	mov	x20, x0
Ltmp351:
	add	x2, sp, #240
	add	x3, sp, #960
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp352:
; %bb.212:
	mov	x21, x0
	cbz	x0, LBB2_235
; %bb.213:
	ldr	x8, [sp, #256]
	ldr	x19, [x8]
LBB2_214:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_215 Depth 2
	mov	x25, #0                         ; =0x0
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh255:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh257:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh259:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
LBB2_215:                               ;   Parent Loop BB2_214 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB2_217
; %bb.216:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp353:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp354:
LBB2_217:                               ;   in Loop: Header=BB2_215 Depth=2
	ldr	x8, [sp, #248]
	ldr	x26, [x8, x25, lsl #3]
Ltmp355:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp356:
; %bb.218:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp357:
	mov	x27, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp358:
; %bb.219:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp359:
	mov	x28, x0
	bl	_dlCamera
Ltmp360:
; %bb.220:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp361:
	bl	_CGRectIsEmpty
Ltmp362:
; %bb.221:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp363:
	mov	x22, x0
	mov	x0, x28
	bl	_objc_release
Ltmp364:
; %bb.222:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp365:
	mov	x0, x27
	bl	_objc_release
Ltmp366:
; %bb.223:                              ;   in Loop: Header=BB2_215 Depth=2
	tbnz	w22, #0, LBB2_227
; %bb.224:                              ;   in Loop: Header=BB2_215 Depth=2
	str	x26, [sp, #952]
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh261:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Ltmp367:
	add	x2, sp, #952
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp368:
; %bb.225:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp369:
	mov	x22, x0
	fmov	d0, #20.00000000
	movi.2d	v1, #0000000000000000
	bl	_dlGrid
Ltmp370:
; %bb.226:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp379:
	mov	x0, x22
	bl	_objc_release
Ltmp380:
LBB2_227:                               ;   in Loop: Header=BB2_215 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB2_215
	b	LBB2_233
LBB2_228:                               ;   in Loop: Header=BB2_215 Depth=2
Ltmp371:
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.229:                              ;   in Loop: Header=BB2_215 Depth=2
	bl	_objc_begin_catch
Ltmp372:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp373:
; %bb.230:                              ;   in Loop: Header=BB2_215 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp374:
	str	x0, [sp]
Lloh262:
	adrp	x0, l__unnamed_cfstring_.107@PAGE
Lloh263:
	add	x0, x0, l__unnamed_cfstring_.107@PAGEOFF
	bl	_rl_log
Ltmp375:
; %bb.231:                              ;   in Loop: Header=BB2_215 Depth=2
Ltmp377:
	mov	x0, x22
	bl	_objc_release
Ltmp378:
; %bb.232:                              ;   in Loop: Header=BB2_215 Depth=2
	bl	_objc_end_catch
	b	LBB2_227
LBB2_233:                               ;   in Loop: Header=BB2_214 Depth=1
Ltmp381:
	add	x2, sp, #240
	add	x3, sp, #960
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp382:
; %bb.234:                              ;   in Loop: Header=BB2_214 Depth=1
	mov	x21, x0
	cbnz	x0, LBB2_214
LBB2_235:
Ltmp383:
	mov	x0, x20
	bl	_objc_release
Ltmp384:
; %bb.236:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
Lloh264:
	adrp	x8, _dlToday@PAGE
Lloh265:
	ldr	x0, [x8, _dlToday@PAGEOFF]
	bl	_objc_retain
	mov	x20, x0
Ltmp385:
	add	x2, sp, #176
	add	x3, sp, #824
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp386:
; %bb.237:
	mov	x21, x0
	cbz	x0, LBB2_264
; %bb.238:
	ldr	x8, [sp, #192]
	ldr	x23, [x8]
	fmov	d13, #6.00000000
	mov	x8, #4632796641680687104        ; =0x404b000000000000
	fmov	d8, x8
LBB2_239:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_240 Depth 2
	mov	x19, #0                         ; =0x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh267:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh269:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh271:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
LBB2_240:                               ;   Parent Loop BB2_239 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB2_242
; %bb.241:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp387:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp388:
LBB2_242:                               ;   in Loop: Header=BB2_240 Depth=2
	ldr	x8, [sp, #184]
	ldr	x28, [x8, x19, lsl #3]
Ltmp389:
	mov	x0, x28
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp390:
; %bb.243:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp391:
	mov	x24, x0
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp392:
; %bb.244:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp393:
	mov	x22, x0
	bl	_dlCamera
Ltmp394:
; %bb.245:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp395:
	mov.16b	v9, v0
	mov.16b	v10, v1
	mov.16b	v11, v2
	mov.16b	v12, v3
	mov	x0, x22
	bl	_objc_release
Ltmp396:
; %bb.246:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp397:
	mov	x0, x24
	bl	_objc_release
Ltmp398:
; %bb.247:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp399:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectIsEmpty
Ltmp400:
; %bb.248:                              ;   in Loop: Header=BB2_240 Depth=2
	tbnz	w0, #0, LBB2_256
; %bb.249:                              ;   in Loop: Header=BB2_240 Depth=2
	str	x28, [sp, #816]
Lloh272:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh273:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Ltmp401:
	add	x2, sp, #816
	mov	x1, x27
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp402:
; %bb.250:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp403:
	mov	x28, x0
Lloh274:
	adrp	x0, l_.str.11@PAGE
Lloh275:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh276:
	adrp	x1, l_.str.98@PAGE
Lloh277:
	add	x1, x1, l_.str.98@PAGEOFF
	bl	_rl_pref_bool
Ltmp404:
; %bb.251:                              ;   in Loop: Header=BB2_240 Depth=2
	movi.2d	v1, #0000000000000000
	cbz	w0, LBB2_254
; %bb.252:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp405:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectGetMaxY
Ltmp406:
; %bb.253:                              ;   in Loop: Header=BB2_240 Depth=2
	fadd	d1, d0, d13
LBB2_254:                               ;   in Loop: Header=BB2_240 Depth=2
Ltmp407:
	mov	x0, x28
	mov.16b	v0, v8
	bl	_dlGrid
Ltmp408:
; %bb.255:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp417:
	mov	x0, x28
	bl	_objc_release
Ltmp418:
LBB2_256:                               ;   in Loop: Header=BB2_240 Depth=2
	add	x19, x19, #1
	subs	x21, x21, #1
	b.ne	LBB2_240
	b	LBB2_262
LBB2_257:                               ;   in Loop: Header=BB2_240 Depth=2
Ltmp409:
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.258:                              ;   in Loop: Header=BB2_240 Depth=2
	bl	_objc_begin_catch
Ltmp410:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp411:
; %bb.259:                              ;   in Loop: Header=BB2_240 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp412:
	str	x0, [sp]
Lloh278:
	adrp	x0, l__unnamed_cfstring_.110@PAGE
Lloh279:
	add	x0, x0, l__unnamed_cfstring_.110@PAGEOFF
	bl	_rl_log
Ltmp413:
; %bb.260:                              ;   in Loop: Header=BB2_240 Depth=2
Ltmp415:
	mov	x0, x22
	bl	_objc_release
Ltmp416:
; %bb.261:                              ;   in Loop: Header=BB2_240 Depth=2
	bl	_objc_end_catch
	b	LBB2_256
LBB2_262:                               ;   in Loop: Header=BB2_239 Depth=1
Ltmp419:
	add	x2, sp, #176
	add	x3, sp, #824
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp420:
; %bb.263:                              ;   in Loop: Header=BB2_239 Depth=1
	mov	x21, x0
	cbnz	x0, LBB2_239
LBB2_264:
Ltmp421:
	mov	x0, x20
	bl	_objc_release
Ltmp422:
; %bb.265:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB2_282
; %bb.266:
Ltmp429:
	bl	_dlGesture
Ltmp430:
; %bb.267:
Ltmp431:
	bl	_dlCatchTap
Ltmp432:
; %bb.268:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
Ltmp433:
Lloh280:
	adrp	x0, l_.str.13@PAGE
Lloh281:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp434:
; %bb.269:
Ltmp435:
	mov	x19, x0
	add	x2, sp, #112
	add	x3, sp, #688
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp436:
; %bb.270:
	mov	x21, x0
	cbz	x0, LBB2_281
; %bb.271:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.95@PAGE
LBB2_272:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_273 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
LBB2_273:                               ;   Parent Loop BB2_272 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB2_275
; %bb.274:                              ;   in Loop: Header=BB2_273 Depth=2
Ltmp437:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp438:
LBB2_275:                               ;   in Loop: Header=BB2_273 Depth=2
	ldr	x8, [sp, #120]
	ldr	x0, [x8, x20, lsl #3]
Ltmp439:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp440:
LBB2_276:                               ;   in Loop: Header=BB2_273 Depth=2
	add	x20, x20, #1
	subs	x21, x21, #1
	b.ne	LBB2_273
	b	LBB2_279
LBB2_277:                               ;   in Loop: Header=BB2_273 Depth=2
Ltmp441:
	cmp	w1, #1
	b.ne	LBB2_290
; %bb.278:                              ;   in Loop: Header=BB2_273 Depth=2
Ltmp442:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_dlApply.cold.1
Ltmp443:
	b	LBB2_276
LBB2_279:                               ;   in Loop: Header=BB2_272 Depth=1
Ltmp444:
	add	x2, sp, #112
	add	x3, sp, #688
	mov	x0, x19
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp445:
; %bb.280:                              ;   in Loop: Header=BB2_272 Depth=1
	mov	x21, x0
	cbnz	x0, LBB2_272
LBB2_281:
Ltmp446:
	mov	x0, x19
	bl	_objc_release
Ltmp447:
	b	LBB2_285
LBB2_282:
Ltmp423:
	bl	___dlPlace_block_invoke
Ltmp424:
; %bb.283:
Ltmp425:
	bl	_dlGesture
Ltmp426:
; %bb.284:
Ltmp427:
	bl	_dlCatchTap
Ltmp428:
LBB2_285:
	ldr	w8, [sp, #52]                   ; 4-byte Folded Reload
	cbz	w8, LBB2_287
; %bb.286:
Ltmp448:
	bl	_dlTellApps
Ltmp449:
LBB2_287:
	ldur	x8, [x29, #-144]
Lloh282:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh283:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh284:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_292
; %bb.288:
	add	sp, sp, #1872
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	retab
LBB2_289:
Ltmp117:
	mov	x0, x19
	bl	_objc_release
Ltmp118:
	b	LBB2_103
LBB2_290:
	mov	x21, x0
LBB2_291:
	mov	x0, x21
	bl	__Unwind_Resume
LBB2_292:
	bl	___stack_chk_fail
LBB2_293:
Ltmp251:
	b	LBB2_298
LBB2_294:
Ltmp414:
	b	LBB2_298
LBB2_295:
Ltmp376:
	b	LBB2_298
LBB2_296:
Ltmp340:
	b	LBB2_298
LBB2_297:
Ltmp291:
LBB2_298:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB2_291
LBB2_299:
Ltmp108:
	b	LBB2_302
LBB2_300:
Ltmp98:
	b	LBB2_302
LBB2_301:
Ltmp103:
LBB2_302:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB2_291
; %bb.303:
	mov	x0, x21
	bl	_objc_begin_catch
Ltmp109:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp110:
; %bb.304:
	bl	_objc_retainAutoreleasedReturnValue
Ltmp111:
	bl	_objc_release
Ltmp112:
; %bb.305:
	bl	_objc_end_catch
	b	LBB2_17
LBB2_306:
Ltmp450:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdrp	Lloh129, Lloh131
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpLdrGotLdr	Lloh126, Lloh127, Lloh128
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpAdrp	Lloh147, Lloh149
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdrp	Lloh169, Lloh170
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdrp	Lloh206, Lloh210
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpAdrp	Lloh204, Lloh206
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpAdrp	Lloh222, Lloh224
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdrp	Lloh220, Lloh222
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdrp	Lloh218, Lloh220
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpAdrp	Lloh216, Lloh218
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpAdd	Lloh228, Lloh229
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdrp	Lloh240, Lloh242
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdrp	Lloh238, Lloh240
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdrp	Lloh236, Lloh238
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh234, Lloh236
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpAdrp	Lloh232, Lloh234
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpAdrp	Lloh256, Lloh258
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdrp	Lloh254, Lloh256
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdrp	Lloh268, Lloh270
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdrp	Lloh266, Lloh268
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpLdrGotLdr	Lloh282, Lloh283, Lloh284
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp96-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp96
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp96-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp97-Ltmp96                  ;   Call between Ltmp96 and Ltmp97
	.uleb128 Ltmp98-Lfunc_begin1            ;     jumps to Ltmp98
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp102-Ltmp99                 ;   Call between Ltmp99 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin1           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin1           ; >> Call Site 5 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp113-Lfunc_begin1           ; >> Call Site 6 <<
	.uleb128 Ltmp142-Ltmp113                ;   Call between Ltmp113 and Ltmp142
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp143-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Ltmp146-Ltmp143                ;   Call between Ltmp143 and Ltmp146
	.uleb128 Ltmp147-Lfunc_begin1           ;     jumps to Ltmp147
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin1           ; >> Call Site 8 <<
	.uleb128 Ltmp155-Ltmp148                ;   Call between Ltmp148 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin1           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin1           ; >> Call Site 9 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin1           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp160-Lfunc_begin1           ; >> Call Site 10 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin1           ; >> Call Site 11 <<
	.uleb128 Ltmp162-Ltmp161                ;   Call between Ltmp161 and Ltmp162
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin1           ; >> Call Site 12 <<
	.uleb128 Ltmp177-Ltmp162                ;   Call between Ltmp162 and Ltmp177
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp177-Lfunc_begin1           ; >> Call Site 13 <<
	.uleb128 Ltmp178-Ltmp177                ;   Call between Ltmp177 and Ltmp178
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin1           ; >> Call Site 14 <<
	.uleb128 Ltmp181-Ltmp178                ;   Call between Ltmp178 and Ltmp181
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp183-Lfunc_begin1           ; >> Call Site 15 <<
	.uleb128 Ltmp184-Ltmp183                ;   Call between Ltmp183 and Ltmp184
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp185-Lfunc_begin1           ; >> Call Site 16 <<
	.uleb128 Ltmp190-Ltmp185                ;   Call between Ltmp185 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin1           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp192-Lfunc_begin1           ; >> Call Site 17 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp193-Lfunc_begin1           ; >> Call Site 18 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin1           ; >> Call Site 19 <<
	.uleb128 Ltmp197-Ltmp194                ;   Call between Ltmp194 and Ltmp197
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin1           ; >> Call Site 20 <<
	.uleb128 Ltmp198-Ltmp197                ;   Call between Ltmp197 and Ltmp198
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp198-Lfunc_begin1           ; >> Call Site 21 <<
	.uleb128 Ltmp223-Ltmp198                ;   Call between Ltmp198 and Ltmp223
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin1           ; >> Call Site 22 <<
	.uleb128 Ltmp224-Ltmp223                ;   Call between Ltmp223 and Ltmp224
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin1           ; >> Call Site 23 <<
	.uleb128 Ltmp227-Ltmp224                ;   Call between Ltmp224 and Ltmp227
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp228-Lfunc_begin1           ; >> Call Site 24 <<
	.uleb128 Ltmp235-Ltmp228                ;   Call between Ltmp228 and Ltmp235
	.uleb128 Ltmp246-Lfunc_begin1           ;     jumps to Ltmp246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp236-Lfunc_begin1           ; >> Call Site 25 <<
	.uleb128 Ltmp239-Ltmp236                ;   Call between Ltmp236 and Ltmp239
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp240-Lfunc_begin1           ; >> Call Site 26 <<
	.uleb128 Ltmp241-Ltmp240                ;   Call between Ltmp240 and Ltmp241
	.uleb128 Ltmp246-Lfunc_begin1           ;     jumps to Ltmp246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp242-Lfunc_begin1           ; >> Call Site 27 <<
	.uleb128 Ltmp243-Ltmp242                ;   Call between Ltmp242 and Ltmp243
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin1           ; >> Call Site 28 <<
	.uleb128 Ltmp245-Ltmp244                ;   Call between Ltmp244 and Ltmp245
	.uleb128 Ltmp246-Lfunc_begin1           ;     jumps to Ltmp246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp245-Lfunc_begin1           ; >> Call Site 29 <<
	.uleb128 Ltmp247-Ltmp245                ;   Call between Ltmp245 and Ltmp247
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin1           ; >> Call Site 30 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp248-Lfunc_begin1           ; >> Call Site 31 <<
	.uleb128 Ltmp249-Ltmp248                ;   Call between Ltmp248 and Ltmp249
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin1           ; >> Call Site 32 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin1           ;     jumps to Ltmp251
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin1           ; >> Call Site 33 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin1           ; >> Call Site 34 <<
	.uleb128 Ltmp254-Ltmp253                ;   Call between Ltmp253 and Ltmp254
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp254-Lfunc_begin1           ; >> Call Site 35 <<
	.uleb128 Ltmp261-Ltmp254                ;   Call between Ltmp254 and Ltmp261
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin1           ; >> Call Site 36 <<
	.uleb128 Ltmp262-Ltmp261                ;   Call between Ltmp261 and Ltmp262
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp262-Lfunc_begin1           ; >> Call Site 37 <<
	.uleb128 Ltmp265-Ltmp262                ;   Call between Ltmp262 and Ltmp265
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin1           ; >> Call Site 38 <<
	.uleb128 Ltmp269-Ltmp266                ;   Call between Ltmp266 and Ltmp269
	.uleb128 Ltmp276-Lfunc_begin1           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp270-Lfunc_begin1           ; >> Call Site 39 <<
	.uleb128 Ltmp271-Ltmp270                ;   Call between Ltmp270 and Ltmp271
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin1           ; >> Call Site 40 <<
	.uleb128 Ltmp275-Ltmp272                ;   Call between Ltmp272 and Ltmp275
	.uleb128 Ltmp276-Lfunc_begin1           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp277-Lfunc_begin1           ; >> Call Site 41 <<
	.uleb128 Ltmp278-Ltmp277                ;   Call between Ltmp277 and Ltmp278
	.uleb128 Ltmp279-Lfunc_begin1           ;     jumps to Ltmp279
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp280-Lfunc_begin1           ; >> Call Site 42 <<
	.uleb128 Ltmp285-Ltmp280                ;   Call between Ltmp280 and Ltmp285
	.uleb128 Ltmp286-Lfunc_begin1           ;     jumps to Ltmp286
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp294-Lfunc_begin1           ; >> Call Site 43 <<
	.uleb128 Ltmp297-Ltmp294                ;   Call between Ltmp294 and Ltmp297
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin1           ; >> Call Site 44 <<
	.uleb128 Ltmp287-Ltmp297                ;   Call between Ltmp297 and Ltmp287
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp287-Lfunc_begin1           ; >> Call Site 45 <<
	.uleb128 Ltmp288-Ltmp287                ;   Call between Ltmp287 and Ltmp288
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp288-Lfunc_begin1           ; >> Call Site 46 <<
	.uleb128 Ltmp289-Ltmp288                ;   Call between Ltmp288 and Ltmp289
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin1           ; >> Call Site 47 <<
	.uleb128 Ltmp290-Ltmp289                ;   Call between Ltmp289 and Ltmp290
	.uleb128 Ltmp291-Lfunc_begin1           ;     jumps to Ltmp291
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp292-Lfunc_begin1           ; >> Call Site 48 <<
	.uleb128 Ltmp293-Ltmp292                ;   Call between Ltmp292 and Ltmp293
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp293-Lfunc_begin1           ; >> Call Site 49 <<
	.uleb128 Ltmp298-Ltmp293                ;   Call between Ltmp293 and Ltmp298
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp298-Lfunc_begin1           ; >> Call Site 50 <<
	.uleb128 Ltmp301-Ltmp298                ;   Call between Ltmp298 and Ltmp301
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp301-Lfunc_begin1           ; >> Call Site 51 <<
	.uleb128 Ltmp302-Ltmp301                ;   Call between Ltmp301 and Ltmp302
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp302-Lfunc_begin1           ; >> Call Site 52 <<
	.uleb128 Ltmp305-Ltmp302                ;   Call between Ltmp302 and Ltmp305
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin1           ; >> Call Site 53 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.uleb128 Ltmp308-Lfunc_begin1           ;     jumps to Ltmp308
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp309-Lfunc_begin1           ; >> Call Site 54 <<
	.uleb128 Ltmp312-Ltmp309                ;   Call between Ltmp309 and Ltmp312
	.uleb128 Ltmp317-Lfunc_begin1           ;     jumps to Ltmp317
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp313-Lfunc_begin1           ; >> Call Site 55 <<
	.uleb128 Ltmp314-Ltmp313                ;   Call between Ltmp313 and Ltmp314
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp315-Lfunc_begin1           ; >> Call Site 56 <<
	.uleb128 Ltmp316-Ltmp315                ;   Call between Ltmp315 and Ltmp316
	.uleb128 Ltmp317-Lfunc_begin1           ;     jumps to Ltmp317
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp318-Lfunc_begin1           ; >> Call Site 57 <<
	.uleb128 Ltmp319-Ltmp318                ;   Call between Ltmp318 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin1           ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin1           ; >> Call Site 58 <<
	.uleb128 Ltmp334-Ltmp321                ;   Call between Ltmp321 and Ltmp334
	.uleb128 Ltmp335-Lfunc_begin1           ;     jumps to Ltmp335
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin1           ; >> Call Site 59 <<
	.uleb128 Ltmp346-Ltmp343                ;   Call between Ltmp343 and Ltmp346
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp346-Lfunc_begin1           ; >> Call Site 60 <<
	.uleb128 Ltmp336-Ltmp346                ;   Call between Ltmp346 and Ltmp336
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp336-Lfunc_begin1           ; >> Call Site 61 <<
	.uleb128 Ltmp337-Ltmp336                ;   Call between Ltmp336 and Ltmp337
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp337-Lfunc_begin1           ; >> Call Site 62 <<
	.uleb128 Ltmp338-Ltmp337                ;   Call between Ltmp337 and Ltmp338
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp338-Lfunc_begin1           ; >> Call Site 63 <<
	.uleb128 Ltmp339-Ltmp338                ;   Call between Ltmp338 and Ltmp339
	.uleb128 Ltmp340-Lfunc_begin1           ;     jumps to Ltmp340
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp341-Lfunc_begin1           ; >> Call Site 64 <<
	.uleb128 Ltmp342-Ltmp341                ;   Call between Ltmp341 and Ltmp342
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp342-Lfunc_begin1           ; >> Call Site 65 <<
	.uleb128 Ltmp347-Ltmp342                ;   Call between Ltmp342 and Ltmp347
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp347-Lfunc_begin1           ; >> Call Site 66 <<
	.uleb128 Ltmp350-Ltmp347                ;   Call between Ltmp347 and Ltmp350
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp350-Lfunc_begin1           ; >> Call Site 67 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin1           ; >> Call Site 68 <<
	.uleb128 Ltmp354-Ltmp351                ;   Call between Ltmp351 and Ltmp354
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp355-Lfunc_begin1           ; >> Call Site 69 <<
	.uleb128 Ltmp362-Ltmp355                ;   Call between Ltmp355 and Ltmp362
	.uleb128 Ltmp371-Lfunc_begin1           ;     jumps to Ltmp371
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin1           ; >> Call Site 70 <<
	.uleb128 Ltmp366-Ltmp363                ;   Call between Ltmp363 and Ltmp366
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp367-Lfunc_begin1           ; >> Call Site 71 <<
	.uleb128 Ltmp370-Ltmp367                ;   Call between Ltmp367 and Ltmp370
	.uleb128 Ltmp371-Lfunc_begin1           ;     jumps to Ltmp371
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp379-Lfunc_begin1           ; >> Call Site 72 <<
	.uleb128 Ltmp380-Ltmp379                ;   Call between Ltmp379 and Ltmp380
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp380-Lfunc_begin1           ; >> Call Site 73 <<
	.uleb128 Ltmp372-Ltmp380                ;   Call between Ltmp380 and Ltmp372
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin1           ; >> Call Site 74 <<
	.uleb128 Ltmp373-Ltmp372                ;   Call between Ltmp372 and Ltmp373
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin1           ; >> Call Site 75 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin1           ; >> Call Site 76 <<
	.uleb128 Ltmp375-Ltmp374                ;   Call between Ltmp374 and Ltmp375
	.uleb128 Ltmp376-Lfunc_begin1           ;     jumps to Ltmp376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp377-Lfunc_begin1           ; >> Call Site 77 <<
	.uleb128 Ltmp378-Ltmp377                ;   Call between Ltmp377 and Ltmp378
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin1           ; >> Call Site 78 <<
	.uleb128 Ltmp381-Ltmp378                ;   Call between Ltmp378 and Ltmp381
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin1           ; >> Call Site 79 <<
	.uleb128 Ltmp384-Ltmp381                ;   Call between Ltmp381 and Ltmp384
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp384-Lfunc_begin1           ; >> Call Site 80 <<
	.uleb128 Ltmp385-Ltmp384                ;   Call between Ltmp384 and Ltmp385
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp385-Lfunc_begin1           ; >> Call Site 81 <<
	.uleb128 Ltmp388-Ltmp385                ;   Call between Ltmp385 and Ltmp388
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin1           ; >> Call Site 82 <<
	.uleb128 Ltmp394-Ltmp389                ;   Call between Ltmp389 and Ltmp394
	.uleb128 Ltmp409-Lfunc_begin1           ;     jumps to Ltmp409
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin1           ; >> Call Site 83 <<
	.uleb128 Ltmp398-Ltmp395                ;   Call between Ltmp395 and Ltmp398
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp399-Lfunc_begin1           ; >> Call Site 84 <<
	.uleb128 Ltmp408-Ltmp399                ;   Call between Ltmp399 and Ltmp408
	.uleb128 Ltmp409-Lfunc_begin1           ;     jumps to Ltmp409
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp417-Lfunc_begin1           ; >> Call Site 85 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp418-Lfunc_begin1           ; >> Call Site 86 <<
	.uleb128 Ltmp410-Ltmp418                ;   Call between Ltmp418 and Ltmp410
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp410-Lfunc_begin1           ; >> Call Site 87 <<
	.uleb128 Ltmp411-Ltmp410                ;   Call between Ltmp410 and Ltmp411
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin1           ; >> Call Site 88 <<
	.uleb128 Ltmp412-Ltmp411                ;   Call between Ltmp411 and Ltmp412
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp412-Lfunc_begin1           ; >> Call Site 89 <<
	.uleb128 Ltmp413-Ltmp412                ;   Call between Ltmp412 and Ltmp413
	.uleb128 Ltmp414-Lfunc_begin1           ;     jumps to Ltmp414
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin1           ; >> Call Site 90 <<
	.uleb128 Ltmp416-Ltmp415                ;   Call between Ltmp415 and Ltmp416
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp416-Lfunc_begin1           ; >> Call Site 91 <<
	.uleb128 Ltmp419-Ltmp416                ;   Call between Ltmp416 and Ltmp419
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin1           ; >> Call Site 92 <<
	.uleb128 Ltmp438-Ltmp419                ;   Call between Ltmp419 and Ltmp438
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin1           ; >> Call Site 93 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp441-Lfunc_begin1           ;     jumps to Ltmp441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin1           ; >> Call Site 94 <<
	.uleb128 Ltmp118-Ltmp442                ;   Call between Ltmp442 and Ltmp118
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin1           ; >> Call Site 95 <<
	.uleb128 Ltmp109-Ltmp118                ;   Call between Ltmp118 and Ltmp109
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp109-Lfunc_begin1           ; >> Call Site 96 <<
	.uleb128 Ltmp110-Ltmp109                ;   Call between Ltmp109 and Ltmp110
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin1           ; >> Call Site 97 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin1           ; >> Call Site 98 <<
	.uleb128 Ltmp112-Ltmp111                ;   Call between Ltmp111 and Ltmp112
	.uleb128 Ltmp450-Lfunc_begin1           ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp112-Lfunc_begin1           ; >> Call Site 99 <<
	.uleb128 Lfunc_end1-Ltmp112             ;   Call between Ltmp112 and Lfunc_end1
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
Ltmp1075:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1075
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function dlApps
_dlApps:                                ; @dlApps
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh285:
	adrp	x0, l_.str.11@PAGE
Lloh286:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh287:
	adrp	x1, l_.str.131@PAGE
Lloh288:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
	cbz	w0, LBB3_2
; %bb.1:
Lloh289:
	adrp	x0, l_.str.11@PAGE
Lloh290:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh291:
	adrp	x1, l_.str.275@PAGE
Lloh292:
	add	x1, x1, l_.str.275@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1076
	brk	#0xc471
Ltmp1076:
	b	_rl_pref_bool
LBB3_2:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpAdd	Lloh289, Lloh290
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlClosed
_dlClosed:                              ; @dlClosed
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
	adrp	x20, _dlCoverScene@PAGE
	ldr	x8, [x20, _dlCoverScene@PAGEOFF]
	cbz	x8, LBB4_9
; %bb.1:
	bl	_CFAbsoluteTimeGetCurrent
	adrp	x8, _dlClosed.looked@PAGE
	ldr	d1, [x8, _dlClosed.looked@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.50000000
	fcmp	d1, d2
	b.pl	LBB4_3
LBB4_2:
	adrp	x8, _dlClosed.closed@PAGE
	ldrb	w8, [x8, _dlClosed.closed@PAGEOFF]
	b	LBB4_9
LBB4_3:
	str	d0, [x8, _dlClosed.looked@PAGEOFF]
	ldr	x0, [x20, _dlCoverScene@PAGEOFF]
Lloh293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh294:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp451:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp452:
; %bb.4:
	cmp	x0, #1
	b.gt	LBB4_7
; %bb.5:
	ldr	x0, [x20, _dlCoverScene@PAGEOFF]
Ltmp453:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp454:
; %bb.6:
	lsr	x8, x0, #63
	eor	w8, w8, #0x1
	b	LBB4_8
LBB4_7:
	mov	w8, #0                          ; =0x0
LBB4_8:
	adrp	x9, _dlClosed.closed@PAGE
	strb	w8, [x9, _dlClosed.closed@PAGEOFF]
LBB4_9:
	and	w0, w8, #0x1
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB4_10:
Ltmp455:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB4_14
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp456:
	str	x0, [sp]
Lloh295:
	adrp	x0, l__unnamed_cfstring_.280@PAGE
Lloh296:
	add	x0, x0, l__unnamed_cfstring_.280@PAGEOFF
	bl	_rl_log
Ltmp457:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB4_2
LBB4_13:
Ltmp458:
	mov	x19, x0
	bl	_objc_end_catch
LBB4_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpAdd	Lloh295, Lloh296
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp451-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp451
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp454-Ltmp451                ;   Call between Ltmp451 and Ltmp454
	.uleb128 Ltmp455-Lfunc_begin2           ;     jumps to Ltmp455
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp454-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp456-Ltmp454                ;   Call between Ltmp454 and Ltmp456
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp456-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp457-Ltmp456                ;   Call between Ltmp456 and Ltmp457
	.uleb128 Ltmp458-Lfunc_begin2           ;     jumps to Ltmp458
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Lfunc_end2-Ltmp457             ;   Call between Ltmp457 and Lfunc_end2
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
Ltmp1077:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1077
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function dlTellApps
_dlTellApps:                            ; @dlTellApps
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #464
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
Lloh297:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh298:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh299:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh300:
	adrp	x8, _dlTellApps.known@PAGE
Lloh301:
	ldr	x8, [x8, _dlTellApps.known@PAGEOFF]
	cbnz	x8, LBB5_3
; %bb.1:
Lloh302:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.207@PAGE
Lloh303:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.207@PAGEOFF]
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Ltmp459:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp460:
; %bb.2:
	adrp	x9, _dlTellApps.known@PAGE
	ldr	x8, [x9, _dlTellApps.known@PAGEOFF]
	str	x0, [x9, _dlTellApps.known@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB5_3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
Ltmp461:
Lloh306:
	adrp	x0, l_.str.281@PAGE
Lloh307:
	add	x0, x0, l_.str.281@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp462:
; %bb.4:
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp463:
	add	x2, sp, #128
	sub	x3, x29, #224
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp464:
; %bb.5:
	mov	x21, x0
	cbz	x0, LBB5_38
; %bb.6:
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
LBB5_7:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_8 Depth 2
	mov	x22, #0                         ; =0x0
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh311:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh313:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.283@PAGE
Lloh315:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh317:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh319:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
	stp	x8, x9, [sp, #24]               ; 16-byte Folded Spill
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh321:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh323:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
LBB5_8:                                 ;   Parent Loop BB5_7 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB5_10
; %bb.9:                                ;   in Loop: Header=BB5_8 Depth=2
Ltmp465:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp466:
LBB5_10:                                ;   in Loop: Header=BB5_8 Depth=2
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x22, lsl #3]
Ltmp467:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp468:
; %bb.11:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp469:
	mov	x27, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp470:
; %bb.12:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp471:
	mov	x28, x0
	bl	_dlCamera
Ltmp472:
; %bb.13:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp473:
	bl	_CGRectIsEmpty
Ltmp474:
; %bb.14:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp476:
	mov	x26, x0
	mov	x0, x28
	bl	_objc_release
Ltmp477:
; %bb.15:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp478:
	mov	x0, x27
	bl	_objc_release
Ltmp479:
; %bb.16:                               ;   in Loop: Header=BB5_8 Depth=2
	tbnz	w26, #0, LBB5_28
; %bb.17:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp480:
	mov	x0, x19
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp481:
; %bb.18:                               ;   in Loop: Header=BB5_8 Depth=2
	mov	x19, x0
	cbz	x0, LBB5_27
; %bb.19:                               ;   in Loop: Header=BB5_8 Depth=2
Lloh324:
	adrp	x8, _dlTellApps.known@PAGE
Lloh325:
	ldr	x0, [x8, _dlTellApps.known@PAGEOFF]
Ltmp482:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp483:
; %bb.20:                               ;   in Loop: Header=BB5_8 Depth=2
	cmp	x0, #39
	b.hi	LBB5_25
; %bb.21:                               ;   in Loop: Header=BB5_8 Depth=2
Lloh326:
	adrp	x8, _dlTellApps.known@PAGE
Lloh327:
	ldr	x27, [x8, _dlTellApps.known@PAGEOFF]
Lloh328:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGE
Lloh329:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Ltmp484:
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp485:
; %bb.22:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp486:
	mov	x26, x0
	mov	x0, x27
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
Ltmp487:
; %bb.23:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp488:
	mov	x0, x26
	bl	_objc_release
Ltmp489:
; %bb.24:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp490:
	mov	x0, x19
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_rl_when_app_gone
Ltmp491:
LBB5_25:                                ;   in Loop: Header=BB5_8 Depth=2
Ltmp492:
	mov	x0, x19
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp493:
; %bb.26:                               ;   in Loop: Header=BB5_8 Depth=2
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	add	w8, w8, #1
	str	x8, [sp, #56]                   ; 8-byte Folded Spill
LBB5_27:                                ;   in Loop: Header=BB5_8 Depth=2
Ltmp502:
	mov	x0, x19
	bl	_objc_release
Ltmp503:
LBB5_28:                                ;   in Loop: Header=BB5_8 Depth=2
	add	x22, x22, #1
	subs	x21, x21, #1
	b.ne	LBB5_8
	b	LBB5_36
LBB5_29:                                ;   in Loop: Header=BB5_8 Depth=2
Ltmp494:
	b	LBB5_31
LBB5_30:                                ;   in Loop: Header=BB5_8 Depth=2
Ltmp475:
LBB5_31:                                ;   in Loop: Header=BB5_8 Depth=2
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB5_70
; %bb.32:                               ;   in Loop: Header=BB5_8 Depth=2
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp495:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp496:
; %bb.33:                               ;   in Loop: Header=BB5_8 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp497:
	str	x0, [sp]
Lloh330:
	adrp	x0, l__unnamed_cfstring_.288@PAGE
Lloh331:
	add	x0, x0, l__unnamed_cfstring_.288@PAGEOFF
	bl	_rl_log
Ltmp498:
; %bb.34:                               ;   in Loop: Header=BB5_8 Depth=2
Ltmp500:
	mov	x0, x19
	bl	_objc_release
Ltmp501:
; %bb.35:                               ;   in Loop: Header=BB5_8 Depth=2
	bl	_objc_end_catch
	b	LBB5_28
LBB5_36:                                ;   in Loop: Header=BB5_7 Depth=1
Ltmp504:
	add	x2, sp, #128
	sub	x3, x29, #224
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp505:
; %bb.37:                               ;   in Loop: Header=BB5_7 Depth=1
	mov	x21, x0
	cbnz	x0, LBB5_7
	b	LBB5_39
LBB5_38:
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
LBB5_39:
Ltmp506:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp507:
; %bb.40:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
Ltmp508:
Lloh332:
	adrp	x0, l_.str.289@PAGE
Lloh333:
	add	x0, x0, l_.str.289@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp509:
; %bb.41:
Ltmp510:
	mov	x20, x0
	add	x2, sp, #64
	add	x3, sp, #192
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp511:
; %bb.42:
	mov	x22, x0
	cbz	x0, LBB5_61
; %bb.43:
	ldr	x8, [sp, #80]
	ldr	x27, [x8]
Lloh334:
	adrp	x21, l_.str.290@PAGE
Lloh335:
	add	x21, x21, l_.str.290@PAGEOFF
Lloh336:
	adrp	x23, l__unnamed_cfstring_.293@PAGE
Lloh337:
	add	x23, x23, l__unnamed_cfstring_.293@PAGEOFF
LBB5_44:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_45 Depth 2
	mov	x28, #0                         ; =0x0
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh339:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
LBB5_45:                                ;   Parent Loop BB5_44 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB5_47
; %bb.46:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp512:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp513:
LBB5_47:                                ;   in Loop: Header=BB5_45 Depth=2
	ldr	x8, [sp, #72]
	ldr	x19, [x8, x28, lsl #3]
Ltmp514:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp515:
; %bb.48:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp516:
	mov	x25, x0
	mov	x0, x21
	bl	_rl_getClass
	mov	x1, x0
Ltmp517:
; %bb.49:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp518:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp519:
; %bb.50:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp520:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
Ltmp521:
; %bb.51:                               ;   in Loop: Header=BB5_45 Depth=2
	tbz	w26, #0, LBB5_53
; %bb.52:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp522:
	mov	x0, x19
	bl	_dlAppCluster
Ltmp523:
LBB5_53:                                ;   in Loop: Header=BB5_45 Depth=2
	add	x28, x28, #1
	subs	x22, x22, #1
	b.ne	LBB5_45
	b	LBB5_59
LBB5_54:                                ;   in Loop: Header=BB5_45 Depth=2
Ltmp524:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB5_70
; %bb.55:                               ;   in Loop: Header=BB5_45 Depth=2
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp525:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp526:
; %bb.56:                               ;   in Loop: Header=BB5_45 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp527:
	str	x0, [sp]
	mov	x0, x23
	bl	_rl_log
Ltmp528:
; %bb.57:                               ;   in Loop: Header=BB5_45 Depth=2
Ltmp530:
	mov	x0, x19
	bl	_objc_release
Ltmp531:
; %bb.58:                               ;   in Loop: Header=BB5_45 Depth=2
	bl	_objc_end_catch
	b	LBB5_53
LBB5_59:                                ;   in Loop: Header=BB5_44 Depth=1
Ltmp532:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x20
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp533:
; %bb.60:                               ;   in Loop: Header=BB5_44 Depth=1
	mov	x22, x0
	cbnz	x0, LBB5_44
LBB5_61:
Ltmp534:
	mov	x0, x20
	bl	_objc_release
Ltmp535:
; %bb.62:
Ltmp536:
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	str	x8, [sp]
Lloh340:
	adrp	x0, l__unnamed_cfstring_.296@PAGE
Lloh341:
	add	x0, x0, l__unnamed_cfstring_.296@PAGEOFF
	bl	_rl_log
Ltmp537:
; %bb.63:
	ldur	x8, [x29, #-96]
Lloh342:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh343:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh344:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_65
; %bb.64:
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB5_65:
	bl	___stack_chk_fail
LBB5_66:
Ltmp529:
	b	LBB5_68
LBB5_67:
Ltmp499:
LBB5_68:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB5_70
LBB5_69:
Ltmp538:
	mov	x19, x0
LBB5_70:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpLdrGotLdr	Lloh297, Lloh298, Lloh299
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdrp	Lloh302, Lloh304
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdrp	Lloh316, Lloh318
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh314
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh310, Lloh312
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpAdrp	Lloh326, Lloh328
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpLdrGotLdr	Lloh342, Lloh343, Lloh344
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp459-Lfunc_begin3           ; >> Call Site 1 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp461-Ltmp460                ;   Call between Ltmp460 and Ltmp461
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp466-Ltmp461                ;   Call between Ltmp461 and Ltmp466
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp467-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp474-Ltmp467                ;   Call between Ltmp467 and Ltmp474
	.uleb128 Ltmp475-Lfunc_begin3           ;     jumps to Ltmp475
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp476-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp479-Ltmp476                ;   Call between Ltmp476 and Ltmp479
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp487-Ltmp480                ;   Call between Ltmp480 and Ltmp487
	.uleb128 Ltmp494-Lfunc_begin3           ;     jumps to Ltmp494
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp488-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp489-Ltmp488                ;   Call between Ltmp488 and Ltmp489
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp490-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp493-Ltmp490                ;   Call between Ltmp490 and Ltmp493
	.uleb128 Ltmp494-Lfunc_begin3           ;     jumps to Ltmp494
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp502-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp503-Ltmp502                ;   Call between Ltmp502 and Ltmp503
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp503-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp495-Ltmp503                ;   Call between Ltmp503 and Ltmp495
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp495-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp496-Ltmp495                ;   Call between Ltmp495 and Ltmp496
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin3           ; >> Call Site 13 <<
	.uleb128 Ltmp498-Ltmp497                ;   Call between Ltmp497 and Ltmp498
	.uleb128 Ltmp499-Lfunc_begin3           ;     jumps to Ltmp499
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin3           ; >> Call Site 14 <<
	.uleb128 Ltmp501-Ltmp500                ;   Call between Ltmp500 and Ltmp501
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp501-Lfunc_begin3           ; >> Call Site 15 <<
	.uleb128 Ltmp504-Ltmp501                ;   Call between Ltmp501 and Ltmp504
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp504-Lfunc_begin3           ; >> Call Site 16 <<
	.uleb128 Ltmp513-Ltmp504                ;   Call between Ltmp504 and Ltmp513
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp514-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp519-Ltmp514                ;   Call between Ltmp514 and Ltmp519
	.uleb128 Ltmp524-Lfunc_begin3           ;     jumps to Ltmp524
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp520-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp521-Ltmp520                ;   Call between Ltmp520 and Ltmp521
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp522-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp523-Ltmp522                ;   Call between Ltmp522 and Ltmp523
	.uleb128 Ltmp524-Lfunc_begin3           ;     jumps to Ltmp524
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp523-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Ltmp525-Ltmp523                ;   Call between Ltmp523 and Ltmp525
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp525-Lfunc_begin3           ; >> Call Site 21 <<
	.uleb128 Ltmp526-Ltmp525                ;   Call between Ltmp525 and Ltmp526
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp526-Lfunc_begin3           ; >> Call Site 22 <<
	.uleb128 Ltmp527-Ltmp526                ;   Call between Ltmp526 and Ltmp527
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp527-Lfunc_begin3           ; >> Call Site 23 <<
	.uleb128 Ltmp528-Ltmp527                ;   Call between Ltmp527 and Ltmp528
	.uleb128 Ltmp529-Lfunc_begin3           ;     jumps to Ltmp529
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp530-Lfunc_begin3           ; >> Call Site 24 <<
	.uleb128 Ltmp531-Ltmp530                ;   Call between Ltmp530 and Ltmp531
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp531-Lfunc_begin3           ; >> Call Site 25 <<
	.uleb128 Ltmp532-Ltmp531                ;   Call between Ltmp531 and Ltmp532
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp532-Lfunc_begin3           ; >> Call Site 26 <<
	.uleb128 Ltmp537-Ltmp532                ;   Call between Ltmp532 and Ltmp537
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp537-Lfunc_begin3           ; >> Call Site 27 <<
	.uleb128 Lfunc_end3-Ltmp537             ;   Call between Ltmp537 and Lfunc_end3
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
Ltmp1078:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1078
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_e8_32r ; -- Begin function __copy_helper_block_e8_32r
	.globl	___copy_helper_block_e8_32r
	.weak_def_can_be_hidden	___copy_helper_block_e8_32r
	.p2align	2
___copy_helper_block_e8_32r:            ; @__copy_helper_block_e8_32r
	.cfi_startproc
; %bb.0:
	ldr	x1, [x1, #32]
	add	x0, x0, #32
	mov	w2, #8                          ; =0x8
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32r ; -- Begin function __destroy_helper_block_e8_32r
	.globl	___destroy_helper_block_e8_32r
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32r
	.p2align	2
___destroy_helper_block_e8_32r:         ; @__destroy_helper_block_e8_32r
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	mov	w1, #8                          ; =0x8
	b	__Block_object_dispose
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_633ce5b8_block_invoke.12
____logosLocalCtor_633ce5b8_block_invoke.12: ; @___logosLocalCtor_633ce5b8_block_invoke.12
	.cfi_startproc
; %bb.0:
	mov	w0, #1                          ; =0x1
	b	_dlApply
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBHSearchBar$_contentBoundsForBounds$
__logos_method$_ungrouped$SBHSearchBar$_contentBoundsForBounds$: ; @"_logos_method$_ungrouped$SBHSearchBar$_contentBoundsForBounds$"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov.16b	v12, v2
	mov	x19, x0
Lloh345:
	adrp	x8, __logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGE
Lloh346:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$@PAGEOFF]
	blraaz	x8
	mov.16b	v11, v0
	mov.16b	v8, v1
	mov.16b	v9, v2
	mov.16b	v10, v3
Ltmp539:
Lloh347:
	adrp	x0, l_.str.11@PAGE
Lloh348:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh349:
	adrp	x1, l_.str.131@PAGE
Lloh350:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp540:
; %bb.1:
Lloh351:
	adrp	x8, _dlCover.0@PAGE
Lloh352:
	ldr	d0, [x8, _dlCover.0@PAGEOFF]
	fcmp	d0, #0.0
	csel	w8, wzr, w0, le
	cmp	w8, #1
	fabd	d0, d12, d0
	fmov	d1, #1.00000000
	fccmp	d0, d1, #0, eq
	b.mi	LBB9_3
LBB9_2:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB9_3:
	fcmp	d9, #0.0
	b.le	LBB9_2
; %bb.4:
Ltmp541:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	bl	_CGRectGetMaxX
Ltmp542:
; %bb.5:
	fsub	d0, d12, d0
	fsub	d0, d0, d11
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d1, x8
	fcmp	d0, d1
	b.le	LBB9_2
; %bb.6:
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp543:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp544:
; %bb.7:
	mov	x19, x0
Lloh355:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh356:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp545:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp546:
; %bb.8:
Ltmp547:
	mov	x20, x0
	bl	_dlCamera
Ltmp548:
; %bb.9:
Ltmp549:
	bl	_CGRectIsEmpty
Ltmp550:
; %bb.10:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	tbnz	w21, #0, LBB9_2
; %bb.11:
Ltmp551:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	bl	_CGRectGetMaxX
Ltmp552:
; %bb.12:
	fsub	d11, d12, d0
	b	LBB9_2
LBB9_13:
Ltmp553:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp554:
	str	x0, [sp]
Lloh357:
	adrp	x0, l__unnamed_cfstring_.306@PAGE
Lloh358:
	add	x0, x0, l__unnamed_cfstring_.306@PAGEOFF
	bl	_rl_log
Ltmp555:
; %bb.15:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB9_2
LBB9_16:
Ltmp556:
	mov	x19, x0
	bl	_objc_end_catch
LBB9_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh349, Lloh350
	.loh AdrpAdd	Lloh347, Lloh348
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpLdr	Lloh351, Lloh352
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpLdr	Lloh355, Lloh356
	.loh AdrpAdd	Lloh357, Lloh358
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp539-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp539
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp539-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp550-Ltmp539                ;   Call between Ltmp539 and Ltmp550
	.uleb128 Ltmp553-Lfunc_begin4           ;     jumps to Ltmp553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp551-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp552-Ltmp551                ;   Call between Ltmp551 and Ltmp552
	.uleb128 Ltmp553-Lfunc_begin4           ;     jumps to Ltmp553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp554-Ltmp552                ;   Call between Ltmp552 and Ltmp554
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp554-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp555-Ltmp554                ;   Call between Ltmp554 and Ltmp555
	.uleb128 Ltmp556-Lfunc_begin4           ;     jumps to Ltmp556
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp555-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp555             ;   Call between Ltmp555 and Lfunc_end4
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
Ltmp1079:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1079
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$
__logos_method$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$: ; @"_logos_method$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
	mov	x21, x2
	mov	x20, x0
Lloh359:
	adrp	x8, __logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGE
Lloh360:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cmp	x21, #1
	b.hi	LBB10_11
; %bb.1:
	cmp	x19, #8
	b.ne	LBB10_11
; %bb.2:
Ltmp557:
Lloh361:
	adrp	x0, l_.str.11@PAGE
Lloh362:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh363:
	adrp	x1, l_.str.131@PAGE
Lloh364:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp558:
; %bb.3:
	cbz	w0, LBB10_11
; %bb.4:
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp559:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp560:
; %bb.5:
	mov	x20, x0
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
Ltmp561:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp562:
; %bb.6:
	mov	x21, x0
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp563:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp564:
; %bb.7:
	mov	x22, x0
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp565:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp566:
; %bb.8:
Ltmp567:
	mov	x23, x0
	bl	_dlCamera
Ltmp568:
; %bb.9:
Ltmp569:
	bl	_CGRectIsEmpty
Ltmp570:
; %bb.10:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	w8, #2                          ; =0x2
	tst	w24, #0x1
	csel	x19, x19, x8, ne
LBB10_11:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB10_12:
Ltmp571:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB10_16
; %bb.13:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp572:
	str	x0, [sp]
Lloh373:
	adrp	x0, l__unnamed_cfstring_.313@PAGE
Lloh374:
	add	x0, x0, l__unnamed_cfstring_.313@PAGEOFF
	bl	_rl_log
Ltmp573:
; %bb.14:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB10_11
LBB10_15:
Ltmp574:
	mov	x20, x0
	bl	_objc_end_catch
LBB10_16:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh359, Lloh360
	.loh AdrpAdd	Lloh363, Lloh364
	.loh AdrpAdd	Lloh361, Lloh362
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdd	Lloh373, Lloh374
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp557-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp557
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp557-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp570-Ltmp557                ;   Call between Ltmp557 and Ltmp570
	.uleb128 Ltmp571-Lfunc_begin5           ;     jumps to Ltmp571
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp570-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp572-Ltmp570                ;   Call between Ltmp570 and Ltmp572
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp572-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp573-Ltmp572                ;   Call between Ltmp572 and Ltmp573
	.uleb128 Ltmp574-Lfunc_begin5           ;     jumps to Ltmp574
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp573-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp573             ;   Call between Ltmp573 and Lfunc_end5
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
Ltmp1080:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1080
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$
lCPI11_0:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$: ; @"_logos_method$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
Lloh375:
	adrp	x8, __logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGE
Lloh376:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$@PAGEOFF]
	blraaz	x8
	bl	_dlApps
	tbnz	w0, #0, LBB11_2
; %bb.1:
Lloh377:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.145@PAGE
Lloh378:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.145@PAGEOFF]
Lloh379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh380:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
Ltmp575:
Lloh381:
	adrp	x3, ___block_literal_global.138@PAGE
Lloh382:
	add	x3, x3, ___block_literal_global.138@PAGEOFF
Lloh383:
	adrp	x8, lCPI11_0@PAGE
Lloh384:
	ldr	d0, [x8, lCPI11_0@PAGEOFF]
	movi.2d	v1, #0000000000000000
	mov	w2, #6                          ; =0x6
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp576:
LBB11_2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1081
	brk	#0xc471
Ltmp1081:
	b	_dlCatchTap
LBB11_3:
Ltmp577:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB11_7
; %bb.4:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp578:
	str	x0, [sp]
Lloh385:
	adrp	x0, l__unnamed_cfstring_.316@PAGE
Lloh386:
	add	x0, x0, l__unnamed_cfstring_.316@PAGEOFF
	bl	_rl_log
Ltmp579:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB11_2
LBB11_6:
Ltmp580:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_7:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdrp	Lloh379, Lloh383
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpAdrp	Lloh377, Lloh379
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpAdd	Lloh385, Lloh386
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp575-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp575
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp575-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp576-Ltmp575                ;   Call between Ltmp575 and Ltmp576
	.uleb128 Ltmp577-Lfunc_begin6           ;     jumps to Ltmp577
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp576-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp578-Ltmp576                ;   Call between Ltmp576 and Ltmp578
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp578-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp579-Ltmp578                ;   Call between Ltmp578 and Ltmp579
	.uleb128 Ltmp580-Lfunc_begin6           ;     jumps to Ltmp580
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp579-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Lfunc_end6-Ltmp579             ;   Call between Ltmp579 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1082:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1082
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$
__logos_method$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$: ; @"_logos_method$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$"
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
Lloh387:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh388:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh389:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh390:
	adrp	x8, __logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGE
Lloh391:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$@PAGEOFF]
	blraaz	x8
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh392:
	adrp	x8, _dlIslands@PAGE
Lloh393:
	ldr	x0, [x8, _dlIslands@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh395:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp581:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp582:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB12_20
; %bb.2:
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.171@PAGE
LBB12_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_4 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x23, [x28, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
LBB12_4:                                ;   Parent Loop BB12_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB12_6
; %bb.5:                                ;   in Loop: Header=BB12_4 Depth=2
Ltmp583:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp584:
LBB12_6:                                ;   in Loop: Header=BB12_4 Depth=2
	ldr	x8, [sp, #24]
	ldr	x24, [x8, x22, lsl #3]
Ltmp585:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp586:
; %bb.7:                                ;   in Loop: Header=BB12_4 Depth=2
Ltmp587:
	mov	x25, x0
	bl	_dlCamera
Ltmp588:
; %bb.8:                                ;   in Loop: Header=BB12_4 Depth=2
Ltmp589:
	bl	_CGRectIsEmpty
Ltmp590:
; %bb.9:                                ;   in Loop: Header=BB12_4 Depth=2
Ltmp591:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
Ltmp592:
; %bb.10:                               ;   in Loop: Header=BB12_4 Depth=2
	tbnz	w26, #0, LBB12_12
; %bb.11:                               ;   in Loop: Header=BB12_4 Depth=2
Ltmp593:
	mov	x0, x24
	bl	_dlIsland
Ltmp594:
LBB12_12:                               ;   in Loop: Header=BB12_4 Depth=2
	add	x22, x22, #1
	subs	x21, x21, #1
	b.ne	LBB12_4
	b	LBB12_18
LBB12_13:                               ;   in Loop: Header=BB12_4 Depth=2
Ltmp595:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB12_26
; %bb.14:                               ;   in Loop: Header=BB12_4 Depth=2
	mov	x0, x24
	bl	_objc_begin_catch
Ltmp596:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp597:
; %bb.15:                               ;   in Loop: Header=BB12_4 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Ltmp598:
	str	x0, [sp]
Lloh396:
	adrp	x0, l__unnamed_cfstring_.144@PAGE
Lloh397:
	add	x0, x0, l__unnamed_cfstring_.144@PAGEOFF
	bl	_rl_log
Ltmp599:
; %bb.16:                               ;   in Loop: Header=BB12_4 Depth=2
Ltmp601:
	mov	x0, x24
	bl	_objc_release
Ltmp602:
; %bb.17:                               ;   in Loop: Header=BB12_4 Depth=2
	bl	_objc_end_catch
	b	LBB12_12
LBB12_18:                               ;   in Loop: Header=BB12_3 Depth=1
Ltmp603:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp604:
; %bb.19:                               ;   in Loop: Header=BB12_3 Depth=1
	mov	x21, x0
	cbnz	x0, LBB12_3
LBB12_20:
Ltmp605:
	mov	x0, x19
	bl	_objc_release
Ltmp606:
; %bb.21:
	ldur	x8, [x29, #-96]
Lloh398:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh399:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh400:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB12_23
; %bb.22:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB12_23:
	bl	___stack_chk_fail
LBB12_24:
Ltmp600:
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB12_26
LBB12_25:
Ltmp607:
	mov	x24, x0
LBB12_26:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdrGotLdr	Lloh387, Lloh388, Lloh389
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpLdrGotLdr	Lloh398, Lloh399, Lloh400
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp581-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp581
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp581-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp584-Ltmp581                ;   Call between Ltmp581 and Ltmp584
	.uleb128 Ltmp607-Lfunc_begin7           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp585-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp590-Ltmp585                ;   Call between Ltmp585 and Ltmp590
	.uleb128 Ltmp595-Lfunc_begin7           ;     jumps to Ltmp595
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp591-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.uleb128 Ltmp607-Lfunc_begin7           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp593-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp594-Ltmp593                ;   Call between Ltmp593 and Ltmp594
	.uleb128 Ltmp595-Lfunc_begin7           ;     jumps to Ltmp595
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp596-Ltmp594                ;   Call between Ltmp594 and Ltmp596
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp596-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp597-Ltmp596                ;   Call between Ltmp596 and Ltmp597
	.uleb128 Ltmp607-Lfunc_begin7           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp597-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp598-Ltmp597                ;   Call between Ltmp597 and Ltmp598
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp599-Ltmp598                ;   Call between Ltmp598 and Ltmp599
	.uleb128 Ltmp600-Lfunc_begin7           ;     jumps to Ltmp600
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp601-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp602-Ltmp601                ;   Call between Ltmp601 and Ltmp602
	.uleb128 Ltmp607-Lfunc_begin7           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp602-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp603-Ltmp602                ;   Call between Ltmp602 and Ltmp603
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp606-Ltmp603                ;   Call between Ltmp603 and Ltmp606
	.uleb128 Ltmp607-Lfunc_begin7           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp606-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp606             ;   Call between Ltmp606 and Lfunc_end7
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
Ltmp1083:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1083
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame
__logos_method$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame: ; @"_logos_method$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov	x19, x0
Lloh401:
	adrp	x8, __logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGE
Lloh402:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame@PAGEOFF]
	blraaz	x8
	mov.16b	v8, v0
	mov.16b	v11, v1
	mov.16b	v9, v2
	mov.16b	v10, v3
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
Ltmp608:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp609:
; %bb.1:
Ltmp610:
	mov	x19, x0
	bl	_dlLeftNow
Ltmp611:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x8, #-4582131145872769024       ; =0xc069000000000000
	fmov	d0, x8
	fsub	d0, d0, d10
	cmp	w20, #0
	fcsel	d11, d0, d11, ne
LBB13_3:
	mov.16b	v0, v8
	mov.16b	v1, v11
	mov.16b	v2, v9
	mov.16b	v3, v10
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB13_4:
Ltmp612:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB13_8
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp613:
	str	x0, [sp]
Lloh405:
	adrp	x0, l__unnamed_cfstring_.319@PAGE
Lloh406:
	add	x0, x0, l__unnamed_cfstring_.319@PAGEOFF
	bl	_rl_log
Ltmp614:
; %bb.6:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB13_3
LBB13_7:
Ltmp615:
	mov	x19, x0
	bl	_objc_end_catch
LBB13_8:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpAdd	Lloh405, Lloh406
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp608-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp608
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp608-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp611-Ltmp608                ;   Call between Ltmp608 and Ltmp611
	.uleb128 Ltmp612-Lfunc_begin8           ;     jumps to Ltmp612
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp611-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp613-Ltmp611                ;   Call between Ltmp611 and Ltmp613
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp613-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp614-Ltmp613                ;   Call between Ltmp613 and Ltmp614
	.uleb128 Ltmp615-Lfunc_begin8           ;     jumps to Ltmp615
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp614-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Lfunc_end8-Ltmp614             ;   Call between Ltmp614 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1084:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1084
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge
__logos_method$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge: ; @"_logos_method$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge"
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh407:
	adrp	x8, __logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGE
Lloh408:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cbz	w0, LBB14_4
; %bb.1:
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.321@PAGE
Lloh410:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.321@PAGEOFF]
Ltmp616:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp617:
; %bb.2:
Ltmp618:
	mov	x20, x0
	bl	_dlLeftNow
Ltmp619:
; %bb.3:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	tst	w21, #0x1
	csel	w19, wzr, w19, ne
LBB14_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB14_5:
Ltmp620:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB14_9
; %bb.6:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp621:
	str	x0, [sp]
Lloh411:
	adrp	x0, l__unnamed_cfstring_.324@PAGE
Lloh412:
	add	x0, x0, l__unnamed_cfstring_.324@PAGEOFF
	bl	_rl_log
Ltmp622:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB14_4
LBB14_8:
Ltmp623:
	mov	x20, x0
	bl	_objc_end_catch
LBB14_9:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpAdd	Lloh411, Lloh412
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp616-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp616
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp616-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp619-Ltmp616                ;   Call between Ltmp616 and Ltmp619
	.uleb128 Ltmp620-Lfunc_begin9           ;     jumps to Ltmp620
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp619-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp621-Ltmp619                ;   Call between Ltmp619 and Ltmp621
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp621-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp622-Ltmp621                ;   Call between Ltmp621 and Ltmp622
	.uleb128 Ltmp623-Lfunc_begin9           ;     jumps to Ltmp623
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Lfunc_end9-Ltmp622             ;   Call between Ltmp622 and Lfunc_end9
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
Ltmp1085:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1085
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar
__logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar: ; @"_logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar"
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh413:
	adrp	x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGE
Lloh414:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar@PAGEOFF]
	blraaz	x8
Ltmp624:
Lloh415:
	adrp	x0, l_.str.30@PAGE
Lloh416:
	add	x0, x0, l_.str.30@PAGEOFF
	bl	_rl_getClass
Ltmp625:
; %bb.1:
Ltmp626:
Lloh417:
	adrp	x1, l_.str.325@PAGE
Lloh418:
	add	x1, x1, l_.str.325@PAGEOFF
	bl	_rl_class_getInstanceVariable
	mov	x1, x0
Ltmp627:
; %bb.2:
	cbz	x1, LBB15_6
; %bb.3:
Ltmp628:
	mov	x0, x19
	bl	_rl_object_getIvar
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp629:
; %bb.4:
Ltmp630:
	mov	x19, x0
	bl	_dlAppCluster
Ltmp631:
; %bb.5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1086
	brk	#0xc471
Ltmp1086:
	b	_objc_release
LBB15_6:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB15_7:
Ltmp632:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB15_11
; %bb.8:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp633:
	str	x0, [sp]
Lloh419:
	adrp	x0, l__unnamed_cfstring_.293@PAGE
Lloh420:
	add	x0, x0, l__unnamed_cfstring_.293@PAGEOFF
	bl	_rl_log
Ltmp634:
; %bb.9:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1087
	brk	#0xc471
Ltmp1087:
	b	_objc_end_catch
LBB15_10:
Ltmp635:
	mov	x19, x0
	bl	_objc_end_catch
LBB15_11:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh419, Lloh420
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp624-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp624
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp624-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp631-Ltmp624                ;   Call between Ltmp624 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin10          ;     jumps to Ltmp632
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp631-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp633-Ltmp631                ;   Call between Ltmp631 and Ltmp633
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp633-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp634-Ltmp633                ;   Call between Ltmp633 and Ltmp634
	.uleb128 Ltmp635-Lfunc_begin10          ;     jumps to Ltmp635
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp634-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Lfunc_end10-Ltmp634            ;   Call between Ltmp634 and Lfunc_end10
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
Ltmp1088:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1088
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$
__logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$: ; @"_logos_method$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$"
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
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
Lloh421:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh422:
	add	x0, x0, l__unnamed_cfstring_.328@PAGEOFF
	bl	_rl_log
Lloh423:
	adrp	x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGE
Lloh424:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blraaz	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1089
	brk	#0xc471
Ltmp1089:
	b	_objc_release
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$
lCPI17_0:
	.quad	0x4072c00000000000              ; double 300
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$: ; @"_logos_method$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$"
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x19, x5
	mov	x24, x4
	mov	x21, x3
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	mov	x22, x1
	mov	x23, x0
	stp	d0, d1, [sp, #16]
	stp	d2, d3, [sp, #32]
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	_objc_retain
	mov	x24, x0
	fcmp	d9, #0.0
	b.le	LBB17_9
; %bb.1:
Ltmp636:
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_CGRectGetMaxX
Ltmp637:
; %bb.2:
Lloh425:
	adrp	x8, lCPI17_0@PAGE
Lloh426:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fcmp	d0, d1
	b.pl	LBB17_9
; %bb.3:
Lloh427:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.330@PAGE
Lloh428:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.330@PAGEOFF]
Ltmp638:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp639:
; %bb.4:
	mov	x25, x0
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp640:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp641:
; %bb.5:
Ltmp642:
	mov	x26, x0
	bl	_dlCamera
Ltmp643:
; %bb.6:
Ltmp644:
	bl	_CGRectIsEmpty
Ltmp645:
; %bb.7:
	mov	x27, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	tbnz	w27, #0, LBB17_9
; %bb.8:
Ltmp646:
	add	x0, sp, #16
	bl	_dlMirrored
Ltmp647:
LBB17_9:
Lloh431:
	adrp	x8, __logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGE
Lloh432:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$@PAGEOFF]
	ldp	d0, d1, [sp, #16]
	ldp	d2, d3, [sp, #32]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x20
	mov	x3, x21
	mov	x4, x24
	mov	x5, x19
	blraaz	x8
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1090
	brk	#0xc471
Ltmp1090:
	b	_objc_release
LBB17_10:
Ltmp648:
	mov	x25, x0
	cmp	w1, #1
	b.ne	LBB17_14
; %bb.11:
	mov	x0, x25
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Ltmp649:
	str	x0, [sp]
Lloh433:
	adrp	x0, l__unnamed_cfstring_.333@PAGE
Lloh434:
	add	x0, x0, l__unnamed_cfstring_.333@PAGEOFF
	bl	_rl_log
Ltmp650:
; %bb.12:
	mov	x0, x25
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB17_9
LBB17_13:
Ltmp651:
	mov	x25, x0
	bl	_objc_end_catch
LBB17_14:
	mov	x0, x25
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdd	Lloh433, Lloh434
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp636-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp636
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp636-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp645-Ltmp636                ;   Call between Ltmp636 and Ltmp645
	.uleb128 Ltmp648-Lfunc_begin11          ;     jumps to Ltmp648
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp645-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp646-Ltmp645                ;   Call between Ltmp645 and Ltmp646
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp646-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp647-Ltmp646                ;   Call between Ltmp646 and Ltmp647
	.uleb128 Ltmp648-Lfunc_begin11          ;     jumps to Ltmp648
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp647-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp649-Ltmp647                ;   Call between Ltmp647 and Ltmp649
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp650-Ltmp649                ;   Call between Ltmp649 and Ltmp650
	.uleb128 Ltmp651-Lfunc_begin11          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp650-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Lfunc_end11-Ltmp650            ;   Call between Ltmp650 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1091:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1091
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$
__logos_method$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$: ; @"_logos_method$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$"
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh435:
	adrp	x8, __logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGE
Lloh436:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB18_15
; %bb.1:
Ltmp652:
Lloh437:
	adrp	x0, l_.str.11@PAGE
Lloh438:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh439:
	adrp	x1, l_.str.131@PAGE
Lloh440:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp653:
; %bb.2:
	tbz	w0, #0, LBB18_15
; %bb.3:
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp655:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp656:
; %bb.4:
	mov	x21, x0
	cbz	x0, LBB18_18
; %bb.5:
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh444:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
Ltmp657:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp658:
; %bb.6:
	mov	x22, x0
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Ltmp659:
	bl	_objc_msgSend
Ltmp660:
; %bb.7:
	fcmp	d0, #0.0
	b.le	LBB18_17
; %bb.8:
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp661:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp662:
; %bb.9:
Ltmp663:
	mov	x23, x0
	bl	_dlCamera
Ltmp664:
; %bb.10:
Ltmp665:
	bl	_CGRectIsEmpty
Ltmp666:
; %bb.11:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	tbnz	w24, #0, LBB18_18
; %bb.12:
Lloh449:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh450:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp668:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp669:
; %bb.13:
	mov	x23, x0
Lloh451:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh452:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
Ltmp670:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp671:
; %bb.14:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	b	LBB18_16
LBB18_15:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x0
LBB18_16:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1092
	brk	#0xc471
Ltmp1092:
	b	_objc_autoreleaseReturnValue
LBB18_17:
	mov	x0, x22
	bl	_objc_release
LBB18_18:
	mov	x0, x21
	bl	_objc_release
LBB18_19:
	mov	x22, #0                         ; =0x0
	b	LBB18_16
LBB18_20:
Ltmp672:
	b	LBB18_23
LBB18_21:
Ltmp654:
	b	LBB18_23
LBB18_22:
Ltmp667:
LBB18_23:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB18_27
; %bb.24:
	mov	x0, x21
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp673:
	str	x0, [sp]
Lloh453:
	adrp	x0, l__unnamed_cfstring_.333@PAGE
Lloh454:
	add	x0, x0, l__unnamed_cfstring_.333@PAGEOFF
	bl	_rl_log
Ltmp674:
; %bb.25:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB18_19
LBB18_26:
Ltmp675:
	mov	x21, x0
	bl	_objc_end_catch
LBB18_27:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpAdd	Lloh453, Lloh454
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp652-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp652
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp652-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp653-Ltmp652                ;   Call between Ltmp652 and Ltmp653
	.uleb128 Ltmp654-Lfunc_begin12          ;     jumps to Ltmp654
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp655-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp656-Ltmp655                ;   Call between Ltmp655 and Ltmp656
	.uleb128 Ltmp672-Lfunc_begin12          ;     jumps to Ltmp672
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp657-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp666-Ltmp657                ;   Call between Ltmp657 and Ltmp666
	.uleb128 Ltmp667-Lfunc_begin12          ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp666-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp668-Ltmp666                ;   Call between Ltmp666 and Ltmp668
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp668-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp671-Ltmp668                ;   Call between Ltmp668 and Ltmp671
	.uleb128 Ltmp672-Lfunc_begin12          ;     jumps to Ltmp672
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp671-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp673-Ltmp671                ;   Call between Ltmp671 and Ltmp673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp673-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp674-Ltmp673                ;   Call between Ltmp673 and Ltmp674
	.uleb128 Ltmp675-Lfunc_begin12          ;     jumps to Ltmp675
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp674-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Lfunc_end12-Ltmp674            ;   Call between Ltmp674 and Lfunc_end12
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
Ltmp1093:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1093
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$
__logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$: ; @"_logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$"
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x0
Lloh455:
	adrp	x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGE
Lloh456:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp676:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp677:
; %bb.1:
	cbz	x19, LBB19_34
; %bb.2:
Ltmp678:
	mov	x21, x0
	bl	_dlApps
Ltmp679:
; %bb.3:
	sub	x8, x21, #5
	cmn	x8, #2
	csel	w8, wzr, w0, hs
	cmp	w8, #1
	b.ne	LBB19_34
; %bb.4:
Lloh459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.321@PAGE
Lloh460:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.321@PAGEOFF]
Ltmp680:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp681:
; %bb.5:
Ltmp682:
	mov	x20, x0
	bl	_dlCamera
Ltmp683:
; %bb.6:
Ltmp684:
	bl	_CGRectIsEmpty
Ltmp685:
; %bb.7:
	cbz	w0, LBB19_9
; %bb.8:
	mov	x0, x20
	bl	_objc_release
	b	LBB19_34
LBB19_9:
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh462:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Ltmp686:
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp687:
; %bb.10:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	cmp	x22, #3
	b.ne	LBB19_34
; %bb.11:
Ltmp689:
	mov	x0, x19
	mov	x1, x21
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
Ltmp690:
; %bb.12:
Ltmp692:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
Ltmp693:
; %bb.13:
	mov	x21, x0
	cmp	x20, x0
	csinc	x22, x20, xzr, eq
	adrp	x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGE
	ldr	x24, [x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGEOFF]
	cbnz	x24, LBB19_16
; %bb.14:
Lloh463:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh464:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.3@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.3@PAGEOFF]
Ltmp695:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp696:
; %bb.15:
	ldr	x8, [x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGEOFF]
	str	x0, [x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x24, [x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGEOFF]
LBB19_16:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGEOFF]
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh468:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Ltmp698:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp699:
; %bb.17:
	mov	x25, x0
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
Ltmp700:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp701:
; %bb.18:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
	cbnz	x24, LBB19_35
; %bb.19:
Ltmp702:
Lloh471:
	adrp	x0, l_.str.343@PAGE
Lloh472:
	add	x0, x0, l_.str.343@PAGEOFF
	bl	_rl_getClass
Ltmp703:
; %bb.20:
Ltmp704:
	bl	_objc_alloc
Ltmp705:
; %bb.21:
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh474:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
Ltmp706:
	mov	w2, #2                          ; =0x2
	mov	x3, x22
	bl	_objc_msgSend
Ltmp707:
; %bb.22:
	mov	x24, x0
	cbz	x0, LBB19_34
; %bb.23:
	ldr	x25, [x26, __logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made@PAGEOFF]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGEOFF]
Ltmp708:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp709:
; %bb.24:
	mov	x22, x0
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh476:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp710:
	mov	x0, x25
	mov	x2, x24
	mov	x3, x22
	bl	_objc_msgSend
Ltmp711:
; %bb.25:
	mov	x0, x22
	bl	_objc_release
Ltmp712:
	stp	x20, x21, [sp]
Lloh477:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh478:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
	bl	_rl_log
Ltmp713:
	b	LBB19_35
LBB19_26:
Ltmp697:
	b	LBB19_31
LBB19_27:
Ltmp694:
	b	LBB19_31
LBB19_28:
Ltmp691:
	b	LBB19_31
LBB19_29:
Ltmp714:
	b	LBB19_31
LBB19_30:
Ltmp688:
LBB19_31:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB19_37
; %bb.32:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp715:
	str	x0, [sp]
Lloh479:
	adrp	x0, l__unnamed_cfstring_.351@PAGE
Lloh480:
	add	x0, x0, l__unnamed_cfstring_.351@PAGEOFF
	bl	_rl_log
Ltmp716:
; %bb.33:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB19_34:
	mov	x0, x19
	bl	_objc_retain
	mov	x24, x0
LBB19_35:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1094
	brk	#0xc471
Ltmp1094:
	b	_objc_autoreleaseReturnValue
LBB19_36:
Ltmp717:
	mov	x20, x0
	bl	_objc_end_catch
LBB19_37:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdrp	Lloh463, Lloh465
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdd	Lloh477, Lloh478
	.loh AdrpAdd	Lloh479, Lloh480
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp676-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp676
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp676-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp685-Ltmp676                ;   Call between Ltmp676 and Ltmp685
	.uleb128 Ltmp688-Lfunc_begin13          ;     jumps to Ltmp688
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp685-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp686-Ltmp685                ;   Call between Ltmp685 and Ltmp686
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp686-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp687-Ltmp686                ;   Call between Ltmp686 and Ltmp687
	.uleb128 Ltmp688-Lfunc_begin13          ;     jumps to Ltmp688
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp687-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp689-Ltmp687                ;   Call between Ltmp687 and Ltmp689
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp689-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp690-Ltmp689                ;   Call between Ltmp689 and Ltmp690
	.uleb128 Ltmp691-Lfunc_begin13          ;     jumps to Ltmp691
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp692-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp693-Ltmp692                ;   Call between Ltmp692 and Ltmp693
	.uleb128 Ltmp694-Lfunc_begin13          ;     jumps to Ltmp694
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp695-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp696-Ltmp695                ;   Call between Ltmp695 and Ltmp696
	.uleb128 Ltmp697-Lfunc_begin13          ;     jumps to Ltmp697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp698-Ltmp696                ;   Call between Ltmp696 and Ltmp698
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp698-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp701-Ltmp698                ;   Call between Ltmp698 and Ltmp701
	.uleb128 Ltmp714-Lfunc_begin13          ;     jumps to Ltmp714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp701-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Ltmp702-Ltmp701                ;   Call between Ltmp701 and Ltmp702
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp702-Lfunc_begin13          ; >> Call Site 12 <<
	.uleb128 Ltmp711-Ltmp702                ;   Call between Ltmp702 and Ltmp711
	.uleb128 Ltmp714-Lfunc_begin13          ;     jumps to Ltmp714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp711-Lfunc_begin13          ; >> Call Site 13 <<
	.uleb128 Ltmp712-Ltmp711                ;   Call between Ltmp711 and Ltmp712
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp712-Lfunc_begin13          ; >> Call Site 14 <<
	.uleb128 Ltmp713-Ltmp712                ;   Call between Ltmp712 and Ltmp713
	.uleb128 Ltmp714-Lfunc_begin13          ;     jumps to Ltmp714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp713-Lfunc_begin13          ; >> Call Site 15 <<
	.uleb128 Ltmp715-Ltmp713                ;   Call between Ltmp713 and Ltmp715
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin13          ; >> Call Site 16 <<
	.uleb128 Ltmp716-Ltmp715                ;   Call between Ltmp715 and Ltmp716
	.uleb128 Ltmp717-Lfunc_begin13          ;     jumps to Ltmp717
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp716-Lfunc_begin13          ; >> Call Site 17 <<
	.uleb128 Lfunc_end13-Ltmp716            ;   Call between Ltmp716 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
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
Ltmp1095:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1095
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$
lCPI20_0:
	.quad	0x4061800000000000              ; double 140
lCPI20_1:
	.quad	0x4054800000000000              ; double 82
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$: ; @"_logos_method$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #272]            ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	mov	x21, x5
	mov	x22, x4
	mov	x23, x3
	mov	x24, x2
	mov	x19, x1
	mov	x20, x0
	mov	x25, x2
	ldr	d0, [x25, #48]!
	fmov	d1, #20.00000000
	fcmp	d0, d1
	b.le	LBB20_5
; %bb.1:
Lloh481:
	adrp	x8, lCPI20_0@PAGE
Lloh482:
	ldr	d1, [x8, lCPI20_0@PAGEOFF]
	fcmp	d0, d1
	b.pl	LBB20_5
; %bb.2:
	ldr	d0, [x24]
	fcmp	d0, #0.0
	b.ne	LBB20_5
; %bb.3:
	ldr	d0, [x24, #8]
	fcmp	d0, #0.0
	b.ne	LBB20_5
; %bb.4:
	ldr	d0, [x24, #16]
	fcmp	d0, #0.0
	b.eq	LBB20_6
LBB20_5:
Lloh483:
	adrp	x8, __logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGE
Lloh484:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$@PAGEOFF]
	ldp	q0, q1, [x24]
	stp	q0, q1, [x29, #-160]
	ldp	q0, q1, [x24, #32]
	stp	q0, q1, [x29, #-128]
	ldp	q0, q1, [x23]
	stp	q0, q1, [sp, #128]
	ldp	q0, q1, [x23, #32]
	stp	q0, q1, [sp, #160]
	ldp	q0, q1, [x22]
	stp	q0, q1, [sp, #64]
	ldp	q0, q1, [x22, #32]
	stp	q0, q1, [sp, #96]
	ldp	q0, q1, [x21]
	stp	q0, q1, [sp]
	ldp	q0, q1, [x21, #32]
	stp	q0, q1, [sp, #32]
	sub	x2, x29, #160
	add	x3, sp, #128
	add	x4, sp, #64
	mov	x5, sp
	mov	x0, x20
	mov	x1, x19
	blraaz	x8
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
	add	sp, sp, #368
	retab
LBB20_6:
	ldr	d0, [x24, #32]
	fcmp	d0, #0.0
	b.ne	LBB20_5
; %bb.7:
	bl	_dlApps
	cbz	w0, LBB20_5
; %bb.8:
	bl	_dlClosed
	cbz	w0, LBB20_5
; %bb.9:
	ldr	d0, [x23, #32]
	fcmp	d0, #0.0
	b.eq	LBB20_12
; %bb.10:
	mov	x26, x24
	ldr	d8, [x26, #56]!
LBB20_11:
	ldur	d9, [x26, #-8]
	b	LBB20_14
LBB20_12:
	ldr	d0, [x21]
	mov	x26, x24
	ldr	d8, [x26, #56]!
	fcmp	d0, #0.0
	b.ne	LBB20_11
; %bb.13:
Lloh485:
	adrp	x8, lCPI20_1@PAGE
Lloh486:
	ldr	d8, [x8, lCPI20_1@PAGEOFF]
	mov	x8, #4635611391447793664        ; =0x4055000000000000
	fmov	d9, x8
LBB20_14:
	ldr	q0, [x25]
	str	q0, [x24]
Lloh487:
	adrp	x0, l_.str.11@PAGE
Lloh488:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh489:
	adrp	x1, l_.str.352@PAGE
Lloh490:
	add	x1, x1, l_.str.352@PAGEOFF
	bl	_rl_pref_bool
	cbz	w0, LBB20_16
; %bb.15:
	str	d9, [x25]
	str	d8, [x26]
	b	LBB20_5
LBB20_16:
Lloh491:
	adrp	x8, _CGSizeZero@GOTPAGE
Lloh492:
	ldr	x8, [x8, _CGSizeZero@GOTPAGEOFF]
Lloh493:
	ldr	q0, [x8]
	str	q0, [x25]
	b	LBB20_5
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpAdd	Lloh489, Lloh490
	.loh AdrpAdd	Lloh487, Lloh488
	.loh AdrpLdrGotLdr	Lloh491, Lloh492, Lloh493
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$
__logos_method$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$: ; @"_logos_method$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$"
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
	mov.16b	v8, v7
	mov.16b	v9, v6
	mov.16b	v10, v5
	mov.16b	v11, v4
	mov.16b	v12, v3
	mov.16b	v13, v2
	mov.16b	v14, v1
	mov.16b	v15, v0
	mov	x19, x1
	mov	x20, x0
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d0, x8
	fcmp	d3, d0
	mov	x8, #4638144666238189568        ; =0x405e000000000000
	fmov	d0, x8
	fccmp	d3, d0, #0, gt
	b.pl	LBB21_6
; %bb.1:
	fcmp	d14, #0.0
	b.ne	LBB21_6
; %bb.2:
	fcmp	d15, #0.0
	b.ne	LBB21_6
; %bb.3:
	fcmp	d13, #0.0
	b.ne	LBB21_6
; %bb.4:
	bl	_dlApps
	cbz	w0, LBB21_6
; %bb.5:
	bl	_dlClosed
	cmp	w0, #0
	fcsel	d14, d12, d14, ne
	movi.2d	v0, #0000000000000000
	fcsel	d12, d0, d12, ne
LBB21_6:
Lloh494:
	adrp	x8, __logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGE
Lloh495:
	ldr	x2, [x8, __logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	mov.16b	v0, v15
	mov.16b	v1, v14
	mov.16b	v2, v13
	mov.16b	v3, v12
	mov.16b	v4, v11
	mov.16b	v5, v10
	mov.16b	v6, v9
	mov.16b	v7, v8
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1096
	brk	#0xc471
Ltmp1096:
	braaz	x2
	.loh AdrpLdr	Lloh494, Lloh495
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame
lCPI22_0:
	.quad	0x4061800000000000              ; double 140
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame: ; @"_logos_method$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame"
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x19, x0
Lloh496:
	adrp	x8, __logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGE
Lloh497:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame@PAGEOFF]
	blraaz	x8
	mov.16b	v11, v0
	mov.16b	v8, v1
	mov.16b	v9, v2
	mov.16b	v10, v3
Ltmp718:
	bl	_dlApps
Ltmp719:
; %bb.1:
	adrp	x21, _dlCover.0@PAGE
	ldr	d0, [x21, _dlCover.0@PAGEOFF]
	fcmp	d0, #0.0
	csel	w8, wzr, w0, le
	cmp	w8, #1
	b.ne	LBB22_12
; %bb.2:
	fcmp	d9, #0.0
	b.le	LBB22_12
; %bb.3:
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
Lloh498:
	adrp	x8, lCPI22_0@PAGE
Lloh499:
	ldr	d1, [x8, lCPI22_0@PAGEOFF]
	fcmp	d9, d1
	fccmp	d11, d0, #4, mi
	b.le	LBB22_12
; %bb.4:
Ltmp720:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	bl	_CGRectGetMaxX
Ltmp721:
; %bb.5:
	ldr	d1, [x21, _dlCover.0@PAGEOFF]
	fabd	d0, d0, d1
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.pl	LBB22_12
; %bb.6:
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh501:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp722:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp723:
; %bb.7:
Ltmp724:
	mov	x19, x0
	bl	_dlCamera
Ltmp725:
; %bb.8:
Ltmp726:
	bl	_CGRectIsEmpty
Ltmp727:
; %bb.9:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	tbnz	w20, #0, LBB22_12
; %bb.10:
	ldr	d12, [x21, _dlCover.0@PAGEOFF]
Ltmp728:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	bl	_CGRectGetMaxX
Ltmp729:
; %bb.11:
	fsub	d11, d12, d0
LBB22_12:
	mov.16b	v0, v11
	mov.16b	v1, v8
	mov.16b	v2, v9
	mov.16b	v3, v10
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB22_13:
Ltmp730:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB22_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp731:
	str	x0, [sp]
Lloh502:
	adrp	x0, l__unnamed_cfstring_.355@PAGE
Lloh503:
	add	x0, x0, l__unnamed_cfstring_.355@PAGEOFF
	bl	_rl_log
Ltmp732:
; %bb.15:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB22_12
LBB22_16:
Ltmp733:
	mov	x19, x0
	bl	_objc_end_catch
LBB22_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpAdd	Lloh502, Lloh503
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp718-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp718
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp718-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp727-Ltmp718                ;   Call between Ltmp718 and Ltmp727
	.uleb128 Ltmp730-Lfunc_begin14          ;     jumps to Ltmp730
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp727-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp728-Ltmp727                ;   Call between Ltmp727 and Ltmp728
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp728-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp729-Ltmp728                ;   Call between Ltmp728 and Ltmp729
	.uleb128 Ltmp730-Lfunc_begin14          ;     jumps to Ltmp730
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp729-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp731-Ltmp729                ;   Call between Ltmp729 and Ltmp731
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp731-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp732-Ltmp731                ;   Call between Ltmp731 and Ltmp732
	.uleb128 Ltmp733-Lfunc_begin14          ;     jumps to Ltmp733
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp732-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Lfunc_end14-Ltmp732            ;   Call between Ltmp732 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1097:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1097
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIWindow$dl_edgeTapped$
__logos_method$_ungrouped$UIWindow$dl_edgeTapped$: ; @"_logos_method$_ungrouped$UIWindow$dl_edgeTapped$"
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Ltmp734:
Lloh504:
	adrp	x0, l_.str.11@PAGE
Lloh505:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh506:
	adrp	x1, l_.str.131@PAGE
Lloh507:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp735:
; %bb.1:
	mov	x20, x0
Lloh508:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh509:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
Lloh510:
	adrp	x9, l__unnamed_cfstring_.75@PAGE
Lloh511:
	add	x9, x9, l__unnamed_cfstring_.75@PAGEOFF
	cmp	w0, #0
	csel	x8, x9, x8, ne
Ltmp736:
	str	x8, [sp]
Lloh512:
	adrp	x0, l__unnamed_cfstring_.358@PAGE
Lloh513:
	add	x0, x0, l__unnamed_cfstring_.358@PAGEOFF
	bl	_rl_log
Ltmp737:
; %bb.2:
Lloh514:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.359@PAGE
Lloh515:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.359@PAGEOFF]
Ltmp739:
	bl	_objc_alloc
Ltmp740:
; %bb.3:
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.361@PAGE
Lloh517:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.361@PAGEOFF]
Ltmp741:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp742:
; %bb.4:
	mov	x21, x0
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.363@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.363@PAGEOFF]
Ltmp743:
	bl	_objc_msgSend
Ltmp744:
; %bb.5:
Lloh520:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGE
Lloh521:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGEOFF]
Lloh522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh523:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp745:
	eor	w2, w20, #0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp746:
; %bb.6:
Ltmp747:
	mov	x20, x0
Lloh524:
	adrp	x0, l__unnamed_cfstring_.366@PAGE
Lloh525:
	add	x0, x0, l__unnamed_cfstring_.366@PAGEOFF
Lloh526:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh527:
	add	x1, x1, l__unnamed_cfstring_.72@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp748:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB23_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1098
	brk	#0xc471
Ltmp1098:
	b	_objc_release
LBB23_9:
Ltmp738:
	b	LBB23_11
LBB23_10:
Ltmp749:
LBB23_11:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB23_15
; %bb.12:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp750:
	str	x0, [sp]
Lloh528:
	adrp	x0, l__unnamed_cfstring_.267@PAGE
Lloh529:
	add	x0, x0, l__unnamed_cfstring_.267@PAGEOFF
	bl	_rl_log
Ltmp751:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_8
LBB23_14:
Ltmp752:
	mov	x20, x0
	bl	_objc_end_catch
LBB23_15:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpAdrp	Lloh520, Lloh522
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh528, Lloh529
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp734-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp734
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp734-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp737-Ltmp734                ;   Call between Ltmp734 and Ltmp737
	.uleb128 Ltmp738-Lfunc_begin15          ;     jumps to Ltmp738
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp739-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp748-Ltmp739                ;   Call between Ltmp739 and Ltmp748
	.uleb128 Ltmp749-Lfunc_begin15          ;     jumps to Ltmp749
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp748-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp750-Ltmp748                ;   Call between Ltmp748 and Ltmp750
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp750-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp751-Ltmp750                ;   Call between Ltmp750 and Ltmp751
	.uleb128 Ltmp752-Lfunc_begin15          ;     jumps to Ltmp752
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp751-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Lfunc_end15-Ltmp751            ;   Call between Ltmp751 and Lfunc_end15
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
Ltmp1099:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1099
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIWindow$dl_clusterTapped$
__logos_method$_ungrouped$UIWindow$dl_clusterTapped$: ; @"_logos_method$_ungrouped$UIWindow$dl_clusterTapped$"
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Ltmp753:
Lloh530:
	adrp	x0, l__unnamed_cfstring_.371@PAGE
Lloh531:
	add	x0, x0, l__unnamed_cfstring_.371@PAGEOFF
	bl	_rl_log
Ltmp754:
; %bb.1:
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp755:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp756:
; %bb.2:
	mov	x20, x0
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.373@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.373@PAGEOFF]
Ltmp757:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp758:
; %bb.3:
	mov	x21, x0
Lloh536:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.375@PAGE
Lloh537:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.375@PAGEOFF]
Ltmp759:
	bl	_objc_msgSend
Ltmp760:
; %bb.4:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB24_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1100
	brk	#0xc471
Ltmp1100:
	b	_objc_release
LBB24_6:
Ltmp761:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB24_10
; %bb.7:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp762:
	str	x0, [sp]
Lloh538:
	adrp	x0, l__unnamed_cfstring_.324@PAGE
Lloh539:
	add	x0, x0, l__unnamed_cfstring_.324@PAGEOFF
	bl	_rl_log
Ltmp763:
; %bb.8:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB24_5
LBB24_9:
Ltmp764:
	mov	x20, x0
	bl	_objc_end_catch
LBB24_10:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpAdd	Lloh538, Lloh539
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp753-Lfunc_begin16          ;   Call between Lfunc_begin16 and Ltmp753
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp753-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp760-Ltmp753                ;   Call between Ltmp753 and Ltmp760
	.uleb128 Ltmp761-Lfunc_begin16          ;     jumps to Ltmp761
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp760-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp762-Ltmp760                ;   Call between Ltmp760 and Ltmp762
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp762-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Ltmp763-Ltmp762                ;   Call between Ltmp762 and Ltmp763
	.uleb128 Ltmp764-Lfunc_begin16          ;     jumps to Ltmp764
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp763-Lfunc_begin16          ; >> Call Site 5 <<
	.uleb128 Lfunc_end16-Ltmp763            ;   Call between Ltmp763 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1101:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1101
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$
__logos_method$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$: ; @"_logos_method$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$"
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
Lloh540:
	adrp	x8, _dlHeld@PAGE
Lloh541:
	ldr	x8, [x8, _dlHeld@PAGEOFF]
	adrp	x24, _dlHeldPage@PAGE
	ldr	x9, [x24, _dlHeldPage@PAGEOFF]
	cmp	x8, #0
	ccmp	x0, x8, #0, ne
	ccmp	x2, x9, #4, eq
	b.eq	LBB25_12
; %bb.1:
Ltmp765:
	bl	_CFAbsoluteTimeGetCurrent
Ltmp766:
; %bb.2:
	adrp	x25, _dlHeldUntil@PAGE
	ldr	d1, [x25, _dlHeldUntil@PAGEOFF]
	fcmp	d0, d1
	b.pl	LBB25_12
; %bb.3:
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp768:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp769:
; %bb.4:
	mov	x23, x0
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.379@PAGE
Lloh545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.379@PAGEOFF]
Ltmp770:
	bl	_objc_msgSend
Ltmp771:
; %bb.5:
	tbnz	w0, #0, LBB25_10
; %bb.6:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.381@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.381@PAGEOFF]
Ltmp772:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp773:
; %bb.7:
	tbnz	w0, #0, LBB25_10
; %bb.8:
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.383@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.383@PAGEOFF]
Ltmp774:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp775:
; %bb.9:
	cbz	w0, LBB25_13
LBB25_10:
	str	xzr, [x25, _dlHeldUntil@PAGEOFF]
LBB25_11:
	mov	x0, x23
	bl	_objc_release
LBB25_12:
Lloh550:
	adrp	x8, __logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGE
Lloh551:
	ldr	x4, [x8, __logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1102
	brk	#0xc471
Ltmp1102:
	braaz	x4
LBB25_13:
	ldr	x8, [x24, _dlHeldPage@PAGEOFF]
Ltmp776:
	stp	x8, x20, [sp]
Lloh552:
	adrp	x0, l__unnamed_cfstring_.386@PAGE
Lloh553:
	add	x0, x0, l__unnamed_cfstring_.386@PAGEOFF
	bl	_rl_log
Ltmp777:
; %bb.14:
	ldr	x20, [x24, _dlHeldPage@PAGEOFF]
	b	LBB25_11
LBB25_15:
Ltmp767:
	b	LBB25_17
LBB25_16:
Ltmp778:
LBB25_17:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB25_21
; %bb.18:
	mov	x0, x23
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Ltmp779:
	str	x0, [sp]
Lloh554:
	adrp	x0, l__unnamed_cfstring_.136@PAGE
Lloh555:
	add	x0, x0, l__unnamed_cfstring_.136@PAGEOFF
	bl	_rl_log
Ltmp780:
; %bb.19:
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_12
LBB25_20:
Ltmp781:
	mov	x23, x0
	bl	_objc_end_catch
LBB25_21:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh554, Lloh555
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp765-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp766-Ltmp765                ;   Call between Ltmp765 and Ltmp766
	.uleb128 Ltmp767-Lfunc_begin17          ;     jumps to Ltmp767
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp768-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp775-Ltmp768                ;   Call between Ltmp768 and Ltmp775
	.uleb128 Ltmp778-Lfunc_begin17          ;     jumps to Ltmp778
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp775-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp776-Ltmp775                ;   Call between Ltmp775 and Ltmp776
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp776-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp777-Ltmp776                ;   Call between Ltmp776 and Ltmp777
	.uleb128 Ltmp778-Lfunc_begin17          ;     jumps to Ltmp778
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp777-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Ltmp779-Ltmp777                ;   Call between Ltmp777 and Ltmp779
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp779-Lfunc_begin17          ; >> Call Site 6 <<
	.uleb128 Ltmp780-Ltmp779                ;   Call between Ltmp779 and Ltmp780
	.uleb128 Ltmp781-Lfunc_begin17          ;     jumps to Ltmp781
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp780-Lfunc_begin17          ; >> Call Site 7 <<
	.uleb128 Lfunc_end17-Ltmp780            ;   Call between Ltmp780 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1103:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1103
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlCamera
lCPI26_0:
	.quad	0x4072c00000000000              ; double 300
lCPI26_1:
	.quad	0x407f400000000000              ; double 500
lCPI26_2:
	.quad	0x3fe3333333333333              ; double 0.59999999999999998
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlCamera:                              ; @dlCamera
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d15, d14, [sp, #48]             ; 16-byte Folded Spill
	stp	d13, d12, [sp, #64]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #80]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	.cfi_offset b12, -120
	.cfi_offset b13, -128
	.cfi_offset b14, -136
	.cfi_offset b15, -144
	mov	x22, x0
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB26_4
; %bb.1:
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x24, _dlCameras@PAGE
	ldr	x0, [x24, _dlCameras@PAGEOFF]
	bl	_objc_retain
	mov	x23, x0
	bl	_objc_sync_enter
	ldr	x0, [x24, _dlCameras@PAGEOFF]
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
Ltmp782:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp783:
; %bb.2:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_sync_exit
	mov	x0, x23
	bl	_objc_release
	cbz	x21, LBB26_5
; %bb.3:
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh561:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	b	LBB26_26
LBB26_4:
Lloh562:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh563:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
	b	LBB26_27
LBB26_5:
Lloh564:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh565:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh567:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp785:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp786:
; %bb.6:
	mov	x23, x0
Lloh568:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh569:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Ltmp787:
	bl	_objc_msgSend
Ltmp788:
; %bb.7:
	mov.16b	v13, v2
	mov.16b	v14, v3
	mov	x0, x23
	bl	_objc_release
	fcmp	d13, d14
	fcsel	d12, d14, d13, gt
	fcsel	d0, d13, d14, gt
	str	d0, [sp, #40]                   ; 8-byte Folded Spill
Lloh570:
	adrp	x8, lCPI26_0@PAGE
Lloh571:
	ldr	d0, [x8, lCPI26_0@PAGEOFF]
	fcmp	d12, d0
	b.le	LBB26_16
; %bb.8:
Lloh572:
	adrp	x8, lCPI26_1@PAGE
Lloh573:
	ldr	d0, [x8, lCPI26_1@PAGEOFF]
	fcmp	d12, d0
	b.pl	LBB26_16
; %bb.9:
Ltmp790:
Lloh574:
	adrp	x0, l_.str.189@PAGE
Lloh575:
	add	x0, x0, l_.str.189@PAGEOFF
	bl	_rl_getClass
Ltmp791:
; %bb.10:
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp792:
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp793:
; %bb.11:
	mov	x23, x0
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh579:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp794:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v12
	ldr	d3, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	str	d3, [sp, #32]                   ; 8-byte Folded Spill
Ltmp795:
; %bb.12:
	mov.16b	v14, v0
	mov.16b	v15, v1
	mov.16b	v13, v2
	mov	x0, x23
	bl	_objc_release
	fcmp	d13, #0.0
	b.le	LBB26_16
; %bb.13:
Ltmp796:
	mov.16b	v0, v14
	mov.16b	v1, v15
	mov.16b	v2, v13
	ldr	d3, [sp, #32]                   ; 8-byte Folded Reload
	bl	_CGRectGetMidX
Ltmp797:
; %bb.14:
Lloh580:
	adrp	x8, lCPI26_2@PAGE
Lloh581:
	ldr	d1, [x8, lCPI26_2@PAGEOFF]
	fmul	d1, d12, d1
	fcmp	d0, d1
	b.le	LBB26_16
; %bb.15:
Lloh582:
	adrp	x8, _dlCover.0@PAGE
	str	d12, [x8, _dlCover.0@PAGEOFF]
Lloh583:
	adrp	x8, _dlCover.1@PAGE
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	str	d0, [x8, _dlCover.1@PAGEOFF]
Lloh584:
	adrp	x0, _dlCoverScene@PAGE
Lloh585:
	add	x0, x0, _dlCoverScene@PAGEOFF
	mov	x1, x22
	bl	_objc_storeStrong
	mov.16b	v8, v14
	mov.16b	v9, v15
	mov.16b	v10, v13
	ldr	d11, [sp, #32]                  ; 8-byte Folded Reload
LBB26_16:
	ldr	x0, [x24, _dlCameras@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
	bl	_objc_sync_enter
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Lloh586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh587:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp799:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp800:
; %bb.17:
	mov	x23, x0
	ldr	x0, [x24, _dlCameras@PAGEOFF]
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp801:
	mov	x2, x23
	mov	x3, x20
	bl	_objc_msgSend
Ltmp802:
; %bb.18:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_sync_exit
	mov	x0, x22
	bl	_objc_release
Ltmp804:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGRectIsEmpty
Ltmp805:
; %bb.19:
	mov	x22, x0
	tbz	w0, #0, LBB26_21
; %bb.20:
Lloh590:
	adrp	x23, l__unnamed_cfstring_.203@PAGE
Lloh591:
	add	x23, x23, l__unnamed_cfstring_.203@PAGEOFF
	b	LBB26_23
LBB26_21:
Ltmp806:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_NSStringFromCGRect
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp807:
; %bb.22:
	mov	x23, x0
LBB26_23:
Ltmp808:
	str	x23, [sp, #16]
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	stp	d12, d0, [sp]
Lloh592:
	adrp	x0, l__unnamed_cfstring_.200@PAGE
Lloh593:
	add	x0, x0, l__unnamed_cfstring_.200@PAGEOFF
	bl	_rl_log
Ltmp809:
; %bb.24:
	tbnz	w22, #0, LBB26_26
; %bb.25:
	mov	x0, x23
	bl	_objc_release
LBB26_26:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB26_27:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB26_28:
Ltmp798:
	b	LBB26_32
LBB26_29:
Ltmp803:
	mov	x23, x1
	mov	x1, x22
	mov	x22, x0
	mov	x0, x1
	bl	_objc_sync_exit
	b	LBB26_33
LBB26_30:
Ltmp789:
	b	LBB26_32
LBB26_31:
Ltmp810:
LBB26_32:
	mov	x23, x1
	mov	x22, x0
LBB26_33:
	cmp	w23, #1
	b.ne	LBB26_38
; %bb.34:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp811:
	str	x0, [sp]
Lloh594:
	adrp	x0, l__unnamed_cfstring_.206@PAGE
Lloh595:
	add	x0, x0, l__unnamed_cfstring_.206@PAGEOFF
	bl	_rl_log
Ltmp812:
; %bb.35:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB26_26
LBB26_36:
Ltmp813:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB26_38
LBB26_37:
Ltmp784:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_sync_exit
LBB26_38:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpLdrGot	Lloh562, Lloh563
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpLdrGot	Lloh564, Lloh565
	.loh AdrpLdr	Lloh568, Lloh569
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdd	Lloh584, Lloh585
	.loh AdrpAdrp	Lloh582, Lloh583
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpAdd	Lloh594, Lloh595
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp782-Lfunc_begin18          ;   Call between Lfunc_begin18 and Ltmp782
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp782-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp783-Ltmp782                ;   Call between Ltmp782 and Ltmp783
	.uleb128 Ltmp784-Lfunc_begin18          ;     jumps to Ltmp784
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp783-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp785-Ltmp783                ;   Call between Ltmp783 and Ltmp785
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp785-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Ltmp788-Ltmp785                ;   Call between Ltmp785 and Ltmp788
	.uleb128 Ltmp789-Lfunc_begin18          ;     jumps to Ltmp789
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp788-Lfunc_begin18          ; >> Call Site 5 <<
	.uleb128 Ltmp790-Ltmp788                ;   Call between Ltmp788 and Ltmp790
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp790-Lfunc_begin18          ; >> Call Site 6 <<
	.uleb128 Ltmp795-Ltmp790                ;   Call between Ltmp790 and Ltmp795
	.uleb128 Ltmp798-Lfunc_begin18          ;     jumps to Ltmp798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp795-Lfunc_begin18          ; >> Call Site 7 <<
	.uleb128 Ltmp796-Ltmp795                ;   Call between Ltmp795 and Ltmp796
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp796-Lfunc_begin18          ; >> Call Site 8 <<
	.uleb128 Ltmp797-Ltmp796                ;   Call between Ltmp796 and Ltmp797
	.uleb128 Ltmp798-Lfunc_begin18          ;     jumps to Ltmp798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp797-Lfunc_begin18          ; >> Call Site 9 <<
	.uleb128 Ltmp799-Ltmp797                ;   Call between Ltmp797 and Ltmp799
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp799-Lfunc_begin18          ; >> Call Site 10 <<
	.uleb128 Ltmp802-Ltmp799                ;   Call between Ltmp799 and Ltmp802
	.uleb128 Ltmp803-Lfunc_begin18          ;     jumps to Ltmp803
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp802-Lfunc_begin18          ; >> Call Site 11 <<
	.uleb128 Ltmp804-Ltmp802                ;   Call between Ltmp802 and Ltmp804
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp804-Lfunc_begin18          ; >> Call Site 12 <<
	.uleb128 Ltmp809-Ltmp804                ;   Call between Ltmp804 and Ltmp809
	.uleb128 Ltmp810-Lfunc_begin18          ;     jumps to Ltmp810
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp809-Lfunc_begin18          ; >> Call Site 13 <<
	.uleb128 Ltmp811-Ltmp809                ;   Call between Ltmp809 and Ltmp811
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp811-Lfunc_begin18          ; >> Call Site 14 <<
	.uleb128 Ltmp812-Ltmp811                ;   Call between Ltmp811 and Ltmp812
	.uleb128 Ltmp813-Lfunc_begin18          ;     jumps to Ltmp813
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp812-Lfunc_begin18          ; >> Call Site 15 <<
	.uleb128 Lfunc_end18-Ltmp812            ;   Call between Ltmp812 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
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
Ltmp1104:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1104
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlGrid
lCPI27_0:
	.quad	0x405cc00000000000              ; double 115
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlGrid:                                ; @dlGrid
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	str	d1, [sp, #136]                  ; 8-byte Folded Spill
	str	d0, [sp, #80]                   ; 8-byte Folded Spill
Lloh596:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh597:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh598:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_objc_retain
	mov	x20, x0
Lloh599:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.207@PAGE
Lloh600:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.207@PAGEOFF]
Lloh601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Ltmp814:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp815:
; %bb.1:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	mov	x0, x20
	bl	_objc_retain
Lloh603:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh604:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp816:
	add	x2, sp, #288
	add	x3, sp, #480
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	str	x1, [sp, #72]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp817:
; %bb.2:
	mov	x22, x0
	cbz	x0, LBB27_59
; %bb.3:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	ldr	x8, [sp, #304]
	ldr	x19, [x8]
	mov	x9, #-4586634745500139520       ; =0xc059000000000000
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	stp	x8, x9, [sp, #120]              ; 16-byte Folded Spill
Lloh605:
	adrp	x8, lCPI27_0@PAGE
Lloh606:
	ldr	d0, [x8, lCPI27_0@PAGEOFF]
	str	d0, [sp, #112]                  ; 8-byte Folded Spill
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
LBB27_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_5 Depth 2
	mov	x26, #0                         ; =0x0
Lloh607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh608:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Lloh609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh610:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
Lloh611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh612:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh614:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	stp	x8, x9, [sp, #200]              ; 16-byte Folded Spill
Lloh615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh616:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
Lloh617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.222@PAGE
Lloh618:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.222@PAGEOFF]
	stp	x8, x9, [sp, #168]              ; 16-byte Folded Spill
Lloh619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh620:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
Lloh621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh622:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
Lloh623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh624:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh626:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
Lloh627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh628:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
LBB27_5:                                ;   Parent Loop BB27_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB27_7
; %bb.6:                                ;   in Loop: Header=BB27_5 Depth=2
Ltmp818:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp819:
LBB27_7:                                ;   in Loop: Header=BB27_5 Depth=2
	ldr	x8, [sp, #296]
	ldr	x0, [x8, x26, lsl #3]
Ltmp820:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp821:
; %bb.8:                                ;   in Loop: Header=BB27_5 Depth=2
Ltmp822:
	mov	x23, x0
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp823:
; %bb.9:                                ;   in Loop: Header=BB27_5 Depth=2
Ltmp825:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Ltmp826:
; %bb.10:                               ;   in Loop: Header=BB27_5 Depth=2
	cbz	x20, LBB27_33
; %bb.11:                               ;   in Loop: Header=BB27_5 Depth=2
Lloh629:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGE
Lloh630:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Ltmp827:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp828:
; %bb.12:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp829:
	mov	x25, x0
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp830:
; %bb.13:                               ;   in Loop: Header=BB27_5 Depth=2
	tbnz	w0, #0, LBB27_32
; %bb.14:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp831:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp832:
; %bb.15:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x0, x20
	bl	_objc_retain
	mov	x23, x0
Ltmp833:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp834:
; %bb.16:                               ;   in Loop: Header=BB27_5 Depth=2
	mov.16b	v10, v0
	mov.16b	v11, v1
	mov.16b	v12, v2
	mov.16b	v13, v3
Lloh631:
	adrp	x8, _dlStockInsets@PAGE
Lloh632:
	ldr	x0, [x8, _dlStockInsets@PAGEOFF]
Ltmp835:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp836:
; %bb.17:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x24, x0
	cbnz	x0, LBB27_21
; %bb.18:                               ;   in Loop: Header=BB27_5 Depth=2
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	fadd	d0, d11, d0
	fabs	d0, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	cset	w8, mi
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	fcmp	d13, d0
	cset	w9, mi
	ands	w8, w8, w9
	fmov	d0, #27.00000000
	fcsel	d1, d0, d11, ne
	ldp	d2, d0, [sp, #104]              ; 16-byte Folded Reload
	fcsel	d3, d0, d13, ne
	fsub	d0, d3, d1
	fcmp	d0, d2
	b.mi	LBB27_27
; %bb.19:                               ;   in Loop: Header=BB27_5 Depth=2
	tst	w8, #0x1
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fcsel	d0, d0, d10, ne
Lloh633:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGE
Lloh634:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.180@PAGEOFF]
Ltmp837:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov.16b	v2, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp838:
; %bb.20:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x24, x0
Lloh635:
	adrp	x8, _dlStockInsets@PAGE
Lloh636:
	ldr	x0, [x8, _dlStockInsets@PAGEOFF]
Ltmp839:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov	x2, x24
	mov	x3, x23
	bl	_objc_msgSend
Ltmp840:
LBB27_21:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp841:
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp842:
; %bb.22:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp843:
	mov.16b	v8, v0
	mov.16b	v15, v1
	mov.16b	v14, v2
	mov.16b	v9, v3
Lloh637:
	adrp	x0, l_.str.11@PAGE
Lloh638:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh639:
	adrp	x1, l_.str.131@PAGE
Lloh640:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp844:
; %bb.23:                               ;   in Loop: Header=BB27_5 Depth=2
	fmov	d0, #-15.00000000
	fadd	d0, d9, d0
	ldr	d1, [sp, #136]                  ; 8-byte Folded Reload
	fcmp	d8, d1
	cset	w8, mi
	cmp	w0, #0
	fcsel	d9, d15, d9, ne
	fcsel	d15, d0, d15, ne
	tst	w0, w8
	fcsel	d8, d1, d8, ne
	fabd	d0, d10, d8
	fmov	d1, #0.50000000
	fcmp	d0, d1
	fabd	d0, d11, d15
	fccmp	d0, d1, #0, mi
	fabd	d0, d12, d14
	fccmp	d0, d1, #0, mi
	fabd	d0, d13, d9
	fccmp	d0, d1, #0, mi
	b.mi	LBB27_28
; %bb.24:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp845:
	mov	x0, x23
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v15
	mov.16b	v2, v14
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp846:
; %bb.25:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp847:
	stp	d14, d9, [sp, #48]
	stp	d8, d15, [sp, #32]
	stp	d12, d13, [sp, #16]
	stp	d10, d11, [sp]
Lloh641:
	adrp	x0, l__unnamed_cfstring_.235@PAGE
Lloh642:
	add	x0, x0, l__unnamed_cfstring_.235@PAGEOFF
	bl	_rl_log
Ltmp848:
; %bb.26:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	w21, #1                         ; =0x1
	b	LBB27_29
LBB27_27:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x24, #0                         ; =0x0
LBB27_28:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	w21, #0                         ; =0x0
LBB27_29:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp857:
	mov	x0, x24
	bl	_objc_release
Ltmp858:
; %bb.30:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp859:
	mov	x0, x23
	bl	_objc_release
Ltmp860:
; %bb.31:                               ;   in Loop: Header=BB27_5 Depth=2
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	orr	w8, w8, w21
	str	w8, [sp, #196]                  ; 4-byte Folded Spill
LBB27_32:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp861:
	mov	x0, x25
	bl	_objc_release
Ltmp862:
LBB27_33:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp863:
	mov	x0, x20
	bl	_objc_release
Ltmp864:
LBB27_34:                               ;   in Loop: Header=BB27_5 Depth=2
	add	x26, x26, #1
	subs	x22, x22, #1
	b.ne	LBB27_5
	b	LBB27_42
LBB27_35:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp824:
	b	LBB27_37
LBB27_36:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp849:
LBB27_37:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB27_67
; %bb.38:                               ;   in Loop: Header=BB27_5 Depth=2
	mov	x0, x24
	bl	_objc_begin_catch
Ltmp850:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp851:
; %bb.39:                               ;   in Loop: Header=BB27_5 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp852:
	str	x0, [sp]
Lloh643:
	adrp	x0, l__unnamed_cfstring_.216@PAGE
Lloh644:
	add	x0, x0, l__unnamed_cfstring_.216@PAGEOFF
	bl	_rl_log
Ltmp853:
; %bb.40:                               ;   in Loop: Header=BB27_5 Depth=2
Ltmp855:
	mov	x0, x20
	bl	_objc_release
Ltmp856:
; %bb.41:                               ;   in Loop: Header=BB27_5 Depth=2
	bl	_objc_end_catch
	b	LBB27_34
LBB27_42:                               ;   in Loop: Header=BB27_4 Depth=1
Ltmp865:
	add	x2, sp, #288
	add	x3, sp, #480
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp866:
; %bb.43:                               ;   in Loop: Header=BB27_4 Depth=1
	mov	x22, x0
	cbnz	x0, LBB27_4
; %bb.44:
Ltmp867:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp868:
; %bb.45:
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	tbz	w8, #0, LBB27_60
; %bb.46:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_retain
	mov	x20, x0
Ltmp869:
	add	x2, sp, #224
	add	x3, sp, #352
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp870:
; %bb.47:
	mov	x21, x0
	cbz	x0, LBB27_59
; %bb.48:
	ldr	x8, [sp, #240]
	ldr	x19, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.218@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.220@PAGE
LBB27_49:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_50 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
LBB27_50:                               ;   Parent Loop BB27_49 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB27_52
; %bb.51:                               ;   in Loop: Header=BB27_50 Depth=2
Ltmp871:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp872:
LBB27_52:                               ;   in Loop: Header=BB27_50 Depth=2
	ldr	x8, [sp, #232]
	ldr	x24, [x8, x27, lsl #3]
Ltmp873:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp874:
; %bb.53:                               ;   in Loop: Header=BB27_50 Depth=2
Ltmp875:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp876:
LBB27_54:                               ;   in Loop: Header=BB27_50 Depth=2
	add	x27, x27, #1
	subs	x21, x21, #1
	b.ne	LBB27_50
	b	LBB27_57
LBB27_55:                               ;   in Loop: Header=BB27_50 Depth=2
Ltmp877:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB27_67
; %bb.56:                               ;   in Loop: Header=BB27_50 Depth=2
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB27_54
LBB27_57:                               ;   in Loop: Header=BB27_49 Depth=1
Ltmp878:
	add	x2, sp, #224
	add	x3, sp, #352
	mov	x0, x20
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp879:
; %bb.58:                               ;   in Loop: Header=BB27_49 Depth=1
	mov	x21, x0
	cbnz	x0, LBB27_49
LBB27_59:
Ltmp880:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp881:
LBB27_60:
Ltmp882:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp883:
; %bb.61:
Ltmp884:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp885:
; %bb.62:
	ldur	x8, [x29, #-160]
Lloh645:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh646:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh647:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_64
; %bb.63:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	retab
LBB27_64:
	bl	___stack_chk_fail
LBB27_65:
Ltmp854:
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB27_67
LBB27_66:
Ltmp886:
	mov	x24, x0
LBB27_67:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpAdrp	Lloh599, Lloh601
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpLdrGotLdr	Lloh596, Lloh597, Lloh598
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpAdrp	Lloh621, Lloh623
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpAdrp	Lloh619, Lloh621
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdrp	Lloh615, Lloh617
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpAdrp	Lloh611, Lloh613
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpAdrp	Lloh609, Lloh611
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpAdrp	Lloh607, Lloh609
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpAdd	Lloh637, Lloh638
	.loh AdrpAdd	Lloh641, Lloh642
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpLdrGotLdr	Lloh645, Lloh646, Lloh647
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp814-Lfunc_begin19          ;   Call between Lfunc_begin19 and Ltmp814
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp814-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp815-Ltmp814                ;   Call between Ltmp814 and Ltmp815
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp815-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp816-Ltmp815                ;   Call between Ltmp815 and Ltmp816
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp816-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp819-Ltmp816                ;   Call between Ltmp816 and Ltmp819
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp820-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp823-Ltmp820                ;   Call between Ltmp820 and Ltmp823
	.uleb128 Ltmp824-Lfunc_begin19          ;     jumps to Ltmp824
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp825-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp826-Ltmp825                ;   Call between Ltmp825 and Ltmp826
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp827-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp832-Ltmp827                ;   Call between Ltmp827 and Ltmp832
	.uleb128 Ltmp849-Lfunc_begin19          ;     jumps to Ltmp849
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp832-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Ltmp833-Ltmp832                ;   Call between Ltmp832 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin19          ; >> Call Site 9 <<
	.uleb128 Ltmp848-Ltmp833                ;   Call between Ltmp833 and Ltmp848
	.uleb128 Ltmp849-Lfunc_begin19          ;     jumps to Ltmp849
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp857-Lfunc_begin19          ; >> Call Site 10 <<
	.uleb128 Ltmp864-Ltmp857                ;   Call between Ltmp857 and Ltmp864
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp864-Lfunc_begin19          ; >> Call Site 11 <<
	.uleb128 Ltmp850-Ltmp864                ;   Call between Ltmp864 and Ltmp850
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp850-Lfunc_begin19          ; >> Call Site 12 <<
	.uleb128 Ltmp851-Ltmp850                ;   Call between Ltmp850 and Ltmp851
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp851-Lfunc_begin19          ; >> Call Site 13 <<
	.uleb128 Ltmp852-Ltmp851                ;   Call between Ltmp851 and Ltmp852
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp852-Lfunc_begin19          ; >> Call Site 14 <<
	.uleb128 Ltmp853-Ltmp852                ;   Call between Ltmp852 and Ltmp853
	.uleb128 Ltmp854-Lfunc_begin19          ;     jumps to Ltmp854
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp855-Lfunc_begin19          ; >> Call Site 15 <<
	.uleb128 Ltmp856-Ltmp855                ;   Call between Ltmp855 and Ltmp856
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp856-Lfunc_begin19          ; >> Call Site 16 <<
	.uleb128 Ltmp865-Ltmp856                ;   Call between Ltmp856 and Ltmp865
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp865-Lfunc_begin19          ; >> Call Site 17 <<
	.uleb128 Ltmp868-Ltmp865                ;   Call between Ltmp865 and Ltmp868
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp868-Lfunc_begin19          ; >> Call Site 18 <<
	.uleb128 Ltmp869-Ltmp868                ;   Call between Ltmp868 and Ltmp869
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp869-Lfunc_begin19          ; >> Call Site 19 <<
	.uleb128 Ltmp872-Ltmp869                ;   Call between Ltmp869 and Ltmp872
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp873-Lfunc_begin19          ; >> Call Site 20 <<
	.uleb128 Ltmp876-Ltmp873                ;   Call between Ltmp873 and Ltmp876
	.uleb128 Ltmp877-Lfunc_begin19          ;     jumps to Ltmp877
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp876-Lfunc_begin19          ; >> Call Site 21 <<
	.uleb128 Ltmp878-Ltmp876                ;   Call between Ltmp876 and Ltmp878
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp878-Lfunc_begin19          ; >> Call Site 22 <<
	.uleb128 Ltmp885-Ltmp878                ;   Call between Ltmp878 and Ltmp885
	.uleb128 Ltmp886-Lfunc_begin19          ;     jumps to Ltmp886
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp885-Lfunc_begin19          ; >> Call Site 23 <<
	.uleb128 Lfunc_end19-Ltmp885            ;   Call between Ltmp885 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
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
Ltmp1105:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1105
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlGesture
lCPI28_0:
	.quad	0x40912c0000000000              ; double 1099
lCPI28_1:
	.quad	0x4071800000000000              ; double 280
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlGesture:                             ; @dlGesture
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception20
; %bb.0:
	pacibsp
	sub	sp, sp, #368
	stp	d11, d10, [sp, #240]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #272]            ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
Lloh648:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh649:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh650:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
Ltmp887:
Lloh651:
	adrp	x0, l_.str.11@PAGE
Lloh652:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh653:
	adrp	x1, l_.str.236@PAGE
Lloh654:
	add	x1, x1, l_.str.236@PAGEOFF
	bl	_rl_pref_bool
Ltmp888:
; %bb.1:
Lloh655:
	adrp	x8, _dlCover.0@PAGE
Lloh656:
	ldr	d0, [x8, _dlCover.0@PAGEOFF]
	fcmp	d0, #0.0
	csel	w8, wzr, w0, le
	str	w8, [sp, #28]                   ; 4-byte Folded Spill
	adrp	x20, _dlStrip@PAGE
	ldr	x8, [x20, _dlStrip@PAGEOFF]
	cbz	x8, LBB28_10
LBB28_2:
Ltmp948:
Lloh657:
	adrp	x0, l_.str.11@PAGE
Lloh658:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh659:
	adrp	x1, l_.str.131@PAGE
Lloh660:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
Ltmp949:
; %bb.3:
	mov	x19, x0
Lloh661:
	adrp	x8, _dlCover.0@PAGE
Lloh662:
	ldr	d8, [x8, _dlCover.0@PAGEOFF]
	ldr	x0, [x20, _dlStrip@PAGEOFF]
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.260@PAGE
Lloh664:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.260@PAGEOFF]
Ltmp950:
	bl	_objc_msgSend
Ltmp951:
; %bb.4:
	fmov	d4, #-16.00000000
	fadd	d4, d8, d4
	cmp	w19, #0
	movi.2d	v5, #0000000000000000
	fcsel	d8, d4, d5, ne
Lloh665:
	adrp	x8, lCPI28_1@PAGE
Lloh666:
	ldr	d9, [x8, lCPI28_1@PAGEOFF]
	mov	x8, #4638144666238189568        ; =0x405e000000000000
	fmov	d10, x8
Ltmp952:
	fmov	d6, #16.00000000
	mov.16b	v4, v8
	mov.16b	v5, v10
	mov.16b	v7, v9
	bl	_CGRectEqualToRect
Ltmp953:
; %bb.5:
	tbnz	w0, #0, LBB28_7
; %bb.6:
	ldr	x0, [x20, _dlStrip@PAGEOFF]
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.262@PAGE
Lloh668:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.262@PAGEOFF]
Ltmp954:
	fmov	d2, #16.00000000
	mov.16b	v0, v8
	mov.16b	v1, v10
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp955:
LBB28_7:
	ldr	x0, [x20, _dlStrip@PAGEOFF]
Lloh669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh670:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
Ltmp956:
	bl	_objc_msgSend
Ltmp957:
; %bb.8:
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	cmp	w8, w0
	b.ne	LBB28_50
; %bb.9:
	ldr	x0, [x20, _dlStrip@PAGEOFF]
Lloh671:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh672:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp958:
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	eor	w2, w8, #0x1
	bl	_objc_msgSend
Ltmp959:
	b	LBB28_50
LBB28_10:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh673:
	adrp	x8, _dlRoots@PAGE
Lloh674:
	ldr	x0, [x8, _dlRoots@PAGEOFF]
	bl	_objc_retain
	mov	x20, x0
Lloh675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh676:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp890:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp891:
; %bb.11:
	mov	x22, x0
	cbz	x0, LBB28_26
; %bb.12:
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.77@PAGE
LBB28_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_14 Depth 2
	mov	x19, #0                         ; =0x0
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	ldr	x21, [x9, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
LBB28_14:                               ;   Parent Loop BB28_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB28_16
; %bb.15:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp892:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp893:
LBB28_16:                               ;   in Loop: Header=BB28_14 Depth=2
	ldr	x8, [sp, #40]
	ldr	x24, [x8, x19, lsl #3]
Ltmp894:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp895:
; %bb.17:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp896:
	mov	x25, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp897:
; %bb.18:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp898:
	mov	x26, x0
	bl	_dlCamera
Ltmp899:
; %bb.19:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp900:
	bl	_CGRectIsEmpty
Ltmp901:
; %bb.20:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp903:
	mov	x27, x0
	mov	x0, x26
	bl	_objc_release
Ltmp904:
; %bb.21:                               ;   in Loop: Header=BB28_14 Depth=2
Ltmp905:
	mov	x0, x25
	bl	_objc_release
Ltmp906:
; %bb.22:                               ;   in Loop: Header=BB28_14 Depth=2
	tbz	w27, #0, LBB28_28
; %bb.23:                               ;   in Loop: Header=BB28_14 Depth=2
	add	x19, x19, #1
	subs	x22, x22, #1
	b.ne	LBB28_14
; %bb.24:                               ;   in Loop: Header=BB28_13 Depth=1
Ltmp961:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x20
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp962:
; %bb.25:                               ;   in Loop: Header=BB28_13 Depth=1
	mov	x22, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.77@PAGE
	cbnz	x0, LBB28_13
LBB28_26:
Ltmp971:
	mov	x0, x20
	bl	_objc_release
Ltmp972:
; %bb.27:
	mov	x19, #0                         ; =0x0
	b	LBB28_49
LBB28_28:
Ltmp907:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp908:
; %bb.29:
Ltmp910:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Ltmp911:
; %bb.30:
	cmp	x19, #0
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	csel	w8, wzr, w8, eq
	cmp	w8, #1
	b.ne	LBB28_49
; %bb.31:
Lloh677:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
Lloh678:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Ltmp912:
	bl	_objc_alloc
Ltmp913:
; %bb.32:
Ltmp914:
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp915:
; %bb.33:
	mov	x20, x0
Lloh679:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh680:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
Ltmp916:
	mov	x0, x22
	mov	x2, x20
	bl	_objc_msgSend
Ltmp917:
; %bb.34:
	adrp	x9, _dlStrip@PAGE
	ldr	x8, [x9, _dlStrip@PAGEOFF]
	str	x0, [x9, _dlStrip@PAGEOFF]
Ltmp918:
	mov	x0, x8
	bl	_objc_release
Ltmp919:
; %bb.35:
Ltmp920:
	mov	x0, x20
	bl	_objc_release
Ltmp921:
; %bb.36:
Lloh681:
	adrp	x8, _dlStrip@PAGE
Lloh682:
	ldr	x0, [x8, _dlStrip@PAGEOFF]
Lloh683:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.241@PAGE
Lloh684:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.241@PAGEOFF]
Ltmp922:
Lloh685:
	adrp	x8, lCPI28_0@PAGE
Lloh686:
	ldr	d0, [x8, lCPI28_0@PAGEOFF]
	bl	_objc_msgSend
Ltmp923:
; %bb.37:
Lloh687:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.242@PAGE
Lloh688:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.242@PAGEOFF]
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.244@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.244@PAGEOFF]
Ltmp924:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp925:
; %bb.38:
	mov	x20, x0
Lloh691:
	adrp	x8, _dlStrip@PAGE
Lloh692:
	ldr	x0, [x8, _dlStrip@PAGEOFF]
Lloh693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
Ltmp926:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp927:
; %bb.39:
Ltmp929:
	mov	x0, x20
	bl	_objc_release
Ltmp930:
; %bb.40:
Lloh695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.247@PAGE
Lloh696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.247@PAGEOFF]
Ltmp931:
	bl	_objc_alloc
Ltmp932:
; %bb.41:
Lloh697:
	adrp	x8, _dlStrip@PAGE
Lloh698:
	ldr	x2, [x8, _dlStrip@PAGEOFF]
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh700:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh702:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
Ltmp933:
	bl	_objc_msgSend
Ltmp934:
; %bb.42:
	mov	x20, x0
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh704:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
Ltmp935:
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp936:
; %bb.43:
Lloh705:
	adrp	x8, _dlStrip@PAGE
Lloh706:
	ldr	x0, [x8, _dlStrip@PAGEOFF]
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
Ltmp937:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp938:
; %bb.44:
Lloh709:
	adrp	x8, _dlStrip@PAGE
Lloh710:
	ldr	x0, [x8, _dlStrip@PAGEOFF]
Lloh711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp939:
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp940:
; %bb.45:
Ltmp941:
Lloh713:
	adrp	x0, l__unnamed_cfstring_.258@PAGE
Lloh714:
	add	x0, x0, l__unnamed_cfstring_.258@PAGEOFF
	bl	_rl_log
Ltmp942:
; %bb.46:
Ltmp944:
	mov	x0, x20
	bl	_objc_release
Ltmp945:
; %bb.47:
Ltmp946:
	mov	x0, x19
	bl	_objc_release
Ltmp947:
; %bb.48:
	adrp	x20, _dlStrip@PAGE
	b	LBB28_2
LBB28_49:
Ltmp973:
	mov	x0, x19
	bl	_objc_release
Ltmp974:
LBB28_50:
	ldur	x8, [x29, #-128]
Lloh715:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh716:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh717:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_52
; %bb.51:
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #368
	retab
LBB28_52:
	bl	___stack_chk_fail
LBB28_53:
Ltmp963:
	b	LBB28_60
LBB28_54:
Ltmp909:
	b	LBB28_60
LBB28_55:
Ltmp943:
	b	LBB28_60
LBB28_56:
Ltmp928:
	b	LBB28_60
LBB28_57:
Ltmp889:
	b	LBB28_60
LBB28_58:
Ltmp960:
	b	LBB28_60
LBB28_59:
Ltmp902:
LBB28_60:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_67
; %bb.61:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp964:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp965:
; %bb.62:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp966:
	str	x0, [sp]
Lloh718:
	adrp	x0, l__unnamed_cfstring_.267@PAGE
Lloh719:
	add	x0, x0, l__unnamed_cfstring_.267@PAGEOFF
	bl	_rl_log
Ltmp967:
; %bb.63:
Ltmp969:
	mov	x0, x19
	bl	_objc_release
Ltmp970:
; %bb.64:
	bl	_objc_end_catch
	b	LBB28_50
LBB28_65:
Ltmp968:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB28_67
LBB28_66:
Ltmp975:
	mov	x19, x0
LBB28_67:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh653, Lloh654
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpLdrGotLdr	Lloh648, Lloh649, Lloh650
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpAdd	Lloh657, Lloh658
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdrp	Lloh661, Lloh663
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh669, Lloh670
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpAdrp	Lloh683, Lloh685
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpAdrp	Lloh681, Lloh683
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdrp	Lloh687, Lloh689
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpAdrp	Lloh691, Lloh693
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdrp	Lloh699, Lloh701
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpAdrp	Lloh697, Lloh699
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdrp	Lloh705, Lloh707
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpAdrp	Lloh709, Lloh711
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpLdrGotLdr	Lloh715, Lloh716, Lloh717
	.loh AdrpAdd	Lloh718, Lloh719
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp887-Lfunc_begin20          ; >> Call Site 1 <<
	.uleb128 Ltmp888-Ltmp887                ;   Call between Ltmp887 and Ltmp888
	.uleb128 Ltmp889-Lfunc_begin20          ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp948-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp959-Ltmp948                ;   Call between Ltmp948 and Ltmp959
	.uleb128 Ltmp960-Lfunc_begin20          ;     jumps to Ltmp960
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp959-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Ltmp890-Ltmp959                ;   Call between Ltmp959 and Ltmp890
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp890-Lfunc_begin20          ; >> Call Site 4 <<
	.uleb128 Ltmp891-Ltmp890                ;   Call between Ltmp890 and Ltmp891
	.uleb128 Ltmp909-Lfunc_begin20          ;     jumps to Ltmp909
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp892-Lfunc_begin20          ; >> Call Site 5 <<
	.uleb128 Ltmp901-Ltmp892                ;   Call between Ltmp892 and Ltmp901
	.uleb128 Ltmp902-Lfunc_begin20          ;     jumps to Ltmp902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp903-Lfunc_begin20          ; >> Call Site 6 <<
	.uleb128 Ltmp906-Ltmp903                ;   Call between Ltmp903 and Ltmp906
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp961-Lfunc_begin20          ; >> Call Site 7 <<
	.uleb128 Ltmp962-Ltmp961                ;   Call between Ltmp961 and Ltmp962
	.uleb128 Ltmp963-Lfunc_begin20          ;     jumps to Ltmp963
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp971-Lfunc_begin20          ; >> Call Site 8 <<
	.uleb128 Ltmp972-Ltmp971                ;   Call between Ltmp971 and Ltmp972
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp907-Lfunc_begin20          ; >> Call Site 9 <<
	.uleb128 Ltmp908-Ltmp907                ;   Call between Ltmp907 and Ltmp908
	.uleb128 Ltmp909-Lfunc_begin20          ;     jumps to Ltmp909
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp910-Lfunc_begin20          ; >> Call Site 10 <<
	.uleb128 Ltmp911-Ltmp910                ;   Call between Ltmp910 and Ltmp911
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp912-Lfunc_begin20          ; >> Call Site 11 <<
	.uleb128 Ltmp917-Ltmp912                ;   Call between Ltmp912 and Ltmp917
	.uleb128 Ltmp928-Lfunc_begin20          ;     jumps to Ltmp928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp918-Lfunc_begin20          ; >> Call Site 12 <<
	.uleb128 Ltmp921-Ltmp918                ;   Call between Ltmp918 and Ltmp921
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp922-Lfunc_begin20          ; >> Call Site 13 <<
	.uleb128 Ltmp927-Ltmp922                ;   Call between Ltmp922 and Ltmp927
	.uleb128 Ltmp928-Lfunc_begin20          ;     jumps to Ltmp928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp929-Lfunc_begin20          ; >> Call Site 14 <<
	.uleb128 Ltmp930-Ltmp929                ;   Call between Ltmp929 and Ltmp930
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp931-Lfunc_begin20          ; >> Call Site 15 <<
	.uleb128 Ltmp942-Ltmp931                ;   Call between Ltmp931 and Ltmp942
	.uleb128 Ltmp943-Lfunc_begin20          ;     jumps to Ltmp943
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp944-Lfunc_begin20          ; >> Call Site 16 <<
	.uleb128 Ltmp974-Ltmp944                ;   Call between Ltmp944 and Ltmp974
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp974-Lfunc_begin20          ; >> Call Site 17 <<
	.uleb128 Ltmp964-Ltmp974                ;   Call between Ltmp974 and Ltmp964
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp964-Lfunc_begin20          ; >> Call Site 18 <<
	.uleb128 Ltmp965-Ltmp964                ;   Call between Ltmp964 and Ltmp965
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp965-Lfunc_begin20          ; >> Call Site 19 <<
	.uleb128 Ltmp966-Ltmp965                ;   Call between Ltmp965 and Ltmp966
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp966-Lfunc_begin20          ; >> Call Site 20 <<
	.uleb128 Ltmp967-Ltmp966                ;   Call between Ltmp966 and Ltmp967
	.uleb128 Ltmp968-Lfunc_begin20          ;     jumps to Ltmp968
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp969-Lfunc_begin20          ; >> Call Site 21 <<
	.uleb128 Ltmp970-Ltmp969                ;   Call between Ltmp969 and Ltmp970
	.uleb128 Ltmp975-Lfunc_begin20          ;     jumps to Ltmp975
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp970-Lfunc_begin20          ; >> Call Site 22 <<
	.uleb128 Lfunc_end20-Ltmp970            ;   Call between Ltmp970 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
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
Ltmp1106:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1106
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlCatchTap
lCPI29_0:
	.quad	0x408f400000000000              ; double 1000
lCPI29_1:
	.quad	0x4051800000000000              ; double 70
lCPI29_2:
	.quad	0x4060400000000000              ; double 130
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlCatchTap:                            ; @dlCatchTap
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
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
Ltmp976:
Lloh720:
	adrp	x0, l_.str.11@PAGE
Lloh721:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh722:
	adrp	x1, l_.str.268@PAGE
Lloh723:
	add	x1, x1, l_.str.268@PAGEOFF
	bl	_rl_pref_bool
Ltmp977:
; %bb.1:
	adrp	x21, _dlButton@PAGE
	cbz	w0, LBB29_22
; %bb.2:
Ltmp978:
	bl	_dlApps
Ltmp979:
; %bb.3:
	adrp	x22, _dlCoverScene@PAGE
	ldr	x8, [x22, _dlCoverScene@PAGEOFF]
	cmp	x8, #0
	csel	w8, wzr, w0, eq
	cmp	w8, #1
	b.ne	LBB29_22
; %bb.4:
Ltmp980:
	bl	_dlClosed
Ltmp981:
; %bb.5:
	cbz	w0, LBB29_22
; %bb.6:
	ldr	x0, [x22, _dlCoverScene@PAGEOFF]
Lloh724:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh725:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp982:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp983:
; %bb.7:
	mov	x19, x0
Lloh726:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh727:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp984:
	bl	_objc_msgSend
Ltmp985:
; %bb.8:
	mov	x20, x0
	cmp	x0, #2
	cset	w23, eq
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _dlButton@PAGEOFF]
	cbnz	x0, LBB29_24
; %bb.9:
	cmp	x20, #2
	b.ne	LBB29_27
; %bb.10:
Lloh728:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
Lloh729:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Ltmp986:
	bl	_objc_alloc
Ltmp987:
; %bb.11:
	ldr	x2, [x22, _dlCoverScene@PAGEOFF]
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
Ltmp988:
	bl	_objc_msgSend
Ltmp989:
; %bb.12:
	ldr	x8, [x21, _dlButton@PAGEOFF]
	str	x0, [x21, _dlButton@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _dlButton@PAGEOFF]
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.241@PAGE
Lloh733:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.241@PAGEOFF]
Ltmp990:
Lloh734:
	adrp	x8, lCPI29_0@PAGE
Lloh735:
	ldr	d0, [x8, lCPI29_0@PAGEOFF]
	bl	_objc_msgSend
Ltmp991:
; %bb.13:
Lloh736:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.242@PAGE
Lloh737:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.242@PAGEOFF]
Lloh738:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.244@PAGE
Lloh739:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.244@PAGEOFF]
Ltmp992:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp993:
; %bb.14:
	mov	x19, x0
	ldr	x0, [x21, _dlButton@PAGEOFF]
Lloh740:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh741:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
Ltmp994:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp995:
; %bb.15:
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _dlButton@PAGEOFF]
Lloh742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.262@PAGE
Lloh743:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.262@PAGEOFF]
Ltmp996:
Lloh744:
	adrp	x8, lCPI29_1@PAGE
Lloh745:
	ldr	d1, [x8, lCPI29_1@PAGEOFF]
	mov	x8, #4635892866424504320        ; =0x4056000000000000
	fmov	d2, x8
Lloh746:
	adrp	x8, lCPI29_2@PAGE
Lloh747:
	ldr	d3, [x8, lCPI29_2@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Ltmp997:
; %bb.16:
	ldr	x19, [x21, _dlButton@PAGEOFF]
Lloh748:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.247@PAGE
Lloh749:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.247@PAGEOFF]
Ltmp998:
	bl	_objc_alloc
Ltmp999:
; %bb.17:
	ldr	x2, [x21, _dlButton@PAGEOFF]
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh751:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Lloh752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh753:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
Ltmp1000:
	bl	_objc_msgSend
Ltmp1001:
; %bb.18:
	mov	x20, x0
Lloh754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
Ltmp1002:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1003:
; %bb.19:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _dlButton@PAGEOFF]
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh757:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp1004:
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp1005:
; %bb.20:
Ltmp1006:
Lloh758:
	adrp	x0, l__unnamed_cfstring_.271@PAGE
Lloh759:
	add	x0, x0, l__unnamed_cfstring_.271@PAGEOFF
	bl	_rl_log
Ltmp1007:
; %bb.21:
	ldr	x0, [x21, _dlButton@PAGEOFF]
	mov	w23, #1                         ; =0x1
	b	LBB29_24
LBB29_22:
	ldr	x0, [x21, _dlButton@PAGEOFF]
	cbz	x0, LBB29_27
; %bb.23:
	mov	w23, #0                         ; =0x0
LBB29_24:
Lloh760:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh761:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
Ltmp1008:
	bl	_objc_msgSend
Ltmp1009:
; %bb.25:
	cmp	w23, w0
	b.ne	LBB29_27
; %bb.26:
	ldr	x0, [x21, _dlButton@PAGEOFF]
Lloh762:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh763:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp1010:
	eor	w2, w23, #0x1
	bl	_objc_msgSend
Ltmp1011:
LBB29_27:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB29_28:
Ltmp1012:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB29_32
; %bb.29:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp1013:
	str	x0, [sp]
Lloh764:
	adrp	x0, l__unnamed_cfstring_.274@PAGE
Lloh765:
	add	x0, x0, l__unnamed_cfstring_.274@PAGEOFF
	bl	_rl_log
Ltmp1014:
; %bb.30:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1107
	brk	#0xc471
Ltmp1107:
	b	_objc_end_catch
LBB29_31:
Ltmp1015:
	mov	x19, x0
	bl	_objc_end_catch
LBB29_32:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpLdr	Lloh724, Lloh725
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpAdrp	Lloh732, Lloh734
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpAdrp	Lloh736, Lloh738
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpAdrp	Lloh742, Lloh744
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpAdrp	Lloh750, Lloh752
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpAdd	Lloh764, Lloh765
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Ltmp976-Lfunc_begin21          ; >> Call Site 1 <<
	.uleb128 Ltmp985-Ltmp976                ;   Call between Ltmp976 and Ltmp985
	.uleb128 Ltmp1012-Lfunc_begin21         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp985-Lfunc_begin21          ; >> Call Site 2 <<
	.uleb128 Ltmp986-Ltmp985                ;   Call between Ltmp985 and Ltmp986
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp986-Lfunc_begin21          ; >> Call Site 3 <<
	.uleb128 Ltmp989-Ltmp986                ;   Call between Ltmp986 and Ltmp989
	.uleb128 Ltmp1012-Lfunc_begin21         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp989-Lfunc_begin21          ; >> Call Site 4 <<
	.uleb128 Ltmp990-Ltmp989                ;   Call between Ltmp989 and Ltmp990
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp990-Lfunc_begin21          ; >> Call Site 5 <<
	.uleb128 Ltmp995-Ltmp990                ;   Call between Ltmp990 and Ltmp995
	.uleb128 Ltmp1012-Lfunc_begin21         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp995-Lfunc_begin21          ; >> Call Site 6 <<
	.uleb128 Ltmp996-Ltmp995                ;   Call between Ltmp995 and Ltmp996
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp996-Lfunc_begin21          ; >> Call Site 7 <<
	.uleb128 Ltmp1003-Ltmp996               ;   Call between Ltmp996 and Ltmp1003
	.uleb128 Ltmp1012-Lfunc_begin21         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1003-Lfunc_begin21         ; >> Call Site 8 <<
	.uleb128 Ltmp1004-Ltmp1003              ;   Call between Ltmp1003 and Ltmp1004
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1004-Lfunc_begin21         ; >> Call Site 9 <<
	.uleb128 Ltmp1011-Ltmp1004              ;   Call between Ltmp1004 and Ltmp1011
	.uleb128 Ltmp1012-Lfunc_begin21         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1011-Lfunc_begin21         ; >> Call Site 10 <<
	.uleb128 Ltmp1013-Ltmp1011              ;   Call between Ltmp1011 and Ltmp1013
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1013-Lfunc_begin21         ; >> Call Site 11 <<
	.uleb128 Ltmp1014-Ltmp1013              ;   Call between Ltmp1013 and Ltmp1014
	.uleb128 Ltmp1015-Lfunc_begin21         ;     jumps to Ltmp1015
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1014-Lfunc_begin21         ; >> Call Site 12 <<
	.uleb128 Lfunc_end21-Ltmp1014           ;   Call between Ltmp1014 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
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
Ltmp1108:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1108
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __dlPlace_block_invoke
___dlPlace_block_invoke:                ; @__dlPlace_block_invoke
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh766:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh767:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh768:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
Lloh769:
	adrp	x8, _dlBars@PAGE
Lloh770:
	ldr	x0, [x8, _dlBars@PAGEOFF]
	bl	_objc_retain
Lloh771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp1016:
	add	x2, sp, #96
	sub	x3, x29, #240
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1017:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB30_31
; %bb.2:
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
LBB30_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB30_4 Depth 2
	mov	x20, #0                         ; =0x0
Lloh773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh774:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
Lloh775:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh776:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
Lloh777:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh778:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh780:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
LBB30_4:                                ;   Parent Loop BB30_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB30_6
; %bb.5:                                ;   in Loop: Header=BB30_4 Depth=2
Ltmp1018:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1019:
LBB30_6:                                ;   in Loop: Header=BB30_4 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x20, lsl #3]
	bl	_objc_retain
	mov	x28, x0
Ltmp1020:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1021:
; %bb.7:                                ;   in Loop: Header=BB30_4 Depth=2
Ltmp1022:
	mov	x23, x0
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1023:
; %bb.8:                                ;   in Loop: Header=BB30_4 Depth=2
	mov	x19, x0
	cbz	x0, LBB30_20
; %bb.9:                                ;   in Loop: Header=BB30_4 Depth=2
Ltmp1024:
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1025:
; %bb.10:                               ;   in Loop: Header=BB30_4 Depth=2
	movi.2d	v8, #0000000000000000
	fcmp	d2, #0.0
	fccmp	d2, d3, #0, gt
	b.pl	LBB30_17
; %bb.11:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1026:
	mov	x0, x28
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1027:
; %bb.12:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1028:
	mov	x22, x0
	bl	_dlLeftNow
Ltmp1029:
; %bb.13:                               ;   in Loop: Header=BB30_4 Depth=2
	cbz	w0, LBB30_16
; %bb.14:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1030:
	mov	x0, x23
	mov	x1, x19
	bl	_dlClusterShift
Ltmp1031:
; %bb.15:                               ;   in Loop: Header=BB30_4 Depth=2
	mov.16b	v8, v0
LBB30_16:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1032:
	mov	x0, x22
	bl	_objc_release
Ltmp1033:
LBB30_17:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1034:
	mov	x0, x19
	mov.16b	v0, v8
	mov	w1, #1                          ; =0x1
	bl	_dlShift
Ltmp1035:
; %bb.18:                               ;   in Loop: Header=BB30_4 Depth=2
	cbz	w0, LBB30_20
; %bb.19:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1036:
	str	d8, [sp]
Lloh781:
	adrp	x0, l__unnamed_cfstring_.154@PAGE
Lloh782:
	add	x0, x0, l__unnamed_cfstring_.154@PAGEOFF
	bl	_rl_log
Ltmp1037:
LBB30_20:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1046:
	mov	x0, x19
	bl	_objc_release
Ltmp1047:
; %bb.21:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1048:
	mov	x0, x23
	bl	_objc_release
Ltmp1049:
; %bb.22:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1050:
	mov	x0, x28
	bl	_objc_release
Ltmp1051:
LBB30_23:                               ;   in Loop: Header=BB30_4 Depth=2
	add	x20, x20, #1
	subs	x21, x21, #1
	b.ne	LBB30_4
	b	LBB30_29
LBB30_24:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1038:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_55
; %bb.25:                               ;   in Loop: Header=BB30_4 Depth=2
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp1039:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp1040:
; %bb.26:                               ;   in Loop: Header=BB30_4 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp1041:
	str	x0, [sp]
Lloh783:
	adrp	x0, l__unnamed_cfstring_.141@PAGE
Lloh784:
	add	x0, x0, l__unnamed_cfstring_.141@PAGEOFF
	bl	_rl_log
Ltmp1042:
; %bb.27:                               ;   in Loop: Header=BB30_4 Depth=2
Ltmp1044:
	mov	x0, x19
	bl	_objc_release
Ltmp1045:
; %bb.28:                               ;   in Loop: Header=BB30_4 Depth=2
	bl	_objc_end_catch
	b	LBB30_23
LBB30_29:                               ;   in Loop: Header=BB30_3 Depth=1
Ltmp1052:
	add	x2, sp, #96
	sub	x3, x29, #240
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1053:
; %bb.30:                               ;   in Loop: Header=BB30_3 Depth=1
	mov	x21, x0
	cbnz	x0, LBB30_3
LBB30_31:
Ltmp1054:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1055:
; %bb.32:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh785:
	adrp	x8, _dlIslands@PAGE
Lloh786:
	ldr	x0, [x8, _dlIslands@PAGEOFF]
	bl	_objc_retain
	mov	x20, x0
Ltmp1056:
	add	x2, sp, #32
	add	x3, sp, #160
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1057:
; %bb.33:
	mov	x21, x0
	cbz	x0, LBB30_47
; %bb.34:
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
Lloh787:
	adrp	x22, l__unnamed_cfstring_.144@PAGE
Lloh788:
	add	x22, x22, l__unnamed_cfstring_.144@PAGEOFF
LBB30_35:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB30_36 Depth 2
	mov	x24, #0                         ; =0x0
LBB30_36:                               ;   Parent Loop BB30_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB30_38
; %bb.37:                               ;   in Loop: Header=BB30_36 Depth=2
Ltmp1058:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp1059:
LBB30_38:                               ;   in Loop: Header=BB30_36 Depth=2
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x24, lsl #3]
Ltmp1060:
	bl	_dlIsland
Ltmp1061:
LBB30_39:                               ;   in Loop: Header=BB30_36 Depth=2
	add	x24, x24, #1
	subs	x21, x21, #1
	b.ne	LBB30_36
	b	LBB30_45
LBB30_40:                               ;   in Loop: Header=BB30_36 Depth=2
Ltmp1062:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_55
; %bb.41:                               ;   in Loop: Header=BB30_36 Depth=2
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp1063:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp1064:
; %bb.42:                               ;   in Loop: Header=BB30_36 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp1065:
	str	x0, [sp]
	mov	x0, x22
	bl	_rl_log
Ltmp1066:
; %bb.43:                               ;   in Loop: Header=BB30_36 Depth=2
Ltmp1068:
	mov	x0, x19
	bl	_objc_release
Ltmp1069:
; %bb.44:                               ;   in Loop: Header=BB30_36 Depth=2
	bl	_objc_end_catch
	b	LBB30_39
LBB30_45:                               ;   in Loop: Header=BB30_35 Depth=1
Ltmp1070:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x20
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1071:
; %bb.46:                               ;   in Loop: Header=BB30_35 Depth=1
	mov	x21, x0
	cbnz	x0, LBB30_35
LBB30_47:
Ltmp1072:
	mov	x0, x20
	bl	_objc_release
Ltmp1073:
; %bb.48:
	ldur	x8, [x29, #-112]
Lloh789:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh790:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh791:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_50
; %bb.49:
	add	sp, sp, #432
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB30_50:
	bl	___stack_chk_fail
LBB30_51:
Ltmp1067:
	b	LBB30_53
LBB30_52:
Ltmp1043:
LBB30_53:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB30_55
LBB30_54:
Ltmp1074:
	mov	x19, x0
LBB30_55:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpLdr	Lloh769, Lloh770
	.loh AdrpLdrGotLdr	Lloh766, Lloh767, Lloh768
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdrp	Lloh777, Lloh779
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpAdrp	Lloh775, Lloh777
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpAdrp	Lloh773, Lloh775
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpAdd	Lloh783, Lloh784
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpLdrGotLdr	Lloh789, Lloh790, Lloh791
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Lfunc_begin22-Lfunc_begin22    ; >> Call Site 1 <<
	.uleb128 Ltmp1016-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1016
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1016-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1019-Ltmp1016              ;   Call between Ltmp1016 and Ltmp1019
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1019-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp1020-Ltmp1019              ;   Call between Ltmp1019 and Ltmp1020
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1020-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp1031-Ltmp1020              ;   Call between Ltmp1020 and Ltmp1031
	.uleb128 Ltmp1038-Lfunc_begin22         ;     jumps to Ltmp1038
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1032-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Ltmp1033-Ltmp1032              ;   Call between Ltmp1032 and Ltmp1033
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1034-Lfunc_begin22         ; >> Call Site 6 <<
	.uleb128 Ltmp1037-Ltmp1034              ;   Call between Ltmp1034 and Ltmp1037
	.uleb128 Ltmp1038-Lfunc_begin22         ;     jumps to Ltmp1038
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1046-Lfunc_begin22         ; >> Call Site 7 <<
	.uleb128 Ltmp1051-Ltmp1046              ;   Call between Ltmp1046 and Ltmp1051
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1051-Lfunc_begin22         ; >> Call Site 8 <<
	.uleb128 Ltmp1039-Ltmp1051              ;   Call between Ltmp1051 and Ltmp1039
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1039-Lfunc_begin22         ; >> Call Site 9 <<
	.uleb128 Ltmp1040-Ltmp1039              ;   Call between Ltmp1039 and Ltmp1040
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1040-Lfunc_begin22         ; >> Call Site 10 <<
	.uleb128 Ltmp1041-Ltmp1040              ;   Call between Ltmp1040 and Ltmp1041
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1041-Lfunc_begin22         ; >> Call Site 11 <<
	.uleb128 Ltmp1042-Ltmp1041              ;   Call between Ltmp1041 and Ltmp1042
	.uleb128 Ltmp1043-Lfunc_begin22         ;     jumps to Ltmp1043
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1044-Lfunc_begin22         ; >> Call Site 12 <<
	.uleb128 Ltmp1045-Ltmp1044              ;   Call between Ltmp1044 and Ltmp1045
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1045-Lfunc_begin22         ; >> Call Site 13 <<
	.uleb128 Ltmp1052-Ltmp1045              ;   Call between Ltmp1045 and Ltmp1052
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1052-Lfunc_begin22         ; >> Call Site 14 <<
	.uleb128 Ltmp1055-Ltmp1052              ;   Call between Ltmp1052 and Ltmp1055
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1055-Lfunc_begin22         ; >> Call Site 15 <<
	.uleb128 Ltmp1056-Ltmp1055              ;   Call between Ltmp1055 and Ltmp1056
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1056-Lfunc_begin22         ; >> Call Site 16 <<
	.uleb128 Ltmp1059-Ltmp1056              ;   Call between Ltmp1056 and Ltmp1059
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1060-Lfunc_begin22         ; >> Call Site 17 <<
	.uleb128 Ltmp1061-Ltmp1060              ;   Call between Ltmp1060 and Ltmp1061
	.uleb128 Ltmp1062-Lfunc_begin22         ;     jumps to Ltmp1062
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1061-Lfunc_begin22         ; >> Call Site 18 <<
	.uleb128 Ltmp1063-Ltmp1061              ;   Call between Ltmp1061 and Ltmp1063
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1063-Lfunc_begin22         ; >> Call Site 19 <<
	.uleb128 Ltmp1064-Ltmp1063              ;   Call between Ltmp1063 and Ltmp1064
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1064-Lfunc_begin22         ; >> Call Site 20 <<
	.uleb128 Ltmp1065-Ltmp1064              ;   Call between Ltmp1064 and Ltmp1065
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1065-Lfunc_begin22         ; >> Call Site 21 <<
	.uleb128 Ltmp1066-Ltmp1065              ;   Call between Ltmp1065 and Ltmp1066
	.uleb128 Ltmp1067-Lfunc_begin22         ;     jumps to Ltmp1067
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1068-Lfunc_begin22         ; >> Call Site 22 <<
	.uleb128 Ltmp1069-Ltmp1068              ;   Call between Ltmp1068 and Ltmp1069
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1069-Lfunc_begin22         ; >> Call Site 23 <<
	.uleb128 Ltmp1070-Ltmp1069              ;   Call between Ltmp1069 and Ltmp1070
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1070-Lfunc_begin22         ; >> Call Site 24 <<
	.uleb128 Ltmp1073-Ltmp1070              ;   Call between Ltmp1070 and Ltmp1073
	.uleb128 Ltmp1074-Lfunc_begin22         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1073-Lfunc_begin22         ; >> Call Site 25 <<
	.uleb128 Lfunc_end22-Ltmp1073           ;   Call between Ltmp1073 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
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
Ltmp1109:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp1109
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function dlIsland
_dlIsland:                              ; @dlIsland
	.cfi_startproc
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
	bl	_objc_retain
	mov	x19, x0
Lloh792:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh793:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh794:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh795:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	movi.2d	v8, #0000000000000000
	fcmp	d2, #0.0
	fccmp	d2, d3, #0, gt
	b.pl	LBB31_5
; %bb.1:
	mov.16b	v9, v2
Lloh796:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh797:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_dlLeftNow
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	cbz	w23, LBB31_5
; %bb.2:
Lloh798:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh799:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB31_4
; %bb.3:
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh801:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	fmov	d1, #-2.00000000
	fmadd	d8, d0, d1, d9
Lloh802:
	adrp	x0, l_.str.11@PAGE
Lloh803:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh804:
	adrp	x1, l_.str.176@PAGE
Lloh805:
	add	x1, x1, l_.str.176@PAGEOFF
	bl	_rl_pref_double
	fadd	d8, d0, d8
LBB31_4:
	mov	x0, x22
	bl	_objc_release
LBB31_5:
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh807:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov.16b	v9, v0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov.16b	v0, v8
	mov	w1, #1                          ; =0x1
	bl	_dlShift
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB31_9
; %bb.6:
	fcmp	d9, #0.0
	cset	w8, ne
	fcmp	d8, #0.0
	cset	w9, eq
	eor	w8, w9, w8
	tbnz	w8, #0, LBB31_8
; %bb.7:
Lloh808:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh809:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	bl	_rl_when_app_gone
LBB31_8:
	str	d8, [sp]
Lloh810:
	adrp	x0, l__unnamed_cfstring_.179@PAGE
Lloh811:
	add	x0, x0, l__unnamed_cfstring_.179@PAGEOFF
	bl	_rl_log
LBB31_9:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1110
	brk	#0xc471
Ltmp1110:
	b	_objc_release
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpLdr	Lloh792, Lloh793
	.loh AdrpLdr	Lloh796, Lloh797
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpAdd	Lloh804, Lloh805
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpAdd	Lloh810, Lloh811
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlLeftNow
_dlLeftNow:                             ; @dlLeftNow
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
Lloh812:
	adrp	x0, l_.str.11@PAGE
Lloh813:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh814:
	adrp	x1, l_.str.131@PAGE
Lloh815:
	add	x1, x1, l_.str.131@PAGEOFF
	bl	_rl_pref_bool
	cbz	w0, LBB32_2
; %bb.1:
	mov	x0, x19
	bl	_dlCamera
	bl	_CGRectIsEmpty
	tbz	w0, #0, LBB32_4
LBB32_2:
	mov	w20, #0                         ; =0x0
LBB32_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB32_4:
	bl	_dlApps
	tbz	w0, #0, LBB32_6
; %bb.5:
	mov	w20, #1                         ; =0x1
	b	LBB32_3
LBB32_6:
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh817:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB32_8
; %bb.7:
Lloh818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	cmp	x0, #2
	cset	w20, ne
	b	LBB32_9
LBB32_8:
	mov	w20, #0                         ; =0x0
LBB32_9:
	mov	x0, x21
	bl	_objc_release
	b	LBB32_3
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpAdd	Lloh812, Lloh813
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpLdr	Lloh818, Lloh819
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dlClusterShift
lCPI33_0:
	.quad	0x401ecccccccccccd              ; double 7.7000000000000001
lCPI33_1:
	.quad	0x4061800000000000              ; double 140
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dlClusterShift:                        ; @dlClusterShift
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	.cfi_offset b14, -120
	.cfi_offset b15, -128
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh821:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v8, v2
Lloh822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh823:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB33_2
; %bb.1:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	b	LBB33_3
LBB33_2:
Lloh824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh826:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh827:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
LBB33_3:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB33_5
; %bb.4:
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
Lloh828:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh829:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	mov	x0, x22
	mov	x2, x20
	bl	_objc_msgSend
	mov.16b	v9, v0
	mov.16b	v10, v1
	mov.16b	v11, v2
	mov.16b	v12, v3
	b	LBB33_6
LBB33_5:
Lloh830:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh831:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d9, d10, [x8]
	ldp	d11, d12, [x8, #16]
LBB33_6:
Lloh832:
	adrp	x0, l_.str.11@PAGE
Lloh833:
	add	x0, x0, l_.str.11@PAGEOFF
Lloh834:
	adrp	x1, l_.str.165@PAGE
Lloh835:
	add	x1, x1, l_.str.165@PAGEOFF
	bl	_rl_pref_double
Lloh836:
	adrp	x8, lCPI33_0@PAGE
Lloh837:
	ldr	d1, [x8, lCPI33_0@PAGEOFF]
	fadd	d14, d0, d1
	fcmp	d11, #0.0
	b.ls	LBB33_10
; %bb.7:
	movi.2d	v13, #0000000000000000
Lloh838:
	adrp	x8, lCPI33_1@PAGE
Lloh839:
	ldr	d0, [x8, lCPI33_1@PAGEOFF]
	fcmp	d11, d0
	b.pl	LBB33_11
; %bb.8:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectGetMidX
	fmov	d1, #0.50000000
	fmul	d1, d8, d1
	fcmp	d0, d1
	b.le	LBB33_11
; %bb.9:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectGetMidX
	fmov	d1, #-2.00000000
	fmadd	d0, d0, d1, d8
	fadd	d13, d14, d0
	b	LBB33_11
LBB33_10:
	mov	x8, #4635892866424504320        ; =0x4056000000000000
	fmov	d0, x8
	fsub	d0, d0, d8
	fadd	d13, d0, d14
LBB33_11:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v13
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #128            ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh822, Lloh823
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpLdr	Lloh828, Lloh829
	.loh AdrpLdrGot	Lloh830, Lloh831
	.loh AdrpLdr	Lloh836, Lloh837
	.loh AdrpAdd	Lloh834, Lloh835
	.loh AdrpAdd	Lloh832, Lloh833
	.loh AdrpLdr	Lloh838, Lloh839
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlShift
_dlShift:                               ; @dlShift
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
	mov	x20, x1
	mov.16b	v8, v0
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB34_5
; %bb.1:
Lloh840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh841:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v9, v1
	fadd	d0, d8, d0
	fabs	d0, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.mi	LBB34_5
; %bb.2:
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh842:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh843:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
	cbz	w20, LBB34_4
; %bb.3:
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_rl_when_app_gone_rect
LBB34_4:
	fneg	d0, d8
	mov	x0, x19
	mov	x1, x21
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	w20, #1                         ; =0x1
	b	LBB34_6
LBB34_5:
	mov	w20, #0                         ; =0x0
LBB34_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpLdr	Lloh842, Lloh843
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlAppCluster
_dlAppCluster:                          ; @dlAppCluster
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	bl	_objc_retain
	mov	x19, x0
Lloh844:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh845:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB35_20
; %bb.1:
Lloh846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v10, v2
	mov.16b	v9, v3
	movi.2d	v8, #0000000000000000
	bl	_dlApps
	cbz	w0, LBB35_9
; %bb.2:
	fcmp	d10, #0.0
	fccmp	d10, d9, #0, gt
	b.pl	LBB35_9
; %bb.3:
Lloh848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh849:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh850:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh851:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB35_6
; %bb.4:
	mov	x0, x21
	bl	_dlCamera
	bl	_CGRectIsEmpty
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbnz	w22, #0, LBB35_9
LBB35_5:
	mov	x0, x19
	mov	x1, x20
	bl	_dlClusterShift
	mov.16b	v8, v0
	b	LBB35_9
LBB35_6:
Lloh852:
	adrp	x8, _dlCover.0@PAGE
Lloh853:
	ldr	d0, [x8, _dlCover.0@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB35_9
; %bb.7:
	fabd	d1, d10, d0
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.pl	LBB35_9
; %bb.8:
Lloh854:
	adrp	x8, _dlCover.1@PAGE
Lloh855:
	ldr	d1, [x8, _dlCover.1@PAGEOFF]
	fabd	d1, d9, d1
	fcmp	d1, d0
	b.mi	LBB35_5
LBB35_9:
	adrp	x21, _dlAppCluster.kept@PAGE
	ldr	w8, [x21, _dlAppCluster.kept@PAGEOFF]
	cmp	w8, #60
	cset	w1, lt
	mov	x0, x20
	mov.16b	v0, v8
	bl	_dlShift
	cbz	w0, LBB35_20
; %bb.10:
	ldr	w8, [x21, _dlAppCluster.kept@PAGEOFF]
	add	w9, w8, #1
	str	w9, [x21, _dlAppCluster.kept@PAGEOFF]
	cmp	w8, #59
	b.gt	LBB35_12
; %bb.11:
	str	d8, [sp]
Lloh856:
	adrp	x0, l__unnamed_cfstring_.299@PAGE
Lloh857:
	add	x0, x0, l__unnamed_cfstring_.299@PAGEOFF
	bl	_rl_log
LBB35_12:
Lloh858:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh859:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB35_14
; %bb.13:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	b	LBB35_15
LBB35_14:
Lloh860:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh861:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh862:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh863:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB35_15:
	fcmp	d8, #0.0
	b.eq	LBB35_19
; %bb.16:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB35_19
; %bb.17:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	stp	d0, d1, [sp, #16]
	stp	d2, d3, [sp, #32]
	add	x0, sp, #16
	bl	_dlMirrored
	cbz	w0, LBB35_19
; %bb.18:
Lloh864:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh865:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
	ldp	d0, d1, [sp, #16]
	ldp	d2, d3, [sp, #32]
	mov	x0, x21
	bl	_objc_msgSend
LBB35_19:
	mov	x0, x21
	bl	_objc_release
LBB35_20:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1111
	brk	#0xc471
Ltmp1111:
	b	_objc_release
	.loh AdrpLdr	Lloh844, Lloh845
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpLdr	Lloh850, Lloh851
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpLdr	Lloh852, Lloh853
	.loh AdrpLdr	Lloh854, Lloh855
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpLdr	Lloh858, Lloh859
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpLdr	Lloh864, Lloh865
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlMirrored
_dlMirrored:                            ; @dlMirrored
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x0
	mov	w0, #0                          ; =0x0
	ldr	d2, [x19, #16]
	fcmp	d2, #0.0
	b.ls	LBB36_5
; %bb.1:
	adrp	x20, _dlCover.0@PAGE
	ldr	d0, [x20, _dlCover.0@PAGEOFF]
	fcmp	d0, #0.0
	b.ls	LBB36_5
; %bb.2:
	ldp	d0, d1, [x19]
	ldr	d3, [x19, #24]
	bl	_CGRectGetMaxX
	ldr	d8, [x20, _dlCover.0@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d1, d8, d1
	fcmp	d0, d1
	b.le	LBB36_4
; %bb.3:
	mov	w0, #0                          ; =0x0
	b	LBB36_5
LBB36_4:
	ldp	d0, d1, [x19]
	ldp	d2, d3, [x19, #16]
	bl	_CGRectGetMaxX
	fsub	d0, d8, d0
	str	d0, [x19]
	mov	w0, #1                          ; =0x1
LBB36_5:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function dlApply.cold.1
_dlApply.cold.1:                        ; @dlApply.cold.1
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSMapTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"strongToStrongObjectsMapTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

.zerofill __DATA,__bss,_dlStockInsets,8,3 ; @dlStockInsets
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.3
_OBJC_SELECTOR_REFERENCES_.3:
	.quad	l_OBJC_METH_VAR_NAME_.2

.zerofill __DATA,__bss,_dlCameras,8,3   ; @dlCameras
.zerofill __DATA,__bss,_dlTimer,8,3     ; @dlTimer
.zerofill __DATA,__bss,__block_invoke.was,1,0 ; @_block_invoke.was
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[DuoLeft] the phone is %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.5:                               ; @.str.5
	.asciz	"closed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.6
l__unnamed_cfstring_.6:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.5
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.8:                               ; @.str.8
	.asciz	"open: nothing is changed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.9
l__unnamed_cfstring_.9:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.8
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_40_e8_32r_e5_v8?0l" ; @"__block_descriptor_40_e8_32r_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32r_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32r_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32r_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32r@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32r@AUTH(ia,0,addr)
	.quad	l_.str.10
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"DuoLeft"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.10
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_633ce5b8_block_invoke.12@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:                              ; @.str.13
	.asciz	"SBHSearchBar"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"_contentBoundsForBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$,8,3 ; @"_logos_orig$_ungrouped$SBHSearchBar$_contentBoundsForBounds$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"SBHomeScreenController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"_verticalDockEdgeForScreenRegion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$,8,3 ; @"_logos_orig$_ungrouped$SBHomeScreenController$_verticalDockEdgeForScreenRegion$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"_updateStatusBarModeAssertionForContentVisibility:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$,8,3 ; @"_logos_orig$_ungrouped$SBHomeScreenController$_updateStatusBarModeAssertionForContentVisibility$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"SBSystemApertureContainerView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"_notifyGeometryObserversCenterDidChange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$,8,3 ; @"_logos_orig$_ungrouped$SBSystemApertureContainerView$_notifyGeometryObserversCenterDidChange$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"SBSystemApertureViewController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"_magiciansCurtainFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame,8,3 ; @"_logos_orig$_ungrouped$SBSystemApertureViewController$_magiciansCurtainFrame"
	.section	__TEXT,__cstring,cstring_literals
l_.str.27:                              ; @.str.27
	.asciz	"SBControlCenterController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"_trailingStatusBarRegionAnchorsToRightEdge"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge,8,3 ; @"_logos_orig$_ungrouped$SBControlCenterController$_trailingStatusBarRegionAnchorsToRightEdge"
	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"SBDeviceApplicationSceneViewController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"_layoutStatusBar"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar,8,3 ; @"_logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_layoutStatusBar"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"_statusBarSingleTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$,8,3 ; @"_logos_orig$_ungrouped$SBDeviceApplicationSceneViewController$_statusBarSingleTapped$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"SBWindowSceneStatusBarManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"setAvoidanceFrame:reason:statusBar:animationSettings:options:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$,8,3 ; @"_logos_orig$_ungrouped$SBWindowSceneStatusBarManager$setAvoidanceFrame$reason$statusBar$animationSettings$options$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"SBStatusBarReusePool"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"coordinateSpaceForHostedStatusBar:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$,8,3 ; @"_logos_orig$_ungrouped$SBStatusBarReusePool$coordinateSpaceForHostedStatusBar$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"SBDeviceApplicationSceneHandle"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"_barPositionResolverForVerticallyCompact:isContinuityDisplay:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$,8,3 ; @"_logos_orig$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"_UISceneSafeAreaCornerInsetConcreteResolver"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"initWithSafeAreaCornerInsetsForPortrait:landscapeLeft:portaitUpsideDown:landscapeRight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

.zerofill __DATA,__bss,__logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$,8,3 ; @"_logos_orig$_ungrouped$_UISceneSafeAreaCornerInsetConcreteResolver$initWithSafeAreaCornerInsetsForPortrait$landscapeLeft$portaitUpsideDown$landscapeRight$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"_UISceneSafeAreaEdgeInsetConcreteResolver"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"initWithRotatingSafeAreaEdgeInsetsForPortrait:landscapeLeft:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

.zerofill __DATA,__bss,__logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$,8,3 ; @"_logos_orig$_ungrouped$_UISceneSafeAreaEdgeInsetConcreteResolver$initWithRotatingSafeAreaEdgeInsetsForPortrait$landscapeLeft$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"SBSceneRegionsUpdater"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"_statusBarOcclusionFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame,8,3 ; @"_logos_orig$_ungrouped$SBSceneRegionsUpdater$_statusBarOcclusionFrame"
	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"UIWindow"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"dl_edgeTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"dl_clusterTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__cstring,cstring_literals
l_.str.58:                              ; @.str.58
	.asciz	"SBFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"_setCurrentPageIndex:deferringPageControlUpdate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$,8,3 ; @"_logos_orig$_ungrouped$SBFolderView$_setCurrentPageIndex$deferringPageControlUpdate$"
.zerofill __DATA,__bss,_dlDocks,8,3     ; @dlDocks
.zerofill __DATA,__bss,_dlRoots,8,3     ; @dlRoots
.zerofill __DATA,__bss,_dlIslands,8,3   ; @dlIslands
.zerofill __DATA,__bss,_dlBars,8,3      ; @dlBars
.zerofill __DATA,__bss,_dlLibrary,8,3   ; @dlLibrary
.zerofill __DATA,__bss,_dlToday,8,3     ; @dlToday
.zerofill __DATA,__bss,_dlCoverScene,8,3 ; @dlCoverScene
.zerofill __DATA,__bss,_dlStrip,8,3     ; @dlStrip
.zerofill __DATA,__bss,_dlButton,8,3    ; @dlButton
.zerofill __DATA,__bss,_dlHeld,8,3      ; @dlHeld
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

.zerofill __DATA,__bss,_dlSearched,8,3  ; @dlSearched
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @dlApply.side
_dlApply.side:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"[DuoLeft] everything to the %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"floatingDockController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"dockEdge"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"setDockEdge:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__cstring,cstring_literals
l_.str.85:                              ; @.str.85
	.asciz	"[DuoLeft] dock to the %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.86
l__unnamed_cfstring_.86:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.85
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.88:                              ; @.str.88
	.asciz	"[DuoLeft] dock: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.89
l__unnamed_cfstring_.89:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.88
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"setDockEdge:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"setNeedsLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"iconListViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"camera"

l_.str.100:                             ; @.str.100
	.asciz	"[DuoLeft] home screen: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	25                              ; 0x19

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.102"
_OBJC_CLASSLIST_REFERENCES_$_.102:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__cstring,cstring_literals
l_.str.106:                             ; @.str.106
	.asciz	"[DuoLeft] library: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.107
l__unnamed_cfstring_.107:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.106
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.109:                             ; @.str.109
	.asciz	"[DuoLeft] widgets: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.110
l__unnamed_cfstring_.110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.109
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"SBFloatingDockView"

l_.str.112:                             ; @.str.112
	.asciz	"SBRootFolderView"

l_.str.113:                             ; @.str.113
	.asciz	"SBStatusBarWindow"

l_.str.114:                             ; @.str.114
	.asciz	"_SBHLibraryPodIconListView"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.115"
_OBJC_CLASSLIST_REFERENCES_$_.115:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__cstring,cstring_literals
l_.str.118:                             ; @.str.118
	.asciz	"_SBHTodayContentView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__cstring,cstring_literals
l_.str.121:                             ; @.str.121
	.asciz	"SBIconListView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"nextResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"[DuoLeft] found %lu library page(s), %lu widget page(s), %lu dock(s), %lu home screen(s), %lu status bar(s), %lu island(s)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	122                             ; 0x7a

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"left"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"currentPageIndex"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

.zerofill __DATA,__bss,_dlHeldPage,8,3  ; @dlHeldPage
.zerofill __DATA,__bss,_dlHeldUntil,8,3 ; @dlHeldUntil
	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"[DuoLeft] page: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	18                              ; 0x12

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.138
___block_literal_global.138:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___dlPlace_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.140:                             ; @.str.140
	.asciz	"[DuoLeft] cluster: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.141
l__unnamed_cfstring_.141:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.140
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.143:                             ; @.str.143
	.asciz	"[DuoLeft] island: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.144
l__unnamed_cfstring_.144:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.143
	.quad	20                              ; 0x14

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.145"
_OBJC_CLASSLIST_REFERENCES_$_.145:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"statusBar"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"[DuoLeft] status cluster moved by %.0f pt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"homeScreenController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"iconManagerContentVisibility"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.158
_OBJC_SELECTOR_REFERENCES_.158:
	.quad	l_OBJC_METH_VAR_NAME_.157

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"foregroundView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.160
_OBJC_SELECTOR_REFERENCES_.160:
	.quad	l_OBJC_METH_VAR_NAME_.159

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"firstObject"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"convertRect:toView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"clusterX"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"_associatedWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"_primaryContainerView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"center"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"islandX"

l_.str.178:                             ; @.str.178
	.asciz	"[DuoLeft] island moved by %.0f pt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.179
l__unnamed_cfstring_.179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.178
	.quad	33                              ; 0x21

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.180"
_OBJC_CLASSLIST_REFERENCES_$_.180:
	.quad	_OBJC_CLASS_$_NSValue

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"valueWithNonretainedObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.185:              ; @OBJC_METH_VAR_NAME_.185
	.asciz	"CGRectValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.186
_OBJC_SELECTOR_REFERENCES_.186:
	.quad	l_OBJC_METH_VAR_NAME_.185

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.187:              ; @OBJC_METH_VAR_NAME_.187
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.188
_OBJC_SELECTOR_REFERENCES_.188:
	.quad	l_OBJC_METH_VAR_NAME_.187

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"SBSystemApertureLayoutMetrics"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"metricsForWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"frameForSensorRegionInBounds:orientation:prefersHorizontalStatusBar:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

.zerofill __DATA,__bss,_dlCover.0,8,3   ; @dlCover.0
.zerofill __DATA,__bss,_dlCover.1,8,3   ; @dlCover.1
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"valueWithCGRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"[DuoLeft] display %.0f x %.0f: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.200
l__unnamed_cfstring_.200:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.199
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.202:                             ; @.str.202
	.asciz	"left alone"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.203
l__unnamed_cfstring_.203:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.202
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.205:                             ; @.str.205
	.asciz	"[DuoLeft] camera: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.206
l__unnamed_cfstring_.206:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.205
	.quad	20                              ; 0x14

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.207"
_OBJC_CLASSLIST_REFERENCES_$_.207:
	.quad	_OBJC_CLASS_$_NSMutableSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"set"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.209
_OBJC_SELECTOR_REFERENCES_.209:
	.quad	l_OBJC_METH_VAR_NAME_.208

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"layout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"layoutConfiguration"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"[DuoLeft] grid: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"setIconsNeedLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"layoutIconsNow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.221:              ; @OBJC_METH_VAR_NAME_.221
	.asciz	"portraitLayoutInsets"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.222
_OBJC_SELECTOR_REFERENCES_.222:
	.quad	l_OBJC_METH_VAR_NAME_.221

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"valueWithUIEdgeInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.226
_OBJC_SELECTOR_REFERENCES_.226:
	.quad	l_OBJC_METH_VAR_NAME_.225

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.228
_OBJC_SELECTOR_REFERENCES_.228:
	.quad	l_OBJC_METH_VAR_NAME_.227

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"UIEdgeInsetsValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"setPortraitLayoutInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.232
_OBJC_SELECTOR_REFERENCES_.232:
	.quad	l_OBJC_METH_VAR_NAME_.231

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"[DuoLeft] insets {%.0f, %.0f, %.0f, %.0f} -> {%.0f, %.0f, %.0f, %.0f}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	69                              ; 0x45

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"gesture"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.237"
_OBJC_CLASSLIST_REFERENCES_$_.237:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.239
_OBJC_SELECTOR_REFERENCES_.239:
	.quad	l_OBJC_METH_VAR_NAME_.238

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.241
_OBJC_SELECTOR_REFERENCES_.241:
	.quad	l_OBJC_METH_VAR_NAME_.240

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.242"
_OBJC_CLASSLIST_REFERENCES_$_.242:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.244
_OBJC_SELECTOR_REFERENCES_.244:
	.quad	l_OBJC_METH_VAR_NAME_.243

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.245:              ; @OBJC_METH_VAR_NAME_.245
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.246
_OBJC_SELECTOR_REFERENCES_.246:
	.quad	l_OBJC_METH_VAR_NAME_.245

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.247"
_OBJC_CLASSLIST_REFERENCES_$_.247:
	.quad	_OBJC_CLASS_$_UITapGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.249
_OBJC_SELECTOR_REFERENCES_.249:
	.quad	l_OBJC_METH_VAR_NAME_.248

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"setNumberOfTapsRequired:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.251
_OBJC_SELECTOR_REFERENCES_.251:
	.quad	l_OBJC_METH_VAR_NAME_.250

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.253
_OBJC_SELECTOR_REFERENCES_.253:
	.quad	l_OBJC_METH_VAR_NAME_.252

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"[DuoLeft] two taps on a side edge change the side"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	49                              ; 0x31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.260
_OBJC_SELECTOR_REFERENCES_.260:
	.quad	l_OBJC_METH_VAR_NAME_.259

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.261:              ; @OBJC_METH_VAR_NAME_.261
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.262
_OBJC_SELECTOR_REFERENCES_.262:
	.quad	l_OBJC_METH_VAR_NAME_.261

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.264
_OBJC_SELECTOR_REFERENCES_.264:
	.quad	l_OBJC_METH_VAR_NAME_.263

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"[DuoLeft] gesture: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.268:                             ; @.str.268
	.asciz	"tapWindow"

l_.str.270:                             ; @.str.270
	.asciz	"[DuoLeft] a window takes the taps on the cluster of apps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.271
l__unnamed_cfstring_.271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.270
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.273:                             ; @.str.273
	.asciz	"[DuoLeft] tap window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.274
l__unnamed_cfstring_.274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.273
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"apps"

.zerofill __DATA,__bss,_dlClosed.looked,8,3 ; @dlClosed.looked
.zerofill __DATA,__bss,_dlClosed.closed,1,0 ; @dlClosed.closed
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__cstring,cstring_literals
l_.str.279:                             ; @.str.279
	.asciz	"[DuoLeft] closed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.280
l__unnamed_cfstring_.280:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.279
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_dlTellApps.known,8,3 ; @dlTellApps.known
	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"SBDeviceApplicationSceneView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"sceneHandle"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.283
_OBJC_SELECTOR_REFERENCES_.283:
	.quad	l_OBJC_METH_VAR_NAME_.282

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"reevaluateSafeAreaSettingsUsingAnimationSettings:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.285
_OBJC_SELECTOR_REFERENCES_.285:
	.quad	l_OBJC_METH_VAR_NAME_.284

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"[DuoLeft] app: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.289:                             ; @.str.289
	.asciz	"STUIStatusBar_Wrapper"

l_.str.290:                             ; @.str.290
	.asciz	"SBMainSwitcherWindow"

l_.str.292:                             ; @.str.292
	.asciz	"[DuoLeft] app cluster: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.295:                             ; @.str.295
	.asciz	"[DuoLeft] %d app page(s) laid out again"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.296
l__unnamed_cfstring_.296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.295
	.quad	39                              ; 0x27

.zerofill __DATA,__bss,_dlAppCluster.kept,4,2 ; @dlAppCluster.kept
	.section	__TEXT,__cstring,cstring_literals
l_.str.298:                             ; @.str.298
	.asciz	"[DuoLeft] an app's status cluster moved by %.0f pt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.299
l__unnamed_cfstring_.299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.298
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"avoidanceFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.301
_OBJC_SELECTOR_REFERENCES_.301:
	.quad	l_OBJC_METH_VAR_NAME_.300

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"setAvoidanceFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.303
_OBJC_SELECTOR_REFERENCES_.303:
	.quad	l_OBJC_METH_VAR_NAME_.302

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"[DuoLeft] search field: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"_rootFolderController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"viewIfLoaded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__TEXT,__cstring,cstring_literals
l_.str.312:                             ; @.str.312
	.asciz	"[DuoLeft] dock edge: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.313
l__unnamed_cfstring_.313:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.312
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.315:                             ; @.str.315
	.asciz	"[DuoLeft] place: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.316
l__unnamed_cfstring_.316:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.315
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"[DuoLeft] disc: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.320:              ; @OBJC_METH_VAR_NAME_.320
	.asciz	"_windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.321
_OBJC_SELECTOR_REFERENCES_.321:
	.quad	l_OBJC_METH_VAR_NAME_.320

	.section	__TEXT,__cstring,cstring_literals
l_.str.323:                             ; @.str.323
	.asciz	"[DuoLeft] control center: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.325:                             ; @.str.325
	.asciz	"_statusBar"

l_.str.327:                             ; @.str.327
	.asciz	"[DuoLeft] a tap on an app's cluster"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	35                              ; 0x23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"statusBarWindow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.330
_OBJC_SELECTOR_REFERENCES_.330:
	.quad	l_OBJC_METH_VAR_NAME_.329

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"[DuoLeft] avoidance: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"coordinateSpace"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.335
_OBJC_SELECTOR_REFERENCES_.335:
	.quad	l_OBJC_METH_VAR_NAME_.334

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"currentInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.337
_OBJC_SELECTOR_REFERENCES_.337:
	.quad	l_OBJC_METH_VAR_NAME_.336

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"preferredBarPositionForOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.339
_OBJC_SELECTOR_REFERENCES_.339:
	.quad	l_OBJC_METH_VAR_NAME_.338

.zerofill __DATA,__bss,__logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made,8,3 ; @"_logos_method$_ungrouped$SBDeviceApplicationSceneHandle$_barPositionResolverForVerticallyCompact$isContinuityDisplay$.made"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.340"
_OBJC_CLASSLIST_REFERENCES_$_.340:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"numberWithInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.342
_OBJC_SELECTOR_REFERENCES_.342:
	.quad	l_OBJC_METH_VAR_NAME_.341

	.section	__TEXT,__cstring,cstring_literals
l_.str.343:                             ; @.str.343
	.asciz	"_UISceneBarPositionResolver"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"initWithPreferredBarPositionForPortrait:landscape:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.345
_OBJC_SELECTOR_REFERENCES_.345:
	.quad	l_OBJC_METH_VAR_NAME_.344

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"[DuoLeft] bars of upright apps on the left (landscape %ld / %ld)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"[DuoLeft] bar position: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.352:                             ; @.str.352
	.asciz	"cameraApps"

l_.str.354:                             ; @.str.354
	.asciz	"[DuoLeft] occlusion: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.355
l__unnamed_cfstring_.355:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.354
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.357:                             ; @.str.357
	.asciz	"[DuoLeft] two taps on the %@ edge"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.358
l__unnamed_cfstring_.358:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.357
	.quad	33                              ; 0x21

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.359"
_OBJC_CLASSLIST_REFERENCES_$_.359:
	.quad	_OBJC_CLASS_$_UIImpactFeedbackGenerator

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"initWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.361
_OBJC_SELECTOR_REFERENCES_.361:
	.quad	l_OBJC_METH_VAR_NAME_.360

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"impactOccurred"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.363
_OBJC_SELECTOR_REFERENCES_.363:
	.quad	l_OBJC_METH_VAR_NAME_.362

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"DuoLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__cstring,cstring_literals
l_.str.370:                             ; @.str.370
	.asciz	"[DuoLeft] a tap on the cluster's window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.371
l__unnamed_cfstring_.371:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.370
	.quad	39                              ; 0x27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.372:              ; @OBJC_METH_VAR_NAME_.372
	.asciz	"controlCenterController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.373
_OBJC_SELECTOR_REFERENCES_.373:
	.quad	l_OBJC_METH_VAR_NAME_.372

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"handleIndirectStatusBarAction"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.375
_OBJC_SELECTOR_REFERENCES_.375:
	.quad	l_OBJC_METH_VAR_NAME_.374

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.378:              ; @OBJC_METH_VAR_NAME_.378
	.asciz	"isTracking"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.379
_OBJC_SELECTOR_REFERENCES_.379:
	.quad	l_OBJC_METH_VAR_NAME_.378

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.380:              ; @OBJC_METH_VAR_NAME_.380
	.asciz	"isDragging"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.381
_OBJC_SELECTOR_REFERENCES_.381:
	.quad	l_OBJC_METH_VAR_NAME_.380

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.382:              ; @OBJC_METH_VAR_NAME_.382
	.asciz	"isDecelerating"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.383
_OBJC_SELECTOR_REFERENCES_.383:
	.quad	l_OBJC_METH_VAR_NAME_.382

	.section	__TEXT,__cstring,cstring_literals
l_.str.385:                             ; @.str.385
	.asciz	"[DuoLeft] home screen stays on page %ld (not %ld)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.386
l__unnamed_cfstring_.386:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.385
	.quad	49                              ; 0x31

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_633ce5b8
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
	.asciz	"DuoLeft"
.subsections_via_symbols
