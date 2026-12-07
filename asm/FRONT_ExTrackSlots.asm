Front_TrackSlots_TrackSaveSlots		equ  32
Front_TrackSlots_GetCurrentTrack	equ  0x8002B9E0

; -----
; Increase the ID when checking the track category to enable the Hot Pursuit on Raceway tracks, difficulties ID 3 (GTR) and 4 (Bonus). Check: (X-1) < fTrackDifficulty
; old: (3)
.org 0x8002213C
	.db 5
; Skip IsEgg check for a Bonus category tracks in Hot Pursuit mode
.org 0x80022130
    nop
;
; Enable traffic on Bonus + easter egg tracks
; Front_InitTraffic 
.org 0x8002954C
    xori     $v0, $v0, 0x3
.org 0x8002956C
    nop
; tScreenPinkSlips::ProcessInput
.org 0x800399A8
    xori     $v0, $v0, 0x3
.org 0x800399D4
    b        0x800399F4
; tScreenTrackSelect::ProcessInput
.org 0x80042474
    xori     $v0, $v0, 0x3
.org 0x800424A0
    b        0x800424C0
; -----

; -----
; Make the track unlock structures (fAvailableTracks +0x08, fViewableTracks +0x48) to hold 1 byte for each track instead of integer
; All 3 functions got significantly shorter
;
.org 0x80035244
	jal		 Front_TrackSlots_LoadTracks
.org 0x80034CD8
	jal		 Front_TrackSlots_SaveTracks
.org 0x80021B70
.area 148,0
; tTrackManager::Initialize - clear all track states on the game boot
; $a0 holds tTrackManager
	j		 Func_BlockClear
    li		 $a1, 0x88
;
; tTrackManager::LoadTracks - save available tracks in unused tMemCardData.tournament space instead, from +0x04 (up to 100 bytes)
Front_TrackSlots_SaveOffset			equ 0x14
Front_TrackSlots_LoadTracks:
	move	 $v0, $a0
	addiu	 $a0, $a1, Front_TrackSlots_SaveOffset
	addiu	 $a1, $v0, 0x8 ; fAvailableTracks
	j		 Func_BlockMove
	li		 $a2, Front_TrackSlots_TrackSaveSlots
;
; tTrackManager::SaveTracks
Front_TrackSlots_SaveTracks:
	addiu	 $a0, $a0, 0x8 ; fAvailableTracks
	addiu	 $a1, $a1, Front_TrackSlots_SaveOffset
	j		 Func_BlockMove
	li		 $a2, Front_TrackSlots_TrackSaveSlots
;
; tFEApplication::RunPostGame - tracks past 0x10 (Raceway 3) will skip the records, no free space for it.
Front_TrackSlots_PostGameRecords:
	jal		 Front_TrackSlots_GetCurrentTrack
	nop
	sltiu	 $v0, $v0, Exe_TrackSlots_NFS4TrackCount
	beqz	 $v0, 0x80015820
	nop
	j		 Front_LapSelect_Disable1LapRecords
	nop
;
; MenuExtended_GoToTournTrackInfo + GoToSpecialEventTrackInfo
; Block some tournaments which could have a 2 mb non-compatible tracks
; a1 = tTourneyInfo, v1 = money fee value or RAM lock text ID
Front_TrackSlots_PS1RAM_TournAccess:
	lbu		 $t0, 0x0($a1) ; fTournamentID
	lui		 $t1, hi(PS1RAM_HiSizeCheckAddr)
	lhu		 $t1, lo(PS1RAM_HiSizeCheckAddr)($t1) ; 0x8001, or 0x8021 with the 8 MB cheat
	li		 $t2, Exe_TrackSlots_PS1RAM_LockTournament1Id
	beq		 $t0, $t2, @@Front_TrackSlots_TournAccess_RAMCheck
	li		 $t2, Exe_TrackSlots_PS1RAM_LockTournament2Id
	bne		 $t0, $t2, @@Front_TrackSlots_TournAccess_CheckFee
@@Front_TrackSlots_TournAccess_RAMCheck:
	li		 $t2, PS1RAM_2MbHiSize
	bne		 $t1, $t2, @@Front_TrackSlots_TournAccess_CheckFee
	lui		 $t0, 0x8005
	lw		 $s0, 0x19A8($t0) ; FEApp
	addiu	 $t0, $ra, 0x24
	jr		 $t0
	li		 $a0, Exe_TrackSlots_PS1RAM_LockTextId
@@Front_TrackSlots_TournAccess_CheckFee:
	lw		 $v1, 0x30($a1) ; fEntranceFee
	jr		 $ra
	nop
.endarea
; -----

; -----
; tTrackManager::GetTrack - adjust the track ID function, since we now use 1 byte for each track
.org 0x80021C4C
	nop
; tTrackManager::LoadDescription
.org 0x80021D40
	nop
.org 0x80021D48
	sb		 $a2, 0x8($v0)
.org 0x80021D70
	nop
.org 0x80021D78
	sb		 $a2, 0x48($v0)
; tTrackManager::SetTrackAvailable
.org 0x80021DF0
	sra		 $a1, $a1, 0x10
.org 0x80021DFC
	sb		 $a2, 0x8($a0)
; tTrackManager::SetClassAvailable
.org 0x80021E38
	nop
.org 0x80021E40
	sb		 $a2, 0x8($v0)
; tListIteratorTrack::ValidTrack
.org 0x800220D4
	nop
.org 0x800220E4
	lbu		 $a1, 0x8($a0)
.org 0x80022100
	lbu		 $v0, 0x48($a0)
.org 0x80022114
	lbu		 $v0, 0x48($a0)
; -----

; -----
; tFEApplication::RunPostGame
.org 0x800155A4
	j		 Front_TrackSlots_PostGameRecords
	addiu	 $s5, $v0, 0xE08 ; orig
; tScreenTrackSelect::DrawBackground - hide Records button for tracks with a record restriction
.org 0x80041A6C
	jal		 Exe_TrackSlots_RecordsButtonLogic
; -----

; -----
; Restrict some tracks from starting them on a 2 mb RAM platform (real PS1 or an emulation without 8 mb RAM patch)
; MenuExtended_GoToCarSelect
.org 0x8002C5C4
	jal		 Exe_TrackSlots_PS1RAM_TrackAccess
	addiu	 $a1, $sp, 0x10 ; trackInfo
	beqz	 $v0, 0x8002C5F0
.org 0x8002C5D8
	move	 $a0, $v0
; MenuExtended_GoToTournTrackInfo
.org 0x8002D020
	jal		 Front_TrackSlots_PS1RAM_TournAccess
; MenuExtended_GoToSpecialEventTrackInfo
.org 0x8002D18C
	jal		 Front_TrackSlots_PS1RAM_TournAccess
; -----

; -----
; Stattool_GetRecords - fill record entries for tracks outside of default HS package with -1.
@Exe_TrackSlots_gTrackRecords		equ 0x8011604C
.org 0x8004B2F4
.area 72,0
	andi	 $a0, $a0, -1
	sltiu	 $v0, $a0, Exe_TrackSlots_NFS4TrackCount
	beqz	 $v0, @@Front_TrackSlots_GetRecords_None
	li		 $a2, 0x154
	sll		 $v0, $a0, 0x2 ; track * 340 (17 records * 20 bytes)
	addu	 $v0, $v0, $a0
	sll		 $v1, $v0, 0x4
	addu	 $v0, $v0, $v1
	sll		 $v0, $v0, 0x2
	lui		 $a0, hi(@Exe_TrackSlots_gTrackRecords)
	addu	 $a0, $v0, $a0
	j		 Func_BlockMove
	addiu	 $a0, $a0, lo(@Exe_TrackSlots_gTrackRecords)
@@Front_TrackSlots_GetRecords_None:
	move	 $a0, $a1
	li		 $a1, 0x154
	j		 Func_BlockFill
	li		 $a2, -1
.endarea
; -----

; -----
@Front_TrackSlots_TextIDBase		equ  0x10
; Move the track ID names in a bigger text file region
; tListIteratorTrack::TextValue
.org 0x80021F70
	addiu	 $v0, $v0, @Front_TrackSlots_TextIDBase
; tTournamentManager::UpdateTrackList
.org 0x80032788
	addiu	 $v0, $v0, @Front_TrackSlots_TextIDBase
; tScreenTournamentStandings::DrawBackground
.org 0x8003A0CC
	addiu	 $a0, $v0, @Front_TrackSlots_TextIDBase
; tScreenPinkSlipStandings::DrawBackground
.org 0x8003A7A0
	addiu	 $a1, $a1, @Front_TrackSlots_TextIDBase
; tScreenTrackRecords::DrawBackground
.org 0x8004310C
	addiu	 $a0, $v0, @Front_TrackSlots_TextIDBase
; -----

