; -----
; Car slot count references
;
; Player + cop cars calc
; ----- -----
;
; Without cops, heli. and traffic
; ----- -----
; MenuExtended_DidUserWinBeTheCop
.org 0x8002DB3C
	addiu	 $v1, $v1, -CSlots_Count_AllRacers
; Front_InitMissions
.org 0x80028C70
	addiu	 $v0, $a3, -CSlots_Count_AllRacers
;
; Without heli. and traffic
; ----- -----
; tListIteratorCar::ValidCar
.org 0x80018464
	li	 	 $v1, CSlots_Count_HelicopterSlotId
; Front_BuildStream
.org 0x8002ABF4
	li	 	 $v0, CSlots_Count_HelicopterSlotId
; ABS values?
.org 0x800297E8
    li       $v0, CSlots_Count_HelicopterSlotId 
.org 0x80029848
    li       $v0, CSlots_Count_HelicopterSlotId
; tScreenBeTheCopCongrats::DrawCongratsMessage
.org 0x800499EC
	li	 	 $v0, CSlots_Count_HelicopterSlotId
;
; Without traffic
; ----- -----
;
; Including traffic
; ----- -----
; tCarManager::InitializeIngameCarList
.org 0x80017710
	slti	 $v0, $v0, CSlots_Count_AbsoluteCount
;
; Direct car slot ID references
; ----- -----
; AdvanceToNextTrack_TournamentManager
; Tier 0 full completion reward
.org 0x8003351C
	addiu	 $v0, $v0, CSlots_CarID_BNS1 ; orig: 0x13
;
; FECheat_HandleActivation
.org 0x800233F8
	li	 	 $a1, CSlots_CarID_BNS1 ; orig: 0x13
.org 0x80023408
	li	 	 $a1, CSlots_CarID_BNS2 ; orig: 0x14
.org 0x80023414
	li	 	 $a1, CSlots_Count_HelicopterSlotId ; orig: 0x1C
;
; -----

; -----
; Limit the FECars car slot reading to a fixed entry instead of fNumCars.
@CSlots_FECarsMemCardArrayLimit      	equ     0x30
.if CSlots_Count_HelicopterSlotId >= @CSlots_FECarsMemCardArrayLimit
    .error "!!! The new car limit bypasses the safe FECars + memory card save limit"
.endif
; tCarManager::LoadCars
.org 0x80016C0C
    li       $v0, @CSlots_FECarsMemCardArrayLimit
; tCarManager::SaveCars
.org 0x80016C88
    li       $v0, @CSlots_FECarsMemCardArrayLimit
; tCarManager::LoadPinkSlipsCars
.org 0x80016D28
    li       $v0, @CSlots_FECarsMemCardArrayLimit
; tCarManager::SavePinkSlipsCars
.org 0x80016E20
    li       $v0, @CSlots_FECarsMemCardArrayLimit
; -----

; -----
; tCarManager::InitializeIngameCarList
.org 0x800176C4
    lui   	 $v0, hi(Exe_CSlots_gCarSelectedTbl)
    addiu 	 $a2, $v0, lo(Exe_CSlots_gCarSelectedTbl)
; !!! Designed only for 0x3E of the total car count
.org 0x800176D8
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
    sll   	 $v1, $v0, 0x1
    nop
    nop
; -----

; -----
; tCarManager::IsCarAnAddedModel
.org 0x80017770
    lui   	 $v0, hi(Exe_CSlots_gCarSelectedTbl)
.org 0x80017778
    addiu 	 $a0, $v0, lo(Exe_CSlots_gCarSelectedTbl)
; !!! Designed only for 0x3E of the total car count
.org 0x80017784
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
    sll   	 $v0, $v0, 0x1
    nop
    nop
; -----

; -----
; tCarManager::AddCarToIngameList
.org 0x80017800
    lui   	 $v0, hi(Exe_CSlots_gCarSelectedTbl)
.org 0x80017808
    addiu 	 $a2, $v0, lo(Exe_CSlots_gCarSelectedTbl)
; !!! Designed only for 0x3E of the total car count
.org 0x80017814
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
    sll   	 $v0, $v0, 0x1
    nop
    nop
; -----

; -----
; tCarManager::FindSimilarCar
.org 0x800178A8
    lui   	 $v0, hi(Exe_CSlots_gCarSelectedTbl)
.org 0x800178B4
    addiu 	 $t7, $v0, lo(Exe_CSlots_gCarSelectedTbl)
; !!! Designed only for 0x3E of the total car count
.org 0x80017938
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
    nop
    nop
; -----

; -----
; Disable the empty init (Front_ResetSettingsMenu) for the settingsActive, steeringSensitivity, tireType, suspension, carDownforce and engineTuning entities.  These are all leftovers from NFS3 and are not really being used by the game.
.org 0x800278B8
	nop
.org 0x800278C0
	nop
; -----

; -----
; FrontEnd.CarColors & CarCountry re-allocation to the unused 5 structs from NFS3's tuning system. 0x134 = SteeringSensitivity pointer
; InitFrontEndStructure
@CSlots_FrontEnd_UnusedOffset_CarColor		equ	0x134 ; orig: 0x60
@CSlots_FrontEnd_UnusedOffset_CarCountry	equ	(@CSlots_FrontEnd_UnusedOffset_CarColor + (CSlots_Count_AbsoluteCount * 2)) ; orig: 0xC0
.org 0x80027844
    sb    	 $v0, @CSlots_FrontEnd_UnusedOffset_CarColor($v1)
.org 0x80027848
    slti  	 $v0, $s0, CSlots_Count_AbsoluteCount
.org 0x800278A0
    addiu 	 $a2, $a2, CSlots_Count_AbsoluteCount
;
; Front_InitPlayerCars
.org 0x8002828C
    sll   	 $v0, $s0, 0x5
    subu  	 $v0, $v0, $s0
.org 0x80028298
    sll   	 $v0, $v0, 0x1
.org 0x800282A4
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarColor($v1)
.org 0x8002833C
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
.org 0x80028348
    sll   	 $v0, $v0, 0x1
.org 0x80028354
    lbu      $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
;
; MenuExtended_BuyCar
.org 0x8002D648
    lbu   	 $a2, @CSlots_FrontEnd_UnusedOffset_CarColor($v0)
;
; MenuExtended_DidUserWinBeTheCop
.org 0x8002DB44
    lb    	 $a0, @CSlots_FrontEnd_UnusedOffset_CarCountry($a0)
.org 0x8002DB98
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
;
; tScreenCarSelect::GetCar
.org 0x8003C5BC
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarColor($v0)
.org 0x8003C5D4
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x8003C608
    lbu   	 $v1, @CSlots_FrontEnd_UnusedOffset_CarColor($v0)
.org 0x8003C6A0
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarColor($v0)
.org 0x8003C6B8
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x8003C774
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
;
; tGlobalMenuDefs (constructor class)
.org 0x8002F4D0
    addiu 	 $a1, $a1, 0x59EC ; 0x801159EC, mem address of the new CarColors entity (0x60 to 0x134)
.org 0x8002F500
    addiu 	 $t1, $zero, CSlots_Count_AbsoluteCount
.org 0x8002FDF0
    addiu 	 $a1, $a1, 0x59EC
.org 0x8002FE1C
    addiu 	 $t0, $zero, CSlots_Count_AbsoluteCount
;
; tScreenCarSelectTwoPlayer::GetCar
; $s0 for a player select
.org 0x8003E3D0
    sll   	 $v0, $s0, 0x5
    subu  	 $v0, $v0, $s0
.org 0x8003E3DC
    sll   	 $v0, $v0, 0x1
.org 0x8003E3E8
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarColor($v1)
; $v1 for a player select
.org 0x8003E478
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
.org 0x8003E484
    sll   	 $v0, $v0, 0x1
.org 0x8003E490
    lbu   	 $v1, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
;
; tListIteratorCar::AdjustPosition
.org 0x80017DAC
    sll   	 $v0, $a1, 0x5
    subu  	 $v0, $v0, $a1
.org 0x80017DB8
    sll   	 $v0, $v0, 0x1
.org 0x80017DE4
    sll   	 $v0, $s1, 0x5
    subu  	 $v0, $v0, $s1
.org 0x80017DEC
    sll   	 $s3, $v0, 0x1
;
.org 0x80017DC4
    lbu   	 $v1, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017E50
    lbu   	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017E5C
    sb    	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017E70
    lb    	 $a0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017E84
    sb    	 $zero, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017EDC
    sb    	 $s8, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017F4C
    sb    	 $s8, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017F50
    sb    	 $zero, @CSlots_FrontEnd_UnusedOffset_CarCountry($v1)
.org 0x80017FD4
    sb    	 $zero, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x80018038
    sb    	 $s8, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x800180B4
    sb    	 $zero, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x80018128
    sb    	 $s8, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
.org 0x80018178
    lb    	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($v0)
;
; tListIteratorCar::ValidCar
.org 0x800184D4
    sll   	 $v0, $v1, 0x5
    subu  	 $v0, $v0, $v1
.org 0x800184DC
    sll   	 $v0, $v0, 0x1
.org 0x800184EC
    lb    	 $v1, @CSlots_FrontEnd_UnusedOffset_CarCountry($s1)
.org 0x80018528
    lb    	 $v0, @CSlots_FrontEnd_UnusedOffset_CarCountry($s1)
; -----

; -----
; Cop car ID table, controls the choice of cop cars + country liveries for each track location. Splitted by a player's car class IDs and country IDs ([7][5]).
; RegularCopModels
; Country 0 - England, 3 - Australia (game build), 4 - USA
.org 0x80051C78
; Roadster
	.dw		CSlots_CarID_CHSV ; CHSV (Country #0)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #1)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #2)
	.dw		CSlots_CarID_CHSV ; CHSV (Country #3)
	.dw		CSlots_CarID_CCPR ; CCPR (Country #4)
; PonyCar
	.dw		CSlots_CarID_CHSV ; CHSV (Country #0)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #1)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #2)
	.dw		CSlots_CarID_CHSV ; CHSV (Country #3)
	.dw		CSlots_CarID_CCPR ; CCPR (Country #4)
; SaloonCar
	.dw		CSlots_CarID_CHSV ; CHSV (Country #0)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #1)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #2)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #3)
	.dw		CSlots_CarID_CCPR ; CCPR (Country #4)
; SportsCar
	.dw		CSlots_CarID_CBMW ; CHSV (Country #0)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #1)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #2)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #3)
	.dw		CSlots_CarID_CCOV ; CCOV (Country #4)
; SuperCar
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CCMR ; CBMW (Country #3)
	.dw		CSlots_CarID_CCOV ; CCOV (Country #4)
; GTRCar
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CDBL ; CBMW (Country #3)
	.dw		CSlots_CarID_CDBL ; CCOV (Country #4)
; BonusCar
	.dw		CSlots_CarID_CDBL ; CDBL (Country #0)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #1)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #2)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #3)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #4)
;
; SuperCopModels
; Roadster
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #3)
	.dw		CSlots_CarID_CCOV ; CCOV (Country #4)
; PonyCar
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #3)
	.dw		CSlots_CarID_CCOV ; CCOV (Country #4)
; SaloonCar
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CBMW ; CBMW (Country #3)
	.dw		CSlots_CarID_CCOV ; CCOV (Country #4)
; SportsCar
	.dw		CSlots_CarID_CCMR ; CCMR (Country #0)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #1)
	.dw		CSlots_CarID_CCMR ; CCMR (Country #2)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #3)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #4)
; SuperCar
	.dw		CSlots_CarID_CDBL ; CDBL (Country #0)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #1)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #2)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #3)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #4)
; GTRCar
	.dw		CSlots_CarID_CDBL ; CDBL (Country #0)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #1)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #2)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #3)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #4)
; BonusCar
	.dw		CSlots_CarID_CDBL ; CDBL (Country #0)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #1)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #2)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #3)
	.dw		CSlots_CarID_CDBL ; CDBL (Country #4)
; -----

; -----
; MenuExtended_DidUserWinBeTheCop - the unlock map for a cop cars after a successful Be The Cop race.
.org 0x8002DB2C
	lui		 $a1, hi(Exe_CSlots_HPCarActivation)
.org 0x8002DB34
	addiu	 $a1, $a1, lo(Exe_CSlots_HPCarActivation)
; -----
