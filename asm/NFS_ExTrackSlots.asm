Exe_TrackSlots_Count						equ  21
Exe_TrackSlots_NFS4TrackCount				equ  11
Exe_TrackSlots_CurrentTrack					equ  0x801144E0	; GameSetup_gData.track
Exe_TrackSlots_CurrentWeather				equ  0x801144EC	; GameSetup_gData.weather
Exe_TrackSlots_TrackGenBankPtrs				equ  0x80055EC0
Exe_TrackSlots_FE_GetTrack					equ  0x80021C04
Exe_TrackSlots_FE_GlobalMenuDefs			equ  0x80051EE0	
Exe_TrackSlots_PS1RAM_LockTournament1Id		equ  19 	; tTourneyInfo.fTournamentID
Exe_TrackSlots_PS1RAM_LockTournament2Id		equ  20 	; tTourneyInfo.fTournamentID
Exe_TrackSlots_PS1RAM_LockTextId			equ  0x5BE  ; yes yes it's expensive I know

; -----
; Track count-related tweaks. andi values done only for the value of 30
; Track_SetTrackNumber
.org 0x800B9FC0
	andi	 $a0, $a0, 0x1F
; Fog_MakeTrackPathName
.org 0x800E1B08
	andi	 $a3, $a3, 0x1F
; GenericPMX_LoadTexture
.org 0x8009BEC0
	andi	 $v0, $v0, 0x1F
; CV_InitColorVertices
.org 0x800E213C
	andi	 $a0, $a0, 0x1F
; AISpeeds_ReadTuningInfo
.org 0x8006DF68
	slti	 $v0, $s0, Exe_TrackSlots_Count
; Camera_TunnelLimit
.org 0x800812D0
	nop
; -----

; -----
; Physics_CalculateDerivedCarSpecs - limit the Raceway tracks (0x8 - 0xA) car physics buff without overlapping it onto later track slots
; includes an addition to apply this to track 0xB
.org 0x800A99F8
	addiu	 $v0, $v0, -0x8
	sltiu	 $v0, $v0, 0x4
	beqz	 $v0, 0x800A9A4C
; -----

; -----
; GenericPMX_LoadTexture
.org 0x8009BF10
	j		 Exe_TrackSlots_Tr01Markings
	nop
; -----

; -----
; AudioCmn_Init - remove some unused functions and it's gp values for a free space
; 4 bytes each: audioBackwardsDirection (0xE4), intensityFalseLapCounter (0xE8), falseLapCounter (0xEC), falseLapTrigCur (0x16C), flaseLapTrigTrack (yes, flase, 0x170)
.org 0x8007748C
	j		 0x800774F0
	nop
.org 0x800780C0
	nop
	nop
	nop
	nop
;
; Re-use a space from old AudioCmn_Init data
.org 0x80077494
.area 92,0

; Use a unique road markings texture pack for the track 01 (Hometown + Weather)
@TSlots_Tr01Markings_StrPlain			equ  0x80056758
Exe_TrackSlots_Tr01Markings:
	lui		 $a1, hi(@TSlots_Tr01Markings_StrPlain) ; orig
	addiu	 $a1, $a1, lo(@TSlots_Tr01Markings_StrPlain) ; orig
	lui		 $v0, hi(Exe_TrackSlots_CurrentTrack)
	lw		 $v0, lo(Exe_TrackSlots_CurrentTrack)($v0)
	li		 $v1, 0x1 ; Tr01
	bne		 $v0, $v1, @@TSlots_Tr01Markings_Ret
	lui		 $v0, hi(Exe_TrackSlots_CurrentWeather)
	lw		 $v0, lo(Exe_TrackSlots_CurrentWeather)($v0)
	nop
	beqz	 $v0, @@TSlots_Tr01Markings_Ret
	nop
	lui		 $a1, hi(TSlots_Tr01Markings_WPSH)
	addiu	 $a1, $a1, lo(TSlots_Tr01Markings_WPSH)
@@TSlots_Tr01Markings_Ret:
	j		 0x8009BF18
	nop

TSlots_Tr01Markings_WPSH:
	.asciiz	 "%sSfx1w.psh"

.align 4

.endarea

;
; Re-use a space from old falseLapTrigNumsForward + falseLapTrigNumsBackward tables data
.org 0x8010F8B0
.area 160,0

; gTunnelCamHeight - 16.16fp, value / 65536 = real value
Exe_TrackSlots_TunnelCamHeight:
	.dw		 280000
	.dw		 321126
	.dw		 340787 
	.dw		 242483 
	.dw		 321126 
	.dw		 373555 
	.dw		 255590 
	.dw		 176947 
	.dw		 288358 
	.dw		 268697 
	.dw		 268697
;
	.dw		 321126 
	.dw		 321126 
	.dw		 321126 
	.dw		 321126 
	.dw		 321126 
	.dw		 176947 ; TR16, Country Woods
	.dw		 321126 
	.dw		 321126 
	.dw		 321126 
	.dw		 321126

.endarea

; AISpeeds_TrackSpeeds for the track 01 slot
.org 0x8013D8AC
	.dh		 10000, (104 * 640 / 9)

;
; Re-use a space from old AITune_trackInfo + AITune_AccelerationScale tables data
.org 0x8010F138
.area 232,0

; AISpeeds_TrackSpeeds
; 1 = last chunk to apply the rule, 2 = legal speed
; Second value comes in km/h. Original tracks have a multiple chunk range + km/h rules, we don't have that much space for the new ones to have more than 1 speed rule
Exe_TrackSlots_LegalSpeeds:
	.dw		 0x8013D8A8 
	.dw		 0x8013D8AC ; TR01 NFS3 Hometown
	.dw		 0x8010E96C 
	.dw		 0x8010E990 
	.dw		 0x8013D8B0 
	.dw		 0x8010E99C 
	.dw		 0x8010E9A8 
	.dw		 0x8010E9BC
	.dw		 0x8013D8B4 
	.dw		 0x8013D8B8 
	.dw		 0x8013D8BC
;
	.dw		 Exe_TrackSlots_LegalSpeeds0B 
	.dw		 Exe_TrackSlots_LegalSpeeds0C 
	.dw		 Exe_TrackSlots_LegalSpeeds0D 
	.dw		 Exe_TrackSlots_LegalSpeeds0E 
	.dw		 Exe_TrackSlots_LegalSpeeds0F
	.dw		 Exe_TrackSlots_LegalSpeeds10 
	.dw		 Exe_TrackSlots_LegalSpeeds11 
	.dw		 Exe_TrackSlots_LegalSpeeds12 
	.dw		 Exe_TrackSlots_LegalSpeeds13 
	.dw		 Exe_TrackSlots_LegalSpeeds14

Exe_TrackSlots_LegalSpeeds0B:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds0C:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds0D:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds0E:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds0F:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds10:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds11:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds12:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds13:	
	.dh		 10000, (104 * 640 / 9)
Exe_TrackSlots_LegalSpeeds14:	
	.dh		 10000, (104 * 640 / 9)

.endarea

;
; Re-use a space from old MemCardUnformat unused function
.org 0x800FCA14
.area 180,0

; gAnimCams: 0x0 is the intro anim count, 0x1 is the 3rd intro anim part ID, 0x2 is the 2nd intro anim part ID, 0x3 is 1st intro anim part ID
; If the count is on 2, then it plays values from byte 0x2, then from byte 0x1 by default.
Exe_TrackSlots_AnimCams:
	.db		 2,6,0,0 
	.db		 2,6,0,0 ; TR01, NFS3 Hometown
	.db		 2,6,0,0 
	.db		 2,6,0,0 
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
;
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0
	.db		 2,6,0,0

.endarea
;
; Re-use a space from old AISpeeds_TrackSpeeds table
.org 0x8010E9D4
.area 44,0

; gAnimMode - coord system for the intro camera
@TSlots_AnimMode_CarRelativeOnly		equ	 0x0
@TSlots_AnimMode_CarRelativeAndWorld	equ	 0x1
@TSlots_AnimMode_WorldAndCarRelative	equ	 0x2
@TSlots_AnimMode_WorldOnly				equ	 0x3
Exe_TrackSlots_AnimMode:
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative ; TR01 NFS3 Hometown
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative 
;
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  
	.db		 @TSlots_AnimMode_WorldAndCarRelative  

.endarea
;
; Re-use a space from unused DrawOTag2 function
.org 0x800F066C
.area 292,0

; Speech_gLocationDescription, cop chatter location callouts
Exe_TrackSlots_CopLocations:
	.dw		 0x80112DF8 
	.dw		 Exe_Track01_CopLocations 
	.dw		 0x80112E60 
	.dw		 0x80112ED0 
	.dw		 0x80112F38 
	.dw		 0x80112F80 
	.dw		 0x80112FF0 
	.dw		 0x80113048
	.dw		 0x80112E60 
	.dw		 0x80112E60 
	.dw		 0x80112E60
;
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations
	.dw		 Exe_Track16_CopLocations ; TR16, Country Woods
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations 
	.dw		 TrackSlots_NoCopLocations
TrackSlots_NoCopLocations:	; end of list
	.dw		 0x0
	.dh		 0x0, 0x0

.align 4

; GameSetup_gTrackNames, zzzw%s.viv track ambient sound packs
Exe_TrackSlots_AudTrackNames:
	.ascii	 "ALP",0
	.ascii	 "HWY",0 ; TR01, NFS3 Hometown
	.ascii	 "CST",0 
	.ascii	 "FRN",0
	.ascii	 "PAR",0
	.ascii	 "HIL",0
	.ascii	 "GER",0
	.ascii	 "ENG",0
	.ascii	 "GT1",0
	.ascii	 "GT2",0
	.ascii	 "GT3",0
;
	.ascii	 "T11",0
	.ascii	 "T12",0
	.ascii	 "T13",0
	.ascii	 "T14",0
	.ascii	 "T15",0
	.ascii	 "T16",0
	.ascii	 "T17",0
	.ascii	 "T18",0
	.ascii	 "T19",0
	.ascii	 "T20",0

.endarea
;
; Re-use a space from old mini-map structs memory
.org 0x80121DB0
.area 156,0

; tScreenTrackSelect::DrawBackground - this hack replaces tTrackManager::GetTrack, in order to hide the Records menu button for a new track slots
@Exe_TrackSlots_FE_ItemTrackRecords			equ  0xCF4 ; tGlobalMenuDefs.itemTrackRecords
Exe_TrackSlots_RecordsButtonLogic:
	addiu	 $sp, $sp, -0x18
	sw		 $ra, 0x10($sp)
	jal		 Exe_TrackSlots_FE_GetTrack
	sw		 $a2, 0x14($sp) ; tTrackInformation
	lw		 $a2, 0x14($sp)
	lw		 $ra, 0x10($sp)
	lui		 $v1, hi(Exe_TrackSlots_FE_GlobalMenuDefs)
	lw		 $v1, lo(Exe_TrackSlots_FE_GlobalMenuDefs)($v1)
	lb		 $v0, 0x0($a2) ; fTrackID
	lw		 $t0, @Exe_TrackSlots_FE_ItemTrackRecords($v1)
	sltiu	 $v0, $v0, Exe_TrackSlots_NFS4TrackCount
	ori		 $t0, $t0, 0x1 ; hidden
	xor		 $t0, $t0, $v0 ; shown again when the track has records
	sw		 $t0, @Exe_TrackSlots_FE_ItemTrackRecords($v1)
	jr		 $ra
	addiu	 $sp, $sp, 0x18

.endarea
;
; Re-use a space from old gTunnelCamHeight data
.org 0x80110790
.area 52,0

;

.endarea
;
; Re-use a space from old Night_gLightningPauseAreas data
.org 0x8012201C
.area 128,0

; Weather_gTrackIntensityLimitTbl
Exe_TrackSlots_WeatherIntensityLimit:
	.dw		 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2
;
	.dw		 2, 2, 2, 2, 2, 2, 2, 2, 2, 2

.endarea
; -----

; -----
; AITune_GetOneWay
.org 0x80073754
	slti	 $v0, $a0, Exe_TrackSlots_Count
.org 0x8007375C
	lui		 $v1, hi(Exe_TrackSlots_AITuneTrackInfo)
.org 0x80073780
	addiu	 $v1, $v1, lo(Exe_TrackSlots_AITuneTrackInfo)
; AITune_GetDriveSide
.org 0x800737AC
	slti	 $v0, $a0, Exe_TrackSlots_Count
.org 0x800737B4
	lui		 $v1, hi(Exe_TrackSlots_AITuneTrackInfo)
.org 0x800737C0
	addiu	 $v1, $v1, lo(Exe_TrackSlots_AITuneTrackInfo)
; AITune_GetRoughLapTimes
.org 0x800737EC
	slti	 $v0, $a0, Exe_TrackSlots_Count
.org 0x800737F4
	lui		 $v1, hi(Exe_TrackSlots_AITuneTrackInfo)
.org 0x80073800
	addiu	 $v1, $v1, lo(Exe_TrackSlots_AITuneTrackInfo)
; R3DCar_InsertCarFacet
.org 0x800B08E0
	lui		 $v1, hi(Exe_TrackSlots_AITuneTrackInfo)
.org 0x800B08EC
	addiu	 $v1, $v1, lo(Exe_TrackSlots_AITuneTrackInfo)
; R3DCar_InsertCarFacetMenu
.org 0x800B1E30
	lui		 $v1, hi(Exe_TrackSlots_AITuneTrackInfo)
.org 0x800B1E3C
	addiu	 $v1, $v1, lo(Exe_TrackSlots_AITuneTrackInfo)
; -----

; -----
; AudioCmn_LoadGameSamples - rewrite it on order to support more track slots, related to the language-specified voiceovers
.org 0x800781BC
.area 116,0
	lui		 $v0, hi(Exe_TrackSlots_CurrentTrack)
	lw		 $v0, lo(Exe_TrackSlots_CurrentTrack)($v0)
	lui		 $v1, hi(Exe_TrackSlots_GenIdx)
	addu	 $v1, $v1, $v0
	lbu		 $v0, lo(Exe_TrackSlots_GenIdx)($v1)
	lui		 $v1, hi(Exe_TrackSlots_TrackGenBankPtrs)
	sll		 $v0, $v0, 0x2
	addu	 $v0, $v0, $v1
	lw		 $a1, lo(Exe_TrackSlots_TrackGenBankPtrs)($v0)
	jal		 Func_StrCat
	addiu	 $a0, $sp, 0x10
	j		 0x80078230
	nop
;
; I'm barely understand this language-sound system so just keep what works
; ID holds the pointers to 0: eng, 1: brt, 2: eng, 3: fre, 4: eng, 5: brt, 6: ger, 7: brt, 8: eng, 9: eng, 10: eng
Exe_TrackSlots_GenIdx:
	.db		 0, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10
;
	.db		 0, 0, 0, 0, 0
	.db		 0, 0, 0, 0, 0
	
.endarea
; -----

; -----
; Re-use a space from old MemCardReadData unused function
.org 0x800FBA0C
.area 184,0

Exe_TrackSlots_MapScaleX:
	.float	 39.5 
	.float	 42.3 ; TR01 NFS3 Hometown
	.float	 44.0 
	.float	 43.5 
	.float	 39.5 
	.float	 52.6 
	.float	 43.4 
	.float	 33.5 
	.float	 35.6 
	.float	 29.8 
	.float	 38.0
;
	.float	 18.0 ; TR11, The Room
	.float	 40.0 
	.float	 50.7 ; TR13, Redrock Ridge
	.float	 38.0 ; TR14, Atlantica
	.float	 47.3 ; TR15, Rocky Pass
	.float	 48.0 ; TR16, Country Woods
	.float	 52.1 ; TR17, Lost Canyons
	.float	 46.2 ; TR18, Aquatica
	.float	 46.4 ; TR19, Summit
	.float	 42.0 ; TR20, Empire City

.align 4

Exe_TrackSlots_MapScaleY:
	.float	 40.8 
	.float	 39.0 ; TR01 NFS3 Hometown
	.float	 46.1 
	.float	 45.3 
	.float	 36.7 
	.float	 51.2 
	.float	 42.4 
	.float	 32.5 
	.float	 37.3 
	.float	 27.4 
	.float	 37.9
;
	.float	 18.0 ; TR11, The Room
	.float	 40.0 
	.float	 48.8 ; TR13, Redrock Ridge
	.float	 40.0 ; TR14, Atlantica
	.float	 49.2 ; TR15, Rocky Pass
	.float	 40.8 ; TR16, Country Woods
	.float	 66.8 ; TR17, Lost Canyons
	.float	 45.5 ; TR18, Aquatica
	.float	 42.0 ; TR19, Summit
	.float	 40.0 ; TR20, Empire City

.endarea

; Re-use a space from old MemCardWriteData unused function
.org 0x800FBC00
.area 184,0

Exe_TrackSlots_MapOffX:
	.dh		 7 
	.dh		 -2		; TR01 NFS3 Hometown
	.dh		 16 
	.dh		 3 
	.dh		 -88 
	.dh		 19 
	.dh		 2 
	.dh		 -5 
	.dh		 -3 
	.dh		 45 
	.dh		 4
;
	.dh		 -10	; TR11, The Room 
	.dh		 0 
	.dh		 -2		; TR13, Redrock Ridge
	.dh		 0		; TR14, Atlantica
	.dh		 -9		; TR15, Rocky Pass
	.dh		 0		; TR16, Country Woods
	.dh		 0		; TR17, Lost Canyons
	.dh		 -10	; TR18, Aquatica
	.dh		 -8		; TR19, Summit
	.dh		 5		; TR20, Empire City
	
.align 4

Exe_TrackSlots_MapOffY:
	.dh		 7 
	.dh		 4		; TR01 NFS3 Hometown
	.dh		 -3 
	.dh		 2 
	.dh		 -12
	.dh		 -7 
	.dh		 7 
	.dh		 4 
	.dh		 0 
	.dh		 -32 
	.dh		 -2
;
	.dh		 -4		; TR11, The Room 
	.dh		 0 
	.dh		 1		; TR13, Redrock Ridge
	.dh		 9		; TR14, Atlantica
	.dh		 7		; TR15, Rocky Pass
	.dh		 4		; TR16, Country Woods
	.dh		 9		; TR17, Lost Canyons
	.dh		 2		; TR18, Aquatica
	.dh		 5		; TR19, Summit
	.dh		 -17	; TR20, Empire City
	
.align 4

Exe_TrackSlots_MapRotate:
	.dh		 4032 
	.dh		 0		; TR01 NFS3 Hometown
	.dh		 454 
	.dh		 2476 
	.dh		 3694 
	.dh		 3689 
	.dh		 3758 
	.dh		 3822 
	.dh		 1370 
	.dh		 3808 
	.dh		 32
; 4096 = 360 degrees
	.dh		 272	; TR11, The Room
	.dh		 0 
	.dh		 1248	; TR13, Redrock Ridge
	.dh		 0		; TR14, Atlantica
	.dh		 3856	; TR15, Rocky Pass
	.dh		 0		; TR16, Country Woods
	.dh		 400	; TR17, Lost Canyons
	.dh		 544	; TR18, Aquatica
	.dh		 0		; TR19, Summit
	.dh		 528	; TR20, Empire City

.endarea
; -----

; -----
; Re-use the end of old FntFlush + FntPrint space, continue from NFS_EXE.asm area
.org 0x800F7BF4
.area 360,0

; AITune_tTrackInfo - oneWay, driveSide, roughLapTimeSeconds
; new tests: stock Camaro on a first lap - 2 sec
@TSlots_AITuneInfo_TwoWays				equ	 0x0
@TSlots_AITuneInfo_OneWay				equ	 0x1
@TSlots_AITuneInfo_DriveSide_Left		equ  -1
@TSlots_AITuneInfo_DriveSide_Right		equ  1
Exe_TrackSlots_AITuneTrackInfo:
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 170
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 116
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 135
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 120
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 118
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Left,  130
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 145
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Left,  110 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 121 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 140 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 145
; new slots
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 100 ; TR11, The Room
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190  
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 208 ; TR16, Country Woods
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190 
	.dw		 @TSlots_AITuneInfo_TwoWays, @TSlots_AITuneInfo_DriveSide_Right, 190

; 8 mb RAM check
; MenuExtended_GoToCarSelect
; a1 = tTrackInformation, v0 = popup text ID or 0x0 if allowed
;Exe_TrackSlots_PS1RAM_TrackAccess:
;	lbu		 $v0, 0x3($a1) ; fAvailable
;	lb		 $t0, 0x0($a1) ; fTrackID
;	beqz	 $v0, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
;	li		 $v0, 0xEC ; default track restriction text ID
;	slti	 $t1, $t0, (Exe_TrackSlots_NFS4TrackCount + 0x1)
;	bnez	 $t1, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
;	move	 $v0, $zero
;	lui		 $t2, hi(PS1RAM_HiSizeCheckAddr)
;	lhu		 $t2, lo(PS1RAM_HiSizeCheckAddr)($t2) ; 0x8001 or 0x8021 (patched)
;	li		 $t1, PS1RAM_2MbHiSize
;	bne		 $t2, $t1, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
;	nop
;	li		 $v0, Exe_TrackSlots_PS1RAM_LockTextId
;@@Exe_TrackSlots_PS1RAM_TrackAccess_Done:
;	jr		 $ra
;	nop

@Exe_TrackSlots_PS1RAM_LockTrackId			equ  0x10 
@Exe_TrackSlots_FE_Traffic					equ  0x801158F4	; frontEnd.traffic[frontEnd.pinkSlipsTrackIndex], even outside of High Stakes mode
@Exe_TrackSlots_FE_TrafficTrIndex			equ  0x801158FE	; frontEnd.pinkSlipsTrackIndex
@Exe_TrackSlots_FE_RaceType					equ  0x801158BC
Exe_TrackSlots_PS1RAM_TrackAccess:
	lbu		 $v0, 0x3($a1) ; fAvailable
	lb		 $t0, 0x0($a1) ; fTrackID
	beqz	 $v0, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
	li		 $v0, 0xEC ; default track restriction text ID
	lui		 $t2, hi(PS1RAM_HiSizeCheckAddr)
	lhu		 $t2, lo(PS1RAM_HiSizeCheckAddr)($t2) ; 0x8001, or 0x8021 with the 8 MB cheat
	move	 $v0, $zero
	li		 $t1, PS1RAM_2MbHiSize
	bne		 $t2, $t1, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
;
	li		 $t1, @Exe_TrackSlots_PS1RAM_LockTrackId 
	bne		 $t0, $t1, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done
	lui		 $t3, hi(@Exe_TrackSlots_FE_TrafficTrIndex)
	lbu		 $t1, lo(@Exe_TrackSlots_FE_TrafficTrIndex)($t3)
	lbu		 $t4, lo(@Exe_TrackSlots_FE_RaceType)($t3)
	addu	 $t1, $t1, $t3
	lbu		 $t1, lo(@Exe_TrackSlots_FE_Traffic)($t1) ; traffic frontend option
	li	 	 $t3, 0x1 ; block Hot Pursuit (0x1) mode
	beq	  	 $t4, $t3, @@Exe_TrackSlots_PS1RAM_TrackAccess_Lock
	nop
	beqz	 $t1, @@Exe_TrackSlots_PS1RAM_TrackAccess_Done ; traffic off?
	nop
@@Exe_TrackSlots_PS1RAM_TrackAccess_Lock:
	li		 $v0, Exe_TrackSlots_PS1RAM_LockTextId
@@Exe_TrackSlots_PS1RAM_TrackAccess_Done:
	jr		 $ra
	nop

.endarea
; -----

; -----
; Redirects
; Camera_TunnelLimit
.org 0x800812CC
	lui		 $v0, hi(Exe_TrackSlots_TunnelCamHeight)
.org 0x800812D4
	addiu	 $v0, $v0, lo(Exe_TrackSlots_TunnelCamHeight)
; Camera_UpdateAnimCam
.org 0x800829F4
	lui		 $a0, hi(Exe_TrackSlots_AnimCams)
.org 0x800829FC
	addiu	 $a0, $a0, lo(Exe_TrackSlots_AnimCams)
.org 0x80082A78
	lui		 $a0, hi(Exe_TrackSlots_AnimCams)
.org 0x80082A80
	addiu	 $a0, $a0, lo(Exe_TrackSlots_AnimCams)
; Camera_Init
.org 0x800842D8
	lui		 $v0, hi(Exe_TrackSlots_AnimCams)
.org 0x800842DC
	addiu	 $t7, $v0, lo(Exe_TrackSlots_AnimCams)
; Camera_UpdateAnimCam
.org 0x80082A58
	lui		 $v0, hi(Exe_TrackSlots_AnimMode)
.org 0x80082B6C
	addiu	 $v0, $v0, lo(Exe_TrackSlots_AnimMode)
; Speech::CountLocations, Speech::CheckLocationBank
.org 0x800951E8
	lui		 $v1, hi(Exe_TrackSlots_CopLocations)
.org 0x800951F8
	addiu	 $v1, $v1, lo(Exe_TrackSlots_CopLocations)
.org 0x80095274
	lui		 $v1, hi(Exe_TrackSlots_CopLocations)
.org 0x80095280
	addiu	 $v1, $v1, lo(Exe_TrackSlots_CopLocations)
; Hud_PositionMap
.org 0x800DA0B0
	lui		 $v0, hi(Exe_TrackSlots_MapScaleX)
.org 0x800DA0C0
	addiu	 $v0, $v0, lo(Exe_TrackSlots_MapScaleX)
.org 0x800DA0F8
	lui		 $v1, hi(Exe_TrackSlots_MapScaleY)
	addiu	 $v1, $v1, lo(Exe_TrackSlots_MapScaleY)
.org 0x800DA11C
	lui		 $v1, hi(Exe_TrackSlots_MapOffX)
	addiu	 $v1, $v1, lo(Exe_TrackSlots_MapOffX)
.org 0x800DA148
	lui		 $v1, hi(Exe_TrackSlots_MapOffY)
	addiu	 $v1, $v1, lo(Exe_TrackSlots_MapOffY)
.org 0x800DA154
	lui		 $v0, hi(Exe_TrackSlots_MapRotate)
	addiu	 $v0, $v0, lo(Exe_TrackSlots_MapRotate)
; Night_PauseLightningEffect - Night_gLightningPauseAreas is always empty in the original, so the pause never happens.
; Skip the area check for all tracks instead of keeping an empty table.
.org 0x800DC26C
	b		 0x800DC278 ; delay slot: move $v1, $zero
; Weather_InitStateControls
.org 0x800E2FF8
	lui		 $v1, hi(Exe_TrackSlots_WeatherIntensityLimit)
.org 0x800E3000
	addiu	 $v1, $v1, lo(Exe_TrackSlots_WeatherIntensityLimit)
; CopSpeak_StartUp
.org 0x8009AB5C
	lui		 $a3, hi(Exe_TrackSlots_AudTrackNames)
.org 0x8009AB68
	addiu	 $a3, $a3, lo(Exe_TrackSlots_AudTrackNames)
; AISpeeds_GetLegalSpeed
.org 0x8006F50C
	lui		 $v1, hi(Exe_TrackSlots_LegalSpeeds)
.org 0x8006F518
	addiu	 $v1, $v1, lo(Exe_TrackSlots_LegalSpeeds)
; -----

; -----
; DrawW_GetAnimationTime - fix for a attached sound emitters for the NFS3 Hometown track (airplane)
.org 0x800C83B4
	addiu 	 $v0, $zero, 0x4
	beq   	 $a1, $zero, 0x800C83D8
	nop
	beq   	 $a1, $v0, 0x800C83D8
	nop
; -----