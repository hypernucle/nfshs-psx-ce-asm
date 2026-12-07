; -----
; Car slot count references
; ----- -----
;
; Only Car Dealer + Bonus Upgraded cars without BNS# cars
; ----- -----
; Stats_TrackStats
.org 0x800B8F5C
	slti	 $v0, $v0, CSlots_Count_RacersWithoutBonus ; orig
;
; Only Bonus Upgraded cars without BNS# cars
; ----- -----
; R3DCar_Instantiate3DCar
.org 0x800AFC70
	addiu	 $v0, $s5, -CSlots_Count_Stock
	sltiu	 $v0, $v0, (CSlots_Count_RacersWithoutBonus - CSlots_Count_Stock)
; DrawC_MenuColorData
.org 0x800BF90C
	addiu	 $v0, $v0, -CSlots_Count_Stock
	sltiu	 $v0, $v0, (CSlots_Count_RacersWithoutBonus - CSlots_Count_Stock)
;
; Player + cop cars calc
; ----- -----
; R3DCar_Instantiate3DCar
.org 0x800AFC00
	addiu	 $v0, $s5, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
; AudioClc_SoundCloseCar
.org 0x80075E28
	addiu	 $v0, $v0, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
; AudioClc_SoundPlayersCar
.org 0x8007654C
	addiu	 $v0, $v0, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
; Control_Human
.org 0x80092D20
	addiu	 $v0, $v0, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
.org 0x80092D74
	addiu	 $v0, $v0, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
.org 0x80092DD8
	addiu	 $v0, $v0, -CSlots_Count_AllRacers
	sltiu	 $v0, $v0, CSlots_Count_CopCars
; R3DCar_InsertCarFacet
.org 0x800B0928
	addiu	 $v0, $s7, -CSlots_Count_AllRacers
.org 0x800B094C
	sltiu	 $s6, $v0, CSlots_Count_CopCars
; R3DCar_InsertCarFacetMenu
.org 0x800B1E78
	addiu	 $v0, $s3, -CSlots_Count_AllRacers
	sltiu	 $s4, $v0, CSlots_Count_CopCars
.org 0x800B23B8
	addiu	 $v1, $s3, -CSlots_Count_AllRacers
.org 0x800B23CC
	sltiu	 $s4, $v1, CSlots_Count_CopCars
; R3DCar_GetCarName
.org 0x800AFB48
	addiu	 $s0, $a1, -CSlots_Count_AllRacers
.org 0x800AFB70
	sltiu	 $v0, $s0, CSlots_Count_CopCars
; DrawC_PrimStart
.org 0x800BFB10
	addiu	 $v0, $s1, -CSlots_Count_AllRacers
	sltiu	 $s4, $v0, CSlots_Count_CopCars
;
; Without cops, heli. and traffic
; ----- -----
; AIPhysic_CalcAcceleration
.org 0x80069EF4
	slti	 $v0, $v1, CSlots_Count_AllRacers
; Newton_InitBaseNewtonObj
.org 0x800A27B8
	slti	 $v0, $v0, CSlots_Count_AllRacers
.org 0x800A27DC
	slti	 $v0, $v0, CSlots_Count_AllRacers
; AISpeeds_ReadTuningInfo
.org 0x8006DF1C
	slti	 $v0, $s0, CSlots_Count_AllRacers
.org 0x8006DF4C
	slti	 $v0, $s0, CSlots_Count_AllRacers
; AIHigh_Cop::SetTuningLevers
.org 0x80064460
	addiu	 $v0, $a2, -CSlots_Count_AllRacers
.org 0x8006448C
	addiu	 $v0, $a2, -CSlots_Count_AllRacers
; R3DCar_InsertCarFacetII
.org 0x800B3278
	slti	 $v0, $s1, CSlots_Count_AllRacers
.org 0x800B310C
	slti	 $v0, $s1, CSlots_Count_AllRacers
.org 0x800B3118
	addiu	 $a0, $s1, -CSlots_Count_AllRacers
.org 0x800B31B0
	slti	 $v0, $s1, CSlots_Count_AllRacers
; R3DCar_InsertCarFacetMenuII
.org 0x800B3754
	slti	 $v0, $s1, CSlots_Count_AllRacers
.org 0x800B35F4
	slti	 $v0, $s1, CSlots_Count_AllRacers
.org 0x800B3600
	addiu	 $a0, $s1, -CSlots_Count_AllRacers
.org 0x800B36BC
	slti	 $v0, $s1, CSlots_Count_AllRacers
; R3DCar_InsertCarFacetMenu
.org 0x800B2014
	addiu	 $a1, $s3, -CSlots_Count_AllRacers
.org 0x800B22A0
	addiu	 $a0, $s3, -CSlots_Count_AllRacers
; CarIO_CreateLicense
.org 0x800BD058
	slti	 $a1, $a1, CSlots_Count_AllRacers
; CarIO_ReadInCarTextureData
.org 0x800BD838
	slti	 $v0, $t0, CSlots_Count_AllRacers
.org 0x800BDA70
	slti	 $v0, $t1, CSlots_Count_AllRacers
; CarIO_UpdateCarTextureData
.org 0x800BDE18
	slti	 $v0, $t0, CSlots_Count_AllRacers
.org 0x800BDFC4
	slti	 $v0, $t0, CSlots_Count_AllRacers
;
; Without heli. and traffic
; ----- -----
; R3DCar_InsertCarFacet
.org 0x800B08BC
	slti	 $v0, $s7, CSlots_Count_Total
; R3DCar_InsertCarFacetII
.org 0x800B3084
	slti	 $v0, $s1, CSlots_Count_Total
.org 0x800B322C
	slti	 $v0, $s1, CSlots_Count_Total
.org 0x800B323C
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B3100
	slti	 $v0, $s1, CSlots_Count_Total
; R3DCar_InsertCarFacetMenuII
.org 0x800B356C
	slti	 $v0, $s1, CSlots_Count_Total
.org 0x800B3724
	slti	 $v0, $s1, CSlots_Count_Total
.org 0x800B3730
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B35E8
	slti	 $v0, $s1, CSlots_Count_Total
; R3DCar_ReadInCarData
.org 0x800AEF0C
	slti	 $v0, $t1, CSlots_Count_Total
; R3DCar_Instantiate3DCar
.org 0x800AFC20
	slti	 $v0, $s5, CSlots_Count_Total
.org 0x800AFC88
	slti	 $v0, $s5, CSlots_Count_Total
.org 0x800AFDD8
	slti	 $v0, $s5, CSlots_Count_Total
.org 0x800AFE54
	slti	 $v0, $s5, CSlots_Count_Total
.org 0x800B0068
	slti	 $v0, $s5, CSlots_Count_Total
; AudioEng_Set - custom sound pitch for a specific car slot
.org 0x8007C030
	li	 	 $v0, CSlots_Count_HelicopterSlotId
; AudioCmn_SFX
.org 0x8007898C
	slti	 $v0, $v0, CSlots_Count_Total
; Cars_DoExtraCarCollisionProcessing
.org 0x80087938
	slti	 $v0, $v0, CSlots_Count_Total
; Cars_AddCarSfx
.org 0x80087F4C
	li	 	 $v0, CSlots_Count_HelicopterSlotId
; R3DCar_ChangeTrafficColor
.org 0x800AE91C
	slti	 $v0, $v0, CSlots_Count_Total
; R3DCar_CalcCarDimensions
.org 0x800AF474
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800AF860
	li	 	 $v0, CSlots_Count_HelicopterSlotId
; R3DCar_InsertCarFacet
.org 0x800B0A78
	slti	 $v0, $s7, CSlots_Count_Total
.org 0x800B0AF4
	slti	 $v0, $s7, CSlots_Count_Total
.org 0x800B0B20
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B0C80
	slti	 $v0, $s7, CSlots_Count_Total
.org 0x800B0E00
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B1014
	slti	 $v0, $s7, CSlots_Count_Total
.org 0x800B1398
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B1638
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B1588
	slti	 $v0, $s7, CSlots_Count_Total
.org 0x800B0AB4
    slti     $v0, $s7, CSlots_Count_Total
.org 0x800B1364
    li       $v0, CSlots_Count_HelicopterSlotId
.org 0x800B1390
    li       $v0, CSlots_Count_HelicopterSlotId
; R3DCar_InsertCarFacetMenu
.org 0x800B1E08
	slti	 $v0, $s3, CSlots_Count_Total
; R3DCar_InsertCarFacetMenu
.org 0x800B2A8C
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B2B20
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B1FB8
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B2494
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B23FC
    slti     $v0, $s3, CSlots_Count_Total
.org 0x800B248C
    slti     $v0, $s3, CSlots_Count_Total
.org 0x800B24D4
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B24F0
	li	 	 $v0, CSlots_Count_HelicopterSlotId
.org 0x800B274C
	slti	 $v0, $s3, CSlots_Count_Total
.org 0x800B28F0
	li	 	 $t0, CSlots_Count_HelicopterSlotId
; R3DCar_InsertAllListFacet
.org 0x800B39F0
	li	 	 $v0, CSlots_Count_HelicopterSlotId
; DrawC_MenuColorData
.org 0x800BF96C
	slti	 $v0, $a1, CSlots_Count_Total
; R3DCar_ReadMapData (or R3DCcar_ReadeMapData)
.org 0x800AF2D0
	slti	 $v0, $s2, CSlots_Count_Total
; CarIO_ReadInCarTextureData
.org 0x800BD58C
	slti	 $v0, $t1, CSlots_Count_Total
; R3DCar_ReadInCarTextureMenu
.org 0x800B1B00
	slti	 $v0, $s0, CSlots_Count_Total
; Pitch + roll check for the Helicopter slot
.org 0x8008A44C
    li       $v0, CSlots_Count_HelicopterSlotId
;
; Without traffic
; ----- -----
; Cars_InitializeCarTablesFlagsAndCounters
; Set the car model localized name
.org 0x80086BB0
	slti	 $v0, $a0, (CSlots_Count_Total + 0x1)
; Cars_InitCar: load car specs configs
.org 0x8008ACC8
	slti	 $v0, $v1, (CSlots_Count_Total + 0x1)
; Cars_AddCarSfx
.org 0x80087F38
	slti	 $v0, $a0, (CSlots_Count_Total + 0x1)
; Cars_IniCarObjects
.org 0x8008AB9C
	slti	 $v0, $v0, (CSlots_Count_Total + 0x1)
; Hud_BuildTach
.org 0x800D4ADC
	slti	 $v0, $v1, (CSlots_Count_Total + 0x2)
.org 0x800D4AE4
	li	 	 $a0, (CSlots_Count_Total + 0x1)
;
; Including traffic
; ----- -----
; AIInit_IsNonStandardCarFile
.org 0x80067E28
	slti	 $v0, $a0, CSlots_Count_AbsoluteCount
; R3DCar_StartUp
.org 0x800AEA0C
	slti	 $v0, $a1, CSlots_Count_AbsoluteCount
; R3DCar_CleanUp
.org 0x800AEC48
	slti	 $v0, $s2, CSlots_Count_AbsoluteCount
;
; Direct car slot ID references
; ----- -----
;
; Physics_CalculateCarAcceleration
; Unique Phantom car performance attribute
.org 0x800ABD94
	li	 	 $v0, CSlots_CarID_BNS1 ; orig: 0x13
; AudioCmn_PlayerHornOff - something about the BNS2 horn
.org 0x8007A038
    li       $v0, CSlots_CarID_BNS2 ; orig: 0x14
;
; Cars_IniCarObjects - various traffic car slot mass attributes
.org 0x8008A85C
	li	 	 $v0, (CSlots_Count_Total + 0x5) ; orig: 0x21
.org 0x8008A864
	li	 	 $v0, (CSlots_Count_Total + 0x8) ; orig: 0x24
.org 0x8008A86C
	li	 	 $v0, (CSlots_Count_Total + 0xA) ; orig: 0x26
.org 0x8008A874
	li	 	 $v0, (CSlots_Count_Total + 0xB) ; orig: 0x27
.org 0x8008A87C
	li	 	 $v0, (CSlots_Count_Total + 0x13) ; orig: 0x2F
.org 0x8008A884
	li	 	 $v0, (CSlots_Count_Total + 0x14) ; orig: 0x30
.org 0x8008A88C
	li	 	 $v0, (CSlots_Count_Total + 0x15) ; orig: 0x31
.org 0x8008A894
	li	 	 $v0, (CSlots_Count_Total + 0x6) ; orig: 0x22
.org 0x8008A8A4
	li	 	 $v0, (CSlots_Count_Total + 0x9) ; orig: 0x25
.org 0x8008A8AC
	li	 	 $v0, (CSlots_Count_Total + 0xD) ; orig: 0x29
.org 0x8008A8B4
	li	 	 $v0, (CSlots_Count_Total + 0xF) ; orig: 0x2B
.org 0x8008A8BC
	li	 	 $v0, (CSlots_Count_Total + 0x10) ; orig: 0x2C
; AudioClc_SoundOpponentHorn
.org 0x800758AC
	li	 	 $v0, (CSlots_Count_Total + 0x14) ; orig: 0x30
;
; CopSpeak_GetEnginePatch - some Hot Pursuit related sound bank fallback for a car slot without its own xxxxlden.bnk / xxxxldex.bnk in zzzwzzz.viv
; By default it takes a traffic car 0x22, a copy of the value formula is copied here
@CSlots_CopEnginePatch_TrafficPlaceholderId		equ		(CSlots_Count_HelicopterSlotId + 0x6)
.org 0x8009AECC
    addiu    $a0, $a1, (0x1 + @CSlots_CopEnginePatch_TrafficPlaceholderId * 0x2) ; orig: 0x45
; F375 - MCF1 slots attributes
;.org 0x800AC0BC
;	addiu	 $v0, $v0, -0xC
;	sltiu	 $v0, $v0, 0x4
;
; Night_SetCopColor
.org 0x800DC438
	lui		 $v1, hi(Exe_CarSlots_CopModelLights - CSlots_CarID_CCPR)
	addiu	 $v1, $v1, lo(Exe_CarSlots_CopModelLights - CSlots_CarID_CCPR)
; -----

; -----
; Car Model Names
;
; Clear the old car string list on old address
.org 0x801142FC
	.fill	 254
; Car names pointers
; InitializeSpinningCars
.org 0x8004DD9C
	lui		 $v0, hi(Exe_CarSlots_ModelNames)
	addiu	 $s5, $v0, lo(Exe_CarSlots_ModelNames)
; AudioCmn_LoadGameSamples
.org 0x8007815C
	lui		 $v0, hi(Exe_CarSlots_ModelNames)
	addiu	 $s1, $v0, lo(Exe_CarSlots_ModelNames)
; Cars_InitializeCarTablesFlagsAndCounters
.org 0x80086B78
	lui		 $a1, hi(Exe_CarSlots_ModelNames)
.org 0x80086B88
	addiu	 $a1, $a1, lo(Exe_CarSlots_ModelNames)
; Cars_InitCar
.org 0x8008ACE4
	lui		 $a2, hi(Exe_CarSlots_ModelNames)
	addiu	 $a2, $a2, lo(Exe_CarSlots_ModelNames)
; CarBankName::SetCar
.org 0x80094E94
	lui		 $v0, hi(Exe_CarSlots_ModelNames)
	addiu	 $v0, $v0, lo(Exe_CarSlots_ModelNames)
; CopSpeak_StartUp
.org 0x8009A980
	lui		 $v0, hi(Exe_CarSlots_ModelNames)
	addiu	 $s1, $v0, lo(Exe_CarSlots_ModelNames)
.org 0x8009AA68
	lui		 $v0, hi(Exe_CarSlots_ModelNames)
	addiu	 $s6, $v0, lo(Exe_CarSlots_ModelNames)
; R3DCar_GetCarName
.org 0x800AFB58
	lui		 $a2, hi(Exe_CarSlots_ModelNames)
	addiu	 $a2, $a2, lo(Exe_CarSlots_ModelNames)
; R3DCar_InsertCarFacetMenu
.org 0x800B1FF8
	lui		 $a2, hi(Exe_CarSlots_ModelNames)
	addiu	 $a2, $a2, lo(Exe_CarSlots_ModelNames)
.org 0X800B226C
	lui		 $a2, hi(Exe_CarSlots_ModelNames)
	addiu	 $a2, $a2, lo(Exe_CarSlots_ModelNames)
; -----

; -----
; R3DCar_SignalBrakeFlare
;
; Clear the data on old address
.org 0x80117AC4
	.fill	 28
; Pointers to the new SignalBrakeFlare table
@ExCarSlots_NewPtrHi_SignalBrakeFlare	equ	$v0, hi(Exe_CarSlots_SignalBrakeFlare)
@ExCarSlots_NewPtrLo_SignalBrakeFlare	equ	$v0, $v0, lo(Exe_CarSlots_SignalBrakeFlare)
; InsertCarFacet
.org 0x800B11E8
	lui		 @ExCarSlots_NewPtrHi_SignalBrakeFlare
	addiu	 @ExCarSlots_NewPtrLo_SignalBrakeFlare
; InsertCarFacetII
.org 0x800B317C
	lui		 @ExCarSlots_NewPtrHi_SignalBrakeFlare
	addiu	 @ExCarSlots_NewPtrLo_SignalBrakeFlare
; InsertCarFacetMenuII
.org 0x800B36A4
	lui		 @ExCarSlots_NewPtrHi_SignalBrakeFlare
	addiu	 @ExCarSlots_NewPtrLo_SignalBrakeFlare
; DrawC_PrimStart
.org 0x800C01E8
	lui		 @ExCarSlots_NewPtrHi_SignalBrakeFlare
	addiu	 @ExCarSlots_NewPtrLo_SignalBrakeFlare
.org 0x800C025C
	lui		 @ExCarSlots_NewPtrHi_SignalBrakeFlare
	addiu	 @ExCarSlots_NewPtrLo_SignalBrakeFlare
; -----

; -----
; R3DCar_RecessedLight
;
; Clear the data on old address
.org 0x80117AE0
	.fill	 28
; Pointers to the new RecessedLight table
@ExCarSlots_NewPtrHi_RecessedLight	equ	$v0, hi(Exe_CarSlots_RecessedLight)
@ExCarSlots_NewPtrLo_RecessedLight	equ	$v0, $v0, lo(Exe_CarSlots_RecessedLight)
; InsertCarFacetII
.org 0x800B30A4
	lui		 @ExCarSlots_NewPtrHi_RecessedLight
	addiu	 @ExCarSlots_NewPtrLo_RecessedLight
; InsertCarFacetMenuII
.org 0x800B358C
	lui		 @ExCarSlots_NewPtrHi_RecessedLight
	addiu	 @ExCarSlots_NewPtrLo_RecessedLight
; -----

; -----
; R3DCar_ForceDriveSide
;
; Clear the data on old address
.org 0x80117AFC
	.fill	 28
; Pointers to the new ForceDriveSide table
@ExCarSlots_NewPtrHi_ForceDriveSide	equ	$v0, hi(Exe_CarSlots_ForceDriveSide)
@ExCarSlots_NewPtrLo_ForceDriveSide	equ	$v0, $v0, lo(Exe_CarSlots_ForceDriveSide)
; InsertCarFacet
.org 0x800B08C4
	lui		 @ExCarSlots_NewPtrHi_ForceDriveSide
	addiu	 @ExCarSlots_NewPtrLo_ForceDriveSide
; InsertCarFacetMenu
.org 0x800B1E14
	lui		 @ExCarSlots_NewPtrHi_ForceDriveSide
	addiu	 @ExCarSlots_NewPtrLo_ForceDriveSide
; -----

; -----
; R3DCar_DamageSpoiler
;
; Clear the data on old address
.org 0x80117B18
	.fill	 28
; Pointers to the new DamageSpoiler table
; InsertCarFacet
.org 0x800B12A8
	lui		 $v0, hi(Exe_CarSlots_DamageSpoiler)
	addiu	 $v0, $v0, lo(Exe_CarSlots_DamageSpoiler)
; -----

; -----
; R3DCar_EnvMap
;
; Pointers to the new EnvMap table
; R3DCar_ReadInCarData
.org 0x800AEE08
	lui		 $v0, hi(Exe_CarSlots_EnvMap)
.org 0x800AEE10
	addiu	 $v0, $v0, lo(Exe_CarSlots_EnvMap)
; R3DCar_ReadMapData (or R3DCcar_ReadeMapData)
.org 0x800AF28C
	lui		 $v1, hi(Exe_CarSlots_EnvMap)
	addiu	 $s0, $v1, lo(Exe_CarSlots_EnvMap)
; -----

; -----
; CopTuningInfo
;
; Clear the data on old address
.org 0x8010F220
	.fill	 96
; AIHigh_Cop::SetTuningLevers
.org 0x80064458
	lui		 $v1, hi(Exe_CarSlots_CopTuningInfo)
	addiu	 $v1, $v1, lo(Exe_CarSlots_CopTuningInfo)
.org 0x80064488
	addiu	 $v1, $v1, lo(Exe_CarSlots_CopTuningInfo)
; -----

; -----
; R3DCar_CopIndex
;
; Clear the data on old address
.org 0x80117B34
	.fill	 32
; R3DCar_GetCarName
.org 0x800AFB78
	lui		 $v1, hi(Exe_CarSlots_CopSkinIndex)
	addiu	 $v1, $v1, lo(Exe_CarSlots_CopSkinIndex)
; R3DCar_InsertCarFacetMenu
.org 0x800B200C
	lui		 $a0, hi(Exe_CarSlots_CopSkinIndex)
	addiu	 $a0, $a0, lo(Exe_CarSlots_CopSkinIndex)
.org 0x800B2298
	lui		 $a1, hi(Exe_CarSlots_CopSkinIndex)
	addiu	 $a1, $a1, lo(Exe_CarSlots_CopSkinIndex)
; R3DCar_InsertCarFacetII
.org 0x800B3124
	lui		 $t2, hi(Exe_CarSlots_CopSkinIndex)
	addiu	 $t2, $t2, lo(Exe_CarSlots_CopSkinIndex)
; R3DCar_InsertCarFacetMenuII
.org 0x800B360C
	lui		 $t3, hi(Exe_CarSlots_CopSkinIndex)
	addiu	 $t3, $t3, lo(Exe_CarSlots_CopSkinIndex)
; -----

; -----
; R3DCar_CopCountry
;
; Clear the data on old address
.org 0x80117B54
	.fill	 16
; R3DCar_GetCarName
.org 0x800AFB90
	lui		 $v1, hi(Exe_CarSlots_CopCountry)
.org 0x800AFB98
	addiu	 $v1, $v1, lo(Exe_CarSlots_CopCountry)
; R3DCar_InsertCarFacetMenu
.org 0x800B2030
	lui		 $v0, hi(Exe_CarSlots_CopCountry)
.org 0x800B2038
	addiu	 $v0, $v0, lo(Exe_CarSlots_CopCountry)
.org 0x800B22BC
	lui		 $v0, hi(Exe_CarSlots_CopCountry)
.org 0x800B22C4
	addiu	 $v0, $v0, lo(Exe_CarSlots_CopCountry)
; -----

; -----
; R3DCar_FlareCopSirenType
;
; Clear the data on old address
; Done + reused in ExCarSlots_MemMap
;
; R3DCar_InsertCarFacetII
.org 0x800B312C
	lui		 $a1, hi(Exe_CarSlots_FlareCopSirenType)
.org 0x800B3134
	addiu	 $a1, $a1, lo(Exe_CarSlots_FlareCopSirenType)
; R3DCar_InsertCarFacetMenuII
.org 0x800B3614
	lui		 $a1, hi(Exe_CarSlots_FlareCopSirenType)
.org 0x800B361C
	addiu	 $a1, $a1, lo(Exe_CarSlots_FlareCopSirenType)
; -----

; -----
; AITune_AccelerationScale
;
; Clear the data on old address
.org 0x8010F1C8
	.fill	 88
; AIInit_InitAICar
.org 0x80067C10
	lui		 $v1, hi(Exe_CarSlots_AccelerationScale)
.org 0x80067C18
	addiu	 $v1, $v1, lo(Exe_CarSlots_AccelerationScale)
; -----

; -----
; Cars_topSpeedCap
;
; Clear the data on old address
.org 0x80110AEC
	.fill	 88
; HandleBlockadeSpeech
; TODO some car slot related int in this func
.org 0x8005D284
	lui		 $v1, hi(Exe_CarSlots_TopSpeedCap)
.org 0x8005D290
	addiu	 $v1, $v1, lo(Exe_CarSlots_TopSpeedCap)
; AIPhysic_CalcAcceleration
.org 0x80069EFC
	lui		 $v0, hi(Exe_CarSlots_TopSpeedCap)
	addiu	 $v0, $v0, lo(Exe_CarSlots_TopSpeedCap)
; Stats_TrackStats
.org 0x800B8F70
	lui		 $a0, hi(Exe_CarSlots_TopSpeedCap)
	addiu	 $s1, $a0, lo(Exe_CarSlots_TopSpeedCap)
	
.org 0x80110AEC
.area 88,0

@Exe_TrafficCars_CarDealer_LabelFix_Ret		equ	0x8003B24C
Exe_TrafficCars_CarDealer_LabelFix:
; Car Dealer screens
	slti	 $v0, $a0, (CSlots_Count_Total + 0x1)
	bne		 $v0, $zero, @@Exe_TrafficCars_CarDealer_LabelFix_IsPlayerCar
	addiu	 $a0, $a0, 0x186	; full car label text ID, delay
	li		 $a0, 0x153 	 	; traffic label text ID
@@Exe_TrafficCars_CarDealer_LabelFix_IsPlayerCar:
	j		 @Exe_TrafficCars_CarDealer_LabelFix_Ret
	sll		 $a0, $a0, 0x10 	; orig, delay
	
;



.endarea

; -----

; -----
; Tachometer textures
;
; Clear the data on old address
; Memory map
.org 0x80056204
	.fill	 232
; Texture names
.org 0x8013DB40
	.fill	 272
; HudPmx_InitTextures
CSlots_Tach_DayTableSize 	equ		(org(Exe_CSlots_Tach_NightStart) - org(Exe_CSlots_Tach_DayStart))
CSlots_Tach_NightTableSize	equ		(org(Exe_CSlots_Tach_MemListEnd) - org(Exe_CSlots_Tach_NightStart))
CSlots_Tach_CarSlotsCount	equ		(CSlots_Tach_DayTableSize / 0x4)
;
CSlots_Tach_NewDayBase		equ		0x660 ; orig
CSlots_Tach_NewNightBase	equ		(CSlots_Tach_NewDayBase + CSlots_Tach_DayTableSize)
CSlots_Tach_NewFrameSize	equ 	(CSlots_Tach_NewNightBase + CSlots_Tach_NightTableSize)
; increase the stack frame size for new entries
.org 0x80092FCC
	addiu	 $sp, $sp, -CSlots_Tach_NewFrameSize

; Day-time part
.org 0x80092FD0
	addiu	 $v1, $sp, CSlots_Tach_NewDayBase
.org 0x80092FD4
	lui		 $v0, hi(Exe_CSlots_Tach_DayStart)
	addiu	 $v0, $v0, lo(Exe_CSlots_Tach_DayStart)
	addiu	 $a0, $v0, CSlots_Tach_DayTableSize
.org 0x80092FF4
@Exe_CarSlots_Tach_Day_ReadOneEntry:
	lw		 $t0, 0x0($v0)
	addiu	 $v0, $v0, 0x4
	sw		 $t0, 0x0($v1)
	bne		 $v0, $a0, @Exe_CarSlots_Tach_Day_ReadOneEntry
	addiu	 $v1, $v1, 0x4
	j		 @@Exe_CarSlots_Tach_Day_Continue
	nop
	.fill	 28 ; remove old 4-byte align code
@@Exe_CarSlots_Tach_Day_Continue:
	
; Night-time part	
.org 0x8009302C
	addiu	 $v1, $sp, CSlots_Tach_NewNightBase
.org 0x80093030
	lui		 $v0, hi(Exe_CSlots_Tach_NightStart)
	addiu	 $v0, $v0, lo(Exe_CSlots_Tach_NightStart)
	addiu	 $a0, $v0, CSlots_Tach_NightTableSize
.org 0x8009303C
@Exe_CarSlots_Tach_Night_ReadOneEntry:
	lw		 $t0, 0x0($v0)
	addiu	 $v0, $v0, 0x4
	sw		 $t0, 0x0($v1)
	bne		 $v0, $a0, @Exe_CarSlots_Tach_Night_ReadOneEntry
	addiu	 $v1, $v1, 0x4
	addiu	 $s0, $sp, 0x208 ; prepare the next mp%02d buffer
	move	 $a0, $s0
	j		 @@Exe_CarSlots_Tach_Night_Continue
	nop
	.fill	 28 ; remove old 4-byte align code
@@Exe_CarSlots_Tach_Night_Continue:

; Array reader
.org 0x800937A0
	slti	 $v0, $a0, CSlots_Tach_CarSlotsCount
; Night-time
.org 0x800937B0
	lw		 $v0, CSlots_Tach_NewNightBase($v0)
.org 0x800937DC
	lw		 $v0, CSlots_Tach_NewNightBase($v0)
; Day-time
.org 0x800937FC
	lw		 $v0, CSlots_Tach_NewDayBase($v0)
.org 0x80093824
	lw		 $v0, CSlots_Tach_NewDayBase($v0)
;
.org 0x80093814
	slti	 $v0, $a1, CSlots_Tach_CarSlotsCount
; Restore the stack frame size on func end
.org 0x80093A1C
	addiu	 $sp, $sp, CSlots_Tach_NewFrameSize
; -----

; -----
; Re-use a space from old Tachometer memory data
.org 0x80056204
.area 232,0

; No changes, just reallocated
Front_ControllerLayouts_UINumTexts:
; [controllerType][config]
	.dh		 0xD, 0xD, 0xD, 0xD
	.dh		 0xE, 0xE, 0xE, 0xE 
	.dh		 0xF, 0xF, 0xF, 0xF
	.dh		 0xF, 0xF, 0xF, 0xF
	.dh		 0xE, 0xE, 0xE, 0xE 
	.dh		 0x0, 0x0, 0x0, 0x0
	.dh		 0x0, 0x0, 0x0, 0x0

; Hide some car details for a framerate boost like the original bumper cam did
; v1 = mode
Exe_R3DCar_HoodCamRenderMode:
	beq		 $v0, $v1, @Exe_R3DCar_HoodCamRenderMode_Apply ; is v1 = 1
	nop
	li		 $t0, 0x13 ; hood cam slot
	beq		 $v0, $t0, @Exe_R3DCar_HoodCamRenderMode_Apply
	nop
	j		 0x800B04C8 
	nop
@Exe_R3DCar_HoodCamRenderMode_Apply:
	j		 0x800B04B4
	nop  
	
Exe_CameraNextMode_HoodCamInCarCheck:
	slti	 $t0, $v1, 0x2 ; orig
	li		 $t1, 0x13 ; hood cam ID
	beq		 $v1, $t1, @@Exe_CameraNextMode_IsHoodCam
	nop
	j		 0x800865D8
	sll		 $v1, $t0, 0x1B ; delay
@@Exe_CameraNextMode_IsHoodCam:
	j		 0x800865D8
	li		 $v1, 0x08000000 ; delay
	
; Do not save some of the bonus codes on memory card (Money cheat), otherwise they will be re-activated on every save load
Exe_NewBonusCodes_SkipReservedCodes:
	li		 $v0, Exe_NewBonusCodes_ChtID_FreeMoney
	beq		 $s0, $v0, @Exe_NewBonusCodes_SkipReservedCodes_Skip
	nop
	li		 $v0, Exe_NewBonusCodes_ChtID_UnlockAllNew
	beq		 $s0, $v0, @Exe_NewBonusCodes_SkipReservedCodes_Skip
	nop
	lui		 $a0, 0x8014 ; orig
	li		 $v0, 0x1 ; orig
	j		 0x80023614
	nop
@Exe_NewBonusCodes_SkipReservedCodes_Skip:
	lw		 $ra, 0x14($sp) ; orig
	lw		 $s0, 0x10($sp) ; orig
	j		 0x8002362C
	nop
	
Exe_NewBonusCodes_UnlockLastTourn:
	li		 $t0, Tournaments_BestPlacementAddr
	li		 $t1, 0x1 ; gold medal
	sb		 $t1, Tournaments_LastAddonTournamentId($t0)
	j		 0x80023420
	nop

.endarea
; -----

; -----
; Re-use a space from old Tachometer texture names data
.org 0x8013DB40
.area 272,0

; Re-use empty TrackSpec_gSpec (0x8012456C + 0x100) data from TR##.BIN file to load a custom music set by a string prefix
Exe_NFS3MusicLogic_MusicPatternStr	equ 0x8012466C 
GP_AudioMus_g        				equ 0x1D8
GP_AudioMus_g_Playlist  			equ 0xE8

Exe_NFS3MusicLogic:
; a0 and a1 comes from the function params
	lui		 $t0, hi(Exe_NFS3MusicLogic_MusicPatternStr)
	addiu	 $t0, $t0, lo(Exe_NFS3MusicLogic_MusicPatternStr)
	lbu		 $t1, 0x0($t0)
	sb		 $zero, 0x7($t0) ; load the .BIN prefix
	beqz	 $t1, @@Exe_NFS3MusicLogic_Ret ; no prefix found
	addiu	 $sp, $sp, -0x20 ; delay slot
	sw		 $ra, 0x18($sp)
	sw		 $s1, 0x14($sp)
	sw		 $s0, 0x10($sp)
	move	 $s0, $a0 ; userSetting.numplaylistsongs (0x801145AC)
	move	 $s1, $a1 ; GameSetup_gData (0x801144A4)
	jal		 AudioMus_BuildPattern
	move	 $a0, $t0 ; delay slot
	lw		 $v1, GP_AudioMus_g($gp) ; have the music entity been loaded?
	nop
	beqz	 $v1, @@Exe_NFS3MusicLogic_GoToRace
	nop
	lw		 $t1, 0x8($v1) ; availablesongs
	addiu	 $t3, $v1, GP_AudioMus_g_Playlist
	beqz	 $t1, @@Exe_NFS3MusicLogic_Regular ; no matching song
	move	 $t8, $s0 ; delay slot
	move	 $t9, $s1
@@Exe_NFS3MusicLogic_SongsCheckLoop:
	blez	 $t8, @@Exe_NFS3MusicLogic_Random
	lw		 $t4, 0x0($t9) ; delay slot, current song ID
	move	 $t5, $zero
@@Exe_NFS3MusicLogic_MatchLoop:
	addu	 $t6, $t3, $t5
	lbu		 $t6, 0x0($t6)
	addiu	 $t5, $t5, 0x1
	beq		 $t6, $t4, @@Exe_NFS3MusicLogic_Regular
	slt		 $t7, $t5, $t1 ; delay slot
	bnez	 $t7, @@Exe_NFS3MusicLogic_MatchLoop
	nop
	addiu	 $t8, $t8, -0x1
	b		 @@Exe_NFS3MusicLogic_SongsCheckLoop
	addiu	 $t9, $t9, 0x4 ; delay slot, next track to check
; Random choice from a Rock & Techno NFS3 tracks
; Rand() uses v0. Without all of this the game will always use the first one
@@Exe_NFS3MusicLogic_Random:
	jal		 Func_Rand
	nop
	lw		 $v1, GP_AudioMus_g($gp) ; reload it just to be sure
	nop
	lw		 $t1, 0x8($v1) ; availablesongs value
	addiu	 $t3, $v1, GP_AudioMus_g_Playlist
	divu	 $v0, $t1 ; random calc stuff
	mfhi	 $t2
	addu	 $t2, $t3, $t2 ; pick the random track
	lbu		 $t4, 0x0($t3)
	lbu		 $t5, 0x0($t2)
	sb		 $t4, 0x0($t2) ; swap our 2 tracks in the playlist
	sb		 $t5, 0x0($t3)
@@Exe_NFS3MusicLogic_GoToRace:
	lw		 $ra, 0x18($sp)
	lw		 $s1, 0x14($sp)
	lw		 $s0, 0x10($sp)
	jr		 $ra
	addiu	 $sp, $sp, 0x20 ; delay slot
;
; Regular HS music playlist
@@Exe_NFS3MusicLogic_Regular:
	move	 $a0, $s0
	move	 $a1, $s1
	lw		 $ra, 0x18($sp)
	lw		 $s1, 0x14($sp)
	lw		 $s0, 0x10($sp)
@@Exe_NFS3MusicLogic_Ret:
	j		 AudioMus_BuildPlayList ; orig
	addiu	 $sp, $sp, 0x20
	
.align 4

.endarea
; -----

; -----
; CarIO_LicensePlate
;
; Clear the data on old address
.org 0x8011FDD0
	.fill	 264
.org 0x800BD84C
	lui		 $t1, hi(Exe_CSlots_LicensePlateCoords)
	addiu	 $t1, $t1, lo(Exe_CSlots_LicensePlateCoords)
.org 0x800BDA88
	lui		 $t0, hi(Exe_CSlots_LicensePlateCoords)
	addiu	 $t0, $t0, lo(Exe_CSlots_LicensePlateCoords)
; CarIO_UpdateCarTextureData
.org 0x800BDD2C
	lui		 $v1, hi(Exe_CSlots_LicensePlateCoords)
	addiu	 $v1, $v1, lo(Exe_CSlots_LicensePlateCoords)
; -----

; -----
; Re-use a space from old CarIO_LicensePlate data
.org 0x8011FDD0
.area 264,0

; a1 = track class, or difficulty from FETRK file
Exe_NewBonusCodes_UnlockTracks:
	lui		 $a0, 0x8011
	addiu	 $a0, $a0, 0x5D08 ; TrackManager address
	li		 $a2, 0x1 ; unlock status
	li		 $t1, 0x0 ; track class inc
@Exe_NewBonusCodes_UnlockTracks_DiffLoop:
	jal		 TrackManager_SetClassAvailable
	move	 $a1, $t1 ; delay slot
	addiu	 $t1, $t1, 0x1 ; inc
	slti	 $v0, $t1, 0x5
	bnez	 $v0, @Exe_NewBonusCodes_UnlockTracks_DiffLoop
	nop
	j		 0x80023420
	nop

; fBestPlacement rules: 1 for gold, 2 for silver, 3 for bronze, 7 for non-unlocked or non-played. 0 could break player's later medals
Exe_NewBonusCodes_UnlockTournaments:
	lui		 $t0, hi(Tournaments_BestPlacementAddr)
	addiu	 $t0, $t0, lo(Tournaments_BestPlacementAddr)
	li		 $t1, 0x0
@Exe_NewBonusCodes_UnlockTournaments_IncLoop:
	addu	 $t2, $t0, $t1
	lb		 $t4, 0x0($t2)
	li		 $t3, 0x7 ; default state, skip player medals
	bne		 $t4, $t3, @Exe_NewBonusCodes_UnlockTournaments_Skip
	li		 $t3, 0x1 ; delay slot, gold
;
	sb		 $t3, 0x0($t2)
@Exe_NewBonusCodes_UnlockTournaments_Skip:
	addiu	 $t1, $t1, 0x1 ; incr
	slti	 $t3, $t1, 0x40
	bnez	 $t3, @Exe_NewBonusCodes_UnlockTournaments_IncLoop
	nop
	j		 0x80023420
	nop

@Exe_NewBonusCodes_FreeMoney_Amount		equ 5000000
Exe_NewBonusCodes_FreeMoney:
	lui		 $v1, hi(Tournaments_PlayerMoneyBalanceAddr)
	addiu	 $v1, $v1, lo(Tournaments_PlayerMoneyBalanceAddr)
	lw		 $v0, 0x0($v1)
	lui		 $a1, hi(@Exe_NewBonusCodes_FreeMoney_Amount)
	ori		 $a1, $a1, lo(@Exe_NewBonusCodes_FreeMoney_Amount)
	addu	 $v0, $v0, $a1
	j		 0x80023420
	sw		 $v0, 0x0($v1)
	
Exe_NewBonusCodes_UnlockAllNew:
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_GTRCars
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_BonusCars
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_CopCars
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_FreeMoney
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_UnlockTracks
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_UnlockTourneys
	jal		 FECheat_HandleActivation
	li		 $a0, Exe_NewBonusCodes_ChtID_UnlockLastTourn
	j		 0x80023420
	nop

.endarea
; -----

; -----
; QDAFileRefTable
;
; Clear the data on old address
.org 0x80055A0C
	.fill	 200
; AIInit_IsNonStandardCarFile
@Exe_CSlots_QDAFileRefTable_TotalCarSlotBytes	equ	(CSlots_Count_AbsoluteCount * 4)
.org 0x80067DD8
	addiu	 $sp, $sp, -@Exe_CSlots_QDAFileRefTable_TotalCarSlotBytes
.org 0x80067DE8
	addiu	 $a1, $v0, (@Exe_CSlots_QDAFileRefTable_TotalCarSlotBytes - 0x8)
.org 0x80067E4C
	addiu	 $sp, $sp, @Exe_CSlots_QDAFileRefTable_TotalCarSlotBytes
.org 0x80067DE0
	lui		 $v0, hi(Exe_CarSlots_QDAFileRefTable)
	addiu	 $v0, $v0, lo(Exe_CarSlots_QDAFileRefTable)
; -----

; -----
; Exe_CarSlots_TrafficFreqs
;
; Clear the data on old address
.org 0x8010F538
	.fill	 52
; AudioClc_SoundOpponentHorn
.org 0x800758D8
	lui		 $v0, hi(Exe_CarSlots_TrafficFreqs)
	addiu	 $v0, $v0, lo(Exe_CarSlots_TrafficFreqs)

;

.org 0x8010F538
.area 52,0

@Exe_TrafficCars_LabelFix_Ret		equ	0x8003B1C0
Exe_TrafficCars_LabelFix:
; One Player screens
	lb		 $a0, 0x30($sp)	 ; orig, player car ID
	nop
	slti	 $a2, $a0, (CSlots_Count_Total + 0x1)
	bne		 $a2, $zero, @@Exe_TrafficCars_LabelFix_IsPlayerCar
	clear	 $a2 ; orig, delay
	li		 $a0, 0x153 ; traffic label text ID
	j		 @Exe_TrafficCars_LabelFix_Ret
	nop
@@Exe_TrafficCars_LabelFix_IsPlayerCar:
	addiu	 $a0, $a0, 0x122 ; text ID of the car #0 (SLK 230)
	j		 @Exe_TrafficCars_LabelFix_Ret
	nop
	
.endarea
; -----

; -----
; R3DCar_StartUp
;
; R3DCar_LoadedSceneCounter
.org 0x800AE9B8
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $t1, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
; R3DCar_LoadedSceneCountry
.org 0x800AE9C0
    lui  	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCountry)
    addiu 	 $t0, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCountry)
; R3DCar_LoadedSceneColor
.org 0x800AE9D0
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneColor)
    addiu 	 $a0, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneColor)
; R3DCar_LoadedScenePointer
.org 0x800AE9D8
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v1, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
;
.org 0x800AE9E4
    sw    	 $zero, (CSlots_Count_AbsoluteCount * 2 * 2)($v1)
.org 0x800AE9EC
    sb    	 $zero, CSlots_Count_AbsoluteCount($v0)
.org 0x800AE9FC
    sh    	 $a2, (CSlots_Count_AbsoluteCount * 2)($a0)
; -----

; -----
; R3DCar_LoadedScene... related
;
; R3DCar_Instantiate3DCar
.org 0x800AFEB8
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedSceneColor)
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedSceneColor)
.org 0x800AFF70
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedSceneColor)
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedSceneColor)
.org 0x800AFED8
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCountry)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCountry)
.org 0x800AFE8C
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCountry)
.org 0x800AFF14
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCountry)
.org 0x800AFEA4
    lui   	 $v1, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $v1, $v1, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AFF64
    lui   	 $v1, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $v1, $v1, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AFFC0
    lui   	 $v1, hi(Exe_CSlots_R3DCar_LoadedSceneVRam)
    addiu 	 $v1, $v1, lo(Exe_CSlots_R3DCar_LoadedSceneVRam)
.org 0x800B0308
    lui   	 $a1, hi(Exe_CSlots_R3DCar_LoadedSceneVRam)
    addiu 	 $a1, $a1, lo(Exe_CSlots_R3DCar_LoadedSceneVRam)
.org 0x800AFE70
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800AFFF8
    lui   	 $a2, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $a2, $a2, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800AFF40
    lui   	 $v1, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $v1, $v1, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
;
.org 0x800AFF4C
    sw    	 $v0, (CSlots_Count_AbsoluteCount * 2 * 2)($s1)
.org 0x800AFF50
    lbu   	 $v0, CSlots_Count_AbsoluteCount($v1)
.org 0x800AFF60
    sb    	 $v0, CSlots_Count_AbsoluteCount($v1)
; !!! Designed only for 0x3E of the total car count
.org 0x800AFEF0
    sll   	 $v0, $s0, 0x5
    subu  	 $v0, $v0, $s0
    sll   	 $v0, $v0, 0x2
    nop
    nop
.org 0x800AFF94
    sll   	 $v0, $a2, 0x5
    subu  	 $v0, $v0, $a2
    move  	 $a2, $v0
    sll   	 $v0, $a2, 0x2
    nop
.org 0x800B0320
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
    sll   	 $v0, $v0, 0x3
    nop
    nop
; 
; R3DCar_InsertCarFacetMenu
.org 0x800B21C0
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800B2358
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800B2200
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B2308
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B2974
    lui   	 $v1, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v1, $v1, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
; !!! Designed only for 0x3E of the total car count
.org 0x800B21C8
    sll   	 $v0, $s5, 0x5
    subu  	 $a1, $v0, $s5
    nop
    nop
.org 0x800B2310
    sll   	 $v1, $s5, 0x5
    subu  	 $s4, $v1, $s5
    nop
    nop
.org 0x800B2980
    sll   	 $v0, $s5, 0x5
    subu  	 $v0, $v0, $s5
    sll   	 $v0, $v0, 0x3
    nop
    nop
.org 0x800B29D8
    sll   	 $v0, $s5, 0x5
    subu  	 $v0, $v0, $s5
    sll   	 $v0, $v0, 0x3
    nop
    nop
;
; R3DCar_InsertCarFacet
.org 0x800B13C8
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B1458
    lui   	 $t3, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $t3, $t3, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
; !!! Designed only for 0x3E of the total car count
.org 0x800B13D8
    sll   	 $v0, $t3, 0x5
    subu  	 $v0, $v0, $t3
    sll   	 $v0, $v0, 0x3
    nop
    nop
.org 0x800B1440
    sll   	 $v0, $t3, 0x5
    subu  	 $v0, $v0, $t3
    sll   	 $v0, $v0, 0x3
    nop
    nop
;
; R3DCar_InsertCarFacetII
.org 0x800B2E3C
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B2E68
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B3034
    lui   	 $t2, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $t2, $t2, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
; !!! Designed only for 0x3E of the total car count
.org 0x800B2E80
    sll   	 $v0, $s7, 0x5
    subu  	 $v0, $v0, $s7
    sll   	 $v0, $v0, 0x3
    nop
    nop
.org 0x800B3018
    sll   	 $v0, $s7, 0x5
    subu  	 $v0, $v0, $s7
    nop
    nop
;
; R3DCar_InsertCarFacetMenuII
.org 0x800B3468
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $s4, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800B3530
    lui   	 $t3, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $t3, $t3, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
; !!! Designed only for 0x3E of the total car count
.org 0x800B3474
    sll   	 $v0, $s6, 0x5
    subu  	 $v0, $v0, $s6
    sll   	 $v0, $v0, 0x3
    nop
    nop
.org 0x800B3514
    sll   	 $v0, $s6, 0x5
    subu  	 $v0, $v0, $s6
    nop
    nop
;
; R3DCar_DeInstantiate3DCarMenu
.org 0x800AF96C
    lui   	 $a0, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AF974
    addiu 	 $a0, $a0, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AF9B0
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
    addiu 	 $v0, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
; !!! Designed only for 0x3E of the total car count
.org 0x800AF97C
    sll   	 $v0, $v1, 0x5
    subu  	 $a1, $v0, $v1
    nop
    nop
; -----

; -----
; R3DCar_CleanUp
;
.org 0x800AEBE4
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AEBEC
    addiu 	 $s1, $v0, lo(Exe_CSlots_R3DCar_LoadedSceneCounter)
.org 0x800AEBF0
    lui   	 $v0, hi(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800AEBF8
    addiu 	 $s0, $v0, lo(Exe_CSlots_R3DCar_LoadedScenePointer)
.org 0x800AEC20
    lw    	 $a0, (CSlots_Count_AbsoluteCount * 2 * 2)($s0)
.org 0x800AEC38
    sw    	 $zero, (CSlots_Count_AbsoluteCount * 2 * 2)($s0)
.org 0x800AEC3C
    sb    	 $zero, CSlots_Count_AbsoluteCount($s1)
; -----

; -----
; CarBankName::SetCar
;
; Clear the data on old address
.org 0x80112D08
	.fill	 240
.org 0x80094E70
	lui		 $a0, hi(Exe_CSlots_SpeechCarDescriptions)
.org 0x80094E78
	addiu	 $s0, $a0, lo(Exe_CSlots_SpeechCarDescriptions)
.org 0x80094E88
	lw		 $a0, lo(Exe_CSlots_SpeechCarDescriptions)($a0)
; -----

; -----
; Re-use a space from old SpeechCarDescriptions allocation
.org 0x80112D08
.area 240,0

; Based on the research of Rings of Saturn substack blog
; All cheat and bonus codes have it's own hex encryption
; 7 symbols entered by player on a user name screen + 1 hidden as 0xFF
; First letter is always upper-cased, also the first letter after space is upper-cased too
; Cheat IDs can be found in Base_Vars.asm
;
Exe_NewBonusCodes_Count				equ 0xA
@Exe_NewBonusCodes_EndPadding		equ	0x00, 0x00, 0x00
Exe_NewBonusCodes_Tbl:
; orig, "Nfs Pd" - police car class unlock
	.db		 0xCD, 0x99, 0x88, 0xD7, 0xBF, 0xBB, 0xBF, 0xFF
	.db		 0x0B ; car class ID (out of this func)
	.db		 @Exe_NewBonusCodes_EndPadding
; orig, "   Yrag" - programmer's easter egg (out of this func)
	.db		 0x87, 0xDF, 0xDF, 0xAB, 0x9D, 0x8F, 0xD8, 0xFF
	.db		 0x0C
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "Nfs Pd2" - police car class unlock, different from the original
	.db		 0xCD, 0x99, 0x88, 0xD7, 0xBF, 0xBB, 0xAC, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_CopCars 
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "4spoilt" - GTR car class unlock
	.db		 0x95, 0x8E, 0x8B, 0x98, 0x86, 0x93, 0xEA, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_GTRCars
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "4elnino" - reward car class unlock
	.db		 0x93, 0x9A, 0x93, 0x9C, 0x86, 0x91, 0xD0, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_BonusCars
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "123cash" - free money bonus
	.db		 0x9C, 0xCF, 0xCC, 0x99, 0x87, 0x8C, 0xF6, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_FreeMoney
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "Trk001" - unlock tracks
	.db		 0xCD, 0x8F, 0x90, 0xCF, 0xCF, 0xEE, 0xBF, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_UnlockTracks
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "Skiptrn" - unlock tournaments
	.db		 0x8C, 0x94, 0x95, 0x8F, 0x8B, 0xBC, 0xB0, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_UnlockTourneys
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "Unlokkk" - unlock all bonus codes except the original 2
	.db		 0x90, 0x93, 0x93, 0x98, 0x84, 0xA5, 0x94, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_UnlockAllNew
	.db		 @Exe_NewBonusCodes_EndPadding
; new, "99faast" - unlock the last addon tournament under 0x12
	.db		 0x9A, 0xC6, 0x9E, 0x93, 0x87, 0x8C, 0xEA, 0xFF
	.db		 Exe_NewBonusCodes_ChtID_UnlockLastTourn
	.db		 @Exe_NewBonusCodes_EndPadding
	
	.align	4
	
Exe_NewBonusCodes_SwitchCount		equ (Exe_NewBonusCodes_ChtID_UnlockLastTourn + 0x1)
Exe_NewBonusCodes_SwitchTbl:
	.dw		 0x800233D4 ; car class
	.dw		 0x800233D4 ; car class
	.dw		 0x800233D4 ; car class
	.dw		 0x800233D4 ; car class
	.dw		 0x800233D4 ; car class
	.dw		 0x800233D4 ; GTR car class
	.dw		 0x800233D4 ; Reward car class
	.dw		 0x800233D4 ; Cop car class
	.dw		 0x800233EC ; Phantom car
	.dw		 0x800233FC ; Titan car
	.dw		 0x8002340C ; Helicopter
	.dw		 0x80023420 ; 0xB - Cop cars (out of this func)
	.dw		 0x80023420 ; 0xC - Programmer's easter egg (out of this func)
	.dw		 0x80023420 ; 0xD - tournament tier 0x0 finish
	.dw		 0x80023420 ; 0xE - tournament tier 0x1 finish
	.dw		 0x80023420 ; 0xF - tournament tier 0x2 finish
	.dw		 0x80023420 ; 0x10 - tournament tier 0x3 finish
	.dw		 Exe_NewBonusCodes_FreeMoney
	.dw		 Exe_NewBonusCodes_UnlockTracks
	.dw		 Exe_NewBonusCodes_UnlockTournaments
	.dw		 Exe_NewBonusCodes_UnlockAllNew
	.dw		 Exe_NewBonusCodes_UnlockLastTourn
	
	.align	4

.endarea
; -----

; -----
; Camera_Init - more driver camera slots for a new cars
;
.org 0x800845C0
	lui		 $v1, hi(Exe_CSlots_DriverCam)
.org 0x800845C4
	addiu	 $v1, $v1, lo(Exe_CSlots_DriverCam)
.org 0x80084588
	slti	 $v0, $a1, CSlots_Count_Total
; -----