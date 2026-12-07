; -----
; Remove FntFlush и FntPrint and reuse them for more space
; 0x800F7674 - 0x800F7D5C, last 360 bytes (from 0x800F7BF4) are also used in NFS_ExTrackSlots.asm
.org 0x800F7674
.area 1408,0

Exe_TournPursuit_HPMoneyBonus:
	lw		 $v1, 0x240($s0) ; orig, player's money before the prize
	lui		 $a1, 0x8011 ; delay slot
	lbu      $a1, 0x58DA($a1) ; frontEnd.opponentUpgrades
	li		 $t0, 0x2 ; delay slot
	bne		 $a1, $t0, @TournPursuit_HPMoneyBonus_Off
	nop
	sra		 $t0, $v0, 0x1 ; prize / 2
	addu	 $v0, $v0, $t0
@TournPursuit_HPMoneyBonus_Off:
	j		 0x80032DA4
	nop

; TournPursuit_HPShowroomColor
; Color table for the showroom stage elements
; 0x800F769C
@TournPursuit_HPShowroomColor_Table: 
	.dw 0x000000A0
	.dw 0x00000078
	.dw 0x00000058
	.dw 0x00000038
	.dw 0x00000020
@TournPursuit_HPShowroomColor:
	lui		 $t5, 0x8011
	lbu      $v0, 0x58BC($t5) ; frontEnd.raceType (HP)
	li		 $a1, 0x1 ; delay slot
	beq		 $v0, $a1, @TournPursuit_HPShowroomColor_New
	nop
;
	lbu      $v0, 0x58DA($t5) ; frontEnd.opponentUpgrades
	li		 $a1, 0x2 ; delay slot
	bne		 $v0, $a1, @TournPursuit_HPShowroomColor_Off
	nop
@TournPursuit_HPShowroomColor_New:
	lui		 $t5, hi(@TournPursuit_HPShowroomColor_Table)
	j		 @TournPursuit_HPShowroomColor_Ret
	ori		 $t5, $t5, lo(@TournPursuit_HPShowroomColor_Table) ; delay slot
@TournPursuit_HPShowroomColor_Off:
	lui		 $t5, 0x8012
	ori		 $t5, $t5, 0x07A4 ; default colors: 0x801207A4
@TournPursuit_HPShowroomColor_Ret:
	j		 0x800C5B9C
	move	 $t2, $t8 ; orig
	
; Set the opponent count for a tournament first race when TournPursuit is active, and also update TournamentManager.NumRacers
; Jump is in the FRONT.BIN
Exe_TournPursuit_NumRacers1stPatch:
	; v1 - raceType 2, v0 - 0x8011...
	; $t3 should be not used here and also to be rewritten later
	addiu 	 $sp, $sp, -0x4 
	sw 		 $t6, 0x0($sp) ; save $t6
	lb		 $t3, 0x5D9C($v0) ; tournament.currentTrack
	lb		 $t6, 0x58DA($v0) ; frontEnd.OpponentUpgrades
	bne		 $t3, zero, @@TournPursuit_Ret1
	lw		 $v0, 0x5DA0($v0) ; tournament.numRacers, orig
	bne 	 $t6, $v1, @@TournPursuit_Ret1
	li		 $t6, 0x4 ; delay slot
	sltu     $t3, $t6, $v0 ; racersLimit < numRacers
	beq      $t3, $zero, @@TournPursuit_Ret1
	nop
	move 	 $v0, $t6 ; racersLimit = 4
	lui		 $t6, 0x8011
	sb 		 $v0, 0x5DA0($t6) ; tournament.numRacers
	sb 		 $v0, 0x5EB6($t6) ; tournament.competitors[0].position
@@TournPursuit_Ret1:
	lw 		 $t6, 0x0($sp) ; load $t6
	addiu 	 $sp, $sp, 0x4
	j		 0x80028788
	nop

; MenuExtended_GoToTwoPlayerSingleRace
@MenuExtended_ForceOpponentUpgrades_v3  equ  0x58DA($a0)
@GoToTwoPlayerSingleRace    		   	equ  0x8002C338
Exe_MenuExtended_ForceOpponentUpgrades_2PSP:
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v3
	addiu	 $a0, $a0, 0x552C ; orig
	j		 @GoToTwoPlayerSingleRace
	nop
	
Exe_CarSelect_GarageSpaceIndicator_FormatStr:
	.ascii 	 "0 / 32"	; char buffer
	.fill	 4
	.db 	 0xFF		; 0x0A for temp owned cars value
	.db 	 0x00;
	.ascii 	 "%d / 32"
	.fill	 1
	
Exe_CarSelect_GarageSpaceIndicator_GetOwnedCars:
	addiu 	 $sp, $sp, -0x28 
	sw 		 $a0, 0x10($sp) ; save $a0
	sw 		 $a1, 0x14($sp) ; save $a1
	sw 		 $a2, 0x18($sp) ; save $a2
	sw 		 $ra, 0x1C($sp) ; save return value
	sw 		 $v0, 0x20($sp) ; save $v0
	lui		 $a0, hi(Exe_CarSelect_GarageSpaceIndicator_FormatStr)
	ori      $a0, $a0, lo(Exe_CarSelect_GarageSpaceIndicator_FormatStr) ; Owned cars check value
	lb		 $a1, 0x0A($a0)
	nop
	beq		 $v0, $a1, @@GetOwnedCars_Skip
	sb		 $v0, 0x0A($a0) ; save temp owned cars count
;
	lui		 $a0, hi(Exe_CarSelect_GarageSpaceIndicator_FormatStr)
	ori      $a0, $a0, lo(Exe_CarSelect_GarageSpaceIndicator_FormatStr) ; Buffer
	addiu	 $a1, $a0, 0xC ; Format String
	jal		 Func_SPrintF
	move	 $a2, $v0 ; delay slot
@@GetOwnedCars_Skip:
	lw 		 $v0, 0x20($sp) ; load $v0
	lw 		 $ra, 0x1C($sp) ; load return value
	lw 		 $a2, 0x18($sp) ; load $a2
	lw 		 $a1, 0x14($sp) ; load $a1
	lw 		 $a0, 0x10($sp) ; load $a0
	jr       $ra
	addiu 	 $sp, $sp, 0x28 ; delay slot

Exe_CarSelect_GarageSpaceIndicator:
	lh		 $v0, 0x16($s3) ; orig
	li		 $a0, 0x1 ; Sell a Car Overlay
	bne		 $v0, $a0, @@GarageSpaceIndicator_Skip
	nop
	addiu 	 $sp, $sp, -0x30 
	sw 		 $a0, 0x18($sp) ; save $a0
	sw 		 $a1, 0x1C($sp) ; save $a1
	sw 		 $a2, 0x20($sp) ; save $a2
	sw 		 $a3, 0x24($sp) ; save $a3
	sw 		 $ra, 0x28($sp) ; save return value
	sw 		 $v0, 0x2C($sp) ; save $v0
	lui		 $a0, hi(Exe_CarSelect_GarageSpaceIndicator_FormatStr)
	ori      $a0, $a0, lo(Exe_CarSelect_GarageSpaceIndicator_FormatStr) ; Text
	li		 $a1, 0xDD
	subu	 $a1, $a1, $t6 ; X (t6 = price overlay position)
	li		 $a2, 0x53 ; Y
	lui		 $a3, 0x60 ; Color
	ori		 $a3, $a3, 0x6060 ; Color
	sw		 zero, 0x10($sp) ; Size
	jal 	 FETextRender_FullTextRGB
	sw		 zero, 0x14($sp) ; Justify, delay slot
	lw 		 $v0, 0x2C($sp) ; load $v0
	lw 		 $ra, 0x28($sp) ; load return value
	lw 		 $a3, 0x24($sp) ; load $a3
	lw 		 $a2, 0x20($sp) ; load $a2
	lw 		 $a1, 0x1C($sp) ; load $a1
	lw 		 $a0, 0x18($sp) ; load $a0
	addiu 	 $sp, $sp, 0x30
@@GarageSpaceIndicator_Skip:
	j		 0x8003B848
	nop

; Stats_ExtrapolateOpponentTimes - prevent AI opponents from achieving a successful finish if they are arrested during TournPursuit.
Exe_ForceDNFForOpponents:
@ForceDNFForOpponents_Ret   		equ  0x800B97F8
@ForceDNFForOpponents_FinishType   	equ  0x390($v0)
@ForceDNFForOpponents_NumArrests   	equ  0x3A8($v0)
	lw		 $v0, 0x0($s1) ; orig
	nop
	lbu		 $a0, @ForceDNFForOpponents_FinishType ; current finish type
	nop
	bne		 $s4, $a0, @@ForceDNFForOpponents_Skip
	li		 $s4, 0x2 ; return orig value, delay slot
	lbu		 $a0, @ForceDNFForOpponents_NumArrests ; arrest count
	nop
	beq		 $a0, zero, @@ForceDNFForOpponents_Skip
	li		 $s4, 0x2 ; return orig value, delay slot
;
	li		 $s4, 0x1 ; DNF finish type
@@ForceDNFForOpponents_Skip: 
	sw		 $s4, @ForceDNFForOpponents_FinishType
	j		 @ForceDNFForOpponents_Ret
	li		 $s4, 0x2 ; return orig value
	
Exe_LanguageToggle_OldValue:
	.db		 0x00 ; language ID checker
Exe_LanguageToggle_DummyBool:
	.db		 0x00 ; dummy demo movie signal
	.fill 	 2

Exe_LanguageToggle_OptionList:
	.dh 0x5B2 ; English
	.dh 0x5B3 ; German
	.dh 0x5B4 ; French
	.dh 0x5B5 ; Spanish
	.dh 0x5B6 ; Italian
	.dh 0x5B7 ; Swedish
	.dh 0x5B8 ; Russian
	.dh 0x000 ; null ending (TODO Japanese)

Exe_LanguageToggle_IteratorType:
	addiu	 $s0, $s0, 0xD88 ; iterator type
	jal		 0x8001C4B8 ; orig
	sw		 $s0, 0x18($s3) ; orig, delay slot
	lui		 $s0, 0x8001
	j		 0x80030A54
	addiu	 $s0, $s0, 0xD30 ; revert iterator type
	
Exe_LanguageToggle_BackupMenuAction:
	bne		 $v1, $v0, @@Exe_LanguageToggle_BackupMenuAction_Skip
	slti	 $v0, $v1, 0x11 ; delay slot
;
	li		 $v0, 0x4 ; backup menu state
	sw		 $v0, 0x0($s1) ; orig
	li		 $v0, 0x1 ; orig
	sw		 $v0, 0x0($s2) ; orig
	lui		 $t4, hi(Exe_LanguageToggle_OldValue)
	ori      $t4, $t4, lo(Exe_LanguageToggle_OldValue)
	lb		 $t5, 0x0($t4)
	lui		 $t6, 0x8011
	lbu		 $t6, 0x5BF8($t6) ; language ID
	nop
	beq		 $t6, $t5, @@Exe_LanguageToggle_BackupMenuAction_TriangleSkip
	nop
;
	sb		 $t6, 0x0($t4) ; update our language ID checker
	li		 $t5, 0x1
	sb		 $t5, 0x1($t4) ; force-start the dummy demo movie
@@Exe_LanguageToggle_BackupMenuAction_TriangleSkip:
	j		 0x8002589C
	nop
@@Exe_LanguageToggle_BackupMenuAction_Skip:
	j		 0x80025650
	nop
	
Exe_LanguageToggle_CheckForDummyDemoSignal:
	slti	 $v0, $v0, 0xF01 ; orig
	lui		 $t3, hi(Exe_LanguageToggle_DummyBool)
	lbu		 $t3, lo(Exe_LanguageToggle_DummyBool)($t3)
	nop
	beq		 $t3, zero, @@Exe_LanguageToggle_CheckForDummyDemoSignal_Skip
	nop
;
	clear	 $v0 ; reset the local demo timer
@@Exe_LanguageToggle_CheckForDummyDemoSignal_Skip:
	j		 0x80015504
	nop

; RunDemoVideo
; Dummy movie check to start the language update trick
Exe_LanguageToggle_ForceDummyDemoMovie:
	lbu		 $a0, lo(Exe_LanguageToggle_DummyBool)($a0)
	nop
	beq		 $a0, zero, @@Exe_LanguageToggle_ForceDummyDemoMovie_Default
	nop
	j		 @@Exe_LanguageToggle_ForceDummyDemoMovie_Run
	li		 $a0, 0xFE ; skip
@@Exe_LanguageToggle_ForceDummyDemoMovie_Default:
	lbu		 $a0, 0x19A4($s4) ; orig
@@Exe_LanguageToggle_ForceDummyDemoMovie_Run:
	jal		 0x8004D3DC
	nop
	j		 0x80014278
	nop

; $t3 stays from the previous func
Exe_LanguageToggle_RunDummyDemoSignalCheck:
	beq		 $t3, zero, @@Exe_LanguageToggle_RunDummyDemoSignalCheck_DummySkip
	nop
@@Exe_LanguageToggle_RunDummyDemoSignalCheck_RunDemo:
	j		 0x80014124
	nop
@@Exe_LanguageToggle_RunDummyDemoSignalCheck_DummySkip:
	beq		 $v1, $v0, @@Exe_LanguageToggle_RunDummyDemoSignalCheck_RunDemo ; orig
	nop
;
	j		 0x800143A4
	nop
	
; FeTools_Init - reload the text file of current language
Exe_LanguageToggle_ForceTextReload:
	addiu	 $sp, $sp, -0x4
	sw		 $ra, 0x0($sp)
	lui		 $v0, 0x8011
	lbu		 $a0, 0x5BF8($v0) ; language ID
	jal		 TextSys_LoadWords
	nop
	lw		 $ra, 0x0($sp)
	addiu	 $sp, $sp, 0x4
	addiu	 $a0, $sp, 0x10 ; orig
	j		 0x80026BE0
	lui		 $s0, 0x8011 ; orig
	
Exe_LanguageList_LoadingTex_Russian:
	.ascii   "russ"
	.fill	 4
	
Exe_LanguageList_LoadingTex_PtrMap:
	.dw		 0x8013EC80 ; English
	.dw		 0x8013EC88 ; German
	.dw		 0x8013EC90 ; French
	.dw		 0x8013EC98 ; Spanish
	.dw		 0x8013ECA0 ; Italian
	.dw		 0x8013ECA8 ; Swedish
	.dw		 Exe_LanguageList_LoadingTex_Russian ; Russian
	.dw		 0x00000000 ; TODO Japanese
	
Exe_LanguageList_Text_Russian:
	.ascii   "text.rus"
	.fill	 4
	
Exe_LanguageList_Text_PtrMap:
	.dw		 0x80056DA4 ; English
	.dw		 0x80056DB0 ; German
	.dw		 0x80056DBC ; French
	.dw		 0x80056DC8 ; Spanish
	.dw		 0x80056DD4 ; Italian
	.dw		 0x80056DE0 ; Swedish
	.dw		 Exe_LanguageList_Text_Russian ; Russian
	.dw		 0x00000000 ; TODO Japanese
	
Exe_LanguageList_Russian_TinyFont:
	.ascii   "%srtny.pfn"
	.fill	 2
Exe_LanguageList_Russian_TitleFont:
	.ascii   "%srtitl.pfn"
	.fill	 1
Exe_LanguageList_Russian_IGFont:
	.ascii   "%srfnt.pfn"
	.fill	 2

; FeTools_Init - load text files for additional languages
Exe_LanguageList_LoadTinyFont:
	addiu	 $sp, $sp, -0x4
	sw		 $t0, 0x0($sp)
	lui		 $t0, 0x8011
	lbu		 $t0, 0x5BF8($t0) ; language ID
	lui		 $a1, 0x8001 ; orig
	slti 	 $t0, $t0, 0x6 ; t0 < 6
	bne		 $t0, zero, @@Exe_LanguageList_LoadTinyFont_Default
	addiu	 $a1, $a1, 0x141C ; orig
;
	lui		 $a1, hi(Exe_LanguageList_Russian_TinyFont)
	addiu	 $a1, $a1, lo(Exe_LanguageList_Russian_TinyFont)
@@Exe_LanguageList_LoadTinyFont_Default:
	lw		 $t0, 0x0($sp)
	j		 0x80026BE8
	addiu	 $sp, $sp, 0x4
	
Exe_LanguageList_LoadTitleFont:
	addiu	 $sp, $sp, -0x4
	sw		 $t0, 0x0($sp)
	lui		 $t0, 0x8011
	lbu		 $t0, 0x5BF8($t0) ; language ID
	lui		 $a1, 0x8001 ; orig
	slti 	 $t0, $t0, 0x6 ; t0 < 6
	bne		 $t0, zero, @@Exe_LanguageList_LoadTitleFont_Default
	addiu	 $a1, $a1, 0x1434 ; orig
;
	lui		 $a1, hi(Exe_LanguageList_Russian_TitleFont)
	addiu	 $a1, $a1, lo(Exe_LanguageList_Russian_TitleFont)
@@Exe_LanguageList_LoadTitleFont_Default:
	lw		 $t0, 0x0($sp)
	j		 0x80026C60
	addiu	 $sp, $sp, 0x4
	
; TODO should be redone in order to support language 0x7
Exe_LanguageList_LoadIGFont:
	lui		 $s1, 0x8011
	lbu		 $s1, 0x5BF8($s1) ; language ID
	nop
	slti 	 $s1, $s1, 0x6 ; s1 < 6
	bne		 $s1, zero, @@Exe_LanguageList_LoadIGFont_Default
	addiu	 $a1, $a1, 0x62EC ; orig
;
	lui		 $a1, hi(Exe_LanguageList_Russian_IGFont)
	addiu	 $a1, $a1, lo(Exe_LanguageList_Russian_IGFont)
@@Exe_LanguageList_LoadIGFont_Default:
	j		 0x800936B8
	nop
	
; A quick fix for an RU font file
Exe_LanguageList_Russian_OppSplitTimerFix:
	lui		 $t4, 0x8011
	lbu		 $t4, 0x4584($t4) ; language ID (in-game var)
	li		 $t5, 0x6
	bne		 $t4, $t5, @@Exe_LanguageList_Russian_OppSplitTimerFix_Default
	nop
	addiu	 $v1, $v1, 0xFFFC ; 0xFFFD later
@@Exe_LanguageList_Russian_OppSplitTimerFix_Default:
	j		 0x800D5478
	addiu	 $v1, $v1, 0x1 	  ; delay slot
	
; A quick fix for an RU font file
Exe_LanguageList_Russian_TrophyRoom_TextBoxFix:
	lui		 $a1, 0x8011
	lbu		 $a1, 0x5BF8($a1) ; language ID
	li		 $a2, 0x6
	bne		 $a1, $a2, @@Exe_LanguageList_Russian_TrophyRoom_TextBoxFix_Default
	nop
	li		 $v0, 0x16A ; field width
@@Exe_LanguageList_Russian_TrophyRoom_TextBoxFix_Default:
	j		 0x80041838
	sh		 $v0, 0x24($sp) ; orig, delay slot
	
; Front_EnableLocalSpeech - apply default police speech rules, when language slot 0x6 is active.
Exe_LanguageList_LocalSpeechLimitUI:
	lbu		 $v1, 0x2B($sp)  ; orig
	lbu		 $v0, 0x340($s0) ; orig, language ID
	nop
	slti	 $s0, $v0, 0x6
	bne		 $s0, zero, @@Exe_LanguageList_LocalSpeechLimitUI_Skip
	nop
	clear	 $v0			 ; default language value
@@Exe_LanguageList_LocalSpeechLimitUI_Skip:
	j		 0x8002A774
	nop
	
Exe_LanguageList_LocalSpeechLimit:
	slti	 $v0, $s2, 0x6
	bne		 $v0, zero, @@Exe_LanguageList_LocalSpeechLimit_Skip
	nop
	sw		 zero, 0x0($s0)  ; default language value
@@Exe_LanguageList_LocalSpeechLimit_Skip:
	j		 0x8002AA50
	addiu	 $s0, $s0, 0x4
	
Exe_TournPursuit_DisableRoadblockRequestFromAI_Pre:
	sw		 $ra, 0x14($sp) ; orig
	j		 0x80063A6C
	li		 $t7, 0x98 		; random indication value
	
Exe_TournPursuit_DisableRoadblockRequestFromAI:
	lui		 $t5, 0x8011
	lbu      $t5, 0x58DA($t5) ; frontEnd.opponentUpgrades
	li		 $t6, 0x2
	bne		 $t5, $t6, @Exe_TournPursuit_DisableRoadblockRequestFromAI_Default
	nop
;
	li		 $t6, 0x98 ; random indication value
	bne		 $t7, $t6, @Exe_TournPursuit_DisableRoadblockRequestFromAI_Skip
	clear	 $v0 	   ; do not spawn roadblock by default here
@Exe_TournPursuit_DisableRoadblockRequestFromAI_Default:
	jal		 0x80061BF0
	move	 $a0, $s1 ; orig
@Exe_TournPursuit_DisableRoadblockRequestFromAI_Skip:
	j		 0x800632F4
	nop
	
Exe_LanguageList_Russian_TournCongrats_TextBoxFix:
	lui		 $a1, 0x8011
	lbu		 $a1, 0x5BF8($a1) ; language ID
	li		 $a2, 0x6
	bne		 $a1, $a2, @@Exe_LanguageList_Russian_TournCongrats_TextBoxFix_Default
	nop
;
	lui		 $a1, hi(Tournaments_CurrentTier)
	lbu		 $a1, lo(Tournaments_CurrentTier)($a1) ; current tourn tier
	li		 $a2, 0x1
	bne		 $a1, $a2, @@Exe_LanguageList_Russian_TournCongrats_TextBoxFix_Default
	nop
	li		 $v0, 0x158 ; field width
@@Exe_LanguageList_Russian_TournCongrats_TextBoxFix_Default:
	j		 0x80049400
	sh		 $v0, 0x1C($sp) ; orig, delay slot
	
.align 4

; NFS3 Hometown cop location callouts
Exe_Track01_CopLocations:
; frm (Farm)
	.dw		 0x8013E1C0 ; sound name addr
	.dh		 0			; first track slice
	.dh		 130      	; last track slice
; wtun (Wood Tunnel)
	.dw		 Exe_CopLocations_WoodTunnel
	.dh		 169
	.dh		 224
; htou (Highway to Overpass)
	.dw		 0x8013E238
	.dh		 265
	.dh		 382
; crou (Country Road Overpass) - double overpass before the Hometown
	.dw		 Exe_CopLocations_CountryRoadOverpass
	.dh		 408
	.dh		 421
; vill (Village) - Hometown is not a village but I don't have a better callout sound
	.dw		 0x8013E288
	.dh		 497
	.dh		 575
; wfal (Waterfall) - watermill and bridge after the Hometown
	.dw		 Exe_CopLocations_Waterfall
	.dh		 601
	.dh		 611
; arch (Stone Arches) - interstate brickwall arches
	.dw		 0x8013E2A8
	.dh		 664
	.dh		 707
; over (Overpass) - single overpass before farms
	.dw		 0x8013E220
	.dh		 810
	.dh		 818
; farm (Farm House)
	.dw		 0x8013E2B8
	.dh		 900
	.dh		 942
; Group end, must be empty
	.dw		 0x0
	.dh		 0 
	.dh		 0
	
.align 4

Exe_CopLocations_WoodTunnel:
	.asciiz "wtun"
Exe_CopLocations_Waterfall:
	.asciiz "wfal"
Exe_CopLocations_CountryRoadOverpass:
	.asciiz "crou"
Exe_CopLocations_CampGround:
	.asciiz "camp"
	
.align 4
	
.endarea
; -----

; -----
; HighExecute_AIHigh_Human - set a special flag so that the barrier detection check is active only from this place. By default, the AI does not fully account for the visibility of barriers from the player's perspective, which can result in a barrier appearing directly in the player's face (bumper).
.org 0x80063A64
	j		 Exe_TournPursuit_DisableRoadblockRequestFromAI_Pre
	sw		 $s0, 0x10($sp) ; orig
; HandleCops_AIHigh_Player
.org 0x800632EC
	j		 Exe_TournPursuit_DisableRoadblockRequestFromAI
	nop
	
;

; AIHigh_Player::CheckForNewLevel - force a 2 lap Hot Pursuit attributes for any lap count, except 4.
.org 0x80062AEC
	li		 $v0, 0x4 ; laps
	beq		 $v1, $v0, 0x80062B04
.org 0x80062C58
	li		 $v0, 0x4 ; laps
	beq		 $v1, $v0, 0x80062C70
; AIHigh_Player::AIHigh_Player
.org 0x800630E4
	xori	 $v0, $v0, 0x4
	sltiu	 $a0, $v0, 0x1
.org 0x8006326C
	li		 $v0, 0x4 ; laps
	beq		 $v1, $v0, 0x80063284
; Unk
.org 0x8006370C
	li		 $v0, 0x4 ; laps
	beq		 $v1, $v0, 0x80063724
; Unk
.org 0x80065508
	li		 $v0, 0x4 ; laps
	beq		 $v1, $v0, 0x80065520
; AIHigh_Player::HandlePullOver
.org 0x80063970
	clear	 $v0 ; like Lap 2
;
; Hud_DrawStats - fix the UI window spacing issue when 1-lap Hot Pursuit is active
; $v1 - UI window height, depends on the lap count
.org 0x800DACAC
	lhu   	 $v1, 0x58($sp)
	subu  	 $s0, $v0, $s0 ; text Y
	addu  	 $v0, $s0, $v1 ; text Y + UI height
	subiu	 $s8, $v0, 0x24 ; title text Y + UI window height - 36
	.fill 	 24
; -----

; -----
; HudPmx_InitTextures - load font.pfn
.org 0x800936B0
	j		 Exe_LanguageList_LoadIGFont
	lui		 $a1, 0x8005 ; orig
; -----

; -----
; Nfs2_GameModuleStartUp
; $a0 will be rewritten later, and the opponentUpgrades always gets a reset in a various menu entrances
@GameModuleStartUp_SkipSpeechMem	equ  0x800A4DE8
.org 0x800A4DA8
	lui		 $v0, 0x8011 ; same
	lbu      $a0, 0x58DA($v0) ; frontEnd.opponentUpgrades
	lw       $v1, 0x44A4($v0) ; GameSetup_gData.raceType
	li       $v0, 0x2 ; opponentUpgrades == 2
	beq      $a0, $v0, @GameModuleStartUp_LoadSpeechMem 
	li       $v0, 0x1 ; raceType == 1, delay slot
	beq      $v1, $v0, @GameModuleStartUp_LoadSpeechMem 
	nop
	j		 @GameModuleStartUp_SkipSpeechMem
	nop
@GameModuleStartUp_LoadSpeechMem: ; continue
; -----

; -----
; NFS4_LoadingIcon - load "Loading" textures for all languages up to 0x7.
.org 0x800A516C
	slti	 $v0, $a1, 0x8
; Main - replace ID -1 to 0
.org 0x800A5304
	li		 $v0, 0x0
; -----

; -----
; Stats_ExtrapolateOpponentTimes - remove the forced successful finish status for AI opponents if they are caught in TournPursuit.
.org 0x800B97EC
	j		 Exe_ForceDNFForOpponents
	li		 $s4, 0x3 ; Arrest finish type
	nop
; -----

; -----
; AICop_CleanUp - reset Cops value after race event
; 0x801144B8 = GameSetup.Cops
.org 0x800672DC
	sw		 zero, 0x44B8($v0)
	nop
	nop
; -----

; -----
; 0x80114584 - GameSetup_gData.UserSetting.Language - current gameplay language
; Draw_MenuItemLeftRightChoice - disable the restriction on displaying the left/right arrows in the pause menu if any language other than the default is selected. I don't know why this was done, since they work without any issues.
.org 0x800A83A8
	nop
; Draw_MenuItemLeftRightSlider
.org 0x800A8780
	nop
; -----

; -----
; DrawC_ShowroomPrims - swap the showroom stage colors when TournPursuit is active
.org 0x800C5B94
	j		 @TournPursuit_HPShowroomColor
	move	 $t3, $s3 ; orig
.org 0x800C5C48
	nop		 ; clear the old showroom color table address
; -----

; -----
; A quick fix of the position of the Race Leader time diff, for an RU font file
.org 0x800D5470
	j		 Exe_LanguageList_Russian_OppSplitTimerFix
	sh		 $a0, 0x52($s6) ; orig
; -----

; -----
; Hud_RenderHudView - display the ticket/arrest UI windows outside of Hot Pursuit gamemode
.org 0x800D8F4C
	.fill 12
; RaceStatistics - display the ticket/arrest information when cops is loaded into gameplay outside of Hot Pursuit.
@RaceStatistics_CopsVar				equ	 0x44B8($t1)
.org 0x800DAC40
	lbu		 $v0, @RaceStatistics_CopsVar
	nop
	beq		 $v0, zero, 0x800DAC60
.org 0x800DAD58
	lbu		 $v0, @RaceStatistics_CopsVar
	nop
	beq		 $v0, zero, 0x800DAD94
.org 0x800DB128
	lbu		 $v0, @RaceStatistics_CopsVar
	li		 $t1, 0x1 ; orig
	beq		 $v0, zero, 0x800DB278
; -----

; -----
; Loading_LanguageNames - new address map for the "Loading" textures
.org 0x800DBD68
	lui		 $v0, hi(Exe_LanguageList_LoadingTex_PtrMap)
	addiu	 $v0, $v0, lo(Exe_LanguageList_LoadingTex_PtrMap)
; -----

; -----
; TextSys_LoadWordsGeneric 
; Allow to load the text file for language ID 0x7.
.org 0x800B9E34
	slti	 $v0, $s0, 0x8
; New address map for the language text file map.
.org 0x800B9E64
	lui		 $v1, hi(Exe_LanguageList_Text_PtrMap)
	addiu	 $v1, $v1, lo(Exe_LanguageList_Text_PtrMap)
; Clear the old address map
.org 0x8011F3F8
	.fill	 24
; Loading_LanguageNames - Clear the old address map of "Loading" textures
.org 0x80121FF0
	.fill	 24
; -----

; -----
; Hud_ParseTime - race time format symbols for each language ID
; TODO should be improved in case of using language ID 0x7
.org 0x8013EB8A
	.ascii   ":"
.org 0x8013EB92
	.ascii   "."
; Same for Hud_BuildTimeSprites
; TODO should be improved in case of using language ID 0x7
.org 0x8013EBC2
	.ascii   ":"
.org 0x8013EBCA
	.ascii   "."

; Load values for the language ID 0x6
.org 0x800D3B10
	lwl		 $t1, 0x7($t3)
	lwr		 $t1, 0x4($t3)
.org 0x800D3B20
	swl		 $t1, 0x17($sp)
	swr		 $t1, 0x14($sp)
.org 0x800D3B38
	lwl		 $t1, 0x7($t3)
	lwr		 $t1, 0x4($t3)
.org 0x800D3B48
	swl		 $t1, 0x1F($sp)
	swr		 $t1, 0x1C($sp)
; -----

; -----
; Camera_Init
; Clear the data on old Camera_gFlags + gDriverCam (0x80110944) addresses
.org 0x80110814
	.fill	 640 ; 304 + 336
.org 0x800845B4
	lui		 $a0, hi(Exe_HoodCam_gFlags)
	addiu	 $a0, $a0, lo(Exe_HoodCam_gFlags)
;

.org 0x80110814
.area 640,0

; Address map for a switch in Camera_Update func
Exe_HoodCam_UpdSwitchTbl:
	.dw		 0x80084134 ; Bumper cam
	.dw		 0x80084134
	.dw		 0x80084144
	.dw		 0x80084158
	.dw		 0x8008416C
	.dw		 0x80084180
	.dw		 0x80084194
	.dw		 0x800841A8
	.dw		 0x8008420C
	.dw		 0x8008420C
	.dw		 0x800841BC
	.dw		 0x800841CC
	.dw		 0x800841DC
	.dw		 0x800841EC
	.dw		 0x800841FC
	.dw		 0x8008420C
	.dw		 0x8008421C
	.dw		 0x8008422C
	.dw		 0x8008422C
	.dw		 0x80084134 ; Hood cam
	
	.align	 4
	
; Rewrite the camera array from 4 integers to 4 shorts + 1 new camera
; Also load the specific hood camera coords for each car, like the hidden interior camera
Exe_HoodCam_ApplyHoodCamCoords:
; t5 = car obj, t6 = car ID
; save new camera IDs as words to take less space here
	lw		 $ra, 0xAC($sp) ; orig
	lui		 $t4, 0x8011
	addiu	 $t4, $t4, 0x491C
	li		 $t5, 0x3 ; tail cam
	sh		 $t5, 0x2($t4)
	lui		 $t5, 0x7 ; higher heil cam (HP only)
	ori		 $t5, $t5, 0x6 ; heli cam
	sw		 $t5, 0x4($t4)
	ori		 $t5, $zero, 0x13 ; hood cam
	sw		 $t5, 0x8($t4)
	sw		 $zero, 0xC($t4) ; paddings

	lui		 $t5, 0x8011
	lw		 $t5, 0x0D0C($t5) ; get a human car obj
	nop
	lw		 $t5, 0x288($t5)
	nop
	lw		 $t6, 0x0($t5)
	nop
	slti	 $t7, $t6, CSlots_Count_Total
	beqz	 $t7, @Exe_HoodCam_ApplyHoodCamCoords_Skip
	nop
;
	sll		 $t8, $t6, 0x1
	addu	 $t8, $t8, $t6
	sll		 $t8, $t8, 0x2
	lui		 $t9, hi(Exe_CSlots_HoodCam)
	addiu	 $t9, $t9, lo(Exe_CSlots_HoodCam)
	addu	 $t9, $t9, $t8
	lw		 $t0, 0x0($t9)
	lw		 $t1, 0x4($t9)
	lw		 $t2, 0x8($t9)
	lui		 $t3, hi(Exe_HoodCam_gFlags)
	addiu	 $t3, $t3, lo(Exe_HoodCam_gFlags)
	sw		 $t0, 0x130($t3)
	sw		 $t1, 0x134($t3)
	sw		 $t2, 0x138($t3)
@Exe_HoodCam_ApplyHoodCamCoords_Skip:
	j		 0x800845F8
	nop

;

; Check how much cameras is available during Hot Pursuit + player is in cop car
Exe_HoodCam_HPCameras:
; a0 = camera increment ID, a1 = car info obj, s0 = Camera_gInfo
	lui		 $t2, 0x8011
	lw		 $t2, 0x44B0($t2) ; commMode, single-player only
	nop
	li		 $t3, 0x1
	li		 $t4, 0x5
	bne		 $t2, $t3, @Exe_HoodCam_WrapHPLimit
	nop
	li		 $t4, 0x4
@Exe_HoodCam_WrapHPLimit:
	slt		 $t0, $a0, $t4
	bnez	 $t0, @Exe_HoodCam_SkipHPWrap
	nop
	li		 $a0, 0x0
@Exe_HoodCam_SkipHPWrap:
	sh		 $a0, 0x72($s0)
	sll		 $v1, $a0, 0x1
	addu	 $v0, $a1, $v1
	lhu		 $v0, 0x478($v0)
	j		 0x80086400
	nop
	
;
	
; Camera limit check for non-HP game modes
Exe_HoodCam_HoodLimitCheck:
	li		 $t0, 0x3
	bne		 $a0, $t0, @Exe_HoodCam_HoodLimitCheck_GetAddr
	lui		 $t1, 0x8011
	lw		 $t1, 0x44B0($t1) ; commMode, single-player only
	li		 $t2, 0x1
	beq		 $t1, $t2, @Exe_HoodCam_HoodLimitCheck_GetAddr
	nop
	li		 $a0, 0x4
@Exe_HoodCam_HoodLimitCheck_GetAddr:
	sll		 $v1, $a0, 0x1
	lui		 $v0, 0x8011
	addiu	 $v0, $v0, 0x491C ; carInfo[0].Camera[0]
	addu	 $v0, $v0, $v1
	lhu		 $v0, 0x0($v0)
	j		 0x80086488
	nop

;

; Adjust the look back camera mode of a hood slot, for a better and more correct view
Exe_HoodCam_LookBackAdjust:
	lh		 $v0, 0x70($s0)
	nop
	li		 $v1, 0x13
	bne		 $v0, $v1, @Exe_HoodCam_LookBackAdjust_Skip
	nop
	lw		 $v0, 0x14($sp) ; arm.Y
	nop
	addiu	 $v0, $v0, Exe_HoodCam_LookBack_CorrectionY
	sw		 $v0, 0x14($sp)
	lw		 $v0, 0x18($sp) ; arm.Z
	nop
	addiu	 $v0, $v0, Exe_HoodCam_LookBack_CorrectionZ
	sw		 $v0, 0x18($sp)
@Exe_HoodCam_LookBackAdjust_Skip:
	lw		 $v0, 0x18($sp)
	nop
	negu	 $v0, $v0 ; orig
	sw		 $v0, 0x18($sp)
	j		 0x800816D0
	nop
	
;
	
; Do not apply the "look for other cars" behavior when looking back with hood cam
Exe_HoodCam_OppLookBehind_ModeCheck:
; v1 = Camera_gInfo, v0 = camera mode
	lui		 $v0, 0x8011
	addiu	 $v0, $v0, 0x0570
	sll		 $v1, $a0, 4
	addu	 $v1, $v1, $a0
	sll		 $v1, $v1, 4
	addu	 $v1, $v1, $v0
	lhu		 $v0, 0x70($v1)
	nop
	li		 $v1, 0x13
	beq		 $v0, $v1, @Exe_HoodCam_OppLookBehind_SkipEarly
	nop
	addiu	 $sp, $sp, -0x60 ; orig
	sw		 $s8, 0x58($sp) ; orig
	j		 0x80085660
	nop
@Exe_HoodCam_OppLookBehind_SkipEarly:
	jr		 $ra
	nop
	
;

Exe_HoodCam_EngineSound:
	bnez	 $v0, @Exe_HoodCam_EngineSound_ApplyBumperRules
	nop
	li		 $t0, 0x13 ; hood cam slot
	bne		 $v1, $t0, @Exe_HoodCam_EngineSound_Skip
	nop
@Exe_HoodCam_EngineSound_ApplyBumperRules:
	j		 0x80079708
	move	 $s5, $zero
@Exe_HoodCam_EngineSound_Skip:
	j		 0x800796EC
	nop

.endarea

;

; Camera_Update
; Include the new camera slot
.org 0x8008410C
	sltiu	 $v0, $v1, 0x14
; Clear the data on old address of the switch pointers
.org 0x80056078
	.fill	 80
.org 0x80083FD0
	lui		 $v0, hi(Exe_HoodCam_gFlags)
	addiu	 $v0, $v0, lo(Exe_HoodCam_gFlags)
.org 0x80084114
	lui		 $v0, hi(Exe_HoodCam_UpdSwitchTbl)
	addiu	 $v0, $v0, lo(Exe_HoodCam_UpdSwitchTbl)
; Camera_Init
.org 0x800845F0
	j		 Exe_HoodCam_ApplyHoodCamCoords
	lw		 $s4, 0xA8($sp) ; orig
;
; Camera_SetMode
.org 0x80086150
	lui		 $v0, hi(Exe_HoodCam_gFlags)
	addiu	 $v0, $v0, lo(Exe_HoodCam_gFlags)
;
; Camera_NextMode
; Note: 0x800860F0 and 0x800864AC already have a slti condition which allows one new slot to work, for some reason.
.org 0x80086508
	lui		 $v0, hi(Exe_HoodCam_gFlags)
	addiu	 $v0, $v0, lo(Exe_HoodCam_gFlags)
.org 0x80086420
	lhu		 $v0, 0x72($a1)
	nop
	addiu	 $v0, $v0, 1
	sh		 $v0, 0x72($a1)
	andi	 $a0, $v0, 3
	j		 Exe_HoodCam_HoodLimitCheck
	.fill	 40
.org 0x800863EC
	j		 Exe_HoodCam_HPCameras
	nop
.org 0x800865D0
	j		 Exe_CameraNextMode_HoodCamInCarCheck
	nop
	
; Camera_UpdateBumperCam
.org 0x800816c0
	j		 Exe_HoodCam_LookBackAdjust
	nop
	
; Camera_OpponentLookBehind
.org 0x80085658
	j		 Exe_HoodCam_OppLookBehind_ModeCheck
	nop
	
; Camera_UpdateBumperCam
.org 0x80081600
	lui		 $v1, hi(Exe_HoodCam_gFlags)
.org 0x80081610
	addiu	 $v1, $v1, lo(Exe_HoodCam_gFlags)
; Camera_UpdateTailCam
.org 0x800817E4
	lui		 $a0, hi(Exe_HoodCam_gFlags)
.org 0x800817F8
	addiu	 $a0, $a0, lo(Exe_HoodCam_gFlags)
; Camera_UpdateHeliCam
.org 0x80081E2C
	lui		 $a0, hi(Exe_HoodCam_gFlags)
.org 0x80081E40
	addiu	 $a0, $a0, lo(Exe_HoodCam_gFlags)
; Camera_UpdateSimpleCam
.org 0x8008151C
	lui		 $v1, hi(Exe_HoodCam_gFlags)
	addiu	 $v1, $v1, lo(Exe_HoodCam_gFlags)
; Camera_UpdateBlimpCam
.org 0x80082DC0
	lui		 $v1, hi(Exe_HoodCam_gFlags)
.org 0x80082DCC
	addiu	 $v1, $v1, lo(Exe_HoodCam_gFlags)
	
; R3DCar_Visibilty - set the light-mode car render for our hood cam
.org 0x800B04AC
	j		 Exe_R3DCar_HoodCamRenderMode
;	nop here
; R3DCar_InsertCarFacetII - skip unique render properties for the detail config 0x3.
.org 0x800B3290
	j		 0x800B32B8
	nop
	
; AudioCmn_SoundCar
.org 0x800796E4
	j		 Exe_HoodCam_EngineSound
	nop
	
;

; Enable some ObjectInfo table values, config 0x3 used for the hood camera
.org 0x801178E5
	.db		 0x1 ; part 0x0C (12), rear badges and texture elements
.org 0x80117945
	.db		 0x1 ; part 0x1C (28), headlight housing
.org 0x80117957
	.db		 0x1 ; part 0x1F (31), car logos
; -----

; -----
; InGame_ResetPSXController
.org 0x800DD198
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x800DD3B4
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x800DD458
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x800DD4B0
	lui		 $v0, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v0, $v0, lo(Front_ControllerLayouts_UIMappings)
	
; PauseMenuDefs - new address for SelectListPauseControllerConfig
.org 0x8009EBC8
	lui		 $a1, hi(SelectListPauseControllerConfig)
	addiu	 $a1, $a1, lo(SelectListPauseControllerConfig)
; -----

; -----
; nfs2eacinit - set the maximum limit of the game data files on CD.
.org 0x800DD090
	li		 $a1, CDInit_FileCount_CDSize ; orig: 0x2C6, 712
.if patch_NFS_EXE_trackExtras
.org 0x800DD090
	li		 $a1, CDInit_FileCount_Full
.endif
; -----

; -----
; Exclusive music track playback for track slot 01
; !!! Should be improved to support more than 1 location
; Nfs2_GameModuleStartUp
.org 0x800A4EA8
	jal   	 Exe_NFS3MusicLogic
; -----

; -----
; Weather_InitStateControls - read the track file snow state rather than force it in the game code. 
; Note: Kindiak Park's snow now must be manually set in the track .bin file.
@Exe_SnowWeatherFix_SpecType			equ  0x8012458C
.org 0x800E3018
	lui		 $v1, hi(@Exe_SnowWeatherFix_SpecType)
	lw		 $v0, lo(@Exe_SnowWeatherFix_SpecType)($v1)
	nop
	bnez	 $v0, 0x800E3040 ; orig rain path
;
; AudioCmn_SoundCar - disable rain ambient sound when the snow mode is active
.org 0x80079970
	lw		 $v0, 0x1690($gp) ; Weather_gType
	li		 $a0, 0x1A
	and		 $v1, $v1, $v0
	beqz	 $v1, 0x800799A4 ; no weather or snow
	move	 $a1, $zero
	beqz	 $s0, 0x800799A4 ; orig - no particles
; -----

; -----
; Sim_CleanUp - force reset the traffic and cop car counts after the race end. Prevents a rare track geometry corruption bug.
.org 0x800B74AC
	sw		 zero, 0x2C0($gp) ; gNumTrafficCars, 0x8013DAFC
.org 0x800B74B8
	sw		 zero, 0x2C4($gp) ; gNumCopCars, 0x8013DB00
; -----

; -----
; Hud_BuildNumbers - hide the best lap record widget when the track has no record (0, -1), regardless of the "Lap Time" menu option.
; a1 = DashHUD_gInfo.record
.org 0x800D5CA0
	blez	 $a1, 0x800D5E38
; -----