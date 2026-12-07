; -----
; Force the English showcase voiceover localization to play in the menu. By removing the other voiceover audio files, you can free up 50 MB of space on the game image. The NTSC USA version doesn't have a language selection option anyway.
.org 0x80016264
	move	 $a3, $v0
; Remove the address from the filenames of the showcase voiceover lang files
.org 0x800519BC
	.fill	 20
	
; Reuse the leftover space of the showcase locale file names
; 0x8001013C - 0x80010164
.org 0x8001013C
.area 40,0

Front_LanguageFixes_UserNameRows:
	swr		 $t0, 0x18($sp) ; orig
	lwl		 $t2, 0xF ($t1) ; lang ID 6
	lwr		 $t2, 0xC ($t1) ; lang ID 7
	nop
	swl		 $t2, 0x1F($sp) ; lang ID 6
	j		 0x80020784
	swr		 $t2, 0x1C($sp) ; lang ID 7

.endarea
; -----

; -----
; TransitionOn_UserNameMenuItem - the number of lines for symbols on the player name input screen, depending on the current language. A default value is added for the language with ID 6.
.org 0x80010A04
	.dh		 0x07
.org 0x8002077C
	j		 Front_LanguageFixes_UserNameRows
	swl		 $t0, 0x1B($sp) ; orig
; -----

; -----
; RunDemoVideo - check to see if an empty video clip plays when switching languages.
.org 0x8001411C
	j		 Exe_LanguageToggle_RunDummyDemoSignalCheck
.org 0x8001426C
	j		 Exe_LanguageToggle_ForceDummyDemoMovie
	lui		 $a0, hi(Exe_LanguageToggle_DummyBool)
; -----

; -----
; Play the DEMOAV1.XA demo clip, which for some unknown reason never played in the NTSC version of the game. After the Debug game build, the code for selecting the clip ID was changed, and as a result ID 1 was never ever able to be selected.
; To get some free space for the fix, the additional music volume updater (AudioMus_Volume) was removed. This same function already triggers when the music changes at address 0x80014384.
@Ptr_CurrentDemoID     			equ  0x19A4($s4)
.org 0x800519A4
	.db 1
.org 0x80014370
;	lw       $v1, @Ptr_CurrentDemoID
	li       $v0, 0x4
	addiu    $v1, $v1, 0x1
	bne      $v1, $v0, @@SkipDemoMovieIDReset
	nop
	li       $v1, 0x1
@@SkipDemoMovieIDReset:
	jal      Func_UpdateMusic
	sw       $v1, @Ptr_CurrentDemoID
; Reset the dummy for the empty demo video, after changing the language
	lui		 $a0, hi(Exe_LanguageToggle_DummyBool)
	sb		 zero, lo(Exe_LanguageToggle_DummyBool)($a0)
	nop
	nop
	nop
	nop
; -----

; -----
.org 0x800174B8
	j		 Exe_CarSelect_GarageSpaceIndicator_GetOwnedCars
	sra		 $v0, $v0, 0x10 ; delay slot
; DrawOverlay_tScreenCarSelect
.org 0x8003B840
	j		 Exe_CarSelect_GarageSpaceIndicator
	nop
; -----

; -----
; RunDemoVideo
.org 0x800154FC
	j		 Exe_LanguageToggle_CheckForDummyDemoSignal
	subu	 $v0, $t0, $t1 ; orig
; ProcessInput_Menu::Player
; 0x8002588C
.org 0x80025648
	j		 Exe_LanguageToggle_BackupMenuAction
	nop
; -----

; -----
; Front_EnableLocalSpeech - disable language ID check for the "British" police voice style, it is initially set to ID 0x6.
.org 0x8002A768
	j		 Exe_LanguageList_LocalSpeechLimitUI
	nop
.org 0x8002AA48
	j		 Exe_LanguageList_LocalSpeechLimit
	sw		 $s2, 0x0($s0) ; orig
; -----

; -----
; FeTools_Init
; load tiny.pfn font
.org 0x80026BE0
	j		 Exe_LanguageList_LoadTinyFont
	addiu	 $s0, $s0, 0x7720 ; orig
; Remove the original tiny.pfn address ptr
.org 0x80026BF0
	nop
; load title.pfn font
.org 0x80026C58
	j		 Exe_LanguageList_LoadTitleFont
	addiu	 $a0, $sp, 0x10 ; orig
; Remove the original title.pfn address ptr
.org 0x80026C68
	nop
; Force a reload of the text file for the current language.
.org 0x80026BD8
	j		 Exe_LanguageToggle_ForceTextReload
	nop
; -----

; -----
; Read the lap counter from the position indicator.
; upd: I don't remember what it does or why I wrote the description like that but let's not touch it. TournPursuit maybe Idk
.org 0x80027F28
	lbu		 $v0, 0x32A($v1) ; 0x80115BE2
; -----

; -----
; Front_InitCopCars - allow to load the police outside of Hot Pursuit mode
.org 0x80028EB0
	j		 Front_InitCopCars_LoadModeBypass
	nop
; -----

; -----
; Bypassing the verification check for the "cheat_FinishedTournament" cheat. In the original game, it is enabled only after completing the last main tournament.
; old: (beqz    $v0, loc_80028900)
.org 0x800288C0
	beqz    $v0, 0x800288C4

; DrawForeground_ScreenCarSelect - replace the check for "cheat_FinishedTournament" with a check for the current tournament track instead: this ensures that the player must complete the tournament in the selected opponentUpgrades mode.
.org 0x8003CBB8 ; a0 = 0x801158B8
	lb		 $v0, 0x4E4($a0) ; tournamentManager.currentTrack
	nop
	bne		 $v0, zero, 0x8003CBE0
; -----

; -----
; Reset the value of OpponentUpgrades when entering various menus. This replaces PinkSlipsIndex, which will be overwritten in various menus anyway and is not used outside of its own mode.
@MenuExtended_ForceOpponentUpgrades_v1  equ  0x22($v0)
@MenuExtended_ForceOpponentUpgrades_v2  equ  0x22($a0)
; MenuExtended_SetSpecialEvent
.org 0x8002C2C0
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v1
; MenuExtended_SetTestDrive
.org 0x8002C20C
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v1
; MenuExtended_SetSingleRace
.org 0X8002C230
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v1
; MenuExtended_SetHotPursuit
.org 0x8002D3E0
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v1
; MenuExtended_SetTournament - necessary to properly reset the opponents settings
.org 0x8002C274
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v1
; MenuExtended_SetPinkSlips - every time you select a menu option from this point on, the original value of PinkSlipsIndex will be overwritten with 0
.org 0x8002DEB8
	sb		 $zero, @MenuExtended_ForceOpponentUpgrades_v2
; MenuExtended_GoToTwoPlayerSingleRace
.org 0x8002C330
	j		 Exe_MenuExtended_ForceOpponentUpgrades_2PSP
	lui		 $a0, 0x8011 ; delay slot, orig
; -----

; -----
; GlobalMenuDefs - fix the missing icon when selecting Buy a Car in SIngle Race > Duel mode. It still doesn't match the icon that should be there (as in other menus), since loading a different value causes an game crash.
.org 0x8002F818
	li		$v0, 0x20
; -----

; -----
; Increase your race reward while TournPursuit is active. Continued in NFS.EXE
.org 0x80032D9C
	j		Exe_TournPursuit_HPMoneyBonus
;	nop
; -----

; -----
; SwapBackground_ScreenMain
.org 0x800371B0
	lui      $s1, 0x8421
	ori      $s1, $s1, 0x0842
.org 0x800371E8
	sll      $v1, $a0, 0x5
.org 0x800371F0
	nop
; PreLoad_ScreenMain
.org 0x800389DC
	lui      $s0, 0x8421
	ori      $s0, $s0, 0x0842
.org 0x800389FC
	sll      $v1, $a0, 0x5
.org 0x80038A04
	nop
; DrawBackground_ScreenMain
.org 0x8003842C
	.fill    20
.org 0x80038444
	li       $v0, 0x0
; InitDynamicImages_ScreenMain
.org 0x800378A8
	nop
.org 0x800378B0
	.fill    12
.org 0x800378C0
	li       $v0, 0x0
; TintColors[0]
.org 0x80051F48
	.dw 0x00484848 ; basic gray color
@TintColors_FreeSpacePtr   	equ  0x80051F4C
; -----

; -----
; DrawOverlay_tScreenCarSelect
; Fix the traffic car label overflow value with new car slots
; One player screens
.org 0x8003B1B8
	j		 Exe_TrafficCars_LabelFix
	nop
.org 0x8003B1C4
	nop
; Car Dealer screens
.org 0x8003B244
	j		 Exe_TrafficCars_CarDealer_LabelFix
	nop
; -----

; -----
; Movie_Play - delete the unused FntFlush.
.org 0x8004D300
	.fill	 16
; -----

; -----
; Remove the instructions for resetting the language setting.
.org 0x800278EC
	nop
.org 0x800279BC
	.fill	 8
.org 0x80035534
;	lui		 $v0, 0x8011
	lui		 $t0, hi(Exe_LanguageToggle_OldValue)
	j		 @Front_UpdateLanguageOldValue_FromMemCard
	nop
@Func_LoadGame_Ret:
; DoLanguageScreen - the entire function was removed from the NTSC USA game build.
; If any language other than the standard one (0, English) is loaded from the memory card, the OldValue must be also updated. This code can be called several times.
.org 0x8004E12C
	j		 @Front_DoLanguageScreen_Ret
	nop
@Front_UpdateLanguageOldValue_FromMemCard:
	lbu		 $v0, 0x5BF8($v0) ; language ID
	nop
	sb		 $v0, lo(Exe_LanguageToggle_OldValue)($t0)
	j		 @Func_LoadGame_Ret
	nop
@Front_DoLanguageScreen_Ret:
; -----

; -----
; Removing TintColors to free up space for a new code. They were used to color random icons on the main menu screen. Since the new slides are tied to colors and will require more space for those colors, I’ve decided to use only one color everywhere.
.org 0x80051F4C
.area 108,0

; Move the trophy grid based on the number of trophy icons in the row
@TrophyRoom_TournRowCount   	 equ  0x3
@TrophyRoom_TournGridHigherPos   equ  0x2C
@TrophyRoom_TournGridLowerPos    equ  0x40
Front_ScreenTrophyRoom_GridTweak:
	addiu 	 $sp, $sp, -0x4
	sw 		 $t6, 0x0($sp)
	li 	 	 $t6, @TrophyRoom_TournRowCount
	bne 	 $s3, $t6, @@Front_ScreenTrophyRoom_GridTweak_Skip
	addiu    $t0, $v1, @TrophyRoom_TournGridHigherPos ; delay slot
	addiu    $t0, $v1, @TrophyRoom_TournGridLowerPos
@@Front_ScreenTrophyRoom_GridTweak_Skip:
	lw 		 $t6, 0x0($sp)
	addiu 	 $sp, $sp, 0x4
	j 		 0x80041224
	sll      $v0, $v0, 0x1 ; orig line
	
; Consider the traffic option when the Full Grid option active, and set a maximum of 3 cars for traffic (Front_InitTraffic). If you encounter any issues with track textures in VRAM, set the value of $a2 to 2.
; upd: value 3 is good enough
Front_InitTraffic_FullGrid:
; oppNumber == 2 (Full Grid)
	bne      $v1, $v0, @@Front_InitTraffic_FullGrid_Skip
	nop
	li       $a2, 0x3
@@Front_InitTraffic_FullGrid_Skip:
	j		 0x800295B0
	nop
	
; Front_InitCopCars - allow the game to load the police outside of Hot Pursuit mode
Front_InitCopCars_LoadModeBypass:
	lbu		 $v1, 0x58BC($v0) ; frontEnd.raceType
	lbu		 $s3, 0x58DA($v0) ; frontEnd.opponentUpgrades
	li		 $a1, 0x2
	bne		 $v1, $a1, @@InitCopCars_Ret
	nop
	bne		 $s3, $a1, @@InitCopCars_Ret
	nop
	j 		 0x80028EC0
	sb		 $a1, 0x58BE($v0) ; frontEnd.skillLevel = 2
@@InitCopCars_Ret:
	j		 0x80028EB8
	li		 $v0, 0x1

.endarea
; -----

; -----
; GlobalMenuDefs - replace the Lap Number toggle slider with a Language slider.
.org 0x800308C8
	lui		 $a1, hi(Exe_LanguageToggle_OptionList)
	addiu	 $a1, $a1, lo(Exe_LanguageToggle_OptionList)
.org 0x800308F0
	addiu	 $a2, $t0, 0x2E2 ; 0x80115BF8 - language ID
.org 0x80030A14
	li		 $a1, 0x1C5 ; label ID
.org 0x80030A4C
	j		 Exe_LanguageToggle_IteratorType
	lui		 $s0, 0x8001
; -----

; -----
; PreLoad_ScreenTrophyRoom: how many trophy textures need to be uploaded
.org 0x80040CA4
	li       $a2, 0xC
; Initialize_ScreenTrophyRoom: how many trophy textures should be displayed in the UI grid
.org 0x80040D50
	li       $a0, 0xC
; DrawBackground_ScreenTrophyRoom
; Move the gradient strip closer to the center by X axis + down by Y axis
.org 0x80040FE0
	li       $a1, 0x74
	li       $a2, 0xC9
; Move the trophy name closer to the center by X axis
.org 0x80041030
	li       $a2, 0x108
.org 0x8004104C
	li       $a2, 0x108
; Move the trophy name down by X axis
.org 0x80041050
	li       $a3, 0xC0
; Move the "Press X..." text closer to the center by X + down by Y
.org 0x8004118C
	li       $a1, 0x108
	li       $a2, 0xCD
; -----

; -----
; DrawBackground_ScreenTrophyRoom
; Move the trophy grid based on the number of trophy icons in the row
.org 0x8004121C
	j        Front_ScreenTrophyRoom_GridTweak
	nop 	 ; orig line moved
; -----

; -----
; Hacks: the font files itself must be fixed instead
; Fixes the field width for the tournament description in the Trophy Room menu for fonts in the Russian locale
; tScreenTrophyInfo::DrawBackground
.org 0x80041830
	j		 Exe_LanguageList_Russian_TrophyRoom_TextBoxFix
	li		 $v0, 0x1C4 ; orig
; tScreenTournamentTrophy::DrawCongratsMessage
.org 0x800493F8
	j		 Exe_LanguageList_Russian_TournCongrats_TextBoxFix
	li		 $v0, 0x1A4 ; orig
; -----

; -----
; Show the traffic selection option when the Full Grid is active (ProcessInput_ScreenTrackSelect)
.org 0x80042450
	j		 0x8004246C
; Consider the traffic option selection when the Full Grid is active, and set a maximum of 3 cars for traffic (Front_InitTraffic).
.org 0x800295A4
	j		 Front_InitTraffic_FullGrid
; -----

; -----
; ProcessInput_ScreenTrophyRoom - custom logic for switching the currently selected trophy in the grid, since the original logic doesn't work well when the number of trophies in the grid got changed.
@TrophyInput_IconCountPtr  	equ  0x8C($s0)
@TrophyInput_Tier0Count  	equ  0x6
@TrophyInput_Tier0RowIcons  equ  0x3
@TrophyInput_Tier1RowIcons  equ  0x4
@TrophyInput_UpButton		equ  0x200
@TrophyInput_DownButton		equ  0x400
@TrophyInput_LeftButton		equ  0x800
@TrophyInput_SFXSoundId		equ  0x5
@TrophyInput_ReturnAddr		equ  0x80040C58
.org 0x80040ADC
	move 	 $a0, $v1 ; remember the pressed button
	lhu      $a2, @TrophyInput_IconCountPtr
	nop
	li		 $a1, @TrophyInput_Tier0Count
	beq		 $a2, $a1, @@TrophyInput_Step1_Branch1
	nop
	j		 @@TrophyInput_Step2
	li		 $a3, @TrophyInput_Tier1RowIcons ; delay slot
@@TrophyInput_Step1_Branch1:
	li		 $a3, @TrophyInput_Tier0RowIcons
@@TrophyInput_Step2:
	lw       $v1, 0xD0($s0)
	nop
	sll 	 $v1, $v1, 0x1
	addu	 $v1, $s0, $v1
; 
    lhu      $v0, 0xD4($v1)
	nop
	li       $a1, @TrophyInput_UpButton
	bne      $a0, $a1, @@TrophyInput_Step2_Branch1
	li       $a1, @TrophyInput_DownButton ; delay slot
	subu	 $v0, $v0, $a3
@@TrophyInput_Step2_Branch1:
	bne      $a0, $a1, @@TrophyInput_Step2_Branch2
	nop
	addu     $v0, $v0, $a3
@@TrophyInput_Step2_Branch2:
	bgez     $v0, @@TrophyInput_Step3_Branch1 ; v0 < 0, a2 - (-v0)
	nop
	addu     $v0, $a2, $v0
@@TrophyInput_Step3_Branch1: ; a1 = (v0 < a2)
	sltu     $a1, $v0, $a2
    bne      $a1, $zero, @@TrophyInput_Step4
	nop
	subu     $v0, $v0, $a2
@@TrophyInput_Step4:
	sh       $v0, 0xD4($v1) ; save
	jal		 Func_AudioCmn_PlayFESFX
	li		 $a0, @TrophyInput_SFXSoundId ; delay slot
	j 		 @TrophyInput_ReturnAddr
	nop
	.fill    68
; -----

; -----
; Utilizing free space in ProcessInput_ScreenTrophyRoom after modifying the method
.org 0x80040B64
.area 68,0

; GetNumCompetitors_TournamentManager - specify the opponent count in the TournPursuit
; 0x80115DA0 - TournamentManager.NumRacers
Front_GetNumCompetitors_TournamentManager:
	lbu		 $v0, 0x2A($v0) ; orig, tourn opponent count
	addiu 	 $sp, $sp, -0x4 
	sw 		 $t6, 0x0($sp) ; save $t6
	lui		 $t6, 0x8011
	lbu      $t6, 0x58DA($t6) ; frontEnd.OpponentUpgrades
	li		 $a0, 0x2 ; delay slot
	bne 	 $t6, $a0, @@TournPursuit_Ret2
	li		 $t6, 0x4 ; delay slot
	sltu     $a0, $t6, $v0 ; racersLimit < numRacers
	beq      $a0, $zero, @@TournPursuit_Ret2
	nop
	move 	 $v0, $t6 ; racersLimit = 4
@@TournPursuit_Ret2:
	lw 		 $t6, 0x0($sp) ; load $t6
	addiu 	 $sp, $sp, 0x4
	j		 @Front_GetNumCompetitors_TournamentManager_Ret
	nop

.endarea
; -----

; -----
; TournPursuit
; Add a third option to the "Opponent Upgrades" selection slider in the Options menu before a tournament race. If any values in the selection array ranging from 0 to 3 are non-zero, the text string corresponding to that ID is applied followed by the value of the selected option in order.
.org 0x80051E10
	.db 0x63
	.db 0x00
	
; Specify the opponent count at the start of the first race of the tournament in TournPursuit mode
; Continued in NFS.EXE
.org 0x80028780
	j		 Exe_TournPursuit_NumRacers1stPatch
	nop
	
; GetNumCompetitors_TournamentManager - specify the opponent count in the TournPursuit mode
.org 0x80033704
	j		 Front_GetNumCompetitors_TournamentManager
	addu	 $v0, $v0, $a1 ; delay slot
@Front_GetNumCompetitors_TournamentManager_Ret:
; -----

; -----
; GlobalMenuDefs - the new address for a SelectList lap iterator labels
.org 0x8002F130
	lui		 $a1, hi(Front_LapSelect_TextList)
	addiu	 $a1, $a1, lo(Front_LapSelect_TextList)
; Front_GetLapsForType - replace the lap value table
.org 0x80028008
	lui		 $a1, hi(Front_LapSelect_LapValues)
	addiu	 $a1, $a1, lo(Front_LapSelect_LapValues)
	nop
	nop
.org 0x80028044
	nop	
	addu	 $v0, $a1, $v0
	lbu		 $v0, 0x0($v0) ; save to frontEnd.lapind
	
;

; Load and compare Lap 4 records for Lap 3 races (instead of Lap 2 for Lap 3). 
; Value 9 means a 1st entry of Lap 4 records, where 1-8 is dedicated to Lap 2 records.
; StatChk_IsTopTime
.org 0x8004A2CC
	li		 $v1, 0x4 ; Swap record entry IDs
.org 0x8004A2D4
	li		 $a0, 0x1	
	li		 $a0, 0x9
; StatChk_SaveTopTime
.org 0x8004A7A4
	li		 $t3, 0x1
	li		 $v1, 0x4
.org 0x8004A7B4
	li		 $t0, 0x9
; tScreenTrackRecords::DrawRecords
.org 0x80042DE4
	li		 $v1, 0x4
.org 0x80042DEC
	li		 $a0, 0x1
	li		 $a0, 0x9
	
;

; tFEApplication::RunPostGame - Lap 1 records is blocked like it was with Test Drive mode, because the ZRecord.dat buffer is designed only for Lap 2 + Lap 4 entries.
.org 0x800155A4
	j		 Front_LapSelect_Disable1LapRecords
	addiu	 $s5, $v0, 0xE08 ; orig
; -----

; -----
; Stattool_ParseTime - symbols for time indicators, 1 byte for each language ID.
; !!! More space required for the lang ID 7
.org 0x80052E36
	.db		 0x3A ; ":"
.org 0x80052E3E
	.db		 0x2E ; "."
; -----

; -----
; Init_MemcardFile - define our own save file ID, to prevent any loading of the old or incompatible memory card saves.
.org 0x80011684
	.ascii	 "HSXCE4"
	.fill	 2
.org 0x800121C8
	.ascii	 "HSXCE4"
	.fill	 2
; -----

; -----
; Clear the data on old BonusList cheat table
.org 0x80051B34
	.fill	 24
; Clear the data on old BonusHandleActivation switch table
.org 0x80011020
	.fill	 44

; FECheat_ActivateBonusByCode - allow new bonus codes
.org 0x80023824
	lui		 $v0, hi(Exe_NewBonusCodes_Tbl)
	addiu	 $t1, $v0, lo(Exe_NewBonusCodes_Tbl)
.org 0x80023894
	slti	 $v0, $a3, Exe_NewBonusCodes_Count
.org 0x800233A8
	sltiu	 $v0, $a1, Exe_NewBonusCodes_SwitchCount
.org 0x800233B4
	lui		 $v0, hi(Exe_NewBonusCodes_SwitchTbl)
	addiu	 $v0, $v0, lo(Exe_NewBonusCodes_SwitchTbl)
	
; FECheat_ActivateBonus
.org 0x8002360C
	j		 Exe_NewBonusCodes_SkipReservedCodes
	nop
; -----

; -----
; Reallocate the controller mappings
.org 0x8002B018
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x8002B1E8
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x8002B3F8
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
.org 0x8002B5C8
	lui		 $v1, hi(Front_ControllerLayouts_UIMappings)
	addiu	 $v1, $v1, lo(Front_ControllerLayouts_UIMappings)
 
; -----
; UI controller mapping related stuff
; Controller_SetRamp
.org 0x80043650
	lui		 $v0, hi(Front_ControllerLayouts_UIMappings)
.org 0x80043658
	addiu	 $s5, $v0, lo(Front_ControllerLayouts_UIMappings)

; tScreenControllerConfig::DrawForeground
; Clear the data on old UI controller-related tables
.org 0x8005282A
	.fill	 1322
	
.org 0x8005282A
.area 1322,0

; lots and lots of text + line (arrow) + pos pairs
@ControllerLayouts_Text_LookBehind_Type1       equ 0x00
@ControllerLayouts_Text_PoliceMenu_Type3       equ 0x01
@ControllerLayouts_Text_ShiftDown_Type3        equ 0x02
@ControllerLayouts_Text_ShiftUp_Type3          equ 0x03
@ControllerLayouts_Text_ShiftDown_Type3_2      equ 0x04
@ControllerLayouts_Text_ShiftUp_Type3_2        equ 0x05
@ControllerLayouts_Text_LookBehind_Type3       equ 0x06
@ControllerLayouts_Text_Horn_Type3             equ 0x07
@ControllerLayouts_Text_HighBeams_Type3        equ 0x08
@ControllerLayouts_Text_SteerLeft_Type3        equ 0x09
@ControllerLayouts_Text_SteerRight_Type3       equ 0x0A
@ControllerLayouts_Text_Reset_Type3            equ 0x0B
@ControllerLayouts_Text_Pause_Type3            equ 0x0C
@ControllerLayouts_Text_Cameras_Type3          equ 0x0D
@ControllerLayouts_Text_DisplayOff_Type3       equ 0x0E
@ControllerLayouts_Text_HandBrake_Type3        equ 0x0F
@ControllerLayouts_Text_BrakeReverse_Type3     equ 0x10
@ControllerLayouts_Text_Accelerate_Type3       equ 0x11
@ControllerLayouts_Text_BrakeReverse_Type3_2   equ 0x17
@ControllerLayouts_Text_Accelerate_Type3_2     equ 0x18
@ControllerLayouts_Text_Reset_Type4            equ 0x1B
@ControllerLayouts_Text_Pause_Type4            equ 0x1C
@ControllerLayouts_Text_Reset_Type5            equ 0x1D
@ControllerLayouts_Text_Pause_Type5            equ 0x1E
@ControllerLayouts_Text_Steer_Type5            equ 0x1F
@ControllerLayouts_Text_AccelSlash_Type5       equ 0x20
@ControllerLayouts_Text_SteerSlash_Type5       equ 0x21
@ControllerLayouts_Text_BrakeReverse_Type5     equ 0x22
@ControllerLayouts_Text_ShiftUpSlash_Type5     equ 0x25
@ControllerLayouts_Text_ShiftDown_Type5        equ 0x26
@ControllerLayouts_Text_PoliceMenu_Type1       equ 0x2C
@ControllerLayouts_Text_LookBehind_Type1_2     equ 0x2D
@ControllerLayouts_Text_ResetB_Type1           equ 0x2E
@ControllerLayouts_Text_ShiftUp_Type1          equ 0x2F
@ControllerLayouts_Text_ShiftDown_Type1        equ 0x30
@ControllerLayouts_Text_Horn_Type1             equ 0x31
@ControllerLayouts_Text_HighBeams_Type1        equ 0x32
@ControllerLayouts_Text_Reset_Type1            equ 0x33
@ControllerLayouts_Text_LookBehind_Type1_3     equ 0x34
@ControllerLayouts_Text_Accelerate_Type1       equ 0x35
@ControllerLayouts_Text_BrakeReverse_Type1     equ 0x36
@ControllerLayouts_Text_Accelerate_Type1_2     equ 0x37
@ControllerLayouts_Text_BrakeReverse_Type1_2   equ 0x38
@ControllerLayouts_Text_Cameras_Type1          equ 0x39
@ControllerLayouts_Text_DisplayOff_Type1       equ 0x3A
@ControllerLayouts_Text_HandBrake_Type1        equ 0x3B
@ControllerLayouts_Text_Pause_Type1            equ 0x3C
@ControllerLayouts_Text_LookBehind_Type2       equ 0x3D
@ControllerLayouts_Text_Reset_Type2            equ 0x3E
@ControllerLayouts_Text_PoliceMenu_Type2       equ 0x3F
@ControllerLayouts_Text_BrakeSlash_Type2       equ 0x40
@ControllerLayouts_Text_Accelerate_Type2       equ 0x41
@ControllerLayouts_Text_Reverse_Type2          equ 0x42
@ControllerLayouts_Text_Cameras_Type2          equ 0x43
@ControllerLayouts_Text_DisplayOff_Type2       equ 0x44
@ControllerLayouts_Text_Accelerate_Type2_2     equ 0x45
@ControllerLayouts_Text_Brake_Type2            equ 0x46
@ControllerLayouts_Text_Reverse_Type2_2        equ 0x47
@ControllerLayouts_Text_HandBrake_Type2        equ 0x48
@ControllerLayouts_Text_ShiftUp_Type2          equ 0x49
@ControllerLayouts_Text_ShiftDown_Type2        equ 0x4A
@ControllerLayouts_Text_Horn_Type2             equ 0x4B
@ControllerLayouts_Text_HighBeams_Type2        equ 0x4C
@ControllerLayouts_Text_Reset_Type2_2          equ 0x4D
@ControllerLayouts_Text_LookBehind_Type2_2     equ 0x4E
@ControllerLayouts_Text_Pause_Type2            equ 0x4F
 
@ControllerLayouts_Arrow_LookBehind_Type1      equ 0x00
@ControllerLayouts_Arrow_LookBehind_Type3      equ 0x01
@ControllerLayouts_Arrow_ShiftUp_Type3         equ 0x02
@ControllerLayouts_Arrow_ShiftDown_Type3       equ 0x03
@ControllerLayouts_Arrow_Horn_Type3            equ 0x04
@ControllerLayouts_Arrow_SteerLeft_Type3       equ 0x05
@ControllerLayouts_Arrow_SteerRight_Type3      equ 0x07
@ControllerLayouts_Arrow_Reset_Type3           equ 0x08
@ControllerLayouts_Arrow_Pause_Type3           equ 0x09
@ControllerLayouts_Arrow_Cameras_Type3         equ 0x0A
@ControllerLayouts_Arrow_HandBrake_Type3       equ 0x0B
@ControllerLayouts_Arrow_BrakeReverse_Type3    equ 0x0C
@ControllerLayouts_Arrow_Accelerate_Type3      equ 0x0D
@ControllerLayouts_Arrow_PoliceMenu_Type4      equ 0x0E
@ControllerLayouts_Arrow_LookBehind_Type4      equ 0x0F
@ControllerLayouts_Arrow_ShiftUp_Type3_2       equ 0x10
@ControllerLayouts_Arrow_ShiftDown_Type3_2     equ 0x11
@ControllerLayouts_Arrow_Horn_Type4            equ 0x12
@ControllerLayouts_Arrow_SteerLeft_Type4       equ 0x13
@ControllerLayouts_Arrow_SteerRight_Type4      equ 0x15
@ControllerLayouts_Arrow_Reset_Type4           equ 0x16
@ControllerLayouts_Arrow_Pause_Type4           equ 0x17
@ControllerLayouts_Arrow_Cameras_Type4         equ 0x18
@ControllerLayouts_Arrow_HandBrake_Type4       equ 0x19
@ControllerLayouts_Arrow_BrakeReverse_Type4    equ 0x1A
@ControllerLayouts_Arrow_Accelerate_Type4      equ 0x1B
@ControllerLayouts_Arrow_Reset_Type5           equ 0x1D
@ControllerLayouts_Arrow_Pause_Type5           equ 0x1E
@ControllerLayouts_Arrow_Steer_Type5           equ 0x1F
@ControllerLayouts_Arrow_ShiftUpSlash_Type5    equ 0x21
@ControllerLayouts_Arrow_PoliceMenu_Type1      equ 0x22
@ControllerLayouts_Arrow_LookBehind_Type1_2    equ 0x23
@ControllerLayouts_Arrow_ShiftUp_Type1         equ 0x24
@ControllerLayouts_Arrow_Horn_Type1            equ 0x25
@ControllerLayouts_Arrow_ShiftDown_Type1       equ 0x26
@ControllerLayouts_Arrow_Reset_Type1           equ 0x27
@ControllerLayouts_Arrow_HandBrake_Type1       equ 0x28
@ControllerLayouts_Arrow_Cameras_Type1         equ 0x29
@ControllerLayouts_Arrow_Accelerate_Type1      equ 0x2A
@ControllerLayouts_Arrow_BrakeReverse_Type1    equ 0x2B
@ControllerLayouts_Arrow_Pause_Type1           equ 0x2C
@ControllerLayouts_Arrow_ShiftUp_Type2         equ 0x2D
@ControllerLayouts_Arrow_ShiftDown_Type2       equ 0x2E
@ControllerLayouts_Arrow_Horn_Type2            equ 0x2F
@ControllerLayouts_Arrow_Accelerate_Type2      equ 0x30
@ControllerLayouts_Arrow_BrakeSlash_Type2      equ 0x31
@ControllerLayouts_Arrow_PoliceMenu_Type2      equ 0x32
@ControllerLayouts_Arrow_LookBehind_Type2      equ 0x33
@ControllerLayouts_Arrow_Cameras_Type2         equ 0x34
@ControllerLayouts_Arrow_HandBrake_Type2       equ 0x35
@ControllerLayouts_Arrow_Pause_Type2           equ 0x36
 
Front_ControllerLayouts_UIItemIndexes:
; [controllerType][config][slot]
; Config D for the controller slots #3 and #5 is different, and copied for all others
; Controller #1
; Config A
	.db		 @ControllerLayouts_Text_PoliceMenu_Type1, @ControllerLayouts_Arrow_PoliceMenu_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1_2, @ControllerLayouts_Arrow_LookBehind_Type1_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type1, @ControllerLayouts_Arrow_ShiftUp_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type1, @ControllerLayouts_Arrow_ShiftDown_Type1
	.db		 @ControllerLayouts_Text_Horn_Type1, @ControllerLayouts_Arrow_Horn_Type1
	.db		 @ControllerLayouts_Text_HighBeams_Type1, -1
	.db		 @ControllerLayouts_Text_Reset_Type1, @ControllerLayouts_Arrow_Reset_Type1
	.db		 @ControllerLayouts_Text_Accelerate_Type1, @ControllerLayouts_Arrow_Accelerate_Type1
	.db		 @ControllerLayouts_Text_BrakeReverse_Type1, @ControllerLayouts_Arrow_BrakeReverse_Type1
	.db		 @ControllerLayouts_Text_Cameras_Type1, @ControllerLayouts_Arrow_Cameras_Type1
	.db		 @ControllerLayouts_Text_DisplayOff_Type1, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type1, @ControllerLayouts_Arrow_HandBrake_Type1
	.db		 @ControllerLayouts_Text_Pause_Type1, @ControllerLayouts_Arrow_Pause_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config B
	.db		 @ControllerLayouts_Text_PoliceMenu_Type1, @ControllerLayouts_Arrow_PoliceMenu_Type1
	.db		 @ControllerLayouts_Text_ResetB_Type1, @ControllerLayouts_Arrow_LookBehind_Type1_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type1, @ControllerLayouts_Arrow_ShiftUp_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type1, @ControllerLayouts_Arrow_ShiftDown_Type1
	.db		 @ControllerLayouts_Text_Horn_Type1, @ControllerLayouts_Arrow_Horn_Type1
	.db		 @ControllerLayouts_Text_HighBeams_Type1, -1
	.db		 @ControllerLayouts_Text_LookBehind_Type1_3, @ControllerLayouts_Arrow_Reset_Type1
	.db		 @ControllerLayouts_Text_Accelerate_Type1, @ControllerLayouts_Arrow_Accelerate_Type1
	.db		 @ControllerLayouts_Text_BrakeReverse_Type1, @ControllerLayouts_Arrow_BrakeReverse_Type1
	.db		 @ControllerLayouts_Text_Cameras_Type1, @ControllerLayouts_Arrow_Cameras_Type1
	.db		 @ControllerLayouts_Text_DisplayOff_Type1, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type1, @ControllerLayouts_Arrow_HandBrake_Type1
	.db		 @ControllerLayouts_Text_Pause_Type1, @ControllerLayouts_Arrow_Pause_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config C
	.db		 @ControllerLayouts_Text_PoliceMenu_Type1, @ControllerLayouts_Arrow_PoliceMenu_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1_2, @ControllerLayouts_Arrow_LookBehind_Type1_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type1, @ControllerLayouts_Arrow_ShiftUp_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type1, @ControllerLayouts_Arrow_ShiftDown_Type1
	.db		 @ControllerLayouts_Text_Horn_Type1, @ControllerLayouts_Arrow_Horn_Type1
	.db		 @ControllerLayouts_Text_HighBeams_Type1, -1
	.db		 @ControllerLayouts_Text_Reset_Type1, @ControllerLayouts_Arrow_Reset_Type1
	.db		 @ControllerLayouts_Text_Accelerate_Type1_2, @ControllerLayouts_Arrow_Accelerate_Type1
	.db		 @ControllerLayouts_Text_BrakeReverse_Type1_2, @ControllerLayouts_Arrow_BrakeReverse_Type1
	.db		 @ControllerLayouts_Text_Cameras_Type1, @ControllerLayouts_Arrow_Cameras_Type1
	.db		 @ControllerLayouts_Text_DisplayOff_Type1, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type1, @ControllerLayouts_Arrow_HandBrake_Type1
	.db		 @ControllerLayouts_Text_Pause_Type1, @ControllerLayouts_Arrow_Pause_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config D
	.db		 @ControllerLayouts_Text_PoliceMenu_Type1, @ControllerLayouts_Arrow_PoliceMenu_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1_2, @ControllerLayouts_Arrow_LookBehind_Type1_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type1, @ControllerLayouts_Arrow_ShiftUp_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type1, @ControllerLayouts_Arrow_ShiftDown_Type1
	.db		 @ControllerLayouts_Text_Horn_Type1, @ControllerLayouts_Arrow_Horn_Type1
	.db		 @ControllerLayouts_Text_HighBeams_Type1, -1
	.db		 @ControllerLayouts_Text_Reset_Type1, @ControllerLayouts_Arrow_Reset_Type1
	.db		 @ControllerLayouts_Text_Accelerate_Type1, @ControllerLayouts_Arrow_Accelerate_Type1
	.db		 @ControllerLayouts_Text_BrakeReverse_Type1, @ControllerLayouts_Arrow_BrakeReverse_Type1
	.db		 @ControllerLayouts_Text_Cameras_Type1, @ControllerLayouts_Arrow_Cameras_Type1
	.db		 @ControllerLayouts_Text_DisplayOff_Type1, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type1, @ControllerLayouts_Arrow_HandBrake_Type1
	.db		 @ControllerLayouts_Text_Pause_Type1, @ControllerLayouts_Arrow_Pause_Type1
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Controller #2
; Config A
	.db		 @ControllerLayouts_Text_PoliceMenu_Type2, @ControllerLayouts_Arrow_PoliceMenu_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type2, @ControllerLayouts_Arrow_LookBehind_Type2
	.db		 @ControllerLayouts_Text_ShiftUp_Type2, @ControllerLayouts_Arrow_ShiftUp_Type2
	.db		 @ControllerLayouts_Text_ShiftDown_Type2, @ControllerLayouts_Arrow_ShiftDown_Type2
	.db		 @ControllerLayouts_Text_Horn_Type2, @ControllerLayouts_Arrow_Horn_Type2
	.db		 @ControllerLayouts_Text_HighBeams_Type2, -1
	.db		 @ControllerLayouts_Text_Reset_Type2_2, -1
	.db		 @ControllerLayouts_Text_Accelerate_Type2_2, @ControllerLayouts_Arrow_Accelerate_Type2
	.db		 @ControllerLayouts_Text_BrakeSlash_Type2, @ControllerLayouts_Arrow_BrakeSlash_Type2
	.db		 @ControllerLayouts_Text_Reverse_Type2, -1
	.db		 @ControllerLayouts_Text_Cameras_Type2, @ControllerLayouts_Arrow_Cameras_Type2
	.db		 @ControllerLayouts_Text_DisplayOff_Type2, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type2, @ControllerLayouts_Arrow_HandBrake_Type2
	.db		 @ControllerLayouts_Text_Pause_Type2, @ControllerLayouts_Arrow_Pause_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config B
	.db		 @ControllerLayouts_Text_PoliceMenu_Type2, @ControllerLayouts_Arrow_PoliceMenu_Type2
	.db		 @ControllerLayouts_Text_Reset_Type2, @ControllerLayouts_Arrow_LookBehind_Type2
	.db		 @ControllerLayouts_Text_ShiftUp_Type2, @ControllerLayouts_Arrow_ShiftUp_Type2
	.db		 @ControllerLayouts_Text_ShiftDown_Type2, @ControllerLayouts_Arrow_ShiftDown_Type2
	.db		 @ControllerLayouts_Text_Horn_Type2, @ControllerLayouts_Arrow_Horn_Type2
	.db		 @ControllerLayouts_Text_HighBeams_Type2, -1
	.db		 @ControllerLayouts_Text_LookBehind_Type2_2, -1
	.db		 @ControllerLayouts_Text_Accelerate_Type2_2, @ControllerLayouts_Arrow_Accelerate_Type2
	.db		 @ControllerLayouts_Text_BrakeSlash_Type2, @ControllerLayouts_Arrow_BrakeSlash_Type2
	.db		 @ControllerLayouts_Text_Reverse_Type2, -1
	.db		 @ControllerLayouts_Text_Cameras_Type2, @ControllerLayouts_Arrow_Cameras_Type2
	.db		 @ControllerLayouts_Text_DisplayOff_Type2, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type2, @ControllerLayouts_Arrow_HandBrake_Type2
	.db		 @ControllerLayouts_Text_Pause_Type2, @ControllerLayouts_Arrow_Pause_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config C
	.db		 @ControllerLayouts_Text_PoliceMenu_Type2, @ControllerLayouts_Arrow_PoliceMenu_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type2, @ControllerLayouts_Arrow_LookBehind_Type2
	.db		 @ControllerLayouts_Text_ShiftUp_Type2, @ControllerLayouts_Arrow_ShiftUp_Type2
	.db		 @ControllerLayouts_Text_ShiftDown_Type2, @ControllerLayouts_Arrow_ShiftDown_Type2
	.db		 @ControllerLayouts_Text_Horn_Type2, @ControllerLayouts_Arrow_Horn_Type2
	.db		 @ControllerLayouts_Text_HighBeams_Type2, -1
	.db		 @ControllerLayouts_Text_Reset_Type2_2, -1
	.db		 @ControllerLayouts_Text_Accelerate_Type2, @ControllerLayouts_Arrow_Accelerate_Type2
	.db		 @ControllerLayouts_Text_Brake_Type2, @ControllerLayouts_Arrow_BrakeSlash_Type2
	.db		 @ControllerLayouts_Text_Reverse_Type2_2, -1
	.db		 @ControllerLayouts_Text_Cameras_Type2, @ControllerLayouts_Arrow_Cameras_Type2
	.db		 @ControllerLayouts_Text_DisplayOff_Type2, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type2, @ControllerLayouts_Arrow_HandBrake_Type2
	.db		 @ControllerLayouts_Text_Pause_Type2, @ControllerLayouts_Arrow_Pause_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config D
	.db		 @ControllerLayouts_Text_PoliceMenu_Type2, @ControllerLayouts_Arrow_PoliceMenu_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type2, @ControllerLayouts_Arrow_LookBehind_Type2
	.db		 @ControllerLayouts_Text_ShiftUp_Type2, @ControllerLayouts_Arrow_ShiftUp_Type2
	.db		 @ControllerLayouts_Text_ShiftDown_Type2, @ControllerLayouts_Arrow_ShiftDown_Type2
	.db		 @ControllerLayouts_Text_Horn_Type2, @ControllerLayouts_Arrow_Horn_Type2
	.db		 @ControllerLayouts_Text_HighBeams_Type2, -1
	.db		 @ControllerLayouts_Text_Reset_Type2_2, -1
	.db		 @ControllerLayouts_Text_Accelerate_Type2_2, @ControllerLayouts_Arrow_Accelerate_Type2
	.db		 @ControllerLayouts_Text_BrakeSlash_Type2, @ControllerLayouts_Arrow_BrakeSlash_Type2
	.db		 @ControllerLayouts_Text_Reverse_Type2, -1
	.db		 @ControllerLayouts_Text_Cameras_Type2, @ControllerLayouts_Arrow_Cameras_Type2
	.db		 @ControllerLayouts_Text_DisplayOff_Type2, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type2, @ControllerLayouts_Arrow_HandBrake_Type2
	.db		 @ControllerLayouts_Text_Pause_Type2, @ControllerLayouts_Arrow_Pause_Type2
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Controller #3 - PSX Digital Pad
; Config A
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type3
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_LookBehind_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type3
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type3
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type3
	.db		 @ControllerLayouts_Text_Reset_Type3, @ControllerLayouts_Arrow_Reset_Type3
	.db		 @ControllerLayouts_Text_Pause_Type3, @ControllerLayouts_Arrow_Pause_Type3
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type3
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type3
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type3
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type3
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config B
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type3
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_LookBehind_Type1
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type3
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type3
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type3
	.db		 @ControllerLayouts_Text_Reset_Type3, @ControllerLayouts_Arrow_Reset_Type3
	.db		 @ControllerLayouts_Text_Pause_Type3, @ControllerLayouts_Arrow_Pause_Type3
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type3
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type3
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3_2, @ControllerLayouts_Arrow_BrakeReverse_Type3
	.db		 @ControllerLayouts_Text_Accelerate_Type3_2, @ControllerLayouts_Arrow_Accelerate_Type3
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config C
	.db		 @ControllerLayouts_Text_ShiftDown_Type3_2, @ControllerLayouts_Arrow_LookBehind_Type3
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_LookBehind_Type1
	.db		 @ControllerLayouts_Text_ShiftUp_Type3_2, @ControllerLayouts_Arrow_ShiftDown_Type3
	.db		 @ControllerLayouts_Text_LookBehind_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type3
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type3
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type3
	.db		 @ControllerLayouts_Text_Reset_Type3, @ControllerLayouts_Arrow_Reset_Type3
	.db		 @ControllerLayouts_Text_Pause_Type3, @ControllerLayouts_Arrow_Pause_Type3
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type3
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type3
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type3
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type3
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config D
	.db		 ((ControllerLayouts_Text_LookBehind_Type1_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type3
	.db		 ((ControllerLayouts_Text_PoliceMenu_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type1
	.db		 ((ControllerLayouts_Text_ShiftDown_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_ShiftDown_Type3
	.db		 ((ControllerLayouts_Text_ShiftUp_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_ShiftUp_Type3
	.db		 ((ControllerLayouts_Text_Horn_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Horn_Type3
	.db		 ((ControllerLayouts_Text_HighBeams_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), -1
	.db		 ((ControllerLayouts_Text_SteerLeft_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_SteerLeft_Type3
	.db		 ((ControllerLayouts_Text_SteerRight_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_SteerRight_Type3
	.db		 ((ControllerLayouts_Text_Reset_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Reset_Type3
	.db		 ((ControllerLayouts_Text_Pause_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Pause_Type3
	.db		 ((ControllerLayouts_Text_Cameras_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Cameras_Type3
	.db		 ((ControllerLayouts_Text_DisplayOff_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), -1
	.db		 ((ControllerLayouts_Text_HandBrake_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_HandBrake_Type3
	.db		 ((ControllerLayouts_Text_BrakeReverse_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_BrakeReverse_Type3
	.db		 ((ControllerLayouts_Text_Accelerate_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Accelerate_Type3
	.db		 ((ControllerLayouts_Text_LookBehind_Type1_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Controller #4
; Config A
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type4
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type4
	.db		 @ControllerLayouts_Text_Reset_Type4, @ControllerLayouts_Arrow_Reset_Type4
	.db		 @ControllerLayouts_Text_Pause_Type4, @ControllerLayouts_Arrow_Pause_Type4
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config B
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type4
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type4
	.db		 @ControllerLayouts_Text_Reset_Type4, @ControllerLayouts_Arrow_Reset_Type4
	.db		 @ControllerLayouts_Text_Pause_Type4, @ControllerLayouts_Arrow_Pause_Type4
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3_2, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3_2, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config C
	.db		 @ControllerLayouts_Text_ShiftDown_Type3_2, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftUp_Type3_2, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_LookBehind_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type4
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type4
	.db		 @ControllerLayouts_Text_Reset_Type4, @ControllerLayouts_Arrow_Reset_Type4
	.db		 @ControllerLayouts_Text_Pause_Type4, @ControllerLayouts_Arrow_Pause_Type4
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config D
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_SteerLeft_Type3, @ControllerLayouts_Arrow_SteerLeft_Type4
	.db		 @ControllerLayouts_Text_SteerRight_Type3, @ControllerLayouts_Arrow_SteerRight_Type4
	.db		 @ControllerLayouts_Text_Reset_Type4, @ControllerLayouts_Arrow_Reset_Type4
	.db		 @ControllerLayouts_Text_Pause_Type4, @ControllerLayouts_Arrow_Pause_Type4
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Controller #5 - PSX Analog/DualShock Pad
; Config A
	.db		 @ControllerLayouts_Text_Reset_Type5, @ControllerLayouts_Arrow_Reset_Type5
	.db		 @ControllerLayouts_Text_Pause_Type5, @ControllerLayouts_Arrow_Pause_Type5
	.db		 @ControllerLayouts_Text_Steer_Type5, @ControllerLayouts_Arrow_Steer_Type5
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftDown_Type3, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_ShiftUp_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config B
	.db		 @ControllerLayouts_Text_Reset_Type5, @ControllerLayouts_Arrow_Reset_Type5
	.db		 @ControllerLayouts_Text_Pause_Type5, @ControllerLayouts_Arrow_Pause_Type5
	.db		 @ControllerLayouts_Text_AccelSlash_Type5, @ControllerLayouts_Arrow_Steer_Type5
	.db		 @ControllerLayouts_Text_SteerSlash_Type5, -1
	.db		 @ControllerLayouts_Text_BrakeReverse_Type5, -1
	.db		 @ControllerLayouts_Text_ShiftUpSlash_Type5, @ControllerLayouts_Arrow_ShiftUpSlash_Type5
	.db		 @ControllerLayouts_Text_ShiftDown_Type5, -1
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config C
	.db		 @ControllerLayouts_Text_Reset_Type5, @ControllerLayouts_Arrow_Reset_Type5
	.db		 @ControllerLayouts_Text_Pause_Type5, @ControllerLayouts_Arrow_Pause_Type5
	.db		 @ControllerLayouts_Text_Steer_Type5, @ControllerLayouts_Arrow_Steer_Type5
	.db		 @ControllerLayouts_Text_ShiftDown_Type3_2, @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 @ControllerLayouts_Text_PoliceMenu_Type3, @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 @ControllerLayouts_Text_ShiftUp_Type3_2, @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 @ControllerLayouts_Text_LookBehind_Type3, @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 @ControllerLayouts_Text_Horn_Type3, @ControllerLayouts_Arrow_Horn_Type4
	.db		 @ControllerLayouts_Text_HighBeams_Type3, -1
	.db		 @ControllerLayouts_Text_Cameras_Type3, @ControllerLayouts_Arrow_Cameras_Type4
	.db		 @ControllerLayouts_Text_DisplayOff_Type3, -1
	.db		 @ControllerLayouts_Text_HandBrake_Type3, @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 @ControllerLayouts_Text_BrakeReverse_Type3, @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 @ControllerLayouts_Text_Accelerate_Type3, @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 @ControllerLayouts_Text_LookBehind_Type1, @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
; Config D
	.db		 ((ControllerLayouts_Text_Reset_Type5_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Reset_Type5
	.db		 ((ControllerLayouts_Text_Pause_Type5_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Pause_Type5
	.db		 ((ControllerLayouts_Text_Steer_Type5_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Steer_Type5
	.db		 ((ControllerLayouts_Text_LookBehind_Type1_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type4
	.db		 ((ControllerLayouts_Text_PoliceMenu_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_PoliceMenu_Type4
	.db		 ((ControllerLayouts_Text_ShiftDown_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_ShiftDown_Type3_2
	.db		 ((ControllerLayouts_Text_ShiftUp_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_ShiftUp_Type3_2
	.db		 ((ControllerLayouts_Text_Horn_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Horn_Type4
	.db		 ((ControllerLayouts_Text_HighBeams_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), -1
	.db		 ((ControllerLayouts_Text_Cameras_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Cameras_Type4
	.db		 ((ControllerLayouts_Text_DisplayOff_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), -1
	.db		 ((ControllerLayouts_Text_HandBrake_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_HandBrake_Type4
	.db		 ((ControllerLayouts_Text_BrakeReverse_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_BrakeReverse_Type4
	.db		 ((ControllerLayouts_Text_Accelerate_Type3_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_Accelerate_Type4
	.db		 ((ControllerLayouts_Text_LookBehind_Type1_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
	.db		 ((ControllerLayouts_Text_LookBehind_Type1_D - Front_ControllerLayouts_UITextLocations) / 10), @ControllerLayouts_Arrow_LookBehind_Type1 ; empty
 
.align 4

SelectListControllerConfig:
; text IDs: A, B, C, D, null-term
	.dh		 0x21C, 0x21D, 0x21E, 0x21F, 0x0
	
SelectListPauseControllerConfig:
; text IDs: A, B, C, D, null-term
	.dh		 0x17, 0x18, 0x19, 0x1A, 0x0
	
@Front_CheckForGTRUpgradesUI_LockedAddr		equ	0x8003CC04
@Front_CheckForGTRUpgradesUI_UnlockedAddr	equ	0x8003CBF8
Front_CheckForGTRUpgradesUI:
	move	 $v1, $v0
	sltiu	 $v0, $v0, 0x5 ; GTR class ID check
	bnez	 $v0, @Front_CheckForGTRUpgradesUI_UnlockedAddr
	nop
	li		 $t0, 0x5
	bne		 $v1, $t0, @Front_CheckForGTRUpgradesUI_LockedAddr
	nop
	lui		 $t0, hi(Tournaments_BestPlacementAddr)
	lbu		 $t0, (lo(Tournaments_BestPlacementAddr) + Tournaments_LastAddonTournamentId)($t0)
	li		 $t1, 0x1
	beq		 $t0, $t1, @Front_CheckForGTRUpgradesUI_UnlockedAddr
	nop
	j		 @Front_CheckForGTRUpgradesUI_LockedAddr
	nop
	
; tFEApplication::RunPostGame
Front_LapSelect_Disable1LapRecords:
	jal		 Front_GetLapsForType
	nop
	li		 $v1, 0x1 ; 1 lap
	bne		 $v0, $v1, @@Front_LapSelect_Disable1LapRecords_MoreLaps
	nop
	j		 0x80015820	; quit early like Test Drive mode
	nop
@@Front_LapSelect_Disable1LapRecords_MoreLaps:
	jal		 StatChk_ClearNewRecords ; orig
	nop
	j		 0x800155AC
	nop

;

Front_LapSelect_TextList:
; text IDs: 2, 3, 4, 1, null-term
	.dh		 0x259, 0x25A, 0x25B, 0x258, 0x0 

.align 4

Front_LapSelect_LapValues:
	.db		 0x2, 0x3, 0x4, 0x1
	
.align 4
	
.endarea

; tScreenControllerConfig::DrawForeground
.org 0x80045638
	lui		 $t1, hi(Front_ControllerLayouts_UINumTexts)
	addiu	 $t1, $t1, lo(Front_ControllerLayouts_UINumTexts)
.org 0x8004564C
	sll		 $a1, $v0, 0x2 ; calc tweak for a config D
	nop
.org 0x80045688
	lui		 $t1, hi(Front_ControllerLayouts_UIItemIndexes)
	addiu	 $t1, $t1, lo(Front_ControllerLayouts_UIItemIndexes)
.org 0x800456B4
	lui		 $v0, hi(Front_ControllerLayouts_UITextLocations)
	addiu	 $v0, $v0, lo(Front_ControllerLayouts_UITextLocations)
.org 0x8004593C
	lui		 $v0, hi(Front_ControllerLayouts_UINumTexts)
	addiu	 $s2, $v0, lo(Front_ControllerLayouts_UINumTexts)
.org 0x80045944
	lui		 $v0, hi(Front_ControllerLayouts_UIItemIndexes)
	addiu	 $s1, $v0, lo(Front_ControllerLayouts_UIItemIndexes)
.org 0x80045964
	sll		 $t0, $a2, 0x2 ; calc tweak for a config D
	nop
	
; GlobalMenuDefs - new address for SelectListControllerConfig
.org 0x80030AF4
	lui		 $a1, hi(SelectListControllerConfig)
	addiu	 $a1, $a1, lo(SelectListControllerConfig)
; -----

; -----
; tScreenCarSelect::DrawForeground
.org 0x8003CBF0
	j		 Front_CheckForGTRUpgradesUI
	nop
; -----

; -----
; PSXFront_AllocateDrawMemory
; Increase menu geometry packet buffers from 80,000 to 86,400 bytes, value from Japanese game build. Useful for a weird models of the Bonus Skyline
; orig: 0x3880
.org 0x8004DCC0
	ori		 $a1, $a1, 0x5180
.org 0x8004DCD8
	ori		 $a1, $a1, 0x5180
.org 0x8004DCFC
	ori		 $a1, $a1, 0x5180
; -----