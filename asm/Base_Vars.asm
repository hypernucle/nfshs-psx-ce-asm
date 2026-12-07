; -----
; Car slot count references
; ----- -----
; AbsoluteCount must be divideable by 4 and then have a remainder of 2.
; Example: 0x32 = 50 / 4 = 12 (48) + remainder of 2
; Also, some of the game structures are limited to 0x30 (player cars + traffic except 0x31).
CSlots_Count_AbsoluteCount					equ	0x3E ; orig: 0x32
CSlots_Count_HelicopterSlotId				equ	0x28 ; orig: 0x1C
CSlots_Count_Total							equ	0x28 ; orig: 0x1C
CSlots_Count_AllRacers						equ	0x21 ; orig: 0x16
CSlots_Count_RacersWithoutBonus				equ	0x1D ; orig: 0x13
CSlots_Count_Stock							equ	0x18 ; orig: 0x10
CSlots_Count_CopCars						equ	(CSlots_Count_Total - CSlots_Count_AllRacers) ; orig: 0x6

CSlots_CarID_BNS1							equ	0x1D ; orig: 0x13
CSlots_CarID_BNS2							equ	0x1E ; orig: 0x14
CSlots_CarID_CCPR							equ	0x21 ; orig: 0x16
CSlots_CarID_CHSV							equ	0x22 ; orig: 0x17
CSlots_CarID_CBMW							equ	0x23 ; orig: 0x18
CSlots_CarID_CCOV							equ	0x24 ; orig: 0x19
CSlots_CarID_CCMR							equ	0x25 ; orig: 0x1A
CSlots_CarID_CDBL							equ	0x26 ; orig: 0x1B
CSlots_CarID_Cop7							equ	0x27

;

; tournamentManager.fBestPlacement
Tournaments_BestPlacementAddr				equ 0x80115F80
Tournaments_LastAddonTournamentId			equ	0x12
Tournaments_CurrentTier						equ 0x80115D94
; tournamentManager.fMoney					
Tournaments_PlayerMoneyBalanceAddr			equ 0x80115DA4

;

Exe_HoodCam_LookBack_CorrectionY			equ	15500
Exe_HoodCam_LookBack_CorrectionZ			equ	18000

;

CDInit_FileCount_CDSize						equ	790
CDInit_FileCount_Full						equ	1140
PS1RAM_HiSizeCheckAddr						equ 0x800DCEB4
PS1RAM_2MbHiSize							equ 0x8001

;

Exe_NewBonusCodes_ChtID_GTRCars				equ 0x05 ; car class ID
Exe_NewBonusCodes_ChtID_BonusCars			equ 0x06 ; car class ID
Exe_NewBonusCodes_ChtID_CopCars				equ 0x07 ; car class ID
; possible tournament tiers here (0x0D to 0x10)
Exe_NewBonusCodes_ChtID_FreeMoney			equ 0x11
Exe_NewBonusCodes_ChtID_UnlockTracks		equ 0x12
Exe_NewBonusCodes_ChtID_UnlockTourneys		equ 0x13
Exe_NewBonusCodes_ChtID_UnlockAllNew		equ 0x14
Exe_NewBonusCodes_ChtID_UnlockLastTourn 	equ 0x15
